#!/usr/bin/perl
# ARC-0025 feature 19a -- writes 190a_awakening.patch: the Awakening of 17 - The Star in the Windborn's model
# (_SUBCLASS_STANDARD §7.1): the passives and tier statuses rewritten, the named tier statuses, the progress statuses
# (from gen_awakening_progress.pl's output), Undying Hope, The Great Star and its hidden answer.
use strict; use warnings;
my $W  = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip';
my $AW = "$W/ARC-0007/10_awakening.patch";
open my $h, '<:raw', $AW or die $!; my $aw = do { local $/; <$h> };
my @awloca = $aw =~ /^(\@loca AW_ASPECT_PROGRESS_STAR_I+_(?:NAME|DESC) .*)$/mg;
my @awent  = $aw =~ /(^new entry "ASPECT_PROGRESS_STAR_I+"\n.*?\n\n)/msg;
die "progress parts missing" unless @awloca == 6 && @awent == 3;
my $T = sub { qq{<LSTag Type="Status" Tooltip="$_[0]">$_[1]</LSTag>} };
my $DUSKT = $T->('STARCHILD_DUSK', 'Dusk'); my $NIGHTT = $T->('STARCHILD_NIGHTFALL', 'Nightfall');
my $GST = '<LSTag Type="Spell" Tooltip="Shout_Arcana_Created_Spell_Aspect_TheGreatStar">The Great Star</LSTag>';
my %E = (
  I   => "The first star of the evening. Once per fight, the first ally who would fall stays standing at 1 hit point, marked by $DUSKT or $NIGHTT. Creates $GST.",
  II  => "The first heal of your turn on one ally passes your Hymn to their next hit: the enemy is " . $T->('STARCHILD_DAZZLED', 'Dazzled') . " (Stars), slowed (Moon) or set " . $T->('BURNING', 'Burning') . " (Sun). It deals no damage.",
  III => "In an eclipse the stars come out by day. The first heal of your turn on one ally is focused, radiant and tidal at once, and passes all three conditions.",
);
my %N = (I => 'First Star', II => 'Starfall', III => 'Eclipse'); my %S = (I => 'FIRST_STAR', II => 'STARFALL', III => 'ECLIPSE');
# the existing handles whose text changes in place
my %H = (
  aw_name => 'h5ca03c24g920ag6606g7be6g456ac9a299c2', aw_desc => 'hf66e491dgf092g1d03g1087g5a9b9f5c2406',
  p_I_name => 'h95ce766cg71afg0445gaf80gb9dafd5680da', p_I_desc => 'heb3aa9fcg98b6g8fc9g6851g6ed46a89bc8c',
  p_II_name => 'h2452dd42gb5fag541fg144bgc0ad1673fb62', p_II_desc => 'h2e5a46b0g9b84g44a1ga794gf03009cbdace',
  p_III_name => 'h803ce401g2ae7g213eg9797gaf9cf7a4a991', p_III_desc => 'hc58d2f49g0507g357cgd06dgec553de58dec',
  t_I_desc => 'hf4daf011g2c36g4b72ga613ga2286714d583', t_II_desc => 'h23887126g4b5dg73aaga8ccg9a2d65f1d8f8',
  t_III_desc => 'h4072b1f8g1f9cgc6d4g20c0gefd77bb3774d', prog_desc => 'hc8c497e6gb5d3ged95gb7dfg0b6310de4a9d',
);
my @L;
push @L, "\@loca $H{aw_name} 17 - The Star: Awakening";
push @L, "\@loca $H{aw_desc} Answer your allies' $DUSKT and $NIGHTT to awaken the Aspect of Hope until combat ends. Each Dusk counts 1, each Nightfall 2.<br><br>Tiers: " . $T->('FIRST_STAR', 'First Star') . ', ' . $T->('STARFALL', 'Starfall') . ', ' . $T->('ECLIPSE', 'Eclipse') . ", and the card $GST.<br><br>The " . $T->('ASPECT_PROGRESS_STAR', 'Awakening Progress') . ' status shows how much is left to the next tier.';
for my $r (qw(I II III)) { push @L, "\@loca $H{\"p_${r}_name\"} $N{$r}", "\@loca $H{\"p_${r}_desc\"} $E{$r}" }
my @cum; for my $r (qw(I II III)) { push @cum, "$N{$r}: $E{$r}"; push @L, "\@loca $H{\"t_${r}_desc\"} " . join('<br><br>', @cum) }
push @L, "\@loca $H{prog_desc} $DUSKT and $NIGHTT answered towards your next Awakening tier.";
push @L, map { "\@loca SC_${_}_NAME $N{$_}" } ();
push @L, "\@loca SC_TIER_FIRST_STAR_DESC $E{I}", "\@loca SC_TIER_STARFALL_DESC $E{II}", "\@loca SC_TIER_ECLIPSE_DESC $E{III}";
push @L, "\@loca SC_TIER_FIRST_STAR_NAME First Star", "\@loca SC_TIER_STARFALL_NAME Starfall", "\@loca SC_TIER_ECLIPSE_NAME Eclipse";
push @L, '@loca SC_HOPE_NAME Undying Hope',
  "\@loca SC_HOPE_DESC If this creature would fall, it stays standing at 1 hit point instead, marked by $DUSKT or $NIGHTT. Once per fight: the first ally to fall spends it for everyone.",
  '@loca SC_GSTAR_NAME The Great Star',
  "\@loca SC_GSTAR_DESC Raise the great star over the field. For 2 turns, on each of your turns it heals the ally in $DUSKT or $NIGHTT with the fewest hit points and answers the mark.",
  "\@loca SC_GSTAR_STATUS_DESC A great star shines over the field. On each of your turns, it heals the ally in $DUSKT or $NIGHTT with the fewest hit points and answers the mark.",
  "\@loca SC_GSTAR_ANSWER_DESC The great star answers: the Stars' focused heal at your highest spell slot, without spending it.";
