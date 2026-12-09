#!/usr/bin/perl
# Lionheart (ARC-0009): generates every Stats entry of the subclass as patches for stats_add.pl, from
# 50_ENGINEERING/55_Implementation_Specs/SPEC_ARC-0009.md (features 1-15, in the spec's order).
#
#   perl gen_lionheart.pl              # (re)writes the patches in 55/_wip/Lionheart/arc0009/; only READS the game
#   perl gen_lionheart.pl --out DIR    # writes somewhere else
#
# Patches, applied in this order (stats_add.pl ... --apply, game and Toolkit closed):
#   10_engine.patch      dividers; the Villain, Courage (display and techs), the forms and the Villain's ward,
#                        Stand Before the Beast, Drawing Steel                                   (features 1-3)
#   20_level1_2.patch    The Garland I and Turn the Blow; Claw / Grip, Pounce / Shelter, Rend / Throw and the
#                        Throw's landing                                                         (features 4-7)
#   30_level5_11.patch   Second Edge, Strangle the Lion, Roar / Seal, The Garland II, The Ordeal, Fang / Palm,
#                        Lion's Judgement                                                        (features 8-14)
#   40_awakening.patch   8 - Strength: tier passives and statuses, Infinity, Wear the Hide, The Twelfth Labour (15)
#   90_variants.patch    per-slot fields of the upcast variants: ONLY after gen_upcast_variants.pl --apply
#
# The patches are generated: never edit them by hand. Every number comes from 25 (SPL_Lionheart_*, FEAT_Lionheart_*)
# as read in the spec; change it here and run again. Everything is Stats (no Script Extender).
use strict; use warnings;
use File::Basename qw(dirname);
use File::Path qw(make_path);
use Cwd qw(abs_path);

my $ROOT = abs_path(dirname(__FILE__) . '/../../..');
my ($OUT) = map { $ARGV[$_ + 1] } grep { $ARGV[$_] eq '--out' } 0 .. $#ARGV;
$OUT //= "$ROOT/50_ENGINEERING/55_Implementation_Specs/_wip/Lionheart/arc0009";

# ---------------------------------------------------------------- shared pieces
my $MARK  = "not HasPassive('ARCANA_IS_CARD', context.Source)";            # the mod's card marker
sub lvl   { "ClassLevelHigherOrEqualThan($_[0],'Arcana',context.Source)" } # the caster's level, whoever the target is
sub has   { my $n = shift; "HasAnyStatus({" . join(',', map { "'LIONHEART_COURAGE_$_'" } $n .. 7) . "},{},{},context.Source)" }
sub tag   { my ($id, $t, $type) = @_; qq{<LSTag Type="} . ($type // 'Status') . qq{" Tooltip="$id">$t</LSTag>} }
sub rule  { my ($id, $t) = @_; qq{<LSTag Tooltip="$id">$t</LSTag>} }
my @LION   = qw(LIONHEART_LION LIONHEART_LION_4 LIONHEART_LION_8);
my @MAIDEN = qw(LIONHEART_MAIDEN LIONHEART_MAIDEN_4 LIONHEART_MAIDEN_8);
my @WARD   = qw(LIONHEART_VILLAIN_WARDED LIONHEART_VILLAIN_WARDED_4 LIONHEART_VILLAIN_WARDED_8);
sub anyof { my ($ids, $who) = @_; "HasAnyStatus({" . join(',', map { "'$_'" } @$ids) . "},{},{},$who)" }
# the form-switch blocks: the rank is read from the caster's level (ranks at 4 and 8)
sub enter { my $f = shift; my @s = $f eq 'LION' ? @LION : @MAIDEN;
    join ';', "IF(" . lvl(8) . "):ApplyStatus(SELF,$s[2],100,-1)",
              "IF(" . lvl(4) . " and not " . lvl(8) . "):ApplyStatus(SELF,$s[1],100,-1)",
              "IF(not " . lvl(4) . "):ApplyStatus(SELF,$s[0],100,-1)" }
my $ENTER_LION   = enter('LION');
my $ENTER_MAIDEN = enter('MAIDEN');
my $TECH_FLAGS = 'DisableOverhead;DisableCombatlog;DisablePortraitIndicator';

# vanilla animations (Editor/Mods/Shared/Stats/SpellData)
my %ANIM = (
  melee  => '8b8bb757-21ce-4e02-a2f3-97d55cf2f90b,,;6606c30b-be1c-4f17-ae6b-1a591c80b18c,366693ee-d97f-4294-a4dd-a2145ddc4e6a,9f2d32b9-529a-4b75-b3df-6e1ae1395280;f4ac302b-1569-404f-bd52-1fe443e265df,479ee5da-2967-41e1-b7d1-a94e864a5f25,79323098-edb3-4993-ba50-9b5f705e9878;e8a5c57f-855b-4227-acaa-11e8ce8d7d64,b5cb923d-0c08-4c20-89a9-44b9bf98c6cb,6282d127-0c06-4365-9d53-6f32ef350127;7bb52cd4-0b1c-4926-9165-fa92b75876a3,,;2b81c18b-9698-4262-a623-932c2bb1296d,ecbf9949-3b33-432c-b735-e47aaed0924a,e71a7c08-fdc1-4a0b-9a90-1c793c58553c;0b07883a-08b8-43b6-ac18-84dc9e84ff50,,;,,;,,', # Target_MainHandAttack
  shove  => '0319ca29-4024-4649-9278-3c1f20c5f023,,;a71e11ca-95ab-463d-a4bf-fe8094126b61,,;352c3a89-f99c-4472-8424-58c0ffb15e55,,;a57fc614-ed20-4574-936b-bdcc6cebd36a,,;b24b3f23-6d3a-43ce-ae3a-abfb44d26082,,;200ab854-a989-4a6a-8ac9-4b20aecaccda,,;eadedcce-d01b-4fbb-a1ae-d218f13aa5d6,,;,,;,,',                                                                                     # Target_Shove
  pounce => '958dd4d6-3ad3-4f58-a4ae-9499743a6dab,,;,,;d7741bd3-2ec9-41aa-803b-39d2be52aac5,,;78da379c-5535-4a07-b650-b695831bab9a,,;1accbc00-728f-44d4-8926-268944ce5f03,,;,,;27c7e1e3-1d72-4ff7-801d-949535e25308,,;,,;,,',                                                                                                                                                 # Projectile_Pounce_Panther_Summon
  roar   => '5e57443f-284e-47b2-915e-5b6417db269c,,;d8b7f668-db2b-43b0-9707-5da2ed2cf27e,,;7521e279-1bb3-4105-b32d-8206234836a3,,;d172e037-7041-4352-9a20-5f4b185f9ef1,,;5bcdefbb-2194-46c2-ac77-0b2d8472a5f7,,;,,;,,;,,;,,',                                                                                                                                                      # Shout_GoadingRoar_Bear_Summon
  buff   => '355a5479-07c9-4a34-9ab6-3b2669fdd248,,;,,;2ac8ee64-6d74-4cad-a74c-660ef3fc3d06,,;5bf6f6e6-353e-40f9-9a6f-0d6d16e19496,,;1c5627cb-6352-454b-9b84-c5b10ef2d201,,;,,;1cc6ba3b-fa78-48f8-858c-ac4c78fdb8fc,,;,,;,,',                                                                                                                                                       # the mod's Aspect cards
  bolt   => '73afb4e5-8cfe-4479-95cf-16889597fee3,,;7e67bfd0-2fc2-4d10-bed5-cfda9e660de5,,;eb054308-7fce-4b85-bf4c-7a0031fda7ac,,;0b0dc35b-4953-45c0-a9eb-8d3fef5e798a,,;6ec808e1-e128-44ef-9361-a713bf86de8f,,;b2e9c771-3497-444c-b360-23b4441985a1,,;f920a0a6-f257-4ce4-8d17-2dcaa7bb7bbb,,;,,;,,',                                                                                    # the mod's Splinter explosion
);

