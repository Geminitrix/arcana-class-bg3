#!/usr/bin/perl
# ARC-0025 feature 19b -- writes 191b_starfall_eclipse.patch: Tier II Starfall and Tier III Eclipse on the first heal of
# her turn on one ally (SPEC_ARC-0025 §19; DESIGN §4.2, §8.3, §8.4; SC19). Owner 2026-12-13: the four single-target
# cards count (Outpouring, Hesperus, Cleansing Rain, Rekindle: 12 children); Eclipse adds the shapes of the two Hymns
# she isn't singing, at the card's slot level N; ids approved (Starfall passives and _12 statuses, the Eclipse spill
# projectiles instead of STARCHILD_ECLIPSE_1..6, STARCHILD_RAIN_CLEANSE).
use strict; use warnings;
my $W = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip/Starchild/arc0025';
# Reads the children as they were before 19b (the backup), so it can be run again.
my $D = 'C:/Lumox Studios/Arcana Class/90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_f19b/Public_Stats';
open my $h, '<:raw', "$D/Spell_Target.txt" or die $!; my $t = do { local $/; <$h> };
my $G   = "not HasStatus('STARCHILD_FIRST_HEAL_TECH',context.Source)";
# The tier passives are also granted by level (Progressions), so the tier is read from the tier status (one at a time).
my $II  = "(HasStatus('ASPECT_AWAKENED_STAR_II',context.Source) or HasStatus('ASPECT_AWAKENED_STAR_III',context.Source))";
my $III = "HasStatus('ASPECT_AWAKENED_STAR_III',context.Source)";
my $CL  = "ClassLevelHigherOrEqualThan(12,'Arcana',context.Source)";
my $DUSK = "(HasStatus('STARCHILD_DUSK') and not HasStatus('STARCHILD_DAWNBRINGER',context.Source))";
my $DAWN = "(HasStatus('STARCHILD_NIGHTFALL') or (HasStatus('STARCHILD_DUSK') and HasStatus('STARCHILD_DAWNBRINGER',context.Source)))";
my $UNMARKED_LONG = "not $DUSK and not $DAWN"; my $UNMARKED = "not HasStatus('STARCHILD_DUSK') and not HasStatus('STARCHILD_NIGHTFALL')";
my $MARKED = "(HasStatus('STARCHILD_DUSK') or HasStatus('STARCHILD_NIGHTFALL'))";
my $GATE = "ApplyStatus(SELF,STARCHILD_FIRST_HEAL_TECH,100,1)";
# card => [prefix of the id, N at the card's level]; hymn => children
my %card = (Outpouring => ['Created', 1], CleansingRain => ['Created', 2], Rekindle => ['Created', 3], Hesperus => ['Inner', 4]);
my %kids = (
  Outpouring    => { STARS => 'LodestarBalm', SUN => 'NoondayPour',  MOON => 'RisingTide' },
  CleansingRain => { STARS => 'Starwater',    SUN => 'Sunshower',    MOON => 'Moondew' },
  Rekindle      => { STARS => 'Nova',         SUN => 'PhoenixLight', MOON => 'NewMoon' },
  Hesperus      => { STARS => 'Hesperus',     SUN => 'LastRay',      MOON => 'Moonrise' },
);
my (@set, $cleanse);
for my $c (qw(Outpouring Hesperus CleansingRain Rekindle)) { my ($kind, $N) = @{ $card{$c} };
  for my $hy (qw(STARS SUN MOON)) {
    my $id = "Target_Arcana_${kind}_Spell_${c}_$kids{$c}{$hy}";
    my ($blk) = $t =~ /^new entry "\Q$id\E"\r?\n(.*?)(?=^new entry|\z)/ms or die "no $id";
    my ($v) = $blk =~ /^data "SpellProperties" "(.*)"\r?$/m or die "no props $id";
    my @f = split /;/, $v; my $P = $f[0] =~ /^TARGET:/ ? 'TARGET:' : '';
    s/\Q$UNMARKED_LONG\E/$UNMARKED/g for @f;
    if ($c eq 'CleansingRain') {   # the marked cleanse moves into STARCHILD_RAIN_CLEANSE (one functor)
      my @rm; my $first;
      for my $i (reverse 0 .. $#f) {
        next unless $f[$i] =~ /^\Q$P\EIF\(\Q$MARKED\E\):RemoveStatus\((\w+)\)$/;
        unshift @rm, $1; $first = $i; splice @f, $i, 1 }
      die "$id: no marked cleanse" unless @rm;
      splice @f, $first, 0, "${P}IF($MARKED):ApplyStatus(STARCHILD_RAIN_CLEANSE,100,0)";
      my $l = join ';', map { "RemoveStatus($_)" } @rm;
      die "$id: the marked cleanse differs from the other children" if defined $cleanse && $cleanse ne $l; $cleanse = $l }
    my $E = "$III and $G";
    my @r = ("${P}IF($II and $G and not $CL):ApplyStatus(STARCHILD_STARFALL_$hy,100,2)",
             "${P}IF($II and $G and $CL):ApplyStatus(STARCHILD_STARFALL_${hy}_12,100,2)",
             map { "${P}IF($E):ApplyStatus(STARCHILD_STARFALL_${_}_12,100,2)" } grep { $_ ne $hy } qw(STARS SUN MOON));
    push @r, "${P}IF($E):RegainHitPoints(${N}d4)" unless $hy eq 'STARS';                   # focused
    push @r, "${P}IF($E):ApplyStatus(STARCHILD_TIDE_$N,100,2)" unless $hy eq 'MOON';         # tidal
    push @r, "${P}ApplyStatus(STARCHILD_SPILL_TECH,100,1)", "${P}IF($E):CreateExplosion(Projectile_Arcana_Inner_Spell_EclipseSpill_$N)",
             "${P}RemoveStatus(STARCHILD_SPILL_TECH)" unless $hy eq 'SUN';                  # radiant
    my ($gi) = grep { $f[$_] eq "$P$GATE" } 0 .. $#f;
    if (defined $gi) { splice @f, $gi, 0, @r } else { push @f, @r, "$P$GATE" }
    my $new = join ';', @f;
    printf STDERR "%-55s %4d -> %4d\n", $id, length $v, length $new;
    die "$id: too long" if length($new) > 3900;
    push @set, qq{\@set $id SpellProperties "$new"} } }
