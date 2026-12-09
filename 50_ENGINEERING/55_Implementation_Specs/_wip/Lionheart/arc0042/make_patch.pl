#!/usr/bin/perl
# ARC-0042: builds arc0042.patch (for stats_add.pl) from the game's live entries and gen_lionheart.pl's output.
# Entries that exist are aligned field by field to the generator (only the fields named below), so the Owner's other
# Toolkit edits stay; the script dies when a live value it replaces isn't the expected one.
#   N1  the six Throw landings (lost in a Toolkit save, fc15b06) come back from the generator, with Trajectories;
#       Moonstone and its WEAPON SPELLS divider come back from 94_Safety_Backups/ARC-0009_2026-12-07
#   N4  Turn the Blow: UseSpell(OBSERVER_SOURCE,...) instead of SWAP (probe P19)
#   N5  the Lion's reduction also covers throws; The Garland II leaves them out (probe P20)
#   N6  Maiden's Grip back to one entry: the ten variants removed, Level/SpellSuccess/text as the generator, no
#       TooltipDamageList, Sheathing Sheathed kept
#   N7  Strangle the Lion: RequirementConditions (2+ Courage), the text says so
#   D1  Strangle grants Second Edge at once, free (probe P21)
#
#   perl make_patch.pl <gen_out_dir>     # gen_lionheart.pl --out <gen_out_dir> first; only READS the game
use strict; use warnings;
use File::Basename qw(dirname);

my $GEN = shift or die "usage: make_patch.pl <gen_out_dir>\n";
my $ROOT = dirname(__FILE__) . '/../../../../..';
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $D = "$G/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data";
my $BAK = "$ROOT/90_ARCHIVE/94_Safety_Backups/ARC-0009_2026-12-07/Public/Stats/Generated/Data/Spell_Projectile.txt";
my $OUT = dirname(__FILE__) . '/arc0042.patch';

sub rd { my $f = shift; open my $h, '<:raw', $f or die "$f: $!"; local $/; (my $s = <$h>) =~ s/\r\n/\n/g; $s }
sub fields { my $e = shift; my %f; $f{$1} = $2 while $e =~ /^data "(\w+)" "(.*)"$/mg; \%f }
my (%E, %BLK);   # live: name -> fields; gen: name -> block
for my $f (qw(Spell_Target Spell_Projectile Status_BOOST Passive Interrupt)) {
    for my $e (split /(?=^new entry )/m, rd("$D/$f.txt")) { $E{$1} = fields($e) if $e =~ /^new entry "([^"]+)"/ } }
my %LOCA;
for my $pf (glob "$GEN/*.patch") { my $s = rd($pf);
    $LOCA{$1} = $2 while $s =~ /^\@loca (\S+) (.+)$/mg;
    for my $b (split /\n{2,}/, $s) { $BLK{$1} = $b if $b =~ /^new entry "([^"]+)"/m } }
my %GSET; for my $pf (glob "$GEN/*.patch") { my $s = rd($pf); $GSET{"$1 $2"} = $3 while $s =~ /^\@set (\S+) (\S+) (.*)$/mg }