# the hidden answer: Lodestar Balm at her highest slot (Arcana slots: 2 at 3, 3 at 5, 4 at 7, 5 at 9, 6 at 11)
my $DAWN = "(HasStatus('STARCHILD_NIGHTFALL') or (HasStatus('STARCHILD_DUSK') and HasStatus('STARCHILD_DAWNBRINGER',context.Source)))";
my $DUSK = "(HasStatus('STARCHILD_DUSK') and not HasStatus('STARCHILD_DAWNBRINGER',context.Source))";
my $CL = sub { "ClassLevelHigherOrEqualThan($_[0],'Arcana',context.Source)" };
my @band = ([undef, 5, 2], [5, 7, 3], [7, 9, 4], [9, 11, 5], [11, undef, 6]);
my @f;
for my $b (@band) { my ($lo, $hi, $n) = @$b;
  my $c = join ' and ', ($lo ? $CL->($lo) : ()), ($hi ? 'not ' . $CL->($hi) : ());
  push @f, "IF($c and $DAWN):RegainHitPoints(${n}d10+${n}d8+SpellCastingAbilityModifier)",
           "IF($c and $DUSK):RegainHitPoints(${n}d10+${n}d4+SpellCastingAbilityModifier)" }
push @f, "IF($DAWN and HasStatus('STARCHILD_DAWNBRINGER_DAYSTAR',context.Source)):RegainHitPoints(6d4)",
  "IF((HasStatus('STARCHILD_DUSK',context.Source) or HasStatus('STARCHILD_NIGHTFALL',context.Source)) and not $DAWN):RegainHitPoints(SpellCastingAbilityModifier)",
  "IF($DAWN and not Self()):ApplyStatus(STARCHILD_ANSWERED_NIGHTFALL_TECH,100,0)",
  "IF(HasStatus('STARCHILD_NIGHTFALL') and not Self()):RemoveStatus(STARCHILD_NIGHTFALL)",
  "IF($DUSK and not Self()):ApplyStatus(STARCHILD_ANSWERED_DUSK_TECH,100,0)",
  "IF(HasStatus('STARCHILD_DUSK') and not Self()):RemoveStatus(STARCHILD_DUSK)";
