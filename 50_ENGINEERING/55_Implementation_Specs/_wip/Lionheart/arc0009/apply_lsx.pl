#!/usr/bin/perl
# ARC-0009 feature 16 (SPEC_ARC-0009 "Lists, progression, class..."): writes the Lionheart's tables in BOTH copies
# (Public/.../*.lsx and Editor/Mods/.../*.tbl, OR-12). One-off; run it once, under [fechado] ARC-0009.
#
#   perl apply_lsx.pl            # shows what it would change
#   perl apply_lsx.pl --apply    # writes (game and Toolkit closed)
#
# New UUIDs are fixed below (generated once, recorded in 52.04_UUID_Registry). Running it twice is refused: the
# first new UUID already in SpellLists.lsx means it already ran.
use strict; use warnings;

my $APPLY = grep { $_ eq q(--apply) } @ARGV;
my ($OUT) = map { /^--out=(.+)/ ? $1 : () } @ARGV;   # --out=DIR writes the changed files under DIR instead (to diff them)
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $PUB = "$G/Public/$M"; my $ED = "$G/Editor/Mods/$M";

my $TABLE = '7643bf5a-62fa-44c4-ab73-572e655554d2';   # the Lionheart progression
my %U = (   # new UUIDs (52.04)
    skills   => '198db6b7-aa52-4f6a-a10c-33098ca540a8',
    L1       => '6f462ccd-e790-4c05-aa7c-4735833e39cd',
    L5       => '61f183ea-5d9a-4981-81e9-0c98ac7d63c9',
    L6       => '7e438827-66b6-49e9-9ecd-56c9f3fc01c0',
    L10      => '003c1476-218b-4aec-848b-c89f4d0f21c7',
    L11      => 'd8d5eba5-a413-45c3-b43b-11588cf19e4b',
    multi    => '41dc0a1b-f8ba-4ac1-b6fd-0a834e049c00',
);
my %OLD = (   # the Lionheart's existing rows, by level
    1 => '8ee5117b-7a05-41f8-ae6f-7162b70de4f3', 2 => '83679378-c3e6-4ede-9744-173948546521',
    3 => '6a111a52-6d7d-4feb-8126-d2bd5912632b', 4 => '0ebe88c4-5b67-47f3-b021-44d5e33e5cf3',
    5 => 'ddb7fb94-c920-4cd7-98cc-17dc41937671', 6 => 'a56375fc-ee2d-4c45-a306-075dce002e35',
    7 => 'aa147b56-0951-42f4-9b6b-ba0cf068a00b', 8 => 'e89563d8-a114-4b2d-81d9-258148660e64',
    9 => 'ebb18e73-5433-4341-8c15-40eb63acd909', 10 => 'c1f3932a-82e3-4710-9aa0-22f416ea2d3e',
    11 => '7b677d30-704e-4d38-bea0-b1563c1ab96c', 12 => '85818201-d580-4c98-b8d5-75e277225200');