# ---------------------------------------------------------------- patch builder
my (%body, %loca, @lorder);
sub L { my ($k, $t) = @_; die "loca $k twice\n" if exists $loca{$k}; $loca{$k} = $t; push @lorder, $k; "{{$k}}" }
# ARC-0043: the Owner's Toolkit edits of 2026-12-09 (icons, MemoryCost dropped, Infinity's VFX, the weapon attacks
# written out instead of `using Target_MainHandAttack`). Read from the game by comparing the Toolkit save with the last
# commit; applied on top of what the code above builds. undef removes the field.
my %OWNER = (
    'Arcana_Passive_DrawingSteel' => {
        Icon                       => 'Action_WildShape_Panther',
    },
    'Arcana_Passive_TheGarland_I' => {
        Icon                       => 'PassiveFeature_MagicInitiateDruid',
    },
    'Arcana_Passive_TheGarland_II' => {
        Icon                       => 'PassiveFeature_MagicInitiateDruid',
    },
    'Arcana_Passive_OneBeast' => {
        Icon                       => 'PassiveFeature_GiantKiller',
    },
    'Arcana_Passive_StandBeforeTheBeast' => {
        Icon                       => 'PassiveFeature_Halfling_Brave',
    },
    'Arcana_Passive_TheOrdeal' => {
        Icon                       => 'PassiveFeature_ColossusSlayer',
    },
    'Projectile_Arcana_Created_Spell_PounceShelter_Pounce' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'Shout_Arcana_Created_Spell_RoarSeal_Roar' => {
        Sheathing                  => 'Melee',
    },
    'Shout_Arcana_Created_Spell_Aspect_Infinity' => {
        CastEffect                 => 'b9f53b62-4715-4803-bb6e-0c39d8a53d07',
        CastSound                  => 'Action_Cast_Rage',
        Icon                       => 'Action_Barbarian_Rage_TigerTotem',
        PrepareEffect              => 'f0ca7595-10b1-4914-bdf0-ad6d0d570d88',
        PreviewCursor              => undef,
        Sheathing                  => 'DontChange',
        SpellAnimation             => '50e7cd15-5b95-47e9-b6f8-ed7900d23d9d,,;,,;289b4f53-3ca5-4dff-a1d4-e84a84a283f0,,;772a34bf-06c1-43ee-ae7b-1a1ffd3fef9e,,;03239618-40c7-47ab-a7b4-d2e0b111e5f7,,;,,;bc09e561-370b-4307-88d7-6462b6fbabec,,;,,;,,',
        SpellAnimationIntentType   => 'Aggressive',
        SpellFlags                 => 'IsSpell;HasVerbalComponent;HasSomaticComponent;Temporary',
        SpellSoundMagnitude        => 'Big',
        TargetSound                => 'Action_Impact_Rage_Tiger',
    },
    'Target_Arcana_Drawn_Gen_ClawGrip' => {
        Icon                       => 'Action_Cat_Claws',
    },
    'Target_Arcana_Created_Spell_ClawGrip_Grip' => {
        Icon                       => 'PassiveFeature_GiantsCarryCapacity',
    },
    'Target_Arcana_Created_Spell_ClawGrip_Claw' => {
        AlternativeCastTextEvents  => 'CastOffhand',
        CastEffect                 => '8682067a-e523-40fb-b705-3112083b6b05',
        CycleConditions            => 'Character() and Enemy() and not Dead()',
        DualWieldingSpellAnimation => '8b8bb757-21ce-4e02-a2f3-97d55cf2f90b,,;6606c30b-be1c-4f17-ae6b-1a591c80b18c,,;f4ac302b-1569-404f-bd52-1fe443e265df,,:722df2d7-7898-4b0b-b930-5a850b55ccf0,,;a693a7c3-e7e7-4edb-98dd-db5fd700663f,,;7bb52cd4-0b1c-4926-9165-fa92b75876a3,,;2b81c18b-9698-4262-a623-932c2bb1296d,,;0b07883a-08b8-43b6-ac18-84dc9e84ff50,,;,,;,,',
        DualWieldingUseCosts       => 'BonusActionPoint:1',
        HitAnimationType           => 'PhysicalDamage',
        Icon                       => 'Action_Cat_Claws',
        PreviewCursor              => 'Melee',
        Sheathing                  => 'Melee',
        SpellAnimationIntentType   => 'Aggressive',
        SpellSoundMagnitude        => 'None',
        TargetCeiling              => '0',
        TargetFloor                => '.25',
        TargetRadius               => '.25',
        VerbalIntent               => 'Damage',
        WeaponTypes                => 'Melee',
        using                      => undef,
    },
    'Target_Arcana_Inner_Spell_TurnTheBlow' => {
        Sheathing                  => 'Sheathed',
    },
    'Target_Arcana_Drawn_Gen_PounceShelter' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
        MemoryCost                 => undef,
    },
    'Target_Arcana_Created_Spell_PounceShelter_Shelter' => {
        Icon                       => 'Action_MightyImpel',
    },
    'Target_Arcana_Drawn_Gen_RendThrow' => {
        Icon                       => 'Action_Monster_DisplacerBeast_Displacement',
        MemoryCost                 => undef,
    },
    'Target_Arcana_Created_Spell_RendThrow_Throw' => {
        Sheathing                  => 'Sheathed',
    },
    'Target_Arcana_Created_Spell_RendThrow_Rend' => {
        AlternativeCastTextEvents  => 'CastOffhand',
        CastEffect                 => '8682067a-e523-40fb-b705-3112083b6b05',
        CycleConditions            => 'Character() and Enemy() and not Dead()',
        DualWieldingSpellAnimation => '8b8bb757-21ce-4e02-a2f3-97d55cf2f90b,,;6606c30b-be1c-4f17-ae6b-1a591c80b18c,,;f4ac302b-1569-404f-bd52-1fe443e265df,,:722df2d7-7898-4b0b-b930-5a850b55ccf0,,;a693a7c3-e7e7-4edb-98dd-db5fd700663f,,;7bb52cd4-0b1c-4926-9165-fa92b75876a3,,;2b81c18b-9698-4262-a623-932c2bb1296d,,;0b07883a-08b8-43b6-ac18-84dc9e84ff50,,;,,;,,',
        DualWieldingUseCosts       => 'BonusActionPoint:1',
        HitAnimationType           => 'PhysicalDamage',
        Icon                       => 'Action_Monster_DisplacerBeast_Displacement',
        PreviewCursor              => 'Melee',
        Sheathing                  => 'Melee',
        SpellAnimationIntentType   => 'Aggressive',
        SpellSoundMagnitude        => 'None',
        TargetCeiling              => '0',
        TargetFloor                => '.25',
        TargetRadius               => 'MeleeMainWeaponRange',
        VerbalIntent               => 'Damage',
        WeaponTypes                => 'Melee',
        using                      => undef,
    },
    'Target_Arcana_Drawn_Spell_StrangleTheLion' => {
        Icon                       => 'Spell_Enchantment_DominateBeast',
        MemoryCost                 => undef,
        Sheathing                  => 'Sheathed',
    },
    'Target_Arcana_Drawn_Gen_RoarSeal' => {
        MemoryCost                 => undef,
    },
    'Target_Arcana_Created_Spell_RoarSeal_Seal' => {
        Icon                       => 'Spell_Enchantment_AnimalFriendship',
        Sheathing                  => 'Sheathed',
    },
    'Target_Arcana_Drawn_Gen_FangPalm' => {
        Icon                       => 'Action_Wolf_Bite',
        MemoryCost                 => undef,
    },
    'Target_Arcana_Created_Spell_FangPalm_Palm' => {
        Icon                       => 'Action_Paladin_AbjureEnemy',
        Sheathing                  => 'Sheathed',
    },
    'Target_Arcana_Created_Spell_FangPalm_Fang' => {
        AlternativeCastTextEvents  => 'CastOffhand',
        CastEffect                 => '8682067a-e523-40fb-b705-3112083b6b05',
        CycleConditions            => 'Character() and Enemy() and not Dead()',
        DualWieldingSpellAnimation => '8b8bb757-21ce-4e02-a2f3-97d55cf2f90b,,;6606c30b-be1c-4f17-ae6b-1a591c80b18c,,;f4ac302b-1569-404f-bd52-1fe443e265df,,:722df2d7-7898-4b0b-b930-5a850b55ccf0,,;a693a7c3-e7e7-4edb-98dd-db5fd700663f,,;7bb52cd4-0b1c-4926-9165-fa92b75876a3,,;2b81c18b-9698-4262-a623-932c2bb1296d,,;0b07883a-08b8-43b6-ac18-84dc9e84ff50,,;,,;,,',
        DualWieldingUseCosts       => 'BonusActionPoint:1',
        HitAnimationType           => 'PhysicalDamage',
        Icon                       => 'Action_Wolf_Bite',
        PreviewCursor              => 'Melee',
        Sheathing                  => 'Melee',
        SpellAnimationIntentType   => 'Aggressive',
        SpellSoundMagnitude        => 'None',
        TargetCeiling              => '0',
        TargetFloor                => '.25',
        TargetRadius               => 'MeleeMainWeaponRange',
        VerbalIntent               => 'Damage',
        WeaponTypes                => 'Melee',
        using                      => undef,
    },
    'Target_Arcana_Drawn_Spell_LionsJudgement' => {
        AlternativeCastTextEvents  => 'CastOffhand',
        CastEffect                 => 'bced542c-867a-46e2-a2aa-e652db749c61',
        CastSound                  => 'Spell_Cast_Damage_Radiant_DivineSmite_L1to3',
        CycleConditions            => 'Character() and Enemy() and not Dead()',
        DamageType                 => 'Radiant',
        DualWieldingSpellAnimation => '71369b20-18f1-4d33-89ad-a99b10f0444c,,;48beee2b-7124-4fa1-b820-dab4d89198d4,,;bcecc5ce-e7c9-4391-b4b6-5f93872ba2e6,,;9add032c-e500-4e88-a2ea-ef6c905bd656,,;3b9da8d4-3eff-43bd-9eaa-1c13fba0045e,,;d9feef5a-3726-4e23-95e5-6ec295efdc96,,;0b07883a-08b8-43b6-ac18-84dc9e84ff50,,;,,;,,',
        DualWieldingUseCosts       => 'BonusActionPoint:1',
        HitAnimationType           => 'PhysicalDamage',
        Icon                       => 'Action_Paladin_DivineSmite',
        MemoryCost                 => undef,
        PrepareEffect              => '3dd8cb62-d04e-449c-bd94-ed59f472ec5a',
        PrepareSound               => 'Spell_Prepare_PaladinBuff_L1to3',
        PreviewCursor              => 'Melee',
        Sheathing                  => 'Melee',
        SpellAnimation             => '71369b20-18f1-4d33-89ad-a99b10f0444c,,;48beee2b-7124-4fa1-b820-dab4d89198d4,,;bcecc5ce-e7c9-4391-b4b6-5f93872ba2e6,,;9add032c-e500-4e88-a2ea-ef6c905bd656,,;3b9da8d4-3eff-43bd-9eaa-1c13fba0045e,,;d9feef5a-3726-4e23-95e5-6ec295efdc96,,;0b07883a-08b8-43b6-ac18-84dc9e84ff50,,;,,;,,',
        SpellAnimationIntentType   => 'Aggressive',
        SpellSoundMagnitude        => 'Big',
        TargetCeiling              => '0',
        TargetEffect               => '3a1161a5-ecfe-40f1-ac2a-c75a5e4d147e',
        TargetFloor                => '.25',
        TargetRadius               => 'MeleeMainWeaponRange',
        TargetSound                => 'Spell_Impact_Damage_Radiant_DivineSmite_L1to3',
        VerbalIntent               => 'Damage',
        WeaponTypes                => 'Melee',
        using                      => undef,
    },
    'LIONHEART_MAIDEN' => {
        Icon                       => 'Action_Monster_Dryad_FallenLover',
    },
    'LIONHEART_MAIDEN_4' => {
        Icon                       => 'Action_Monster_Dryad_FallenLover',
    },
    'LIONHEART_MAIDEN_8' => {
        Icon                       => 'Action_Monster_Dryad_FallenLover',
    },
    'LIONHEART_LION' => {
        Icon                       => 'Action_Ranger_RangersCompanion_Wolf',
    },
    'LIONHEART_LION_4' => {
        Icon                       => 'Action_Ranger_RangersCompanion_Wolf',
    },
    'LIONHEART_LION_8' => {
        Icon                       => 'Action_Ranger_RangersCompanion_Wolf',
    },
    'LIONHEART_GRIPPED' => {
        Icon                       => 'PassiveFeature_GiantsCarryCapacity',
    },
    'LIONHEART_VILLAIN' => {
        Icon                       => 'Action_Fighter_KnowYourEnemy',
    },
    'LIONHEART_SHELTER_STRIDE' => {
        Icon                       => 'Spell_Transmutation_Longstrider',
    },
    'LIONHEART_POUNCE' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'LIONHEART_POUNCE_2' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'LIONHEART_POUNCE_3' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'LIONHEART_POUNCE_4' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'LIONHEART_POUNCE_5' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'LIONHEART_POUNCE_6' => {
        Icon                       => 'Action_Monster_Minotaur_Jump',
    },
    'LIONHEART_SEALED' => {
        Icon                       => 'Spell_Enchantment_AnimalFriendship',
    },
    'LIONHEART_CLOSED_JAWS' => {
        Icon                       => 'Action_Paladin_AbjureEnemy',
    },
    'LIONHEART_VILLAIN_WARDED' => {
        Icon                       => 'Action_ChampionChallenge',
    },
    'LIONHEART_VILLAIN_WARDED_4' => {
        Icon                       => 'Action_ChampionChallenge',
    },
    'LIONHEART_VILLAIN_WARDED_8' => {
        Icon                       => 'Action_ChampionChallenge',
    },
    'LIONHEART_INFINITY' => {
        Icon                       => 'Action_Barbarian_Rage_TigerTotem',
    },
);
my %SAME = (SpellAnimationIntentType => 'AnimationIntentType', AnimationIntentType => 'SpellAnimationIntentType',
            MemoryCost => 'SpellPrepareCost', WeaponTypes => 'WeaponType');
sub owner { my ($name, @kv) = @_; my $o = $OWNER{$name} or return @kv; my (@r, %done);
    while (my ($k, $v) = splice @kv, 0, 2) {
        my $m = exists $o->{$k} ? $k : exists $o->{ $SAME{$k} // '' } ? $SAME{$k} : undef;
        if (defined $m) { $done{$m} = 1; push @r, $m, $o->{$m} if defined $o->{$m} } else { push @r, $k, $v } }
    for my $k (sort keys %$o) { push @r, $k, $o->{$k} if !$done{$k} && defined $o->{$k} }
    @r }
sub entry {
    my ($name, $type, @kv) = @_;
    @kv = owner($name, @kv);
    my $s = qq{new entry "$name"\ntype "$type"\n};
    while (my ($k, $v) = splice @kv, 0, 2) {
        next unless defined $v;
        next if $k eq q{StatusGroups} && $type eq q{PassiveData};   # passives have no StatusGroups field
        if ($k eq 'using') { $s .= qq{using "$v"\n}; next }
        die "$name: double quote in $k\n" if $v =~ /"/;
        $s .= qq{data "$k" "$v"\n} }
    "$s\n";
}
my ($cur, %secs);
sub file { my ($p, $f, $sec) = @_; $body{$p} .= "\n\@file $f\n\@section $sec\n\n" }
sub add  { my ($p, $e) = @_; $body{$p} .= $e }
my %PL;   # patch -> its loca keys
sub own  { my ($p, @k) = @_; push @{ $PL{$p} }, @k }

# ================================================================= 10 · the engine (features 1-3)
my $P = '10_engine';
my $loca_mark = scalar @lorder;
# dividers: new sections after the Kingmaker's
file($P, 'Passive', 'KINGMAKER PASSIVES');        add($P, entry('LIONHEART PASSIVES', 'PassiveData'));
file($P, 'Status_BOOST', 'KINGMAKER STATUS');     add($P, entry('LIONHEART STATUS', 'StatusData', StatusType => 'BOOST'));
file($P, 'Spell_Target', 'Target_KINGMAKER SPELL');        add($P, entry('Target_LIONHEART SPELLS', 'SpellData', SpellType => 'Target'));
file($P, 'Spell_Shout', 'Shout_KINGMAKER SPELLS');         add($P, entry('Shout_LIONHEART SPELLS', 'SpellData', SpellType => 'Shout'));
file($P, 'Spell_Projectile', 'Projectile_KINGMAKER SPELLS'); add($P, entry('Projectile_LIONHEART SPELLS', 'SpellData', SpellType => 'Projectile'));
file($P, 'Interrupt', 'KINGMAKER INTERRUPTS');    add($P, entry('LIONHEART INTERRUPTS', 'InterruptData'));
file($P, 'Status_DOWNED', 'PALERIDER DOWNED STATUS'); add($P, entry('LIONHEART DOWNED STATUS', 'StatusData', StatusType => 'DOWNED'));

my $T_VILLAIN = tag('LIONHEART_VILLAIN', 'Villain');
my $T_COURAGE = tag('LIONHEART_COURAGE_1', 'Courage');
my $T_LION    = tag('LIONHEART_LION', 'Lion');
my $T_MAIDEN  = tag('LIONHEART_MAIDEN', 'Maiden');

file($P, 'Status_BOOST', 'LIONHEART STATUS');
# 1 · the Villain: no boosts of its own, the forms read it; the Lionheart is the source (Osiris applies it)
add($P, entry('LIONHEART_VILLAIN', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_VILLAIN_NAME => 'Villain'),
    Description => L(LH_VILLAIN_DESC => "Marked as the greatest beast on the field. The Lionheart who marked it gains $T_COURAGE by standing before it."),
    Icon => 'Spell_Divination_HuntersMark', StackId => 'LIONHEART_VILLAIN', StackType => 'Ignore',
    StatusPropertyFlags => 'ForceOverhead', StatusGroups => 'SG_RemoveOnRespec'));