my $answer = join ';', @f;
my $HW = "414bbf02-2918-4f01-83fb-1ddc7a588d88,,;,,;2f893fad-98eb-47cf-a524-dd4efd42bc2a,,;ca3147a8-2cf6-45a8-ac9a-1ce0fc11305f,,;0c5dcc83-fa78-41da-b6a5-440b5ea30936,,;,,;bea988a0-2ec5-40d8-a67e-ffbd7454bc53,,;4156d364-d2c0-4a01-908c-3552f78f434d,,;6f0a29b6-0ae8-4ebf-a1e4-8069c4a6ad16,,";
my $DL = "dd86aa43-8189-4d9f-9a5c-454b5fe4a197,,;,,;c0513845-6e0e-42e8-9a8c-baa5e2b6ead6,,;fbf20742-9dbf-475b-9ff5-42e4b08064ad,,;cc5b0caf-3ed1-4711-a50d-11dc3f1fdc6a,,;,,;1715b877-4512-472e-9bd0-fd568a112e90,,;,,;,,";
my $ICO = 'Action_Mag_SpellSlotRestoration';
open my $o, '>:raw', "$W/Starchild/arc0025/190a_awakening.patch" or die $!;
print $o <<"EOF";
# ARC-0025 feature 19a -- the Awakening of 17 - The Star (SPEC_ARC-0025 §19; DESIGN §6.4, §8): the count (marks
# answered, Dusk 1 / Nightfall 2, goals 3 / 5 / 8 in ARCANA_Aspect_Common.txt), the Windborn's model
# (_SUBCLASS_STANDARD §7.1), Tier I First Star (Undying Hope, The Great Star). Starfall and Eclipse get their named
# statuses and texts here; their effects come in 19b (Owner 2026-12-13: feature 19 in two halves).
# Written by 190_mk_awakening.pl. Texts: 01_texts.md E1-E6 (Narrative gate passed, SC45); Undying Hope's and the Great
# Star status's texts are drafts for the English review.
# As built:
# - The Awakening passive, the tier passives (hidden) and the tier statuses keep their ids and handles (texts changed in
#   place); the Beacon's OnHeal functors and the old DescriptionParams go. ASPECT_AWAKENED_STAR unlocks The Great Star.
# - The progress statuses come from gen_awakening_progress.pl (STAR in the Windborn model, COUNT).
# - Undying Hope: vanilla Death Ward (DownedStatus; the DOWNED status removes the ward and heals 1, Guaranteed); the
#   goal gives it at Tier I to every ally in her fight (not her), marks the one it catches and spends the others.
# - The Great Star: an Action (her set-up cards live on the action, SC44), Level 0, once per combat; STARCHILD_GREAT_STAR
#   on her, 2 turns, TickType EndTurn (so the cast and her next turn answer). The answer is a hidden Target spell
#   cast by the goal with UseSpell (the Veilwalker's Splinter form): Lodestar Balm at her highest slot by class level
#   (2 at 3, 3 at 5, 4 at 7, 5 at 9, 6 at 11) instead of the SPEC's LevelMapValue table (no new LevelMap: the Dawn and
#   Dusk dice differ per mark, so it would take three tables); the Dawn rule of §18, Daystar 6d4, Light in the Dark;
#   her own mark is never answered.
# - Since 196: no unmarked branch (the goal answers only marked allies); keeps the line under the Toolkit's 4096 limit.

EOF
print $o "$_\n" for @L, @awloca;
print $o <<"EOF";

\@file Passive
\@section STARCHILD PASSIVES

new entry "Arcana_Passive_Aspect_Star_Awakening"
type "PassiveData"
data "DisplayName" "{{$H{aw_name}}}"
data "Description" "{{$H{aw_desc}}}"
data "Icon" "$ICO"
data "Properties" "Highlighted"

EOF
for my $i (1..3) { my $r = (qw(I II III))[$i-1];
  print $o qq{new entry "Arcana_Passive_Aspect_Star_$r"\ntype "PassiveData"\ndata "DisplayName" "{{$H{"p_${r}_name"}}}"\ndata "Description" "{{$H{"p_${r}_desc"}}}"\ndata "Icon" "${ICO}_$i"\ndata "Properties" "IsHidden"\n\n} }