# ---------------------------------------------------------------- what each level grants (SPEC "What each level grants")
my @WEAPONS = qw(Shortswords Scimitars Longswords Greatswords Rapiers Spears Javelins Glaives Halberds Pikes);  # DESIGN §3
my $PROF = join ';', 'Proficiency(LightArmor)', map { "Proficiency($_)" } @WEAPONS;
my $ADD = sub { "AddSpells($U{$_[0]},,,,AlwaysPrepared)" };
my %LV = (
    1  => { PassivesAdded => 'Arcana_Passive_StandBeforeTheBeast;Arcana_Passive_DrawingSteel',
            Boosts => "ProficiencyBonus(SavingThrow,Strength);ProficiencyBonus(SavingThrow,Wisdom);$PROF",
            Selectors => "SelectAbilityBonus(b9149c8e-52c8-46e5-9cb6-fc39301c05fe,AbilityBonus,2,1);SelectSkills($U{skills},4);SelectSkillsExpertise($U{skills},2);" . $ADD->('L1'),
            IsMulticlass => 'false' },
    2  => { PassivesAdded => 'Arcana_Passive_TheGarland_I' },
    3  => { PassivesAdded => 'Arcana_Passive_Aspect_Strength_Awakening;Arcana_Passive_Aspect_Strength_I' },
    4  => {},
    5  => { PassivesAdded => 'Arcana_Passive_SecondEdge', Selectors => $ADD->('L5') },
    6  => { Selectors => $ADD->('L6') },
    7  => { PassivesAdded => 'Arcana_Passive_Aspect_Strength_II;Arcana_Passive_TheGarland_II' },
    8  => {},
    9  => { PassivesAdded => 'Arcana_Passive_TheOrdeal' },
    10 => { Selectors => $ADD->('L10') },
    11 => { Selectors => $ADD->('L11') },
    12 => { PassivesAdded => 'Arcana_Passive_Aspect_Strength_III' },
);
# the multiclass row: the same passives and cards, no saving throws, no skills (the Kingmaker's shape)
my %MULTI = (PassivesAdded => $LV{1}{PassivesAdded}, Boosts => $PROF, Selectors => $ADD->('L1'), IsMulticlass => 'true');
my %LISTS = (
    L1  => ['Lionheart Level 1',  'Target_Arcana_Drawn_Gen_ClawGrip;Target_Arcana_Drawn_Gen_PounceShelter;Target_Arcana_Drawn_Gen_RendThrow'],
    L5  => ['Lionheart Level 5',  'Target_Arcana_Drawn_Spell_StrangleTheLion'],
    L6  => ['Lionheart Level 6',  'Target_Arcana_Drawn_Gen_RoarSeal'],
    L10 => ['Lionheart Level 10', 'Target_Arcana_Drawn_Gen_FangPalm'],
    L11 => ['Lionheart Level 11', 'Target_Arcana_Drawn_Spell_LionsJudgement'],
);
my $SKILLS = 'AnimalHandling, Insight, Persuasion, Medicine, Athletics, Intimidation, Perception, Survival';   # DESIGN §3

