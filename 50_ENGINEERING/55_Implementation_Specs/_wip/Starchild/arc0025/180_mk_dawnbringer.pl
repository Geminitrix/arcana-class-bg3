#!/usr/bin/perl
# ARC-0025 feature 18 -- writes 180_dawnbringer.patch: the Dawnbringer card, its statuses, and the @set lines that give
# the 15 answering heals their Dawn branch (read from the live entries, so run it right before applying).
use strict; use warnings;
my $W = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip/Starchild/arc0025';
my $D = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
my %txt; for my $f (qw(Spell_Target Spell_Shout)) { open my $h, '<:raw', "$D/$f.txt" or die $!; local $/; $txt{$f} = <$h> }
sub field { my ($n, $fld) = @_;
  for my $s (values %txt) { if ($s =~ /^new entry "\Q$n\E"\r?\n(.*?)(?=^new entry |\z)/ms) { my $b = $1;
    return $b =~ /^data "\Q$fld\E" "(.*)"\r?$/m ? $1 : undef } } die "no entry $n" }
my $DAWN = "(HasStatus('STARCHILD_NIGHTFALL') or (HasStatus('STARCHILD_DUSK') and HasStatus('STARCHILD_DAWNBRINGER',context.Source)))";
my $DUSK = "(HasStatus('STARCHILD_DUSK') and not HasStatus('STARCHILD_DAWNBRINGER',context.Source))";
my $DAY  = "HasStatus('STARCHILD_DAWNBRINGER_DAYSTAR',context.Source)";
my $SUN  = "HasStatus('STARCHILD_DAWNBRINGER_SUNRISE',context.Source)";
# the Dawn rule on one functor list: marks read on the target become Dawn / Dusk-only, except the RemoveStatus of a mark
sub dawn { my ($list, $daystar, $sunrise) = @_;   # daystar: [cond-extra, dice]; sunrise: dice for the Sun's spill
  my @f = split /;/, $list; my @o; my ($didDay, $didSun) = (0, 0);
  my $lastAoe = -1; for my $i (0..$#f) { $lastAoe = $i if $f[$i] =~ /^TARGET:AOE:IF\(Ally\(\) and not Self\(\) and not Dead\(\) and not HasStatus\('STARCHILD_SPILL_TECH'\)/ }
  for my $i (0..$#f) { my $x = $f[$i]; my ($pre) = $x =~ /^((?:TARGET:)?)/;
    if ($daystar && !$didDay && ($x =~ /,context\.Source\)\) and (not HasStatus\('STARCHILD_NIGHTFALL'\)|HasStatus\('STARCHILD_DUSK'\))\):RegainHitPoints\(SpellCastingAbilityModifier\)/ || $x =~ /ANSWERED_(NIGHTFALL|DUSK)_TECH/)) {
      push @o, "${pre}IF($daystar->[0]$DAWN and $DAY):RegainHitPoints($daystar->[1])"; $didDay = 1 }
    unless ($x =~ /:RemoveStatus\(STARCHILD_(NIGHTFALL|DUSK)\)$/) {
      $x =~ s/HasStatus\('STARCHILD_NIGHTFALL'\)/\x01/g; $x =~ s/HasStatus\('STARCHILD_DUSK'\)/$DUSK/g; $x =~ s/\x01/$DAWN/g; $x =~ s/\Q($DUSK or $DAWN)\E/(HasStatus('STARCHILD_DUSK') or HasStatus('STARCHILD_NIGHTFALL'))/g }
    push @o, $x;
    if ($sunrise && $i == $lastAoe) { push @o, "TARGET:AOE:IF(Ally() and not Self() and not Dead() and not HasStatus('STARCHILD_SPILL_TECH') and $SUN):RegainHitPoints($sunrise)"; $didSun = 1 }
  }
  die "no Daystar slot in: $list" if $daystar && !$didDay; die "no spill in: $list" if $sunrise && !$didSun;
  join ';', @o }