my $T = sub { qq{<LSTag Type="Status" Tooltip="$_[0]">$_[1]</LSTag>} };
my %cond = (STARS => ['STARCHILD_DAZZLED', 1, 'leaves it ' . $T->('STARCHILD_DAZZLED', 'Dazzled')],
            SUN   => ['BURNING', 2, 'sets it ' . $T->('BURNING', 'Burning')],
            MOON  => ['STARCHILD_UNDERTOW', 2, 'halves its movement speed']);
my %HN = (STARS => 'Stars', SUN => 'Sun', MOON => 'Moon');
open my $o, '>:raw', "$W/191b_starfall_eclipse.patch" or die $!;
print $o <<'EOF';
# ARC-0025 feature 19b -- Tier II Starfall and Tier III Eclipse (SPEC_ARC-0025 §19; DESIGN §4.2, §8.3, §8.4; SC19).
# Written by 191_mk_starfall.pl from the game's current Spell_Target.txt. Owner 2026-12-13: the four single-target cards
# count (Outpouring, Hesperus, Cleansing Rain, Rekindle; Elpis' Jar, Flare and The Great Star do not); Eclipse joins the
# shapes of the two Hymns she isn't singing, at the card's slot level N (focused +N x 1d4; tidal STARCHILD_TIDE_N;
# radiant: Projectile_Arcana_Inner_Spell_EclipseSpill_N, N x 1d4 to allies within 3 m and 2d4 Fire to enemies).
# As built:
# - The gate: every one of the 12 children applies STARCHILD_FIRST_HEAL_TECH to her after its riders (Outpouring did
#   already); the riders need its absence. Tier II / III read the tier statuses (ASPECT_AWAKENED_STAR_II / _III;
#   the tier passives are also granted by level, so they cannot tell) instead of the named statuses of the SPEC row.
# - Starfall: STARCHILD_STARFALL_<HYMN> on the ally for 2 turns (the window), _12 from class level 12 (+1 turn on the
#   condition); its hidden OnAttack passive (the old Moonlit pattern) passes the condition on the ally's next hit on an
#   enemy and removes the status. Dazzled 1 / half movement (STARCHILD_UNDERTOW) 2 / Burning 2; 2 / 3 / 3 at 12.
# - Eclipse (Tier III, so level 12): the other two _12 statuses and the two missing shapes. N: Outpouring 1,
#   Cleansing Rain 2, Rekindle 3 (the variants scale dice, tide and spill: upcast_status), Hesperus 4 (no upcast; the
#   Daystar size). The spill target is kept out with STARCHILD_SPILL_TECH around the explosion.
# - Line length (Toolkit limit 4096): Cleansing Rain's marked cleanse (17 RemoveStatus) moves into STARCHILD_RAIN_CLEANSE
#   (OnApplyFunctors, the vanilla pattern), and Outpouring's unmarked branch is written "not Dusk and not Nightfall"
#   (the same logic).
# - The Great Star gets its ExtraDescription (01_texts E7, missed in 19a).
# Texts of the Starfall statuses are drafts for the English review.