# 2 · Courage: the ledger is DB_ARCANA_Lionheart_Courage (Osiris); these only show it, one at a time
my $cd = L(LH_COURAGE_DESC => "Courage earned by standing before the $T_VILLAIN. Lion and Maiden cards spend it to strengthen their effects.<br><br>Halved when the Villain changes.");
for my $n (1 .. 7) {
    add($P, entry("LIONHEART_COURAGE_$n", 'StatusData', StatusType => 'BOOST',
        DisplayName => L("LH_COURAGE_${n}_NAME" => "Courage ($n)"), Description => $cd,
        Icon => 'Spell_Enchantment_Heroism', StackId => 'LIONHEART_COURAGE', StackType => 'Overwrite',
        StatusPropertyFlags => 'ForceOverhead;IgnoreResting', StatusGroups => 'SG_RemoveOnRespec'));
}
# techs: each one is a message to ARCANA_Lionheart_Courage (StatusApplied), duration 0
my $tn = L(LH_COURAGE_TECH_NAME => 'Courage');
for my $t (qw(GAIN SPEND_1 SPEND_2 SPEND_3 SPEND_5 SPEND_ALL FILL)) {
    add($P, entry("LIONHEART_COURAGE_${t}_TECH", 'StatusData', StatusType => 'BOOST', DisplayName => $tn,
        Icon => 'Spell_Enchantment_Heroism', StackId => "LIONHEART_COURAGE_${t}_TECH", StackType => 'Additive',
        StatusPropertyFlags => $TECH_FLAGS));
}
# 3 · the forms: three ranks each (levels 1 / 4 / 8), one StackId per form; each removes the other unless Infinity
my @DIE = qw(1d4 1d6 1d8); my @RED = (2, 3, 4); my @LAC = (1, 1, 2);
my $ld = L(LH_LION_DESC => "Steel drawn against the beast. Weapon hits against your $T_VILLAIN deal an additional [1], and damage from weapon attacks and thrown objects is reduced by [2].");
my $md = L(LH_MAIDEN_DESC => 'Hands open, the beast held at bay. Without armour, your ' . rule('ArmourClass', 'Armour Class') . ' is 10 + your Dexterity modifier + your Strength modifier; in armour it increases by [1].<br><br>' . "Your $T_VILLAIN has a [2] penalty to " . rule('AttackRoll', 'Attack Rolls') . ' against anyone but you.');
my $ln = L(LH_LION_NAME => 'Lion'); my $mn = L(LH_MAIDEN_NAME => 'Maiden');
my $not_inf = "IF(not HasStatus('LIONHEART_INFINITY')):";
for my $r (0 .. 2) {
    add($P, entry($LION[$r], 'StatusData', StatusType => 'BOOST', DisplayName => $ln, Description => $ld,
        DescriptionParams => "$DIE[$r];$RED[$r]", Icon => 'Action_Barbarian_Rage',
        StackId => 'LIONHEART_LION', StackType => 'Overwrite', StackPriority => $r + 1,
        Boosts => "IF(HasStatus('LIONHEART_VILLAIN',context.Target,context.Source) and IsWeaponAttack() and HasDamageEffectFlag(DamageFlags.Hit)):CharacterWeaponDamage($DIE[$r]);IF(IsWeaponAttack() or SpellTypeIs(SpellType.Throw)):DamageReduction(All,Flat,$RED[$r])",
        # ARC-0042 N5: a throw is a RangedUnarmedAttack with SpellType Throw (vanilla IsThrowAttackRoll), not a weapon attack
        OnApplyFunctors => "IF(HasPassive('Arcana_Passive_TheGarland_I')):ApplyStatus(LIONHEART_UNBOWED,100,-1);" . join(';', map { "${not_inf}RemoveStatus($_)" } @MAIDEN),
        # ARC-0040 F4: a rank change keeps a Lion on, so Unbowed stays; Infinity or the fight ending takes it
        OnRemoveFunctors => 'IF(not HasAnyStatus({' . join(',', map { "'$_'" } @LION) . '})):RemoveStatus(LIONHEART_UNBOWED)',
        StatusPropertyFlags => 'ForceOverhead;IgnoreResting', StatusGroups => 'SG_RemoveOnRespec'));
}
for my $r (0 .. 2) {
    my $aura = $r ? "IF(HasPassive('Arcana_Passive_TheGarland_II')):ApplyStatus(LIONHEART_GARLAND_AURA,100,-1);" : '';
    add($P, entry($MAIDEN[$r], 'StatusData', StatusType => 'BOOST', DisplayName => $mn, Description => $md,
        DescriptionParams => "$LAC[$r];$DIE[$r]", Icon => 'Spell_Abjuration_ShieldOfFaith',
        StackId => 'LIONHEART_MAIDEN', StackType => 'Overwrite', StackPriority => $r + 1,
        Boosts => "IF(not WearingArmor(context.Source)):ACOverrideFormula(10,true,Dexterity,Strength);IF(WearingArmor(context.Source)):AC($LAC[$r])",
        OnApplyFunctors => $aura . join(';', map { "${not_inf}RemoveStatus($_)" } @LION) . ";${not_inf}RemoveStatus(LIONHEART_UNBOWED)",
        ($r ? (OnRemoveFunctors => 'RemoveStatus(LIONHEART_GARLAND_AURA)') : ()),
        Sheathing => 'Sheathed',
        StatusPropertyFlags => 'ForceOverhead;IgnoreResting', StatusGroups => 'SG_RemoveOnRespec'));
}
# the Maiden's penalty lives on the Villain (Osiris applies it while the Lionheart is in the Maiden)
my $wd = L(LH_WARDED_DESC => 'Held at bay by the Lionheart. Has a [1] penalty to ' . rule('AttackRoll', 'Attack Rolls') . ' against anyone but the Lionheart.');
my $wn = L(LH_WARDED_NAME => 'Held at Bay');
for my $r (0 .. 2) {
    add($P, entry($WARD[$r], 'StatusData', StatusType => 'BOOST', DisplayName => $wn, Description => $wd,
        DescriptionParams => $DIE[$r], Icon => 'Spell_Enchantment_Bane',
        StackId => 'LIONHEART_VILLAIN_WARDED', StackType => 'Overwrite', StackPriority => $r + 1,
        Boosts => 'IF(not ' . anyof([@MAIDEN, @LION], 'context.Target') . "):RollBonus(Attack,-$DIE[$r])",
        StatusGroups => 'SG_RemoveOnRespec'));
}
file($P, 'Passive', 'LIONHEART PASSIVES');
add($P, entry('Arcana_Passive_StandBeforeTheBeast', 'PassiveData',
    DisplayName => L(LH_SBTB_NAME => 'Stand Before the Beast'),
    Description => L(LH_SBTB_DESC => "When your first turn in combat begins, the enemy with the highest maximum hit points becomes your $T_VILLAIN. When it dies or leaves the fight, the next one takes its place.<br><br>Gain 1 $T_COURAGE when you end your turn within [1] of your Villain, and 1 each time it makes an " . rule('AttackRoll', 'Attack Roll') . " against you. You can hold up to 3 Courage.<br><br>Every fight begins with you in the $T_MAIDEN."),
    DescriptionParams => 'Distance(3)', Icon => 'Spell_Divination_HuntersMark', Properties => 'Highlighted',
    # OnAttacked: context.Source is the attacker, context.Target this Lionheart; SWAP is the attacker (vanilla HolyRebuke)
    StatsFunctorContext => 'OnAttacked;OnCombatStarted',
    Conditions => "(context.HasContextFlag(StatsFunctorContext.OnAttacked) and IsAttack() and HasStatus('LIONHEART_VILLAIN',context.Source,context.Target)) or context.HasContextFlag(StatsFunctorContext.OnCombatStarted)",
    StatsFunctors => "IF(context.HasContextFlag(StatsFunctorContext.OnAttacked)):ApplyStatus(SWAP,LIONHEART_COURAGE_GAIN_TECH,100,0);"
        . join(';', map { "IF(context.HasContextFlag(StatsFunctorContext.OnCombatStarted) and " . substr($_, 3) } split /;/, $ENTER_MAIDEN),
    StatusGroups => 'SG_RemoveOnRespec'));
add($P, entry('Arcana_Passive_DrawingSteel', 'PassiveData',
    DisplayName => L(LH_DS_NAME => 'Drawing Steel'),
    Description => L(LH_DS_DESC => "Attacking with a weapon puts you in the $T_LION. Lion cards also put you in the Lion, and Maiden cards in the $T_MAIDEN. You are in one form at a time.<br><br>Both forms grow stronger at levels 4 and 8."),
    Icon => 'Action_Barbarian_Rage', Properties => 'Highlighted',
    StatsFunctorContext => 'OnAttack', Conditions => 'IsWeaponAttack()', StatsFunctors => $ENTER_LION,
    StatusGroups => 'SG_RemoveOnRespec'));
# ARC-0042: One Beast (level 1, the drawback). No boost halves the damage a creature DEALS, so the halving sits on
# the targets: an 18 m aura puts a hidden status on every other character, and that status halves damage taken from
# a Lionheart unless its owner is a Villain. On damage taken, context.Source is the attacker and context.Target the
# status's owner (as OnAttacked above) -- probe P22; plan B swaps the two.
add($P, entry('Arcana_Passive_OneBeast', 'PassiveData',
    DisplayName => L(LH_ONEBEAST_NAME => 'One Beast'),
    Description => L(LH_ONEBEAST_DESC => "Your heart is set on the beast. Damage you deal to anyone but your $T_VILLAIN is halved."),
    Icon => 'Spell_Enchantment_Bane', Properties => 'Highlighted',
    StatsFunctorContext => 'OnCombatStarted', StatsFunctors => 'ApplyStatus(SELF,LIONHEART_ONE_BEAST_AURA,100,-1)',
    StatusGroups => 'SG_RemoveOnRespec'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_ONE_BEAST_AURA', 'StatusData', StatusType => 'BOOST', DisplayName => '{{LH_ONEBEAST_NAME}}',
    Icon => 'Spell_Enchantment_Bane', StackId => 'LIONHEART_ONE_BEAST_AURA', StackType => 'Overwrite', AuraRadius => '18',
    AuraStatuses => 'TARGET:IF(Character() and not Self()):ApplyStatus(LIONHEART_ONE_BEAST)',
    StatusPropertyFlags => "$TECH_FLAGS;IgnoreResting", StatusGroups => 'SG_RemoveOnRespec'));
add($P, entry('LIONHEART_ONE_BEAST', 'StatusData', StatusType => 'BOOST', DisplayName => '{{LH_ONEBEAST_NAME}}',
    Icon => 'Spell_Enchantment_Bane', StackId => 'LIONHEART_ONE_BEAST', StackType => 'Overwrite',
    Boosts => "IF(HasPassive('Arcana_Passive_OneBeast',context.Source) and not HasStatus('LIONHEART_VILLAIN',context.Target)):DamageReduction(All,Half)",
    StatusPropertyFlags => $TECH_FLAGS));