my @sets;
sub set { my ($n, $fld, @a) = @_; my $v = field($n, $fld) // die "$n has no $fld"; push @sets, "\@set $n $fld \"" . dawn($v, @a) . "\"" }
set("Target_Arcana_Created_Spell_Outpouring_$_", 'SpellProperties', ['', '1d4'], $_ eq 'NoondayPour' ? '1d4' : undef) for qw(LodestarBalm NoondayPour RisingTide);
set("Target_Arcana_Inner_Spell_Hesperus_$_", 'SpellProperties', ['', '4d4'], $_ eq 'LastRay' ? '4d4' : undef) for qw(Hesperus LastRay Moonrise);
set("Target_Arcana_Created_Spell_CleansingRain_$_", 'SpellProperties', ['not Self() and ', '2d4'], $_ eq 'Sunshower' ? '2d4' : undef) for qw(Starwater Sunshower Moondew);
set("Shout_Arcana_Created_Spell_ElpisJar_$_", 'SpellProperties', ['not Self() and ', '4d4']) for qw(WishingStar Midsummer HarvestMoon);
set('Target_Arcana_Created_Spell_Flare_Supernova', $_, ['Ally() and ', '5d4']) for qw(SpellSuccess SpellFail);
set('Target_Arcana_Created_Spell_Flare_Moonburn', 'SpellSuccess', ['Ally() and ', '5d4']);
my $DL = "dd86aa43-8189-4d9f-9a5c-454b5fe4a197,,;,,;c0513845-6e0e-42e8-9a8c-baa5e2b6ead6,,;fbf20742-9dbf-475b-9ff5-42e4b08064ad,,;cc5b0caf-3ed1-4711-a50d-11dc3f1fdc6a,,;,,;1715b877-4512-472e-9bd0-fd568a112e90,,;,,;,,";
open my $o, '>:raw', "$W/180_dawnbringer.patch" or die $!;
print $o <<"EOF";
# ARC-0025 feature 18 -- Dawnbringer (capstone, level 11, card level 6, Action, long-rest cooldown, Unique): the
# container, Daystar / Sunrise / Moonset, STARCHILD_DAWNBRINGER (+ _DAYSTAR, _SUNRISE), and the Dawn branch of the 15
# answering heals (SPEC_ARC-0025 §18). Written by 180_mk_dawnbringer.pl from the live entries.
# Texts: 01_texts.md D26-D27 (Narrative gate passed, SC45); Sunrise's text follows the Owner's 2026-12-13 decision;
# the status texts are drafts for the English review.
# Sizes: R3 (SC35) -- 3 turns: her heals on an ally in Dusk answer as Nightfall (the Dawn heal and Hymn peak, counted 2).
# Daystar: the Dawn +N x 1d4 (N = the heal's slot level; Hesperus 4d4: it is level 11, its 4d6 heal). Sunrise (Owner
# 2026-12-13): the Sun's spill heals +N x 1d4 (Noonday Pour, Sunshower, Hesperus' Last Ray) (instead of a wider spill: the radius is the spell's AreaRadius). Moonset:
# 4 turns. Owner 2026-12-13: a Dusk answered by a Dawn counts 2.
# As built: a Target container on herself with Shout children (Elpis' Jar's form, P1), Daylight's presentation,
# OncePerRest. Each answering heal (Outpouring 3, Hesperus 3, Cleansing Rain 3, Elpis' Jar 3, Flare 3) reads the mark
# on its target as Dawn = $DAWN and Dusk = $DUSK, everywhere but the RemoveStatus of the mark itself; Light in the Dark
# stays off a Dawn. Daystar's functor sits right before Light in the Dark (or the answer pair); Sunrise's after the spill.

\@loca SC_DAWN_NAME Dawnbringer
\@loca SC_DAWN_DESC Bring the dawn early. For 3 turns, your heals answer Dusk as if it were Nightfall.
\@loca SC_DAWN_STARS_NAME Daystar
\@loca SC_DAWN_STARS_DESC The Dawn heals more.
\@loca SC_DAWN_SUN_NAME Sunrise
\@loca SC_DAWN_SUN_DESC The Sun's spill heals more.
\@loca SC_DAWN_MOON_NAME Moonset
\@loca SC_DAWN_MOON_DESC The dawn lasts longer.
\@loca SC_DAWN_STATUS_DESC The dawn comes early. Your heals answer Dusk as if it were Nightfall.
\@loca SC_DAYSTAR_DESC The Dawn heals more.
\@loca SC_SUNRISE_DESC The Sun's spill heals more.

\@file Spell_Target
\@section Target_STARCHILD SPELLS

new entry "Target_Arcana_Drawn_Gen_Dawnbringer"
type "SpellData"
data "SpellType" "Target"
data "Level" "6"
data "SpellSchool" "Evocation"
data "ContainerSpells" "Shout_Arcana_Created_Spell_Dawnbringer_Daystar;Shout_Arcana_Created_Spell_Dawnbringer_Sunrise;Shout_Arcana_Created_Spell_Dawnbringer_Moonset"
data "TargetRadius" "1.5"
data "TargetConditions" "Self() and not HasPassive('ARCANA_IS_CARD', context.Source)"
data "Icon" "Spell_Evocation_Daylight"
data "DisplayName" "{{SC_DAWN_NAME}}"
data "Description" "{{SC_DAWN_DESC}}"
data "CastSound" "Spell_Cast_Utility_Gen_Daylight"
data "CastTextEvent" "Cast"
data "UseCosts" "ActionPoint:1;SpellSlotsGroup:1:1:6"
data "Cooldown" "OncePerRest"
data "SpellAnimation" "$DL"
data "VerbalIntent" "Buff"
data "SpellStyleGroup" "Class"
data "SpellFlags" "IsSpell;HasVerbalComponent;IsLinkedSpellContainer"
data "HitAnimationType" "MagicalNonDamage"
data "PrepareEffect" "7121a488-7c9a-4ba1-a585-f79aaa77e97c"
data "CastEffect" "518bc78f-c169-43ba-b951-977d75429199"

\@file Spell_Shout
\@section Shout_STARCHILD SPELLS

new entry "Shout_Arcana_Created_Spell_Dawnbringer_Daystar"
type "SpellData"
data "SpellType" "Shout"
data "Level" "6"
data "SpellSchool" "Evocation"
data "SpellContainerID" "Target_Arcana_Drawn_Gen_Dawnbringer"
data "ContainerSpells" ""
data "SpellProperties" "ApplyStatus(SELF,STARCHILD_DAWNBRINGER,100,3);ApplyStatus(SELF,STARCHILD_DAWNBRINGER_DAYSTAR,100,3)"
data "TargetConditions" "Self()"
data "RequirementConditions" "HasStatus('STARCHILD_HYMN_STARS')"
data "Icon" "Spell_Evocation_Daylight"
data "DisplayName" "{{SC_DAWN_STARS_NAME}}"
data "Description" "{{SC_DAWN_STARS_DESC}}"
data "TooltipStatusApply" "ApplyStatus(SELF,STARCHILD_DAWNBRINGER,100,3)"
data "CastSound" "Spell_Cast_Utility_Gen_Daylight"
data "TargetSound" "Spell_Impact_Utility_Daylight_L3"
data "CastTextEvent" "Cast"
data "UseCosts" "ActionPoint:1;SpellSlotsGroup:1:1:6"
data "Cooldown" "OncePerRest"
data "SpellAnimation" "$DL"
data "VerbalIntent" "Buff"
data "SpellStyleGroup" "Class"
data "SpellFlags" "IsSpell;HasVerbalComponent;HasSomaticComponent"
data "HitAnimationType" "MagicalNonDamage"
data "PrepareEffect" "7121a488-7c9a-4ba1-a585-f79aaa77e97c"
data "CastEffect" "518bc78f-c169-43ba-b951-977d75429199"

new entry "Shout_Arcana_Created_Spell_Dawnbringer_Sunrise"
type "SpellData"
data "SpellType" "Shout"
using "Shout_Arcana_Created_Spell_Dawnbringer_Daystar"
data "Level" "6"
data "SpellProperties" "ApplyStatus(SELF,STARCHILD_DAWNBRINGER,100,3);ApplyStatus(SELF,STARCHILD_DAWNBRINGER_SUNRISE,100,3)"
data "RequirementConditions" "HasStatus('STARCHILD_HYMN_SUN')"
data "DisplayName" "{{SC_DAWN_SUN_NAME}}"
data "Description" "{{SC_DAWN_SUN_DESC}}"
data "UseCosts" "ActionPoint:1;SpellSlotsGroup:1:1:6"

new entry "Shout_Arcana_Created_Spell_Dawnbringer_Moonset"
type "SpellData"
data "SpellType" "Shout"
using "Shout_Arcana_Created_Spell_Dawnbringer_Daystar"
data "Level" "6"
data "SpellProperties" "ApplyStatus(SELF,STARCHILD_DAWNBRINGER,100,4)"
data "RequirementConditions" "HasStatus('STARCHILD_HYMN_MOON')"
data "DisplayName" "{{SC_DAWN_MOON_NAME}}"
data "Description" "{{SC_DAWN_MOON_DESC}}"
data "TooltipStatusApply" "ApplyStatus(SELF,STARCHILD_DAWNBRINGER,100,4)"
data "UseCosts" "ActionPoint:1;SpellSlotsGroup:1:1:6"

\@file Status_BOOST
\@section STARCHILD STATUS

new entry "STARCHILD_DAWNBRINGER"
type "StatusData"
data "StatusType" "BOOST"
data "DisplayName" "{{SC_DAWN_NAME}}"
data "Description" "{{SC_DAWN_STATUS_DESC}}"
data "Icon" "Spell_Evocation_Daylight"
data "StackId" "STARCHILD_DAWNBRINGER"
data "StatusPropertyFlags" "ForceOverhead"
data "ManagedStatusEffectType" "Positive"

new entry "STARCHILD_DAWNBRINGER_DAYSTAR"
type "StatusData"
data "StatusType" "BOOST"
using "STARCHILD_DAWNBRINGER"
data "DisplayName" "{{SC_DAWN_STARS_NAME}}"
data "Description" "{{SC_DAYSTAR_DESC}}"
data "StackId" "STARCHILD_DAWNBRINGER_DAYSTAR"

new entry "STARCHILD_DAWNBRINGER_SUNRISE"
type "StatusData"
data "StatusType" "BOOST"
using "STARCHILD_DAWNBRINGER"
data "DisplayName" "{{SC_DAWN_SUN_NAME}}"
data "Description" "{{SC_SUNRISE_DESC}}"
data "StackId" "STARCHILD_DAWNBRINGER_SUNRISE"

EOF
print $o "$_\n" for @sets; close $o; print scalar(@sets), " sets\n";