# ---------------------------------------------------------------- io (keeps BOM and CRLF)
my (%file, %orig, %crlf, %bom);
sub load { my $p = shift; return $file{$p} if exists $file{$p};
    open my $h, '<:raw', $p or die "$p: $!"; local $/; my $s = <$h>; close $h;
    $bom{$p} = $s =~ s/^\xEF\xBB\xBF//; $crlf{$p} = $s =~ /\r\n/; $s =~ s/\r\n/\n/g; $orig{$p} = $s; $file{$p} = $s }
sub edit { my ($p, $code) = @_; load($p); local $_ = $file{$p}; $code->() or die "no change in $p\n"; $file{$p} = $_ }

die "already applied (SpellLists.lsx has $U{L1})\n" if load("$PUB/Lists/SpellLists.lsx") =~ /\Q$U{L1}\E/;

# ---------------------------------------------------------------- lists
my $lsx_node = sub { my ($id, @a) = @_; my $s = qq{                <node id="$id">\n};
    while (my ($k, $t, $v) = splice @a, 0, 3) { $s .= qq{                    <attribute id="$k" type="$t" value="$v"/>\n} } "$s                </node>\n" };
my $tbl_obj = sub { my @f = @_; my $s = qq{    <stat_object color="#FFA52A2A" is_substat="false">\n      <fields>\n};
    while (my ($k, $t, $v) = splice @f, 0, 3) { $s .= qq{        <field name="$k" type="$t" value="$v" />\n} } "$s      </fields>\n    </stat_object>\n" };
sub add_lsx { my ($p, $nodes) = @_; edit($p, sub { s{(            </children>\n        </node>\n    </region>\n</save>\s*)\z}{$nodes$1} }) }
sub add_tbl { my ($p, $objs) = @_; edit($p, sub { s{(  </stat_objects>\n</stats>\s*)\z}{$objs$1} }) }

add_lsx("$PUB/Lists/SkillLists.lsx", $lsx_node->('SkillList', Name => 'FixedString', 'The Lion Tamer Skill List', Skills => 'LSString', $SKILLS, UUID => 'guid', $U{skills}));
add_tbl("$ED/Lists/SkillLists.tbl", $tbl_obj->(UUID => 'IdTableFieldDefinition', $U{skills}, Name => 'NameTableFieldDefinition', 'The Lion Tamer Skill List', Skills => 'StringTableFieldDefinition', $SKILLS));
my ($ln, $lt) = ('', '');
for my $k (qw(L1 L5 L6 L10 L11)) { my ($n, $sp) = @{ $LISTS{$k} };
    $ln .= $lsx_node->('SpellList', Name => 'FixedString', $n, Spells => 'LSString', $sp, UUID => 'guid', $U{$k});
    $lt .= $tbl_obj->(UUID => 'IdTableFieldDefinition', $U{$k}, Name => 'NameTableFieldDefinition', $n, Spells => 'StringTableFieldDefinition', $sp) }
add_lsx("$PUB/Lists/SpellLists.lsx", $ln); add_tbl("$ED/Lists/SpellLists.tbl", $lt);

# ---------------------------------------------------------------- progression
sub prog_lsx { my ($uuid, $lvl, $f) = @_; my @a;
    push @a, Boosts => 'LSString', $f->{Boosts} if $f->{Boosts};
    push @a, IsMulticlass => 'bool', $f->{IsMulticlass} if $f->{IsMulticlass};
    push @a, Level => 'uint8', $lvl, Name => 'LSString', 'Lionheart';
    push @a, PassivesAdded => 'LSString', $f->{PassivesAdded} if $f->{PassivesAdded};
    push @a, ProgressionType => 'uint8', 1;
    push @a, Selectors => 'LSString', $f->{Selectors} if $f->{Selectors};
    push @a, TableUUID => 'guid', $TABLE, UUID => 'guid', $uuid;
    $lsx_node->('Progression', @a) }
sub prog_tbl_fields { my ($name, $uuid, $lvl, $f) = @_;
    my @f = (Name => 'NameTableFieldDefinition', $name, UUID => 'IdTableFieldDefinition', $uuid, TableUUID => 'GuidTableFieldDefinition', $TABLE,
             FSName => 'StringTableFieldDefinition', 'Lionheart', Level => 'ByteTableFieldDefinition', $lvl, ProgressionType => 'ByteTableFieldDefinition', 1);
    push @f, PassivesAdded => 'StringTableFieldDefinition', $f->{PassivesAdded} if $f->{PassivesAdded};
    push @f, Boosts => 'StringTableFieldDefinition', $f->{Boosts} if $f->{Boosts};
    push @f, Selectors => 'StringTableFieldDefinition', $f->{Selectors} if $f->{Selectors};
    push @f, IsMulticlass => 'BoolTableFieldDefinition', ($f->{IsMulticlass} eq 'true' ? 'True' : 'False') if $f->{IsMulticlass};
    $tbl_obj->(@f) }
my $PL = "$PUB/Progressions/Progressions.lsx"; my $PT = "$ED/Progressions/Progressions.tbl";
for my $lvl (1 .. 12) { my $u = $OLD{$lvl};
    edit($PL, sub { s{                <node id="Progression">\n(?:(?!</node>).)*?value="\Q$u\E"/>\n                </node>\n}{
        ($lvl == 1 ? prog_lsx($U{multi}, 1, \%MULTI) : '') . prog_lsx($u, $lvl, $LV{$lvl}) }se });
    edit($PT, sub { s{    <stat_object [^>]*>\n      <fields>\n        <field name="Name" type="NameTableFieldDefinition" value="([^"]+)" />\n        <field name="UUID" type="IdTableFieldDefinition" value="\Q$u\E" />\n.*?    </stat_object>\n}{
        my $name = $1; ($lvl == 1 ? prog_tbl_fields(next_name(), $U{multi}, 1, \%MULTI) : '') . prog_tbl_fields($name, $u, $lvl, $LV{$lvl}) }se });
}
sub next_name { my ($max) = sort { $b <=> $a } (load($PT) =~ /value="New_Stat_(\d+)"/g); 'New_Stat_' . ($max + 1) }