own($P, @lorder[$loca_mark .. $#lorder]);

# ================================================================= 20 · levels 1-2 (features 4-7)
$P = '20_level1_2'; $loca_mark = scalar @lorder;
# 4 · The Garland I
file($P, 'Passive', 'LIONHEART PASSIVES');
my $inlion = anyof(\@LION, 'context.Source');
add($P, entry('Arcana_Passive_TheGarland_I', 'PassiveData',
    DisplayName => L(LH_GARLAND1_NAME => 'The Garland I'),
    Description => L(LH_GARLAND1_DESC => "Unbowed: in the $T_LION, you can't be knocked " . tag('PRONE', 'Prone') . " or shoved.<br><br>Turn the Blow: in the $T_MAIDEN, when an enemy within [1] makes an " . rule('AttackRoll', 'Attack Roll') . ' against an ally, you can use your reaction to push it away.'),
    DescriptionParams => 'Distance(1.5)', Icon => 'Spell_Abjuration_ShieldOfFaith', Properties => 'Highlighted',
    # ARC-0040 F4: Unbowed is LIONHEART_UNBOWED, which the Lion applies (a Boost IF on the form did not hold, L2.1)
    Boosts => 'UnlockInterrupt(Interrupt_Arcana_Inner_Reaction_TurnTheBlow)',
    StatusGroups => 'SG_RemoveOnRespec'));
file($P, 'Interrupt', 'LIONHEART INTERRUPTS');
# the Kingmaker's Foreseen shape; the distance test is vanilla Interrupt_MageSlayer's
add($P, entry('Interrupt_Arcana_Inner_Reaction_TurnTheBlow', 'InterruptData',
    DisplayName => L(LH_TTB_NAME => 'Turn the Blow'),
    Description => L(LH_TTB_DESC => 'Push an enemy within [1] away as it attacks an ally. The attack still happens.'),
    DescriptionParams => 'Distance(1.5)', Icon => 'Action_Shove',
    InterruptContext => 'OnPostRoll', InterruptContextScope => 'Nearby', Container => 'YesNoDecision',
    Conditions => 'IsAbleToReact(context.Observer) and Enemy(context.Source,context.Observer) and HasInterruptedAttack() and Ally(context.Target,context.Observer) and not Self(context.Target,context.Observer) and not DistanceToEntityGreaterThan(1.5, context.ObserverPosition, context.Source) and ' . anyof(\@MAIDEN, 'context.Observer') . ' and not AnyEntityIsItem()',
    # ARC-0040 F5: a Force on OBSERVER_SOURCE did not push (L2.4), so the interrupt casts a spell. ARC-0042 N4: with
    # SWAP (vanilla Riposte, where the defender reacts) the attacked ally cast it; OBSERVER_SOURCE = the Lionheart
    # casts at the attacker (probe P19; plan B: SWAP)
    Properties => 'UseSpell(OBSERVER_SOURCE,Target_Arcana_Inner_Spell_TurnTheBlow,true,true,true)',
    Cost => 'ReactionActionPoint:1', InterruptDefaultValue => 'Ask;Enabled'));
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
add($P, entry('Target_Arcana_Inner_Spell_TurnTheBlow', 'SpellData', SpellType => 'Target', Level => 0, SpellSchool => 'Evocation',
    TargetRadius => '3', TargetConditions => 'Character() and not Self() and not Dead()',
    SpellProperties => 'Force(1.5,OriginToEntity,Aggressive)', Icon => 'Action_Shove',
    DisplayName => '{{LH_TTB_NAME}}', Description => '{{LH_TTB_DESC}}', DescriptionParams => 'Distance(1.5)',
    CastTextEvent => 'Cast', SpellAnimation => $ANIM{shove}, SpellAnimationIntentType => 'Aggressive',
    SpellFlags => 'IsMelee;IsHarmful', HitAnimationType => 'PhysicalDamage'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_UNBOWED', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_UNBOWED_NAME => 'Unbowed'), Description => L(LH_UNBOWED_DESC => "In the $T_LION, you can't be knocked " . tag('PRONE', 'Prone') . ' or shoved.'),
    StackId => 'LIONHEART_UNBOWED', StackType => 'Overwrite', Boosts => 'StatusImmunity(SG_Prone);Tag(CANT_SHOVE_THROW)',
    StatusPropertyFlags => "IgnoreResting;$TECH_FLAGS", StatusGroups => 'SG_RemoveOnRespec'));

# 5 · Claw / Grip (cantrip)
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
my $CG = 'Target_Arcana_Drawn_Gen_ClawGrip';
add($P, entry($CG, 'SpellData', SpellType => 'Target', Level => 0, SpellSchool => 'Evocation',
    ContainerSpells => 'Target_Arcana_Created_Spell_ClawGrip_Claw;Target_Arcana_Created_Spell_ClawGrip_Grip',
    TargetRadius => '1.5', TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    Icon => 'Action_PushingAttack_Melee', DisplayName => L(LH_CLAWGRIP_NAME => 'Claw / Grip'),
    Description => L(LH_CLAWGRIP_DESC => "Strike with the Lion's weapon, or seize with the Maiden's bare hands."),
    CastTextEvent => 'Cast', CycleConditions => 'Enemy() and not Dead()', UseCosts => 'ActionPoint:1',
    SpellAnimation => $ANIM{shove}, SpellStyleGroup => 'Class', SpellFlags => 'IsMelee;IsHarmful;IsLinkedSpellContainer',
    Sheathing => 'DontChange'));
add($P, entry('Target_Arcana_Created_Spell_ClawGrip_Claw', 'SpellData', SpellType => 'Target', using => 'Target_MainHandAttack',
    Level => 0, SpellContainerID => $CG,
    SpellRoll => 'Attack(AttackType.MeleeWeaponAttack)',
    SpellSuccess => 'DealDamage(MainMeleeWeapon, MainMeleeWeaponDamageType);Force(1.5,OriginToEntity,Aggressive);ExecuteWeaponFunctors(MainHand)',
    SpellProperties => '', TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    Icon => 'Action_PushingAttack_Melee', DisplayName => L(LH_CLAW_NAME => "Lion's Claw"),
    Description => L(LH_CLAW_DESC => 'Strike with your weapon and shove the target [1] away.'), DescriptionParams => 'Distance(1.5)',
    TooltipDamageList => 'DealDamage(MainMeleeWeapon, MainMeleeWeaponDamageType)', TooltipAttackSave => 'MeleeWeaponAttack',
    CastTextEvent => 'Cast', UseCosts => 'ActionPoint:1', SpellAnimation => $ANIM{melee},
    SpellFlags => 'IsAttack;IsMelee;IsHarmful'));
my $grip = join ';', "IF(not " . lvl(5) . "):DealDamage(StrengthModifier,Bludgeoning,Magical)",
    "IF(" . lvl(5) . " and not " . lvl(10) . "):DealDamage(StrengthModifier*2,Bludgeoning,Magical)",
    "IF(" . lvl(10) . "):DealDamage(StrengthModifier*3,Bludgeoning,Magical)", 'ApplyStatus(LIONHEART_GRIPPED,100,1)';
add($P, entry('Target_Arcana_Created_Spell_ClawGrip_Grip', 'SpellData', SpellType => 'Target', using => $CG,
    SpellContainerID => $CG, ContainerSpells => '',
    SpellRoll => 'not SavingThrow(Ability.Strength, SourceSpellDC())', SpellSuccess => $grip, SpellFail => '',
    SpellProperties => $ENTER_MAIDEN,
    Icon => 'Spell_Enchantment_HoldPerson', DisplayName => L(LH_GRIP_NAME => "Maiden's Grip"),
    Description => L(LH_GRIP_DESC => 'Seize a creature with your bare hands. It takes damage equal to your Strength modifier and is ' . tag('LIONHEART_GRIPPED', 'Gripped') . ', unable to move until its next turn.<br><br>The damage doubles at level 5 and triples at level 10.'),
    # ARC-0042 N6: no TooltipDamageList (it can't follow the level; the description says it); bare hands (Owner's edit)
    TooltipAttackSave => 'Strength',
    TooltipStatusApply => 'ApplyStatus(LIONHEART_GRIPPED,100,1)', SpellFlags => 'IsSpell;IsMelee;IsHarmful',
    Sheathing => 'Sheathed'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_GRIPPED', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_GRIPPED_NAME => 'Gripped'), Description => L(LH_GRIPPED_DESC => 'Held fast in the Lionheart\'s hands. Can\'t move.'),
    Icon => 'Spell_Enchantment_HoldPerson', StackId => 'LIONHEART_GRIPPED', TickType => 'EndTurn',
    Boosts => 'ActionResourceMultiplier(Movement,0,0)', StatusGroups => 'SG_Condition'));

# 6 · Pounce / Shelter (level 1, bonus action); variants _2-_6 by gen_upcast_variants.pl, per-slot fields in 90_
my $PS = 'Target_Arcana_Drawn_Gen_PounceShelter';
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
add($P, entry($PS, 'SpellData', SpellType => 'Target', Level => 1, SpellSchool => 'Transmutation',
    ContainerSpells => 'Projectile_Arcana_Created_Spell_PounceShelter_Pounce;Target_Arcana_Created_Spell_PounceShelter_Shelter',
    TargetRadius => '9', TargetConditions => "not Dead() and $MARK",
    Icon => 'Action_Jump', DisplayName => L(LH_PS_NAME => 'Pounce / Shelter'),
    Description => L(LH_PS_DESC => "Leap at the beast as the Lion, or move an ally out of harm's way as the Maiden."),
    CastTextEvent => 'Cast', UseCosts => 'BonusActionPoint:1;SpellSlotsGroup:1:1:1', SpellAnimation => $ANIM{pounce},
    SpellStyleGroup => 'Class', SpellFlags => 'IsLinkedSpellContainer', MemoryCost => 1));
add($P, entry('Target_Arcana_Created_Spell_PounceShelter_Shelter', 'SpellData', SpellType => 'Target', using => $PS,
    SpellContainerID => $PS, ContainerSpells => '', TargetRadius => '1.5',
    TargetConditions => "Character() and Ally() and not Self() and not Dead() and $MARK",
    # ARC-0042: the Owner turned the push into a pull (a negative Force draws the ally past you, behind you).
    # ARC-0043: the movement goes to the pulled ally, not the Lionheart (Owner, 2026-12-09).
    SpellProperties => "Force(-5,OriginToEntity,Friendly);ApplyStatus(LIONHEART_SHELTER_STRIDE,100,1);$ENTER_MAIDEN",
    Icon => 'Spell_Abjuration_ShieldOfFaith', DisplayName => L(LH_SHELTER_NAME => "Maiden's Shelter"),
    Description => L(LH_SHELTER_DESC => "Pull an adjacent ally [1] behind you, out of harm's way. Their movement speed increases by [2] until the end of their next turn."),
    DescriptionParams => 'Distance(5);Distance(9)', SpellAnimation => $ANIM{shove}, SpellFlags => 'IsSpell;IsMelee'));
file($P, 'Spell_Projectile', 'Projectile_LIONHEART SPELLS');
# vanilla Projectile_Pounce_Panther_Summon: a Projectile_Jump with SpellJumpType Pounce that can land on a character
add($P, entry('Projectile_Arcana_Created_Spell_PounceShelter_Pounce', 'SpellData', SpellType => 'Projectile', using => 'Projectile_Jump',
    Level => 1, SpellContainerID => $PS, TargetRadius => '9', Cooldown => 'OncePerTurn',
    TargetConditions => "Character() and Enemy() and not Dead() and $MARK",
    SpellProperties => "ApplyStatus(SELF,LIONHEART_POUNCE,100,1);$ENTER_LION",
    Icon => 'Action_Jump', DisplayName => L(LH_POUNCE_NAME => "Lion's Pounce"),
    Description => L(LH_POUNCE_DESC => 'Leap at an enemy. Your next weapon hit this turn deals an additional [1].'),
    DescriptionParams => '1d6', CastTextEvent => 'Cast', UseCosts => 'BonusActionPoint:1;SpellSlotsGroup:1:1:1',
    SpellAnimation => $ANIM{pounce}, SpellFlags => 'IsJump;IgnoreVisionBlock;IsHarmful;IgnoreAoO', SpellJumpType => 'Pounce',
    AnimationIntentType => 'Aggressive'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
my $pd = L(LH_POUNCE_STATUS_DESC => 'The next weapon hit this turn deals an additional [1].');
my $pn = L(LH_POUNCE_STATUS_NAME => 'Pounce');
for my $s (1 .. 6) {
    my $d = $s . 'd6';
    add($P, entry($s == 1 ? 'LIONHEART_POUNCE' : "LIONHEART_POUNCE_$s", 'StatusData', StatusType => 'BOOST',
        DisplayName => $pn, Description => $pd, DescriptionParams => $d, Icon => 'Action_Jump',
        StackId => 'LIONHEART_POUNCE', StackType => 'Overwrite', StackPriority => $s, TickType => 'EndTurn',
        Boosts => "IF(IsWeaponAttack() and HasDamageEffectFlag(DamageFlags.Hit)):CharacterWeaponDamage($d)",
        RemoveEvents => 'OnAttack', RemoveConditions => 'IsWeaponAttack()'));
}
# ARC-0041: Shelter's movement (ARC-0043: on the pulled ally; EndTurn with 1 turn = until the end of the ally's next turn). A Boost raises the movement left (vanilla DASH, Mobile); RestoreResource only refills.
add($P, entry('LIONHEART_SHELTER_STRIDE', 'StatusData', StatusType => 'BOOST',
    DisplayName => '{{LH_SHELTER_NAME}}', Description => L(LH_SHELTER_STRIDE_DESC => 'Movement speed increased by [1].'),
    DescriptionParams => 'Distance(9)', Icon => 'Spell_Abjuration_ShieldOfFaith',
    StackId => 'LIONHEART_SHELTER_STRIDE', StackType => 'Overwrite', TickType => 'EndTurn',
    Boosts => 'ActionResource(Movement,9,0)'));

# 7 · Rend / Throw (level 1, action, price 2) and the Throw's landing (LH80, P10)
my $RT = 'Target_Arcana_Drawn_Gen_RendThrow';
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
add($P, entry($RT, 'SpellData', SpellType => 'Target', Level => 1, SpellSchool => 'Evocation',
    ContainerSpells => 'Target_Arcana_Created_Spell_RendThrow_Rend;Target_Arcana_Created_Spell_RendThrow_Throw',
    TargetRadius => '1.5', TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    Icon => 'Action_PushingAttack_Melee', DisplayName => L(LH_RT_NAME => 'Rend / Throw'),
    Description => L(LH_RT_DESC => "Wound the beast as the Lion, or put it on the ground as the Maiden. Both spend 2 $T_COURAGE if you have it, for a stronger effect."),
    CastTextEvent => 'Cast', CycleConditions => 'Enemy() and not Dead()', UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:1',
    SpellAnimation => $ANIM{shove}, SpellStyleGroup => 'Class', SpellFlags => 'IsMelee;IsHarmful;IsLinkedSpellContainer', MemoryCost => 1));
my $spend2 = 'IF(' . has(2) . '):ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_2_TECH,100,0)';
add($P, entry('Target_Arcana_Created_Spell_RendThrow_Rend', 'SpellData', SpellType => 'Target', using => 'Target_MainHandAttack',
    Level => 1, SpellContainerID => $RT, UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:1',
    TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    SpellRoll => 'Attack(AttackType.MeleeWeaponAttack)',
    SpellSuccess => rend_success('1d8'), SpellProperties => $spend2,
    Icon => 'Action_PushingAttack_Melee', DisplayName => L(LH_REND_NAME => "Lion's Rend"),
    Description => L(LH_REND_DESC => "Tear into the target with your weapon. With 2 $T_COURAGE, it is also " . tag('BLEEDING', 'Bleeding') . '.'),
    TooltipDamageList => 'DealDamage(MainMeleeWeapon+1d8, MainMeleeWeaponDamageType)', TooltipAttackSave => 'MeleeWeaponAttack',
    TooltipStatusApply => 'ApplyStatus(BLEEDING,100,2)', CastTextEvent => 'Cast', SpellAnimation => $ANIM{melee},
    SpellFlags => 'IsAttack;IsMelee;IsHarmful;IsSpell'));
add($P, entry('Target_Arcana_Created_Spell_RendThrow_Throw', 'SpellData', SpellType => 'Target', using => $RT,
    SpellContainerID => $RT, ContainerSpells => '',
    TargetConditions => "Character() and not Self() and not Dead() and TargetSizeEqualOrSmaller(Size.Large) and CanShoveWeight() and IsMovable() and not Tagged('CANT_SHOVE_THROW') and $MARK",
    SpellRoll => 'not SavingThrow(Ability.Strength, SourceSpellDC())',
    SpellSuccess => throw_success(1), SpellFail => throw_fail(1), SpellProperties => "$spend2;$ENTER_MAIDEN",
    Icon => 'Action_Shove', DisplayName => L(LH_THROW_NAME => "Maiden's Throw"),
    Description => L(LH_THROW_DESC => 'Hurl a creature up to Large size [1] away, knocking it ' . tag('PRONE', 'Prone') . ". A creature where it lands must also make the save or be knocked Prone and take the same damage. With 2 $T_COURAGE, it flies [2] farther and takes [3] more."),
    DescriptionParams => 'Distance(4.5);Distance(3);DealDamage(2d4,Bludgeoning)',
    TooltipDamageList => 'DealDamage(StrengthModifier,Bludgeoning)', TooltipAttackSave => 'Strength',
    TooltipStatusApply => 'ApplyStatus(PRONE,100,1)', SpellFlags => 'IsSpell;IsMelee;IsHarmful;AddFallDamageOnLand'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_THROWN_TECH', 'StatusData', StatusType => 'BOOST', DisplayName => L(LH_THROWN_NAME => 'Thrown'),
    Icon => 'Action_Shove', StackId => 'LIONHEART_THROWN_TECH', StatusPropertyFlags => $TECH_FLAGS));
file($P, 'Spell_Projectile', 'Projectile_LIONHEART SPELLS');
# cast by Osiris (CreateExplosionAtPosition) where the thrown creature lies; the Splinter explosion's shape
my $land_n = L(LH_LANDING_NAME => "Maiden's Throw");
for my $s (1 .. 6) {
    my $k = $s == 1 ? 'StrengthModifier' : "StrengthModifier*$s";
    add($P, entry($s == 1 ? 'Projectile_Arcana_Inner_Spell_RendThrow_Landing' : "Projectile_Arcana_Inner_Spell_RendThrow_Landing_$s", 'SpellData',
        SpellType => 'Projectile', Level => 1, SpellSchool => 'Evocation',
        SpellRoll => 'not SavingThrow(Ability.Strength, SourceSpellDC())',
        SpellSuccess => "DealDamage($k,Bludgeoning,Magical);ApplyStatus(PRONE,100,1)",
        SpellFail => "DealDamage(($k)/2,Bludgeoning,Magical)",
        AreaRadius => '2', ExplodeRadius => '2',   # Integer fields: '1.5' makes the Toolkit drop the table from here (ARC-0042)
        TargetConditions => "Character() and not Self() and not Dead() and not HasStatus('LIONHEART_THROWN_TECH') and not HasPassive('ARCANA_IS_SPELL', context.Source)",
        ProjectileCount => 1,
        # ARC-0042 N1: the Splinter explosion's trajectories (a projectile without them is the one field it lacked)
        Trajectories => 'a50cd248-2f39-43e5-8435-940bf7f790f7,3399e560-bd40-9655-a18f-cdd71e844080,78a7660b-23dc-6718-4ffa-a77cf6ea0514',
        Icon => 'Action_Shove', DisplayName => $land_n,
        CastTextEvent => 'Cast', SpellAnimation => $ANIM{bolt}, SpellFlags => 'IsHarmful;IsSpell'));
}
own($P, @lorder[$loca_mark .. $#lorder]);

sub rend_success { my $d = shift; "DealDamage(MainMeleeWeapon+$d, MainMeleeWeaponDamageType);IF(" . has(2) . '):ApplyStatus(BLEEDING,100,2);ExecuteWeaponFunctors(MainHand)' }
sub throw_dist   { 4.5 + 1.5 * ($_[0] - 1) }
# ARC-0042 (in the game, folded in here by ARC-0043): OriginToTarget throws away from the Lionheart.
sub throw_success { my $s = shift; my $k = $s == 1 ? 'StrengthModifier' : "StrengthModifier*$s"; my $d = throw_dist($s);
    join ';', "DealDamage($k,Bludgeoning,Magical)", 'IF(not ' . has(2) . "):Force($d,OriginToTarget,Aggressive)",
        'IF(' . has(2) . '):Force(' . ($d + 3) . ',OriginToTarget,Aggressive)', 'IF(' . has(2) . '):DealDamage(2d4,Bludgeoning)',
        'ApplyStatus(PRONE,100,1)', 'ApplyStatus(LIONHEART_THROWN_TECH,100,1)' }
sub throw_fail { my $s = shift; my $k = $s == 1 ? 'StrengthModifier' : "StrengthModifier*$s"; "DealDamage(($k)/2,Bludgeoning,Magical)" }

# ================================================================= 30 · levels 5-11 (features 8-14)
$P = '30_level5_11'; $loca_mark = scalar @lorder;
# 8 · Second Edge: vanilla ExtraAttack with its own pair (WILDSTRIKE_EXTRA_ATTACK / _Q); shares StackId EXTRA_ATTACK
file($P, 'Passive', 'LIONHEART PASSIVES');
add($P, entry('Arcana_Passive_SecondEdge', 'PassiveData',
    DisplayName => L(LH_SE_NAME => 'Second Edge'),
    Description => L(LH_SE_DESC => "After you attack with a weapon using your action, you can make one more weapon attack while you have $T_COURAGE. Making it spends 1 Courage.<br><br>Doesn't stack with Extra Attack."),
    Icon => 'PassiveFeature_ExtraAttack', Properties => 'Highlighted',
    StatsFunctorContext => 'OnCast;OnStatusRemoved;OnStatusApplied',
    Conditions => "((context.HasContextFlag(StatsFunctorContext.OnCast) and ExtraAttackSpellCheck() and HasUseCosts('ActionPoint', true) and not Tagged('EXTRA_ATTACK_BLOCKED',context.Source) and TurnBased(context.Source)) or (context.HasContextFlag(StatsFunctorContext.OnStatusRemoved) and StatusId('INITIAL_ATTACK_TECHNICAL') and TurnBased()) or (context.HasContextFlag(StatsFunctorContext.OnStatusApplied) and StatusId('LIONHEART_SECOND_EDGE_Q'))) and (" . has(1) . " or HasStatus('LIONHEART_SECOND_EDGE_FREE_TECH',context.Source))",
    StatsFunctors => "IF(context.HasContextFlag(StatsFunctorContext.OnCast)):ApplyStatus(SELF,LIONHEART_SECOND_EDGE_Q,100,1);IF(context.HasContextFlag(StatsFunctorContext.OnStatusRemoved)):ApplyStatus(LIONHEART_SECOND_EDGE_Q,100,1);IF(context.HasContextFlag(StatsFunctorContext.OnStatusApplied) and not HasHigherPriorityExtraAttackQueued('LIONHEART_SECOND_EDGE_Q') and not HasAnyExtraAttack()):ApplyStatus(LIONHEART_SECOND_EDGE,100,1)",
    StatusGroups => 'SG_RemoveOnRespec'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_SECOND_EDGE', 'StatusData', StatusType => 'BOOST', using => 'EXTRA_ATTACK',
    DisplayName => L(LH_SE_STATUS_NAME => 'Second Edge'),
    Description => L(LH_SE_STATUS_DESC => "Can make one more weapon attack. Making it spends 1 $T_COURAGE."),
    Icon => 'PassiveFeature_ExtraAttack',
    # used = removed by anything but the timeout (vanilla EXTRA_ATTACK_Q reads RemoveCause the same way, P11)
    OnRemoveFunctors => "IF(not RemoveCause(StatusRemoveCause.TimeOut) and not HasStatus('LIONHEART_SECOND_EDGE_FREE_TECH')):ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_1_TECH,100,0)"));
add($P, entry('LIONHEART_SECOND_EDGE_Q', 'StatusData', StatusType => 'BOOST', DisplayName => L(LH_SE_Q_NAME => 'Second Edge'),
    StackId => 'EXTRA_ATTACK', StackPriority => 10,
    RemoveConditions => "not HasHigherPriorityExtraAttackQueued('LIONHEART_SECOND_EDGE_Q') and not HasAnyExtraAttack()",
    RemoveEvents => 'OnStatusRemoved', OnRemoveFunctors => 'IF(RemoveCause(StatusRemoveCause.Condition)):ApplyStatus(LIONHEART_SECOND_EDGE,100,1)',
    TickType => 'EndTurn', StatusPropertyFlags => "$TECH_FLAGS;ApplyToDead"));
add($P, entry('LIONHEART_SECOND_EDGE_FREE_TECH', 'StatusData', StatusType => 'BOOST', DisplayName => L(LH_SE_FREE_NAME => 'Second Edge'),
    StackId => 'LIONHEART_SECOND_EDGE_FREE_TECH', TickType => 'EndTurn', StatusPropertyFlags => $TECH_FLAGS));

# 9 · Strangle the Lion (ultimate, card level 3; variants _4-_6)
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
add($P, entry('Target_Arcana_Drawn_Spell_StrangleTheLion', 'SpellData', SpellType => 'Target', Level => 3, SpellSchool => 'Evocation',
    TargetRadius => '1.5', Cooldown => 'OncePerCombat',
    TargetConditions => "HasStatus('LIONHEART_VILLAIN',context.Target,context.Source) and " . has(2) . " and $MARK",
    RequirementConditions => has(2),   # ARC-0042 N7: the button greys out below 2 Courage
    SpellProperties => strangle('2d8'),
    Icon => 'Spell_Enchantment_HoldMonster', DisplayName => L(LH_STRANGLE_NAME => 'Strangle the Lion'),
    Description => L(LH_STRANGLE_DESC => "Seize your $T_VILLAIN with bare hands. It is " . tag('RESTRAINED', 'Restrained') . " with no " . rule('SavingThrow', 'Saving Throw') . " and takes [1], plus 1d8 for each $T_COURAGE you have.<br><br>Spends all your Courage and puts you in the $T_LION, then you can make one more weapon attack at no cost.<br><br>Requires at least 2 $T_COURAGE."),
    DescriptionParams => 'DealDamage(2d8,Bludgeoning)', TooltipDamageList => 'DealDamage(2d8,Bludgeoning)',
    TooltipStatusApply => 'ApplyStatus(RESTRAINED,100,2)', CastTextEvent => 'Cast', CycleConditions => 'Enemy() and not Dead()',
    UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:3', SpellAnimation => $ANIM{shove}, SpellStyleGroup => 'Class',
    SpellFlags => 'IsSpell;IsMelee;IsHarmful', MemoryCost => 1));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
for my $n (2 .. 7) {   # one per Courage held: the damage keeps the Lionheart as its source (P12)
    add($P, entry("LIONHEART_STRANGLE_${n}_TECH", 'StatusData', StatusType => 'BOOST', DisplayName => ($n == 2 ? L(LH_STRANGLE_TECH_NAME => 'Strangle the Lion') : '{{LH_STRANGLE_TECH_NAME}}'),
        StackId => "LIONHEART_STRANGLE_${n}_TECH", StackType => 'Additive', OnApplyFunctors => "DealDamage(${n}d8,Bludgeoning,Magical)",
        StatusPropertyFlags => $TECH_FLAGS));
}

# 10 · Roar / Seal (card level 3; variants _4-_6)
my $RS = 'Target_Arcana_Drawn_Gen_RoarSeal';
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
add($P, entry($RS, 'SpellData', SpellType => 'Target', Level => 3, SpellSchool => 'Evocation',
    ContainerSpells => 'Shout_Arcana_Created_Spell_RoarSeal_Roar;Target_Arcana_Created_Spell_RoarSeal_Seal',
    TargetRadius => '1.5', TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    Icon => 'Action_Bear_GuardingRoar', DisplayName => L(LH_RS_NAME => 'Roar / Seal'),
    Description => L(LH_RS_DESC => "Terrify the beasts around you as the Lion, or seal one beast's Weave as the Maiden."),
    CastTextEvent => 'Cast', CycleConditions => 'Enemy() and not Dead()', UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:3',
    SpellAnimation => $ANIM{roar}, SpellStyleGroup => 'Class', SpellFlags => 'IsHarmful;IsLinkedSpellContainer', MemoryCost => 1));
add($P, entry('Target_Arcana_Created_Spell_RoarSeal_Seal', 'SpellData', SpellType => 'Target', using => $RS,
    SpellContainerID => $RS, ContainerSpells => '',
    SpellRoll => 'not SavingThrow(Ability.Strength, SourceSpellDC())',
    SpellSuccess => seal_success(3), SpellFail => 'DealDamage((StrengthModifier*3)/2,Bludgeoning,Magical)', SpellProperties => $ENTER_MAIDEN,
    Icon => 'Spell_Illusion_Silence', DisplayName => L(LH_SEAL_NAME => "Maiden's Seal"),
    Description => L(LH_SEAL_DESC => "Seal the beast's Weave with your bare hands. It is " . tag('LIONHEART_SEALED', 'Sealed') . ': it can\'t cast spells or take reactions, and its ' . rule('Concentration', 'Concentration') . ' breaks.'),
    TooltipDamageList => 'DealDamage(StrengthModifier*3,Bludgeoning)', TooltipAttackSave => 'Strength',
    TooltipStatusApply => 'ApplyStatus(LIONHEART_SEALED,100,2)', SpellAnimation => $ANIM{shove}, SpellFlags => 'IsSpell;IsMelee;IsHarmful'));
file($P, 'Spell_Shout', 'Shout_LIONHEART SPELLS');
add($P, entry('Shout_Arcana_Created_Spell_RoarSeal_Roar', 'SpellData', SpellType => 'Shout', Level => 3, SpellSchool => 'Evocation',
    SpellContainerID => $RS, AreaRadius => '6',
    TargetConditions => "Enemy() and not Dead() and $MARK",
    SpellRoll => 'not SavingThrow(Ability.Wisdom, SourceSpellDC())',
    SpellSuccess => roar_success(3), SpellFail => 'DealDamage((2d4)/2,Thunder,Magical)', SpellProperties => $ENTER_LION,
    Icon => 'Action_Bear_GuardingRoar', DisplayName => L(LH_ROAR_NAME => "Lion's Roar"),
    Description => L(LH_ROAR_DESC => 'Roar at the enemies around you, dealing damage and possibly making them ' . tag('FRIGHTENED', 'Frightened') . '.'),
    TooltipDamageList => 'DealDamage(2d4,Thunder)', TooltipAttackSave => 'Wisdom', TooltipStatusApply => 'ApplyStatus(FRIGHTENED,100,2)',
    CastTextEvent => 'Cast', UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:3', SpellAnimation => $ANIM{roar},
    PrepareEffect => '87a4a1c7-8a14-478e-ac4c-b92711494c9b', CastEffect => '7da505c3-dffe-4d0c-8c15-d862d3bc4f76',
    SpellStyleGroup => 'Class', SpellFlags => 'IsSpell;IsHarmful', AnimationIntentType => 'Aggressive'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_SEALED', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_SEALED_NAME => 'Sealed'), Description => L(LH_SEALED_DESC => 'Its Weave is sealed. Can\'t cast spells or take reactions.'),
    Icon => 'Spell_Illusion_Silence', StackId => 'LIONHEART_SEALED', TickType => 'EndTurn',
    Boosts => 'BlockSpellCast();BlockVerbalComponent();ActionResourceBlock(ReactionActionPoint)',
    OnApplyFunctors => 'BreakConcentration()', StatusPropertyFlags => 'ForceOverhead', StatusGroups => 'SG_Condition'));

# 11 · The Garland II
file($P, 'Passive', 'LIONHEART PASSIVES');
add($P, entry('Arcana_Passive_TheGarland_II', 'PassiveData',
    DisplayName => L(LH_GARLAND2_NAME => 'The Garland II'),
    Description => L(LH_GARLAND2_DESC => "In the $T_LION, damage from spells and other attacks is reduced as much as weapon damage. In the $T_MAIDEN, allies within [1] gain +1 " . rule('ArmourClass', 'Armour Class') . ".<br><br>You can hold up to 5 $T_COURAGE."),
    DescriptionParams => 'Distance(3)', Icon => 'Spell_Abjuration_ShieldOfFaith', Properties => 'Highlighted',
    # ARC-0042: the spell part lives on a sub-status that follows the Lion (vanilla MAG_CHARGED_LIGHTNING pattern).
    # The old IF(HasStatus('LIONHEART_LION_4',context.Source)) on the passive never matched on damage taken: there
    # context.Source is the attacker (QA L7.3). The sub-status needs no entity check, like the Lion's own reduction.
    StatsFunctorContext => 'OnStatusApplied;OnStatusRemoved',
    StatsFunctors => join(';', (map { "IF(context.HasContextFlag(StatsFunctorContext.OnStatusApplied) and StatusId('LIONHEART_LION_$_')):ApplyStatus(LIONHEART_GARLAND_LION_$_,100,-1)" } 4, 8),
                               (map { "IF(context.HasContextFlag(StatsFunctorContext.OnStatusRemoved) and not HasStatus('LIONHEART_LION_$_')):RemoveStatus(LIONHEART_GARLAND_LION_$_)" } 4, 8)),
    StatusGroups => 'SG_RemoveOnRespec'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
for my $r ([4, 3], [8, 4]) {
    add($P, entry("LIONHEART_GARLAND_LION_$r->[0]", 'StatusData', StatusType => 'BOOST', DisplayName => '{{LH_GARLAND2_NAME}}',
        Icon => 'Spell_Abjuration_ShieldOfFaith', StackId => 'LIONHEART_GARLAND_LION', StackType => 'Overwrite',
        Boosts => "IF(not (IsWeaponAttack() or SpellTypeIs(SpellType.Throw))):DamageReduction(All,Flat,$r->[1])",
        StatusPropertyFlags => "$TECH_FLAGS;IgnoreResting", StatusGroups => 'SG_RemoveOnRespec'));
}
my $gn = L(LH_GARLAND_NAME => 'The Garland');
add($P, entry('LIONHEART_GARLAND_AURA', 'StatusData', StatusType => 'BOOST', DisplayName => $gn,
    Description => L(LH_GARLAND_AURA_DESC => 'Allies within [1] gain +1 ' . rule('ArmourClass', 'Armour Class') . '.'), DescriptionParams => 'Distance(3)',
    Icon => 'Spell_Abjuration_ShieldOfFaith', StackId => 'LIONHEART_GARLAND_AURA', AuraRadius => '3',
    AuraStatuses => "TARGET:IF(Ally() and not Self()):ApplyStatus(LIONHEART_GARLAND)", StatusPropertyFlags => 'IgnoreResting'));
add($P, entry('LIONHEART_GARLAND', 'StatusData', StatusType => 'BOOST', DisplayName => $gn,
    Description => L(LH_GARLAND_DESC => 'Guarded by the Lionheart. +1 ' . rule('ArmourClass', 'Armour Class') . '.'),
    Icon => 'Spell_Abjuration_ShieldOfFaith', StackId => 'LIONHEART_GARLAND', Boosts => 'AC(1)'));

# 12 · The Ordeal (Osiris does the rest)
file($P, 'Passive', 'LIONHEART PASSIVES');
add($P, entry('Arcana_Passive_TheOrdeal', 'PassiveData',
    DisplayName => L(LH_ORDEAL_NAME => 'The Ordeal'),
    Description => L(LH_ORDEAL_DESC => "When an ally within [1] is downed, the enemy that downed them becomes your $T_VILLAIN and your $T_COURAGE fills to its maximum."),
    DescriptionParams => 'Distance(9)', Icon => 'PassiveFeature_RelentlessEndurance', Properties => 'Highlighted',
    StatusGroups => 'SG_RemoveOnRespec'));

# 13 · Fang / Palm (card level 5, price 3; variant _6)
my $FP = 'Target_Arcana_Drawn_Gen_FangPalm';
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');
add($P, entry($FP, 'SpellData', SpellType => 'Target', Level => 5, SpellSchool => 'Evocation',
    ContainerSpells => 'Target_Arcana_Created_Spell_FangPalm_Fang;Target_Arcana_Created_Spell_FangPalm_Palm',
    TargetRadius => '1.5', TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    Icon => 'Action_DisarmingAttack_Melee', DisplayName => L(LH_FP_NAME => 'Fang / Palm'),
    Description => L(LH_FP_DESC => "Bite deep as the Lion, or strike the weapon from the beast's hand as the Maiden. Both spend 3 $T_COURAGE if you have it, for a stronger effect."),
    CastTextEvent => 'Cast', CycleConditions => 'Enemy() and not Dead()', UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:5',
    SpellAnimation => $ANIM{shove}, SpellStyleGroup => 'Class', SpellFlags => 'IsMelee;IsHarmful;IsLinkedSpellContainer', MemoryCost => 1));
my $spend3 = 'IF(' . has(3) . '):ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_3_TECH,100,0)';
add($P, entry('Target_Arcana_Created_Spell_FangPalm_Fang', 'SpellData', SpellType => 'Target', using => 'Target_MainHandAttack',
    Level => 5, SpellContainerID => $FP, UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:5',
    TargetConditions => "Character() and not Self() and not Dead() and $MARK",
    SpellRoll => 'Attack(AttackType.MeleeWeaponAttack)', SpellSuccess => fang_success('5d8'), SpellProperties => $spend3,
    Icon => 'Action_PushingAttack_Melee', DisplayName => L(LH_FANG_NAME => "Lion's Fang"),
    Description => L(LH_FANG_DESC => 'Bite deep with your weapon. A ' . tag('BLEEDING', 'Bleeding') . ' target suffers a ' . tag('GAPING_WOUND', 'Gaping Wound') . " instead. With 3 $T_COURAGE, it is also " . tag('HAMSTRING', 'Hamstrung') . '.'),
    TooltipDamageList => 'DealDamage(MainMeleeWeapon+5d8, MainMeleeWeaponDamageType)', TooltipAttackSave => 'MeleeWeaponAttack',
    CastTextEvent => 'Cast', SpellAnimation => $ANIM{melee}, SpellFlags => 'IsAttack;IsMelee;IsHarmful;IsSpell'));
add($P, entry('Target_Arcana_Created_Spell_FangPalm_Palm', 'SpellData', SpellType => 'Target', using => $FP,
    SpellContainerID => $FP, ContainerSpells => '',
    TargetConditions => "Character() and not Self() and not Dead() and HasWeaponInMainHand() and $MARK",
    SpellRoll => 'not SavingThrow(Ability.Strength, SourceSpellDC())',
    SpellSuccess => palm_success(5, 2), SpellFail => 'DealDamage((StrengthModifier*5)/2,Bludgeoning,Magical)',
    SpellProperties => "$spend3;$ENTER_MAIDEN",
    Icon => 'Action_DisarmingAttack_Melee', DisplayName => L(LH_PALM_NAME => "Maiden's Palm"),
    # ARC-0042: Disarmed for 1 turn only (the weapon is picked up again anyway); the failure also closes the jaws
    Description => L(LH_PALM_DESC => "Strike the beast's weapon hand with your open palm. On a failed save it is " . tag('DISARMED', 'Disarmed') . ' for 1 turn and its jaws are ' . tag('LIONHEART_CLOSED_JAWS', 'held shut') . " for [1]. With 3 $T_COURAGE, they stay shut [2] longer."),
    DescriptionParams => '2;1', TooltipDamageList => 'DealDamage(StrengthModifier*5,Bludgeoning)', TooltipAttackSave => 'Strength',
    TooltipStatusApply => 'ApplyStatus(DISARMED,100,1);ApplyStatus(LIONHEART_CLOSED_JAWS,100,2)', SpellFlags => 'IsSpell;IsMelee;IsHarmful'));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_CLOSED_JAWS', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_JAWS_NAME => 'Closed Jaws'),
    Description => L(LH_JAWS_DESC => 'The Maiden holds its jaws shut. Has ' . rule('Disadvantage', 'Disadvantage') . ' on ' . rule('AttackRoll', 'Attack Rolls') . " and can't take reactions."),
    Icon => 'Action_DisarmingAttack_Melee', StackId => 'LIONHEART_CLOSED_JAWS', StackType => 'Overwrite',
    Boosts => 'Disadvantage(AttackRoll);ActionResourceBlock(ReactionActionPoint)',
    StatusPropertyFlags => 'ForceOverhead', StatusGroups => 'SG_RemoveOnRespec'));
file($P, 'Spell_Target', 'Target_LIONHEART SPELLS');

# 14 · Lion's Judgement (capstone, card level 6; no variant)
add($P, entry('Target_Arcana_Drawn_Spell_LionsJudgement', 'SpellData', SpellType => 'Target', using => 'Target_MainHandAttack',
    Level => 6, SpellSchool => 'Evocation', Cooldown => 'OncePerRest',
    TargetConditions => "Character() and Enemy() and not Dead() and " . has(5) . " and $MARK",
    RequirementConditions => has(5),   # ARC-0042: the button greys out below 5 Courage
    SpellRoll => 'Attack(AttackType.MeleeWeaponAttack)',
    # the kill test is read before the weapon's damage lands (P16: TRUE_STRIKE gives the Advantage); ARC-0042: 20%, no HP cap, 10d8
    SpellSuccess => 'IF(HasHPPercentageLessThan(20)):Kill();IF(not HasHPPercentageLessThan(20)):DealDamage(10d8,Radiant,Magical);DealDamage(MainMeleeWeapon, MainMeleeWeaponDamageType);ExecuteWeaponFunctors(MainHand)',
    SpellProperties => 'ApplyStatus(TRUE_STRIKE,100,1);ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_5_TECH,100,0)',
    Icon => 'Spell_Enchantment_PowerWordKill', DisplayName => L(LH_JUDGE_NAME => "Lion's Judgement"),
    Description => L(LH_JUDGE_DESC => 'Judge an enemy with a weapon attack that has ' . rule('Advantage', 'Advantage') . ". On a hit, a creature below 20% of its hit points dies; any other takes an additional [1].<br><br>Spends 5 $T_COURAGE. If the creature dies, you gain [2] of movement and return to the $T_MAIDEN."),
    DescriptionParams => 'DealDamage(10d8,Radiant);Distance(12)', TooltipDamageList => 'DealDamage(MainMeleeWeapon, MainMeleeWeaponDamageType);DealDamage(10d8,Radiant)',
    TooltipAttackSave => 'MeleeWeaponAttack', CastTextEvent => 'Cast', UseCosts => 'ActionPoint:1;SpellSlotsGroup:1:1:6',
    SpellAnimation => $ANIM{melee}, SpellFlags => 'IsAttack;IsMelee;IsHarmful;IsSpell', MemoryCost => 1));
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('LIONHEART_JUDGEMENT_STRIDE', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_STRIDE_NAME => 'Judgement Stride'), Description => L(LH_STRIDE_DESC => 'The judgement is done. Has [1] of extra movement.'),
    DescriptionParams => 'Distance(12)', Icon => 'Action_Dash', StackId => 'LIONHEART_JUDGEMENT_STRIDE', TickType => 'EndTurn',
    Boosts => 'ActionResource(Movement,12,0)', OnApplyFunctors => $ENTER_MAIDEN, StatusPropertyFlags => 'ForceOverhead'));
own($P, @lorder[$loca_mark .. $#lorder]);

sub strangle { my $d = shift;
    join ';', 'ApplyStatus(RESTRAINED,100,2)', "DealDamage($d,Bludgeoning,Magical)",
        (map { "IF(HasStatus('LIONHEART_COURAGE_$_',context.Source)):ApplyStatus(LIONHEART_STRANGLE_${_}_TECH,100,0)" } 2 .. 7),
        'ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_ALL_TECH,100,0)', $ENTER_LION, 'ApplyStatus(SELF,LIONHEART_SECOND_EDGE_FREE_TECH,100,1)',
        # ARC-0042 D1: Strangle takes the Action, so Second Edge never followed it; it now grants the extra attack at
        # once, free (the FREE status keeps its Courage) -- probe P21, plan B: LIONHEART_SECOND_EDGE_Q
        'ApplyStatus(SELF,LIONHEART_SECOND_EDGE,100,1)' }
sub roar_success { my $s = shift; 'DealDamage(2d4,Thunder,Magical);ApplyStatus(FRIGHTENED,100,' . (2 + $s - 3) . ')' }
sub seal_success { my $s = shift; "DealDamage(StrengthModifier*$s,Bludgeoning,Magical);ApplyStatus(LIONHEART_SEALED,100," . (2 + $s - 3) . ')' }
sub fang_success { my $d = shift;
    "DealDamage(MainMeleeWeapon+$d, MainMeleeWeaponDamageType);IF(HasStatus('BLEEDING')):ApplyStatus(GAPING_WOUND,100,2);IF(HasStatus('BLEEDING')):RemoveStatus(BLEEDING);IF(" . has(3) . '):ApplyStatus(HAMSTRING,100,2);ExecuteWeaponFunctors(MainHand)' }
# ARC-0042: Disarmed 1 turn; Closed Jaws $t turns (2, 3 at slot 6), +1 with 3 Courage
sub palm_success { my ($s, $t) = @_;
    "DealDamage(StrengthModifier*$s,Bludgeoning,Magical);ApplyStatus(DISARM,100,0);ApplyStatus(DISARMED,100,1);IF(not " . has(3) . "):ApplyStatus(LIONHEART_CLOSED_JAWS,100,$t);IF(" . has(3) . '):ApplyStatus(LIONHEART_CLOSED_JAWS,100,' . ($t + 1) . ')' }

# ================================================================= 40 · the Awakening (feature 15)
$P = '40_awakening'; $loca_mark = scalar @lorder;
# ARC-0040: the Windborn model (_SUBCLASS_STANDARD 7.1). Tier III is named after its effect, The Twelfth Labour; the
# tier statuses carry their own cumulative texts; each tier's LSTag opens the status that carries it (Wear the Hide,
# LIONHEART_MANY_HEADS, The Twelfth Labour); the Awakening icons are the Action_Mag_SpellSlotRestoration set.
my @TN = ('Wear the Hide', 'Many Heads', 'The Twelfth Labour');
my $T_INFINITY = tag('Shout_Arcana_Created_Spell_Aspect_Infinity', 'Infinity', 'Spell');
my $HEADS = "A second $T_VILLAIN is marked by the same rule. Each head gains you Courage on its own, once per turn for each way of gaining it.";
my @TD = (
  "Wear the Hide: When your $T_VILLAIN dies, keep all your $T_COURAGE and gain " . tag('LIONHEART_WEAR_THE_HIDE', 'Wear the Hide') . ' for 1 turn.<br><br>Infinity: Once per fight, stand in both forms at once for 2 turns.',
  "Many Heads: $HEADS",
  "The Twelfth Labour: The first time you would be downed while a $T_VILLAIN stands, you regain all your hit points and your $T_COURAGE fills. Once per fight.<br><br>You can hold up to 7 Courage.");
my @NS = qw(LIONHEART_WEAR_THE_HIDE LIONHEART_MANY_HEADS LIONHEART_TWELFTH_LABOUR);
my $AWI = 'Action_Mag_SpellSlotRestoration';
file($P, 'Passive', 'LIONHEART PASSIVES');
# the Awakening passive's text is rewritten by gen_awakening_progress.pl (same handle, new version)
add($P, entry('Arcana_Passive_Aspect_Strength_Awakening', 'PassiveData',
    DisplayName => L(LH_AW_NAME => '8 - Strength: Awakening'), Description => L(LH_AW_DESC => "Spend $T_COURAGE during a fight to awaken the Aspect of Courage until combat ends. Each goal you reach awakens one more tier."
        . '<br><br>Level 3: spend 3 Courage to awaken ' . tag($NS[0], $TN[0]) . " and $T_INFINITY."
        . '<br><br>Level 7: spend 5 Courage to also awaken ' . tag($NS[1], $TN[1]) . '.'
        . '<br><br>Level 12: spend 8 Courage to also awaken ' . tag($NS[2], $TN[2]) . '.'
        . '<br><br>The ' . tag('ASPECT_PROGRESS_STRENGTH', 'Awakening Progress') . ' status shows how much is left to the next tier.'),
    Icon => $AWI, Properties => 'Highlighted'));
my @R = qw(I II III);
for my $i (0 .. 2) {
    add($P, entry("Arcana_Passive_Aspect_Strength_$R[$i]", 'PassiveData',
        DisplayName => L("LH_AW_$R[$i]_NAME" => $TN[$i]), Description => L("LH_AW_$R[$i]_DESC" => $TD[$i]),
        Icon => "${AWI}_" . ($i + 1), Properties => 'IsHidden'));
}
file($P, 'Status_BOOST', 'LIONHEART STATUS');
add($P, entry('ASPECT_AWAKENED_STRENGTH', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_AWAKENED_NAME => '8 - Strength'), Description => L(LH_AWAKENED_DESC => 'Awakened as the Aspect of Courage until combat ends.'),
    Icon => $AWI, StackId => 'ASPECT_AWAKENED_STRENGTH', StackType => 'Ignore',
    Boosts => 'UnlockSpell(Shout_Arcana_Created_Spell_Aspect_Infinity);', RemoveEvents => 'OnCombatEnded',
    StatusPropertyFlags => "IgnoreResting;$TECH_FLAGS",
    OnRemoveFunctors => 'RemoveStatus(ASPECT_AWAKENED_STRENGTH_I);RemoveStatus(ASPECT_AWAKENED_STRENGTH_II);RemoveStatus(ASPECT_AWAKENED_STRENGTH_III)',
    StatusGroups => 'SG_RemoveOnRespec'));
for my $i (0 .. 2) {
    add($P, entry("ASPECT_AWAKENED_STRENGTH_$R[$i]", 'StatusData', StatusType => 'BOOST',
        DisplayName => L("LH_AWAKENED_$R[$i]_NAME" => "8 - Strength: Awakened $R[$i]"),
        Description => L("LH_AWAKENED_$R[$i]_DESC" => join('<br><br>', @TD[0 .. $i])),
        Icon => "${AWI}_" . ($i + 1), StackId => 'ASPECT_AWAKENED_STRENGTH_TIER', StackPriority => $i + 1, StackType => 'Overwrite',
        Passives => join('', map { "Arcana_Passive_Aspect_Strength_$R[$_];" } 0 .. $i), RemoveEvents => 'OnCombatEnded',
        StatusPropertyFlags => 'ForceOverhead;IgnoreResting', StatusGroups => 'SG_RemoveOnRespec'));
}
add($P, entry('ASPECT_PROGRESS_STRENGTH', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_PROGRESS_NAME => 'Awakening Progress'), Description => L(LH_PROGRESS_DESC => "$T_COURAGE spent towards your next Awakening tier."),
    Icon => $AWI, StackId => 'ASPECT_PROGRESS_STRENGTH', StackType => 'Overwrite', RemoveEvents => 'OnCombatEnded',
    StatusPropertyFlags => 'FreezeDuration;IgnoreResting', StatusGroups => 'SG_RemoveOnRespec'));
add($P, entry('LIONHEART_INFINITY', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_INFINITY_NAME => 'Infinity'), Description => L(LH_INFINITY_DESC => "The thread loops back on itself: in the $T_LION and the $T_MAIDEN at once."),
    Icon => 'Spell_Transmutation_Haste', StackId => 'LIONHEART_INFINITY', TickType => 'EndTurn', StatusPropertyFlags => 'ForceOverhead'));
add($P, entry('LIONHEART_WEAR_THE_HIDE', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_HIDE_NAME => 'Wear the Hide'), Description => L(LH_HIDE_DESC => 'Wearing the slain beast\'s hide. Has ' . rule('Resistance', 'Resistance') . ' to all damage.'),
    Icon => 'Spell_Abjuration_Stoneskin', StackId => 'LIONHEART_WEAR_THE_HIDE', TickType => 'StartTurn',
    Boosts => 'Resistance(All,Resistant)', StatusPropertyFlags => 'ForceOverhead'));
