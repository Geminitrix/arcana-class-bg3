#!/usr/bin/perl
# ARC-0025 -- QA notes 2026-12-14 (round 6). Writes 218_round6.patch (stats_add.pl format).
#   Owner, corrections: LSTags on Guiding Light ("Dusk", "Nightfall", "hit points"), Halo ("Dusk", "Nightfall",
#   "Armour Class"), Elpis' Jar ("Dusk", "Nightfall"); The Star's "slowed" is the condition the enemy gets -> its LSTag.
#   Changes: Halo always on (+2, Starshield +3; the children say how much), Corona burns an enemy that ends its turn
#   within 3 m (TooltipStatusApply Burning 2 turns), Guiding Light heals any ally who hits the star, 2 (Polaris 4).
#   Bug: Rekindle's statuses were tried on the ally still dead (osirislog 2026-12-14 14:30: StatusAttempt before
#   Resurrected, never applied) -> the spell keeps the revive, ARCANA_Starchild_Rekindle.txt does the rest on
#   RESURRECTING; the Tier III focused heal becomes a hidden status STARCHILD_REKINDLE_FOCUS_<N>.
# The Story part (Dusk, Rekindle, Guiding Light goals) is the copies in this folder.
# Live texts and spell lists are read, so the Owner's Toolkit edits are kept:
#   ARC_PUB  the Public Stats/Generated/Data folder (default: the 51 copy; the game in a [fechado] turn)
#   ARC_LOC  english.xml                                  (default: the 51 copy; the game in a [fechado] turn)
use strict; use warnings;
my $MOD = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/51_Mod_Source';
my $M   = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $PUB = $ENV{ARC_PUB} // "$MOD/Public/$M/Stats/Generated/Data";
my $LOC = $ENV{ARC_LOC} // "$MOD/Mods/$M/Localization/English/english.xml";
my $OUT = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip/Starchild/arc0025/218_round6.patch';

sub slurp { my $f = shift; open my $i, '<:raw', $f or die "$f: $!"; local $/; my $s = <$i>; $s =~ s/\r\n/\n/g; $s }
my %loc; { my $s = slurp($LOC);
  while ($s =~ /<content contentuid="([^"]+)"[^>]*>(.*?)<\/content>/gs) { my ($h, $t) = ($1, $2);
    $t =~ s/&lt;/</g; $t =~ s/&gt;/>/g; $t =~ s/&quot;/"/g; $t =~ s/&apos;/'/g; $t =~ s/&amp;/&/g; $loc{$h} = $t } }

my $DUSK = '<LSTag Type="Status" Tooltip="STARCHILD_DUSK">Dusk</LSTag>';
my $NF   = '<LSTag Type="Status" Tooltip="STARCHILD_NIGHTFALL">Nightfall</LSTag>';
my $HP   = '<LSTag Tooltip="HitPoints">hit points</LSTag>';
my $AC   = '<LSTag Tooltip="ArmourClass">Armour Class</LSTag>';
my $BURN = '<LSTag Type="Status" Tooltip="BURNING">Burning</LSTag>';
my $UNDT = '<LSTag Type="Status" Tooltip="STARCHILD_UNDERTOW">Undertow</LSTag>';

my @p = ('# written by 218_mk_round6.pl -- do not edit by hand', '');

# ---------- texts
my %text = (
  # Guiding Light: container, Polaris child, the statuses / passives
  hf9e93e0eg0cecg942cgaa00gec9488680fd1 => "Mark an enemy with a guiding star. Allies who hit it regain 2 $HP.",
  hf6c54577g11e0gb061g1464g046b013745a3 => "Allies who hit it regain 4 $HP instead.",
  hdeec59b3g527agf2bbg6091g74868f4bfd82 => "A guiding star marks this creature. Allies who hit it regain 2 $HP.",
  h21ff6952gab33gac0eg9af8g38816031ce65 => "A guiding star marks this creature. Allies who hit it regain 4 $HP.",
  h4bc1c9a9gf0bcg543fgc7f3ga79d2a69b195 => "A guiding star marks this creature. Allies who hit it regain 2 $HP. When it dies, the star moves to the nearest enemy.",
  h77ad07a3gf9f8ga3a2g1c20gc27303c4361f => "A guiding star marks this creature. Allies who hit it regain 2 $HP. Its movement speed is reduced by 3m.",
  # Halo: container, children, statuses
  h3f77c67cge0b1g8e7dg5da6gd7b57bd9c175 => "Crown an ally with light: their $AC increases by 2.",
  h90519464gb65egd0f2g1569g83a017e0f232 => "Their $AC increases by 3.",
  hf5da9b3ege24eg723dg1dfag546e992968bb => "Their $AC increases by 2, and enemies that end their turn within 3m of them are set $BURN.",
  h090066d8g1776g168fgc2e4gc6cde8e23b96 => "Their $AC increases by 2, for 2 turns longer.",
  h048beaf0gccb7g4065g331ag37a46d6ed519 => "Crowned with light. $AC increased by 2.",
  h05223d02gf8f9g42a5gde1dgaf782dd510a6 => "Crowned with light. $AC increased by 3.",
  h57226cebgd56eg6627g15eega0e181280622 => "Crowned with light. $AC increased by 2. Enemies that end their turn within 3m are set $BURN.",
  # Elpis' Jar
  h943f20d2gd9d0g4523g5dbeg8aa7df24dac2 => "Open the jar where Hope remained. Heal every ally nearby and answer every $DUSK and $NF at once.",
  h9ad95d45ga7e8g6904g8929g7e8ff014923c => "Allies in $DUSK or $NF heal more.",
);
# The Star: Starfall's Moon condition is Undertow (STARCHILD_UNDERTOW), not "slowed"
for my $h (qw(h2e5a46b0g9b84g44a1ga794gf03009cbdace h23887126g4b5dg73aaga8ccg9a2d65f1d8f8
              h4072b1f8g1f9cgc6d4g20c0gefd77bb3774d h23a5a9b9g1a5egf905g07dbg69a97ce95e5e)) {
  my $t = $loc{$h} // die "$h: no text\n";
  my $n = $t =~ s/, slowed \(Moon\) or/, caught in the $UNDT (Moon) or/g; die "$h: 'slowed (Moon)' x$n\n" unless $n == 1;
  $text{$h} = $t }