# ---------------------------------------------------------------- class, preset, defaults, texts
edit("$PUB/ClassDescriptions/ClassDescriptions.lsx", sub {
    s{(<attribute id="ClassEquipment" type="FixedString" value=")EQP_CC_Palerider("/>\n(?:(?!</node>).)*?value="Lionheart"/>)}{$1EQP_CC_Lionheart$2}s
    and s{(handle="h88ac8d7bg07fbg6a4fgfcc8g55c5e264bf14" version=")1"}{${1}2"} });
edit("$ED/ClassDescriptions/ClassDescriptions.tbl", sub {
    s{(value="4aeb16da-0119-4ba3-98df-34a0c1517be9" />\n(?:(?!</stat_object>).)*?name="ClassEquipment" type="FixedStringTableFieldDefinition" value=")EQP_CC_Palerider"}{$1EQP_CC_Lionheart"}s
    and s{(handle="h88ac8d7bg07fbg6a4fgfcc8g55c5e264bf14" version=")1"}{${1}2"} });
edit("$PUB/Progressions/ProgressionDescriptions.lsx", sub { s{(handle="h14a673a9g1a14g2826g6141g414fa66d9607" version=")1"}{${1}2"} });
edit("$ED/Progressions/ProgressionDescriptions.tbl", sub { s{(handle="h14a673a9g1a14g2826g6141g414fa66d9607" version=")1"}{${1}2"} });
my %HH = (Strength => 15, Dexterity => 10, Constitution => 13, Intelligence => 15, Wisdom => 10, Charisma => 8);   # Heart and Hand
edit("$PUB/CharacterCreationPresets/AbilityDistributionPresets.lsx", sub {
    s{(<node id="AbilityDistributionPreset">\n(?:(?!</node>).)*?value="4aeb16da-0119-4ba3-98df-34a0c1517be9"/>(?:(?!</node>).)*?</node>)}{
        my $b = $1; $b =~ s{(id="$_" type="int32" value=")\d+"}{$1$HH{$_}"} for keys %HH; $b }se });
edit("$ED/CharacterCreationPresets/AbilityDistributionPresets.tbl", sub {
    s{(value="ad784f71-735e-4d91-97ec-49087757a4a2" />\n(?:(?!</stat_object>).)*?</stat_object>)}{
        my $b = $1; $b =~ s{(name="$_" type="IntegerTableFieldDefinition" value=")\d+"}{$1$HH{$_}"} for keys %HH;
        $b =~ s{(name="Comment" type="CommentTableFieldDefinition" value=")[^"]*"}{${1}LIONHEART HEART AND HAND"}; $b }se });
my %DV = (Abilities => ['22551513-7ce1-43e0-b25c-d8c1ea4e7f1e', 'Intelligence;Strength'],
          Skills    => ['8a13765c-7bdb-4c80-a159-fc6cf0cd7fd6', join ';', split /, /, $SKILLS]);
for my $t (keys %DV) { my ($u, $v) = @{ $DV{$t} };
    edit("$PUB/DefaultValues/$t.lsx", sub { s{(<attribute id="Add" type="LSString" value=")[^"]*("/>\n(?:(?!</node>).)*?value="\Q$u\E"/>)}{$1$v$2}s });
    edit("$ED/DefaultValues/$t.tbl", sub { s{(value="\Q$u\E" />\n(?:(?!</stat_object>).)*?name="DefaultValues" type="StringTableFieldDefinition" value=")[^"]*"}{$1$v"}s }) }

# ---------------------------------------------------------------- write
for my $p (sort keys %file) { next if $file{$p} eq $orig{$p};
    my $o = () = $orig{$p} =~ /\n/g; my $n = () = $file{$p} =~ /\n/g;
    printf "%s %-70s %+d lines\n", ($APPLY ? 'write' : 'would write'), substr($p, length($G) + 1), $n - $o;
    next unless $APPLY or $OUT;
    my $dst = $OUT ? "$OUT/" . substr($p, length($G) + 1) : $p;
    if ($OUT) { (my $d = $dst) =~ s{/[^/]+\z}{}; require File::Path; File::Path::make_path($d) }
    my $s = $file{$p}; $s =~ s/\n/\r\n/g if $crlf{$p}; $s = "\xEF\xBB\xBF$s" if $bom{$p};
    open my $h, ">:raw", $dst or die "$dst: $!"; print $h $s; close $h }
print $APPLY ? "done.\n" : "(dry run -- --apply to write)\n";