# describes Tier II only: Osiris picks the second Villain (ARCANA_Lionheart_StandBeforeTheBeast.txt)
add($P, entry('LIONHEART_MANY_HEADS', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_MANY_HEADS_NAME => 'Many Heads'), Description => L(LH_MANY_HEADS_DESC => $HEADS),
    StackId => 'LIONHEART_MANY_HEADS', StackType => 'Overwrite', StatusPropertyFlags => $TECH_FLAGS));
add($P, entry('LIONHEART_TWELFTH_LABOUR', 'StatusData', StatusType => 'BOOST',
    DisplayName => L(LH_LABOUR_NAME => 'The Twelfth Labour'),
    Description => L(LH_LABOUR_DESC => "The first time this fight that you would be downed, you regain all your hit points and your $T_COURAGE fills instead."),
    Icon => 'PassiveFeature_RelentlessEndurance', StackId => 'LIONHEART_TWELFTH_LABOUR',
    Boosts => 'DownedStatus(LIONHEART_TWELFTH_LABOUR_DOWNED,5)', StatusPropertyFlags => 'IgnoreResting;ApplyToDead',
    StatusGroups => 'SG_RemoveOnRespec'));
file($P, 'Status_DOWNED', 'LIONHEART DOWNED STATUS');
# vanilla RELENTLESS_ENDURANCE_DOWNED, through the base the Pale Rider's Undying uses (P15: the full heal)
add($P, entry('LIONHEART_TWELFTH_LABOUR_DOWNED', 'StatusData', StatusType => 'DOWNED', using => 'SURVIVAL_INSTINCT_DOWNED',
    DisplayName => '{{LH_LABOUR_NAME}}', Description => '', Icon => 'PassiveFeature_RelentlessEndurance',
    StatusPropertyFlags => 'DisableCombatlog;DisablePortraitIndicator',
    OnApplyFunctors => 'RemoveStatus(LIONHEART_TWELFTH_LABOUR);RegainHitPoints(MaxHP);ApplyStatus(LIONHEART_COURAGE_FILL_TECH,100,0)',
    StatusGroups => 'SG_Incapacitated'));
