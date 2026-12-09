#!/usr/bin/perl
# ARC-0042, second round (the replay of 2026-12-09): builds arc0042b.patch (for stats_add.pl) from the game's live
# entries and gen_lionheart.pl's output. Existing entries are aligned field by field to the generator (only the fields
# named below), so the Owner's other Toolkit edits stay; the script dies when a live value isn't the expected one.
#   G2  The Garland II: the spell reduction moves to LIONHEART_GARLAND_LION_4/_8, applied and removed with the Lion
#       by the passive (vanilla MAG_CHARGED_LIGHTNING pattern); the passive's Boosts go (QA L7.3)
#   P   Maiden's Palm: Disarmed 1 turn, plus LIONHEART_CLOSED_JAWS 2 turns (3 at slot 6), +1 with 3 Courage
#   F   Lion's Fang: weapon + 5d8 (6d8 at slot 6)
#   J   Lion's Judgement: 20%, no HP cap, 10d8; RequirementConditions on 5 Courage
#   S   Maiden's Shelter: the Owner's pull (Force -5 ...) kept; the text says pull
#   O   One Beast: the passive, its 18 m aura and the halving status (probe P22); the progression is done apart
#
#   perl make_patch.pl <gen_out_dir>     # gen_lionheart.pl --out <gen_out_dir> first; only READS the game
use strict; use warnings;
use File::Basename qw(dirname);

my $GEN = shift or die "usage: make_patch.pl <gen_out_dir>\n";
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $D = "$G/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data";
my $OUT = dirname(__FILE__) . '/arc0042b.patch';

sub rd { my $f = shift; open my $h, '<:raw', $f or die "$f: $!"; local $/; (my $s = <$h>) =~ s/\r\n/\n/g; $s }
sub fields { my $e = shift; my %f; $f{$1} = $2 while $e =~ /^data "(\w+)" "(.*)"$/mg; \%f }
my (%E, %BLK, %LOCA, %GSET);
for my $f (qw(Spell_Target Status_BOOST Passive)) {
    for my $e (split /(?=^new entry )/m, rd("$D/$f.txt")) { $E{$1} = fields($e) if $e =~ /^new entry "([^"]+)"/ } }
for my $pf (glob "$GEN/*.patch") { my $s = rd($pf);
    $LOCA{$1} = $2 while $s =~ /^\@loca (\S+) (.+)$/mg;
    $GSET{"$1 $2"} = $3 while $s =~ /^\@set (\S+) (\S+) (.*)$/mg;
    for my $b (split /\n{2,}/, $s) { $BLK{$1} = $b if $b =~ /^new entry "([^"]+)"/m } }