EOF
my @L = (
  '@loca SC_DAZZLED_NAME Dazzled', '@loca SC_DAZZLED_DESC Blinded by starlight. Attack rolls are reduced by [1].',
  '@loca SC_ESPILL_NAME Eclipse',
  "\@loca SC_GSTAR_EXTRA It heals with the stars' light whatever Hymn you sang, as strongly as your highest spell slot, and costs no slot.");
for my $hy (qw(STARS SUN MOON)) { my ($s, $d, $txt) = @{ $cond{$hy} };
  push @L, "\@loca SC_SF_${hy}_NAME Starfall: $HN{$hy}";
  for my $x (['', $d], ['_12', $d + 1]) { my $tu = $x->[1] == 1 ? '1 turn' : "$x->[1] turns";
    push @L, "\@loca SC_SF_${hy}$x->[0]_DESC Your next hit on an enemy within 2 turns $txt for $tu." } }
print $o "$_\n" for @L;
print $o "\n\@file Spell_Target\n", map { "$_\n" } @set;
print $o "\n\@set Shout_Arcana_Created_Spell_Aspect_TheGreatStar ExtraDescription \"{{SC_GSTAR_EXTRA}}\"\n";
print $o "\n\@file Passive\n\@section STARCHILD PASSIVES\n\n";
for my $hy (qw(STARS SUN MOON)) { my ($s, $d) = @{ $cond{$hy} };
  for my $x (['', $d], ['_12', $d + 1]) { my $id = "Arcana_Passive_Starchild_Starfall_$HN{$hy}$x->[0]";
    print $o qq{new entry "$id"\ntype "PassiveData"\ndata "DisplayName" "{{SC_SF_${hy}_NAME}}"\ndata "Icon" "Spell_Evocation_DancingLights"\ndata "Properties" "IsHidden"\ndata "StatsFunctorContext" "OnAttack"\ndata "Conditions" "IsHit() and Enemy()"\ndata "StatsFunctors" "ApplyStatus($s,100,$x->[1]);RemoveStatus(SELF,STARCHILD_STARFALL_$hy$x->[0])"\n\n} } }