for my $h (sort keys %text) { die "$h: not a live handle\n" unless exists $loc{$h};
  die "$h: line break in text\n" if $text{$h} =~ /\n/; push @p, "\@loca $h $text{$h}" }
push @p, '@loca STARCHILD_CORONA_HEAT_NAME Corona Heat', '';

# ---------- Halo: always on; Corona burns who ends its turn near the ally
push @p, '@file Status_BOOST',
  '@set STARCHILD_HALO Boosts "AC(2)"',
  '@set STARCHILD_HALO_STARSHIELD Boosts "AC(3)"', '',
  'new entry "STARCHILD_HALO_CORONA"', 'type "StatusData"', 'data "StatusType" "BOOST"', 'using "STARCHILD_HALO"',
  'data "DisplayName" "{{h3d589622gd4b1gd7f8ge1a9gf97f40d04f26}}"', 'data "Description" "{{h57226cebgd56eg6627g15eega0e181280622}}"',
  'data "AuraRadius" "3"',
  'data "AuraStatuses" "TARGET:IF(Character() and Enemy() and not Dead()):ApplyStatus(STARCHILD_CORONA_HEAT,100,-1)"', '',
  '@section STARCHILD STATUS', '',
  # DARKNESS_RISE's form: an aura status that ticks on whoever stands in it
  'new entry "STARCHILD_CORONA_HEAT"', 'type "StatusData"', 'data "StatusType" "BOOST"',
  'data "DisplayName" "{{STARCHILD_CORONA_HEAT_NAME}}"', 'data "Icon" "Spell_Abjuration_ShieldOfFaith"',
  'data "StackId" "STARCHILD_CORONA_HEAT"', 'data "TickType" "EndTurn"', 'data "TickFunctors" "ApplyStatus(BURNING,100,2)"',
  'data "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator"', '';
# Rekindle: the Tier III focused heal, applied by the goal once the ally is alive
for my $n (3 .. 6) {
  push @p, "new entry \"STARCHILD_REKINDLE_FOCUS_$n\"", 'type "StatusData"', 'data "StatusType" "BOOST"',
    'data "Icon" "GenericIcon_Intent_Healing"', "data \"StackId\" \"STARCHILD_REKINDLE_FOCUS_$n\"",
    "data \"OnApplyFunctors\" \"RegainHitPoints(${n}d4)\"",
    'data "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator;NonExtendable"', '' }

push @p, '@file Passive', '@remove Arcana_Passive_HaloCorona',
  '@set Arcana_Passive_GuidingLight Conditions "IsAttack() and HasDamageEffectFlag(DamageFlags.Hit) and Enemy()"',
  '@set Arcana_Passive_GuidingLight StatsFunctors "RegainHitPoints(SELF,2)"',
  '@set Arcana_Passive_GuidingLight_Polaris StatsFunctors "RegainHitPoints(SELF,4)"', '';

# ---------- spells
my $tgt = slurp("$PUB/Spell_Target.txt");
push @p, '@file Spell_Target',
  '@set Target_Arcana_Created_Spell_Halo_Corona TooltipStatusApply "ApplyStatus(STARCHILD_HALO_CORONA,100,3);ApplyStatus(BURNING,100,2)"';
my $kids = 0;
for my $b (split /\n\n+/, $tgt) {
  next unless $b =~ /^new entry "(Target_Arcana_Created_Spell_Rekindle_(?:Nova|PhoenixLight|NewMoon)(?:_\d)?)"/m;
  my $name = $1; my ($sp) = $b =~ /^data "SpellProperties" "(.*)"$/m or die "$name: no SpellProperties\n";
  my $new = join ';', grep { !/^(?:ApplyStatus\((?:STARCHILD_NIGHTFALL|STARCHILD_SPILL_TECH|STARCHILD_REKINDLE_SPILL_TECH(?:_\d)?|STARCHILD_TIDE_\d|STARCHILD_HEAL_TECH_\d),|IF\(HasStatus\('ASPECT_AWAKENED_STAR_III')/ } split /;/, $sp;
  die "$name: $new\n" unless $new =~ /Resurrect\(100,\d+\)/ && $new =~ /ApplyStatus\(RESURRECTING,100,1\)$/ && $new !~ /STARCHILD/;
  push @p, "\@set $name SpellProperties \"$new\""; $kids++ }
die "found $kids Rekindle children, want 12\n" unless $kids == 12;
push @p, '';

open my $o, '>:raw', $OUT or die; print $o join("\n", @p); close $o;
printf "ok: %d texts, Halo/Corona/Guiding Light stats, %d Rekindle children, 4 focus statuses\n", scalar(keys %text) + 1, $kids;