sub live { my ($n, $k) = @_; die "$n: not in the game\n" unless $E{$n}; $E{$n}{$k} }
sub gen  { my ($n, $k) = @_; my $b = $BLK{$n} // die "$n: not in the generator\n"; fields($b)->{$k} }
my $p = '';
sub set { my ($n, $k, $v) = @_; die "$n $k: quote\n" if $v =~ /"/; $p .= "\@set $n $k $v\n" }
sub expect { my ($n, $k, $want) = @_; my $v = live($n, $k) // '';
    die "$n $k: is '$v', expected '$want'\n" unless $v eq $want }
sub handle { my ($n, $k) = @_; (live($n, $k) // die "$n $k: none\n") =~ /^(h[0-9a-g]+);\d+$/ or die "$n $k: not a handle\n"; $1 }
sub loca_from_gen { my ($h, $key) = @_; my $t = $LOCA{$key} // die "$key: no text in the generator\n"; $p .= "\@loca $h $t\n" }

# ---------- N1: the landings, Moonstone ----------
die "Landing already in the game\n" if $E{Projectile_Arcana_Inner_Spell_RendThrow_Landing};
die "Moonstone already in the game\n" if $E{Projectile_Arcana_Equip_Spell_Moonstone};
$p .= "# N1: the six Throw landings, from the generator (lost in the Toolkit save of 2026-12-08, fc15b06)\n"
    . "\@loca LH_LANDING_NAME $LOCA{LH_LANDING_NAME}\n\@file Spell_Projectile\n\@section Projectile_LIONHEART SPELLS\n\n";
for my $s ('', map { "_$_" } 2 .. 6) {
    my $b = $BLK{"Projectile_Arcana_Inner_Spell_RendThrow_Landing$s"} // die "Landing$s: not in the generator\n";
    die "Landing$s: no Trajectories\n" unless $b =~ /"Trajectories"/;
    $p .= "$b\n\n" }
my $bak = rd($BAK); my @keep;
for my $e (split /(?=^new entry )/m, $bak) {
    push @keep, $e if $e =~ /^new entry "Projectile_(WEAPON SPELLS|Arcana_Equip_Spell_Moonstone)"/ }
die "backup: expected the divider and Moonstone, got " . scalar(@keep) . "\n" unless @keep == 2;
s/\s+\z// for @keep;
$p .= "# N1: Moonstone and its divider, as they were before the loss (94_Safety_Backups/ARC-0009_2026-12-07)\n"
    . "\@file Spell_Projectile\n\@section -\n\n" . join("\n\n", @keep) . "\n\n";

# ---------- N4: Turn the Blow ----------
my $I = 'Interrupt_Arcana_Inner_Reaction_TurnTheBlow';
expect($I, 'Properties', 'UseSpell(SWAP,Target_Arcana_Inner_Spell_TurnTheBlow,true,true,true)');
$p .= "# N4: the Lionheart casts the push, not the attacked ally\n\@file Interrupt\n";
set($I, 'Properties', gen($I, 'Properties'));

# ---------- N5: the Lion vs throws ----------
$p .= "\n# N5: the Lion's reduction also covers throws; The Garland II leaves them out\n\@file Status_BOOST\n";
for my $n (qw(LIONHEART_LION LIONHEART_LION_4 LIONHEART_LION_8)) {
    my $v = live($n, 'Boosts'); my $c = () = $v =~ /IF\(IsWeaponAttack\(\)\):DamageReduction/g;
    die "$n Boosts: reduction found $c times in '$v'\n" unless $c == 1;
    set($n, 'Boosts', gen($n, 'Boosts')) }
$p .= loca_line_for('LIONHEART_LION', 'Description', 'LH_LION_DESC');
$p .= "\@file Passive\n";
{ my $n = 'Arcana_Passive_TheGarland_II'; my $v = live($n, 'Boosts');
  die "$n Boosts: unexpected '$v'\n" unless $v =~ /and not IsWeaponAttack\(\)\):DamageReduction\(All,Flat,3\)/;
  set($n, 'Boosts', gen($n, 'Boosts')) }
sub loca_line_for { my ($n, $k, $key) = @_; my $h = handle($n, $k); my $t = $LOCA{$key} // die "$key\n"; "\@loca $h $t\n" }

# ---------- N6: Maiden's Grip ----------
my $GR = 'Target_Arcana_Created_Spell_ClawGrip_Grip';
$p .= "\n# N6: Maiden's Grip back to one entry, as the generator writes it\n\@file Spell_Target\n";
for my $n ((map { "Target_Arcana_Drawn_Gen_ClawGrip_$_" } 2 .. 6), (map { "${GR}_$_" } 2 .. 6)) {
    die "$n: not in the game\n" unless $E{$n}; $p .= "\@remove $n\n" }
expect($GR, 'Sheathing', 'Sheathed');
$p .= "\@unset $GR Level\n" if defined live($GR, 'Level');
$p .= "\@unset $GR TooltipDamageList\n" if defined live($GR, 'TooltipDamageList');
set($GR, 'SpellSuccess', gen($GR, 'SpellSuccess'));
for my $k (qw(SpellRoll SpellFail SpellProperties TooltipAttackSave TooltipStatusApply SpellFlags SpellContainerID ContainerSpells)) {
    my ($l, $g) = (live($GR, $k) // '', gen($GR, $k) // ''); set($GR, $k, $g) if $l ne $g }
$p .= loca_line_for($GR, 'Description', 'LH_GRIP_DESC');

# ---------- N7, D1: Strangle the Lion ----------
my $ST = 'Target_Arcana_Drawn_Spell_StrangleTheLion';
$p .= "\n# N7: Strangle's minimum on the button and in the text; D1: Second Edge at once, free\n\@file Spell_Target\n";
die "$ST: RequirementConditions already set\n" if defined live($ST, 'RequirementConditions');
set($ST, 'RequirementConditions', gen($ST, 'RequirementConditions'));
for my $n ($ST, map { "${ST}_$_" } 4 .. 6) {
    my $v = live($n, 'SpellProperties');
    die "$n SpellProperties: unexpected end '$v'\n" unless $v =~ /ApplyStatus\(SELF,LIONHEART_SECOND_EDGE_FREE_TECH,100,1\)$/;
    my $g = $n eq $ST ? gen($ST, 'SpellProperties') : ($GSET{"$n SpellProperties"} // die "$n: no generator set\n");
    die "$n: generator value isn't live + Second Edge\n" unless $g eq "$v;ApplyStatus(SELF,LIONHEART_SECOND_EDGE,100,1)";
    set($n, 'SpellProperties', $g) }
$p .= loca_line_for($ST, 'Description', 'LH_STRANGLE_DESC');

open my $o, '>:raw', $OUT or die "$OUT: $!";
print $o "# ARC-0042 -- written by make_patch.pl from the live game and gen_lionheart.pl; apply with stats_add.pl\n\n$p";
close $o; print "wrote $OUT\n";
