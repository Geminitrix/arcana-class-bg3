#!/usr/bin/perl
# ARC-0025 feature 20 (SPEC_ARC-0025 §20; DESIGN §9): the Starchild's spell lists and progression rows 1-12, in BOTH
# copies (Public/.../*.lsx and Editor/Mods/.../*.tbl, OR-12). Edits the existing rows in place (by UUID); three new lists
# (levels 2, 6, 10; UUIDs fixed below, recorded in 52.04). The level-12 list goes (level 12 grants only Eclipse's tier
# passive). No LevelMapValues row: The Great Star's answer is sized by class-level branches (19a).
#   perl 200_apply_lsx.pl            # shows what it would change
#   perl 200_apply_lsx.pl --apply    # writes
use strict; use warnings;
my $APPLY = grep { $_ eq '--apply' } @ARGV;
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $PUB = "$G/Public/$M"; my $ED = "$G/Editor/Mods/$M";
my $C = 'Target_Arcana_Drawn_Gen_';
my %LIST = (   # level => [uuid, spells]; L2, L6, L10 new
  1  => ['06cf51c4-651d-4959-947d-82e8b8ea9d32', "Target_Arcana_Util_Gen_SingAHymn;${C}Comet;${C}Outpouring"],
  2  => ['4b77d306-be5b-4378-96c9-48365fb45dbc', "Target_Arcana_Util_Gen_Lantern;${C}Hesperus"],
  3  => ['dc0de737-2953-465d-9407-9f58e7391280', "${C}CleansingRain"],
  5  => ['a8369c4e-5383-4680-85b0-3c5cd21f01a7', "${C}Rekindle"],
  6  => ['a9180422-9867-4add-8b1b-ab6e3b62ac69', "${C}Halo;${C}GuidingLight"],
  7  => ['37a31021-566b-4a78-a713-0eadc65c0fcb', "${C}ElpisJar"],
  9  => ['30032bd8-7c3b-4ac5-a1df-88480ba61c29', "${C}Tether;${C}Stillness"],
  10 => ['7e382fdb-7990-4f3f-a7cc-71ea25d93d52', "${C}LongTwilight;${C}Flare"],
  11 => ['b544d37a-e65d-4cd4-8b33-6145ab1ef5ad', "${C}Dawnbringer"],
);
my $DEAD_LIST = 'c411afc3-58b2-4288-82d0-f4aaf951f543';   # Starchild Level 12, empty since feature 0
my %ROW = (   # progression row UUID => level
  'ebe622d4-39a5-45fb-8bde-bd1b70a167df' => 'M1', '9e9dc5b1-d9dc-4c81-bd23-c987442ea2d3' => 1,
  '5aeac789-0ed2-4b08-b0fd-a866866e228c' => 2, 'b5d65203-1e22-4ae6-874b-01a1721ccda1' => 3, 'db39192b-6139-429c-99fe-218366047e22' => 4,
  '751ac277-f5fa-4976-a662-95763f4c03b0' => 5, '283dda3a-a412-44fc-9db3-ebd381d5800b' => 6, '124e876a-062b-4c9a-a7e5-161ae3aeda96' => 7,
  'f447af6a-70cd-4960-9d98-0e4d2a0681c7' => 8, '293b4c11-0e14-44ce-a47a-ce3eee94ae88' => 9, '7284f879-0efa-43c6-9115-c0a034289265' => 10,
  'eed21f36-91bc-4247-894b-7b6c4f936739' => 11, 'a78eaf69-9b36-4014-b00c-04665b240129' => 12);