file($P, 'Spell_Shout', 'Shout_LIONHEART SPELLS');
add($P, entry('Shout_Arcana_Created_Spell_Aspect_Infinity', 'SpellData', SpellType => 'Shout', Level => 0, SpellSchool => 'Evocation',
    Cooldown => 'OncePerCombat', SpellProperties => "ApplyStatus(SELF,LIONHEART_INFINITY,100,2);$ENTER_LION;$ENTER_MAIDEN",
    TargetConditions => "Self() and $MARK", Icon => 'Spell_Transmutation_Haste',
    DisplayName => '{{LH_INFINITY_NAME}}', Description => L(LH_INFINITY_CARD_DESC => "Stand in the $T_LION and the $T_MAIDEN at once for 2 turns: both forms' effects apply."),
    TooltipStatusApply => 'ApplyStatus(LIONHEART_INFINITY,100,2)', PreviewCursor => 'Cast', CastTextEvent => 'Cast',
    UseCosts => 'BonusActionPoint:1;', SpellAnimation => $ANIM{buff}, VerbalIntent => 'Buff', SpellStyleGroup => 'Class',
    SpellFlags => 'IsSpell;HasVerbalComponent;HasSomaticComponent', HitAnimationType => 'None', Requirements => 'Combat'));
own($P, @lorder[$loca_mark .. $#lorder]);

# ================================================================= 90 · per-slot fields of the variants
$P = '90_variants';
$body{$P} = "# Run ONLY after gen_upcast_variants.pl --apply: these \ the fields that change with the slot level. The\n"
          . "# generator keeps hand-set fields of a variant when it runs again.\n";
my $setv = sub { my ($n, $f, $v) = @_; die "$n $f: quote\n" if $v =~ /"/; $body{$P} .= "\@set $n $f $v\n" };
for my $s (2 .. 6) {
    my $d = $s . 'd6';
    $setv->("Projectile_Arcana_Created_Spell_PounceShelter_Pounce_$s", 'SpellProperties', "ApplyStatus(SELF,LIONHEART_POUNCE_$s,100,1);$ENTER_LION");
    $setv->("Projectile_Arcana_Created_Spell_PounceShelter_Pounce_$s", 'DescriptionParams', $d);
    my $m = 5 + 1.5 * ($s - 1);
    $setv->("Target_Arcana_Created_Spell_PounceShelter_Shelter_$s", 'SpellProperties', "Force(-$m,OriginToEntity,Friendly);ApplyStatus(LIONHEART_SHELTER_STRIDE,100,1);$ENTER_MAIDEN");
    $setv->("Target_Arcana_Created_Spell_PounceShelter_Shelter_$s", 'DescriptionParams', "Distance($m);Distance(9)");
    my $r = $s . 'd8';
    $setv->("Target_Arcana_Created_Spell_RendThrow_Rend_$s", 'SpellSuccess', rend_success($r));
    $setv->("Target_Arcana_Created_Spell_RendThrow_Rend_$s", 'TooltipDamageList', "DealDamage(MainMeleeWeapon+$r, MainMeleeWeaponDamageType)");
    $setv->("Target_Arcana_Created_Spell_RendThrow_Throw_$s", 'SpellSuccess', throw_success($s));
    $setv->("Target_Arcana_Created_Spell_RendThrow_Throw_$s", 'SpellFail', throw_fail($s));
    $setv->("Target_Arcana_Created_Spell_RendThrow_Throw_$s", 'TooltipDamageList', "DealDamage(StrengthModifier*$s,Bludgeoning)");
    $setv->("Target_Arcana_Created_Spell_RendThrow_Throw_$s", 'DescriptionParams', 'Distance(' . throw_dist($s) . ');Distance(3);DealDamage(2d4,Bludgeoning)');
}
for my $s (4 .. 6) {
    my $d = (2 + $s - 3) . 'd8';
    $setv->("Target_Arcana_Drawn_Spell_StrangleTheLion_$s", 'SpellProperties', strangle($d));
    $setv->("Target_Arcana_Drawn_Spell_StrangleTheLion_$s", 'DescriptionParams', "DealDamage($d,Bludgeoning)");
    $setv->("Target_Arcana_Drawn_Spell_StrangleTheLion_$s", 'TooltipDamageList', "DealDamage($d,Bludgeoning)");
    $setv->("Shout_Arcana_Created_Spell_RoarSeal_Roar_$s", 'SpellSuccess', roar_success($s));
    $setv->("Shout_Arcana_Created_Spell_RoarSeal_Roar_$s", 'TooltipStatusApply', 'ApplyStatus(FRIGHTENED,100,' . (2 + $s - 3) . ')');
    $setv->("Target_Arcana_Created_Spell_RoarSeal_Seal_$s", 'SpellSuccess', seal_success($s));
    $setv->("Target_Arcana_Created_Spell_RoarSeal_Seal_$s", 'SpellFail', "DealDamage((StrengthModifier*$s)/2,Bludgeoning,Magical)");
    $setv->("Target_Arcana_Created_Spell_RoarSeal_Seal_$s", 'TooltipDamageList', "DealDamage(StrengthModifier*$s,Bludgeoning)");
    $setv->("Target_Arcana_Created_Spell_RoarSeal_Seal_$s", 'TooltipStatusApply', 'ApplyStatus(LIONHEART_SEALED,100,' . (2 + $s - 3) . ')');
}
$setv->('Target_Arcana_Created_Spell_FangPalm_Fang_6', 'SpellSuccess', fang_success('6d8'));
$setv->('Target_Arcana_Created_Spell_FangPalm_Fang_6', 'TooltipDamageList', 'DealDamage(MainMeleeWeapon+6d8, MainMeleeWeaponDamageType)');
$setv->('Target_Arcana_Created_Spell_FangPalm_Palm_6', 'SpellSuccess', palm_success(6, 3));
$setv->('Target_Arcana_Created_Spell_FangPalm_Palm_6', 'SpellFail', 'DealDamage((StrengthModifier*6)/2,Bludgeoning,Magical)');
$setv->('Target_Arcana_Created_Spell_FangPalm_Palm_6', 'TooltipDamageList', 'DealDamage(StrengthModifier*6,Bludgeoning)');
$setv->('Target_Arcana_Created_Spell_FangPalm_Palm_6', 'DescriptionParams', '3;1');
$setv->('Target_Arcana_Created_Spell_FangPalm_Palm_6', 'TooltipStatusApply', 'ApplyStatus(DISARMED,100,1);ApplyStatus(LIONHEART_CLOSED_JAWS,100,3)');

# ---------------------------------------------------------------- write
make_path($OUT);
for my $p (sort keys %body) {
    my $s = "# GENERATED by 80_TOOLS_AND_PIPELINE/82_Automation/stats/gen_lionheart.pl -- do not edit by hand.\n"
          . "# Spec: 50_ENGINEERING/55_Implementation_Specs/SPEC_ARC-0009.md\n\n";
    $s .= "\@loca $_ $loca{$_}\n" for @{ $PL{$p} || [] };
    $s .= $body{$p};
    $s =~ s/\n{3,}/\n\n/g;
    open my $h, '>:raw', "$OUT/$p.patch" or die "$OUT/$p.patch: $!"; print $h $s; close $h;
    my $n = () = $s =~ /^new entry /mg; my $m = () = $s =~ /^\@set /mg;
    printf "%-22s %3d entries %3d sets %3d strings\n", "$p.patch", $n, $m, scalar @{ $PL{$p} || [] };
}