print $o "\@file Status_BOOST\n\@section STARCHILD STATUS\n\n";
print $o qq{new entry "STARCHILD_RAIN_CLEANSE"\ntype "StatusData"\ndata "StatusType" "BOOST"\ndata "Icon" "GenericIcon_Intent_Healing"\ndata "StackId" "STARCHILD_RAIN_CLEANSE"\ndata "OnApplyFunctors" "$cleanse"\ndata "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator"\n\n};
for my $hy (qw(STARS SUN MOON)) {
  print $o qq{new entry "STARCHILD_STARFALL_$hy"\ntype "StatusData"\ndata "StatusType" "BOOST"\ndata "DisplayName" "{{SC_SF_${hy}_NAME}}"\ndata "Description" "{{SC_SF_${hy}_DESC}}"\ndata "Icon" "Spell_Evocation_DancingLights"\ndata "StackId" "STARCHILD_STARFALL_$hy"\ndata "StackType" "Overwrite"\ndata "Passives" "Arcana_Passive_Starchild_Starfall_$HN{$hy}"\ndata "RemoveEvents" "OnCombatEnded"\ndata "StatusPropertyFlags" "ForceOverhead"\ndata "ManagedStatusEffectType" "Positive"\n\n};
  print $o qq{new entry "STARCHILD_STARFALL_${hy}_12"\ntype "StatusData"\ndata "StatusType" "BOOST"\nusing "STARCHILD_STARFALL_$hy"\ndata "Description" "{{SC_SF_${hy}_12_DESC}}"\ndata "Passives" "Arcana_Passive_Starchild_Starfall_$HN{$hy}_12"\n\n} }
print $o <<'EOF';
new entry "STARCHILD_DAZZLED"
type "StatusData"
data "StatusType" "BOOST"
data "DisplayName" "{{SC_DAZZLED_NAME}}"
data "Description" "{{SC_DAZZLED_DESC}}"
data "DescriptionParams" "1d4"
data "Icon" "Spell_Enchantment_Bane"
data "StillAnimationType" "Weakened"
data "StillAnimationPriority" "Weakened"
data "StackId" "STARCHILD_DAZZLED"
data "Boosts" "RollBonus(Attack,-1d4)"
data "StatusPropertyFlags" "ForceOverhead"
data "StatusEffect" "a15aaf6c-5fcd-4602-a7b5-343c98d49591"
data "ManagedStatusEffectType" "Negative"

@file Spell_Projectile
@section Projectile_STARCHILD SPELLS

EOF
for my $n (1 .. 6) {
  my $sp = "AOE:IF(Ally() and not Self() and not Dead() and not HasStatus('STARCHILD_SPILL_TECH')):RegainHitPoints(${n}d4);AOE:IF(Enemy() and not Dead()):DealDamage(2d4,Fire,Magical)";
  if ($n == 1) { print $o qq{new entry "Projectile_Arcana_Inner_Spell_EclipseSpill_1"\ntype "SpellData"\ndata "SpellType" "Projectile"\ndata "SpellProperties" "$sp"\ndata "ExplodeRadius" "3"\ndata "TargetConditions" "not Dead()"\ndata "DisplayName" "{{SC_ESPILL_NAME}}"\ndata "Icon" "Spell_Evocation_HealingWord"\ndata "Trajectories" "ff93ba9c-124c-454e-ac8c-436c136bcef2,75d615be-9277-6e22-6c17-fa51981d7560,8c00238b-549d-dc71-8fcb-42ba68bae142"\ndata "DamageType" "Fire"\ndata "CastTextEvent" "Cast"\n\n} }
  else { my $up = $n - 1;   # each on the one before, so the variants stay in order after their parent
    print $o qq{new entry "Projectile_Arcana_Inner_Spell_EclipseSpill_$n"\ntype "SpellData"\ndata "SpellType" "Projectile"\nusing "Projectile_Arcana_Inner_Spell_EclipseSpill_$up"\ndata "SpellProperties" "$sp"\n\n} } }
close $o; print STDERR "ok\n";