print $o "\@file Status_BOOST\n\@section STARCHILD STATUS\n\n";
print $o <<"EOF";
new entry "ASPECT_AWAKENED_STAR"
type "StatusData"
data "StatusType" "BOOST"
data "DisplayName" "{{h8b5fb260gf49dg014eg6dfcg58b122c9c8dc}}"
data "Description" "{{h60bdf991g89d4gc4c0g257fg214a46a3e291}}"
data "Icon" "$ICO"
data "StackId" "ASPECT_AWAKENED_STAR"
data "StackType" "Ignore"
data "Boosts" "UnlockSpell(Shout_Arcana_Created_Spell_Aspect_TheGreatStar);"
data "RemoveEvents" "OnCombatEnded"
data "StatusPropertyFlags" "IgnoreResting;DisableOverhead;DisableCombatlog;DisablePortraitIndicator"
data "OnRemoveFunctors" "RemoveStatus(ASPECT_AWAKENED_STAR_I);RemoveStatus(ASPECT_AWAKENED_STAR_II);RemoveStatus(ASPECT_AWAKENED_STAR_III)"
data "StatusGroups" "SG_RemoveOnRespec"
data "StatusEffect" "61fe31f9-ae4b-4926-a033-e56ea67c7d92"

EOF
my %TN = (I => 'h48cfe3c7g0abdgc16bg0dfag3ae33c435c5f', II => 'hf3e56f0bg1d28ga4b5gfdaag0e1394a43295', III => 'h9cfcaedbg1cb6gbc4dg4e28gc905cb12400c');
my $pas = '';
for my $i (1..3) { my $r = (qw(I II III))[$i-1]; $pas .= "Arcana_Passive_Aspect_Star_$r;";
  print $o qq{new entry "ASPECT_AWAKENED_STAR_$r"\ntype "StatusData"\ndata "StatusType" "BOOST"\ndata "DisplayName" "{{$TN{$r}}}"\ndata "Description" "{{$H{"t_${r}_desc"}}}"\ndata "Icon" "${ICO}_$i"\ndata "StackId" "ASPECT_AWAKENED_STAR_TIER"\ndata "StackPriority" "$i"\ndata "StackType" "Overwrite"\ndata "Passives" "$pas"\ndata "RemoveEvents" "OnCombatEnded"\ndata "StatusPropertyFlags" "ForceOverhead;IgnoreResting"\ndata "StatusGroups" "SG_RemoveOnRespec"\n\n} }
print $o <<"EOF";
new entry "ASPECT_PROGRESS_STAR"
type "StatusData"
data "StatusType" "BOOST"
data "DisplayName" "{{h234eb2e8gccb0g7a38g71edgde5fde284760}}"
data "Description" "{{$H{prog_desc}}}"
data "Icon" "$ICO"
data "StackId" "ASPECT_PROGRESS_STAR"
data "StackType" "Overwrite"
data "RemoveEvents" "OnCombatEnded"
data "StatusPropertyFlags" "FreezeDuration;IgnoreResting"
data "StatusGroups" "SG_RemoveOnRespec"

EOF
print $o $_ for @awent;
for my $r (qw(I II III)) { my $id = $S{$r};
  print $o qq{new entry "$id"\ntype "StatusData"\ndata "StatusType" "BOOST"\ndata "DisplayName" "{{SC_TIER_${id}_NAME}}"\ndata "Description" "{{SC_TIER_${id}_DESC}}"\ndata "StackId" "$id"\ndata "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator"\n\n} }
print $o <<"EOF";
new entry "STARCHILD_UNDYING_HOPE"
type "StatusData"
data "StatusType" "BOOST"
data "DisplayName" "{{SC_HOPE_NAME}}"
data "Description" "{{SC_HOPE_DESC}}"
data "Icon" "Spell_Abjuration_DeathWard"
data "SoundStop" "Spell_Impact_Buff_DeathWardRecover_L1to3,HEAD;"
data "StackId" "STARCHILD_UNDYING_HOPE"
data "Boosts" "DownedStatus(STARCHILD_UNDYING_HOPE_DOWNED,10)"
data "RemoveEvents" "OnCombatEnded"
data "StatusPropertyFlags" "IgnoreResting"
data "StatusEffect" "515e6133-db71-4fbd-8b2f-fd9380dc4171"
data "ManagedStatusEffectType" "Positive"