my $ADD = sub { "AddSpells($LIST{$_[0]}[0],,,,AlwaysPrepared)" };
my $L1SEL = 'SelectAbilityBonus(b9149c8e-52c8-46e5-9cb6-fc39301c05fe,AbilityBonus,2,1);SelectSkills(b65fa7bc-0683-47eb-bb87-25ef7b4625b7,4);SelectSkillsExpertise(f974ebd6-3725-4b90-bb5c-2b647d41615d,2);';
my %SET = (   # level => { field => value; undef removes }; DESIGN §9
  M1 => { PassivesAdded => 'Arcana_Passive_Dusk', Selectors => $ADD->(1) },
  1  => { PassivesAdded => 'Arcana_Passive_Dusk', Selectors => $L1SEL . $ADD->(1) },
  2  => { Selectors => $ADD->(2) },
  3  => { PassivesAdded => 'Arcana_Passive_Aspect_Star_Awakening;Arcana_Passive_Aspect_Star_I', Selectors => $ADD->(3) },
  4  => { PassivesAdded => 'Arcana_Passive_Nightfall' },
  5  => { Selectors => $ADD->(5) },
  6  => { Selectors => $ADD->(6) },
  7  => { PassivesAdded => 'Arcana_Passive_Aspect_Star_II', Selectors => $ADD->(7) },
  8  => { PassivesAdded => 'Arcana_Passive_LightInTheDark' },
  9  => { Selectors => $ADD->(9) },
  10 => { Selectors => $ADD->(10) },
  11 => { Selectors => $ADD->(11) },
  12 => { PassivesAdded => 'Arcana_Passive_Aspect_Star_III', Selectors => undef },
);
my (%file, %orig, %crlf, %bom);
sub load { my $p = shift; return $file{$p} if exists $file{$p};
  open my $h, '<:raw', $p or die "$p: $!"; local $/; my $s = <$h>; close $h;
  $bom{$p} = $s =~ s/^\xEF\xBB\xBF//; $crlf{$p} = $s =~ /\r\n/; $s =~ s/\r\n/\n/g; $orig{$p} = $s; $file{$p} = $s }
{ my $u2 = $LIST{2}[0]; die "already applied\n" if index(load("$PUB/Lists/SpellLists.lsx"), $u2) >= 0 }
# ---- lsx: a node by its UUID; attributes kept in id order, as the game writes them
sub lsx_node { my ($p, $node, $uuid, $code) = @_; load($p);
  $file{$p} =~ s{( *<node id="$node">\n(?:(?! *</node>).)*?value="\Q$uuid\E"/>\n *</node>\n)}{ my $b = $1; $code->($b) }se or die "$p: no $node $uuid\n" }
sub lsx_set { my ($b, $k, $t, $v) = @_; my $ind = ($b =~ /^( *)<attribute/m)[0];
  if ($b =~ s{^ *<attribute id="$k" type="\w+" value="[^"]*"/>\n}{}m) {}
  return $b unless defined $v;
  my $line = qq{$ind<attribute id="$k" type="$t" value="$v"/>\n};
  my @l = split /(?<=\n)/, $b; my ($i) = grep { $l[$_] =~ /<attribute id="(\w+)"/ && $1 gt $k } 0 .. $#l;
  $i //= $#l; splice @l, $i, 0, $line; join '', @l }
sub tbl_obj { my ($p, $uuid, $code) = @_; load($p);
  $file{$p} =~ s{(    <stat_object [^>]*>\n      <fields>\n(?:(?!    </stat_object>).)*?value="\Q$uuid\E" />\n.*?    </stat_object>\n)}{ my $b = $1; $code->($b) }se or die "$p: no object $uuid\n" }
sub tbl_set { my ($b, $k, $v) = @_;
  if ($b =~ /^ *<field name="$k" type="\w+" value="[^"]*" \/>\n/m) {
    return defined $v ? $b =~ s{(<field name="$k" type="\w+" value=")[^"]*"}{$1$v"}r : $b =~ s{^ *<field name="$k" type="\w+" value="[^"]*" />\n}{}mr }
  return $b unless defined $v;
  $b =~ s{(      </fields>\n)}{        <field name="$k" type="StringTableFieldDefinition" value="$v" />\n$1}r }
# ---- lists
my ($SL, $ST) = ("$PUB/Lists/SpellLists.lsx", "$ED/Lists/SpellLists.tbl");
for my $lv (sort { $a <=> $b } keys %LIST) { my ($u, $sp) = @{ $LIST{$lv} };
  if (load($SL) =~ /value="\Q$u\E"/) {
    lsx_node($SL, 'SpellList', $u, sub { lsx_set($_[0], 'Spells', 'LSString', $sp) });
    tbl_obj($ST, $u, sub { tbl_set($_[0], 'Spells', $sp) }) }
  else {   # a new list, after the one of the level before
    my ($prev) = map { $LIST{$_}[0] } grep { $_ < $lv } sort { $b <=> $a } keys %LIST;
    lsx_node($SL, 'SpellList', $prev, sub { my $b = shift; (my $n = $b) =~ s/\Q$prev\E/$u/; $n =~ s/value="Starchild Level \d+"/value="Starchild Level $lv"/;
      $b . lsx_set($n, 'Spells', 'LSString', $sp) });
    tbl_obj($ST, $prev, sub { my $b = shift; (my $n = $b) =~ s/\Q$prev\E/$u/; $n =~ s/value="Starchild Level \d+"/value="Starchild Level $lv"/;
      $b . tbl_set($n, 'Spells', $sp) }) } }
lsx_node($SL, 'SpellList', $DEAD_LIST, sub { '' }); tbl_obj($ST, $DEAD_LIST, sub { '' });
# ---- progression
my ($PL, $PT) = ("$PUB/Progressions/Progressions.lsx", "$ED/Progressions/Progressions.tbl");
for my $u (sort { ($ROW{$a} =~ s/M//r) <=> ($ROW{$b} =~ s/M//r) } keys %ROW) { my $f = $SET{$ROW{$u}};
  lsx_node($PL, 'Progression', $u, sub { my $b = shift; $b = lsx_set($b, $_, 'LSString', $f->{$_}) for sort keys %$f; $b });
  tbl_obj($PT, $u, sub { my $b = shift; $b = tbl_set($b, $_, $f->{$_}) for sort keys %$f; $b }) }
# ---- write
for my $p (sort keys %file) { next if $file{$p} eq $orig{$p};
  my $o = () = $orig{$p} =~ /\n/g; my $n = () = $file{$p} =~ /\n/g;
  printf "%s %-60s %+d lines\n", ($APPLY ? 'write' : 'would write'), substr($p, length($G) + 1), $n - $o;
  next unless $APPLY;
  my $s = $file{$p}; $s =~ s/\n/\r\n/g if $crlf{$p}; $s = "\xEF\xBB\xBF$s" if $bom{$p};
  open my $h, '>:raw', $p or die "$p: $!"; print $h $s; close $h }
print $APPLY ? "done.\n" : "(dry run -- --apply to write)\n";