sub live { my ($n, $k) = @_; die "$n: not in the game\n" unless $E{$n}; $E{$n}{$k} }
sub gen  { my ($n, $k) = @_; my $b = $BLK{$n} // die "$n: not in the generator\n"; fields($b)->{$k} }
sub gset { my ($n, $k) = @_; $GSET{"$n $k"} // die "$n $k: no generator set\n" }
my $p = '';
sub set { my ($n, $k, $v) = @_; die "$n $k: quote\n" if $v =~ /"/; die "$n $k: empty\n" unless defined $v && $v ne '';
    $p .= "\@set $n $k $v\n" }
sub expect { my ($n, $k, $re) = @_; my $v = live($n, $k) // ''; die "$n $k: is '$v', expected /$re/\n" unless $v =~ $re }
sub handle { my ($n, $k) = @_; (live($n, $k) // die "$n $k: none\n") =~ /^(h[0-9a-g]+);\d+$/ or die "$n $k: not a handle\n"; $1 }
sub loca_for { my ($n, $k, $key) = @_; my $t = $LOCA{$key} // die "$key: no text\n"; $p .= "\@loca " . handle($n, $k) . " $t\n" }
sub new_entry { my ($n, %swap) = @_; die "$n already in the game\n" if $E{$n};
    my $b = $BLK{$n} // die "$n: not in the generator\n"; $b =~ s/\{\{$_\}\}/$swap{$_}/g for keys %swap;
    die "$n: unresolved {{...}} left\n" if $b =~ /\{\{(?!LH_(?:ONEBEAST|JAWS)_)/; $p .= "$b\n\n" }

# ---------- G2: The Garland II ----------
my $G2 = 'Arcana_Passive_TheGarland_II';
expect($G2, 'Boosts', qr/^IF\(HasStatus\('LIONHEART_LION_4',context\.Source\)/);
die "$G2: StatsFunctors already set\n" if defined live($G2, 'StatsFunctors');
my $g2name = live($G2, 'DisplayName');
$p .= "# G2: The Garland II's spell reduction on a sub-status that follows the Lion (QA L7.3)\n\@file Passive\n"
    . "\@unset $G2 Boosts\n";
set($G2, 'StatsFunctorContext', gen($G2, 'StatsFunctorContext'));
set($G2, 'StatsFunctors', gen($G2, 'StatsFunctors'));
$p .= "\@file Status_BOOST\n\@section LIONHEART STATUS\n\n";
new_entry($_, LH_GARLAND2_NAME => $g2name) for qw(LIONHEART_GARLAND_LION_4 LIONHEART_GARLAND_LION_8);

# ---------- P: Maiden's Palm ----------
my $PA = 'Target_Arcana_Created_Spell_FangPalm_Palm';
$p .= "# P: Maiden's Palm -- Disarmed 1 turn and Closed Jaws\n"
    . "\@loca LH_JAWS_NAME $LOCA{LH_JAWS_NAME}\n\@loca LH_JAWS_DESC $LOCA{LH_JAWS_DESC}\n"
    . "\@file Status_BOOST\n\@section LIONHEART STATUS\n\n";
new_entry('LIONHEART_CLOSED_JAWS');
$p .= "\@file Spell_Target\n";
expect($PA, 'SpellSuccess', qr/ApplyStatus\(DISARMED,100,2\)/);
set($PA, $_, gen($PA, $_)) for qw(SpellSuccess DescriptionParams TooltipStatusApply);
loca_for($PA, 'Description', 'LH_PALM_DESC');
expect("${PA}_6", 'SpellSuccess', qr/ApplyStatus\(DISARMED,100,3\)/);
set("${PA}_6", $_, gset("${PA}_6", $_)) for qw(SpellSuccess DescriptionParams TooltipStatusApply);

# ---------- F: Lion's Fang ----------
my $FA = 'Target_Arcana_Created_Spell_FangPalm_Fang';
$p .= "\n# F: Lion's Fang -- weapon + 5d8 (6d8 at slot 6)\n\@file Spell_Target\n";
expect($FA, 'SpellSuccess', qr/MainMeleeWeapon\+8d8/);
set($FA, $_, gen($FA, $_)) for qw(SpellSuccess TooltipDamageList);
expect("${FA}_6", 'SpellSuccess', qr/MainMeleeWeapon\+9d8/);
set("${FA}_6", $_, gset("${FA}_6", $_)) for qw(SpellSuccess TooltipDamageList);

# ---------- J: Lion's Judgement ----------
my $J = 'Target_Arcana_Drawn_Spell_LionsJudgement';
$p .= "\n# J: Lion's Judgement -- below 20% dies, no HP cap; 10d8; the button needs 5 Courage\n\@file Spell_Target\n";
expect($J, 'SpellSuccess', qr/HasHPPercentageLessThan\(25\) and HasHPLessThan\(60\).*12d8/);
die "$J: RequirementConditions already set\n" if defined live($J, 'RequirementConditions');
set($J, $_, gen($J, $_)) for qw(SpellSuccess DescriptionParams TooltipDamageList RequirementConditions);
loca_for($J, 'Description', 'LH_JUDGE_DESC');

# ---------- S: Maiden's Shelter ----------
my $SH = 'Target_Arcana_Created_Spell_PounceShelter_Shelter';
$p .= "\n# S: Maiden's Shelter pulls (the Owner's Toolkit change, kept); the text follows\n\@file Spell_Target\n";
sub trim { my $v = shift; $v =~ s/;\z//; $v }   # the Toolkit keeps a trailing ;
die "$SH SpellProperties: live and generator differ\n" unless trim(live($SH, 'SpellProperties')) eq gen($SH, 'SpellProperties');
for my $s (2 .. 6) { die "${SH}_$s SpellProperties: live and generator differ\n"
    unless trim(live("${SH}_$s", 'SpellProperties')) eq gset("${SH}_$s", 'SpellProperties') }
loca_for($SH, 'Description', 'LH_SHELTER_DESC');

# ---------- O: One Beast ----------
$p .= "\n# O: One Beast -- the passive, its aura and the halving status (probe P22)\n"
    . "\@loca LH_ONEBEAST_NAME $LOCA{LH_ONEBEAST_NAME}\n\@loca LH_ONEBEAST_DESC $LOCA{LH_ONEBEAST_DESC}\n"
    . "\@file Passive\n\@section LIONHEART PASSIVES\n\n";
new_entry('Arcana_Passive_OneBeast');
$p .= "\@file Status_BOOST\n\@section LIONHEART STATUS\n\n";
new_entry($_) for qw(LIONHEART_ONE_BEAST_AURA LIONHEART_ONE_BEAST);

open my $o, '>:raw', $OUT or die "$OUT: $!";
print $o "# ARC-0042 (replay) -- written by make_patch.pl from the live game and gen_lionheart.pl; apply with stats_add.pl\n\n$p";
close $o; print "wrote $OUT\n";