new entry "STARCHILD_GREAT_STAR"
type "StatusData"
data "StatusType" "BOOST"
data "DisplayName" "{{SC_GSTAR_NAME}}"
data "Description" "{{SC_GSTAR_STATUS_DESC}}"
data "Icon" "Spell_Evocation_DancingLights"
data "StackId" "STARCHILD_GREAT_STAR"
data "TickType" "EndTurn"
data "RemoveEvents" "OnCombatEnded"
data "StatusPropertyFlags" "ForceOverhead;IgnoreResting"
data "ManagedStatusEffectType" "Positive"

\@file Status_DOWNED
\@section STARCHILD DOWNED STATUS

new entry "STARCHILD_UNDYING_HOPE_DOWNED"
type "StatusData"
data "StatusType" "DOWNED"
using "DEATH_WARD_DOWNED"
data "DisplayName" "{{SC_HOPE_NAME}}"
data "Description" ""
data "Icon" "Spell_Abjuration_DeathWard"
data "OnApplyFunctors" "RemoveStatus(STARCHILD_UNDYING_HOPE);RegainHitPoints(1,Guaranteed)"

\@file Spell_Shout
\@section Shout_STARCHILD SPELLS

new entry "Shout_Arcana_Created_Spell_Aspect_TheGreatStar"
type "SpellData"
data "SpellType" "Shout"
data "Level" "0"
data "SpellSchool" "Evocation"
data "Cooldown" "OncePerCombat"
data "SpellProperties" "ApplyStatus(SELF,STARCHILD_GREAT_STAR,100,2)"
data "TargetConditions" "Self() and not HasPassive('ARCANA_IS_CARD', context.Source)"
data "Icon" "Spell_Evocation_DancingLights"
data "DisplayName" "{{SC_GSTAR_NAME}}"
data "Description" "{{SC_GSTAR_DESC}}"
data "TooltipStatusApply" "ApplyStatus(SELF,STARCHILD_GREAT_STAR,100,2)"
data "CastSound" "Spell_Cast_Utility_Gen_Daylight"
data "TargetSound" "Spell_Impact_Utility_Daylight_L3"
data "CastTextEvent" "Cast"
data "UseCosts" "ActionPoint:1"
data "SpellAnimation" "$DL"
data "VerbalIntent" "Healing"
data "SpellStyleGroup" "Class"
data "SpellFlags" "IsSpell;HasVerbalComponent;HasSomaticComponent;Temporary"
data "HitAnimationType" "MagicalNonDamage"
data "Requirements" "Combat"
data "PrepareEffect" "7121a488-7c9a-4ba1-a585-f79aaa77e97c"
data "CastEffect" "518bc78f-c169-43ba-b951-977d75429199"
data "Sheathing" "DontChange"

\@file Spell_Target
\@section Target_STARCHILD SPELLS

new entry "Target_Arcana_Inner_Spell_TheGreatStar_Answer"
type "SpellData"
data "SpellType" "Target"
data "Level" "0"
data "SpellSchool" "Evocation"
data "SpellProperties" "$answer"
data "TargetRadius" "60"
data "TargetConditions" "Character() and Ally() and not Dead()"
data "Icon" "Spell_Evocation_DancingLights"
data "DisplayName" "{{SC_GSTAR_NAME}}"
data "Description" "{{SC_GSTAR_ANSWER_DESC}}"
data "CastSound" "Spell_Cast_Healing_HealingWord_L1to3"
data "TargetSound" "Spell_Impact_Healing_HealingWord_L1to3"
data "CastTextEvent" "Cast"
data "SpellAnimation" "$HW"
data "VerbalIntent" "Healing"
data "SpellStyleGroup" "Class"
data "SpellFlags" "IsSpell;RangeIgnoreVerticalThreshold"
data "HitAnimationType" "MagicalNonDamage"
data "PrepareEffect" "96a51ac8-2e7e-4718-bb62-dcfd18964a02"
data "CastEffect" "7a73fa11-81e8-44bc-8653-a0d0ebbecf4b"
data "TargetEffect" "70319a43-6342-4996-811d-dd50df8b3fa1"
data "Sheathing" "Sheathed"

EOF
close $o; print "ok\n";
