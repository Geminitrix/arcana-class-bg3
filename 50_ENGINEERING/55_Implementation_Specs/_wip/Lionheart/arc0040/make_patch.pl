#!/usr/bin/perl
# ARC-0040: builds arc0040.patch (for stats_add.pl) from the game's current Lionheart entries. Every change is a
# field-level @set computed from the live value, and the script dies when the live value is not the expected one,
# so nothing the Owner typed in the Toolkit is overwritten unseen. gen_lionheart.pl carries the same changes (OR-5).
#
#   perl make_patch.pl            # writes arc0040.patch next to this file; only READS the game
use strict; use warnings;
use File::Basename qw(dirname);

my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $D = "$G/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data";
my $OUT = dirname(__FILE__) . '/arc0040.patch';

my %E;   # entry -> { field -> value }
for my $f (qw(Passive Status_BOOST Spell_Target Spell_Projectile Interrupt)) {
    open my $h, '<:raw', "$D/$f.txt" or die "$f: $!"; local $/; (my $s = <$h>) =~ s/\r\n/\n/g;
    for my $e (split /(?=^new entry )/m, $s) {
        next unless $e =~ /^new entry "([^"]+)"/; my $n = $1;
        $E{$n}{$1} = $2 while $e =~ /^data "(\w+)" "(.*)"$/mg;
    }
}
sub get { my ($n, $k) = @_; die "$n: no entry\n" unless $E{$n}; $E{$n}{$k} // '' }
my $p = '';
sub set { my ($n, $k, $v) = @_; die "$n $k: quote\n" if $v =~ /"/; $p .= "\@set $n $k $v\n" }
# swap one exact piece of a live value; dies if the piece is not there exactly once
sub swap { my ($n, $k, $old, $new) = @_; my $v = get($n, $k);
    my $c = () = $v =~ /\Q$old\E/g; die "$n $k: '$old' found $c times in '$v'\n" unless $c == 1;
    $v =~ s/\Q$old\E/$new/; set($n, $k, $v) }
sub expect { my ($n, $k, $want) = @_; my $v = get($n, $k); die "$n $k: is '$v', expected '$want'\n" unless $v eq $want }
sub tag  { my ($id, $t, $type) = @_; qq{<LSTag Type="} . ($type // 'Status') . qq{" Tooltip="$id">$t</LSTag>} }
sub rule { my ($id, $t) = @_; qq{<LSTag Tooltip="$id">$t</LSTag>} }
my $VILLAIN = tag('LIONHEART_VILLAIN', 'Villain');
my $COURAGE = tag('LIONHEART_COURAGE_1', 'Courage');
my $HIDDEN  = 'DisableOverhead;DisableCombatlog;DisablePortraitIndicator';
my $NOT_INF = "IF(not HasStatus('LIONHEART_INFINITY')):";

# ---------------------------------------------------------------- texts
# Tier effects (the tier passives' texts kept, the name after the colon capitalised as the Windborn's are)
my $INFINITY = tag('Shout_Arcana_Created_Spell_Aspect_Infinity', 'Infinity', 'Spell');
my %FX = (  WEAR   => "When your $VILLAIN dies, keep all your $COURAGE and gain " . tag('LIONHEART_WEAR_THE_HIDE', 'Wear the Hide') . ' for 1 turn.',
  INF    => 'Once per fight, stand in both forms at once for 2 turns.',
  HEADS  => "A second $VILLAIN is marked by the same rule. Each head gains you Courage on its own, once per turn for each way of gaining it.",
  LABOUR => "The first time you would be downed while a $VILLAIN stands, you regain all your hit points and your $COURAGE fills. Once per fight.<br><br>You can hold up to 7 Courage.",
);
my @TN = ('Wear the Hide', 'Many Heads', 'The Twelfth Labour');
# the statuses each tier's LSTag opens (ARC-0040 ticket: Wear the Hide and The Twelfth Labour carry the effect)
my @NS = qw(LIONHEART_WEAR_THE_HIDE LIONHEART_MANY_HEADS LIONHEART_TWELFTH_LABOUR);
my @R  = qw(I II III);
my @TIER = ("Wear the Hide: $FX{WEAR}<br><br>Infinity: $FX{INF}", "Many Heads: $FX{HEADS}", "The Twelfth Labour: $FX{LABOUR}");

my $loca = '';
sub loca { $loca .= "\@loca $_[0] $_[1]\n" }
# new
loca('LH_UNBOWED_NAME', 'Unbowed');
loca('LH_UNBOWED_DESC', 'In the ' . tag('LIONHEART_LION', 'Lion') . ', you can\'t be knocked ' . tag('PRONE', 'Prone') . ' or shoved.');
loca('LH_MANY_HEADS_NAME', 'Many Heads');
loca('LH_MANY_HEADS_DESC', $FX{HEADS});
for my $i (0 .. 2) {
    loca("LH_AWAKENED_$R[$i]_NAME", "8 - Strength: Awakened $R[$i]");
    loca("LH_AWAKENED_$R[$i]_DESC", join '<br><br>', @TIER[0 .. $i]);
}
# existing handles (text replaced, version +1)
my %H = (
  shelter_desc => 'hbaf3d453gadf6g7be6g0bc7g17a3c85b93a5',
  aw_desc      => 'h5047538eg6e9bg555dgb75fg542ad1e9f727',
  p1_desc      => 'h839ee227g04bcg4f13g44ddg099f641f4160',
  p2_desc      => 'h781fe1e9g8606g87f3g697cg97fb79081570',
  p3_name      => 'he7823c1ega3d9g1e87g964agda58f666731b',
  p3_desc      => 'h408603f6g7682g8cf0g8aafg9dd56ad778ef',
  awake_name   => 'hd16b6d14ge077g654cgc1a6ge36f9586cd5d',
  awake_desc   => 'ha67ea7f8g2f94g361cgf0c1g7a3bc40489ea',
  prog_name    => 'h2dc1528bg38bageb01gc21egd31b28efb372',
  prog_desc    => 'h4ba66e16g1559gf08bg106cg2c84297ae355',
  prog1_name   => 'h2a2a2dc1ga474g3119g0d13gfb216d558f46',
  prog1_desc   => 'ha4bc2bc7gfe28g2050g010bg459bd9b8f982',
  prog2_name   => 'hc8e10111g25b3ga84agf6ebg3d4354321d7e',
  prog2_desc   => 'h39c87c46gabbbg3051g2baag47bc53300a79',
  prog3_name   => 'h719f8e85g45b2gc0c3gaa19g0e706f366782',
  prog3_desc   => 'h0dadc567g1cbag9137g404ag09168b198901',
);
# every handle must be the one the entry holds now
my %AT = (shelter_desc => ['Target_Arcana_Created_Spell_PounceShelter_Shelter', 'Description'],
  aw_desc => ['Arcana_Passive_Aspect_Strength_Awakening', 'Description'],
  p1_desc => ['Arcana_Passive_Aspect_Strength_I', 'Description'], p2_desc => ['Arcana_Passive_Aspect_Strength_II', 'Description'],
  p3_name => ['Arcana_Passive_Aspect_Strength_III', 'DisplayName'], p3_desc => ['Arcana_Passive_Aspect_Strength_III', 'Description'],
  awake_name => ['ASPECT_AWAKENED_STRENGTH', 'DisplayName'], awake_desc => ['ASPECT_AWAKENED_STRENGTH', 'Description'],
  prog_name => ['ASPECT_PROGRESS_STRENGTH', 'DisplayName'], prog_desc => ['ASPECT_PROGRESS_STRENGTH', 'Description'],
  prog1_name => ['ASPECT_PROGRESS_STRENGTH_I', 'DisplayName'], prog1_desc => ['ASPECT_PROGRESS_STRENGTH_I', 'Description'],
  prog2_name => ['ASPECT_PROGRESS_STRENGTH_II', 'DisplayName'], prog2_desc => ['ASPECT_PROGRESS_STRENGTH_II', 'Description'],
  prog3_name => ['ASPECT_PROGRESS_STRENGTH_III', 'DisplayName'], prog3_desc => ['ASPECT_PROGRESS_STRENGTH_III', 'Description']);
for my $k (sort keys %H) { my ($n, $f) = @{ $AT{$k} }; get($n, $f) =~ /^\Q$H{$k}\E;/ or die "$n $f: handle is not $H{$k}\n" }
loca($H{shelter_desc}, "Push an adjacent ally [1] away from you, out of harm's way, and gain [2] of movement.");
loca($H{aw_desc}, "Spend $COURAGE during a fight to awaken the Aspect of Courage until combat ends. Each goal you reach awakens one more tier."
    . '<br><br>Level 3: spend 3 Courage to awaken ' . tag($NS[0], $TN[0]) . " and $INFINITY."
    . '<br><br>Level 7: spend 5 Courage to also awaken ' . tag($NS[1], $TN[1]) . '.'
    . '<br><br>Level 12: spend 8 Courage to also awaken ' . tag($NS[2], $TN[2]) . '.'
    . '<br><br>The ' . tag('ASPECT_PROGRESS_STRENGTH', 'Awakening Progress') . ' status shows how much is left to the next tier.');
loca($H{p1_desc}, $TIER[0]);
loca($H{p2_desc}, $TIER[1]);
loca($H{p3_name}, $TN[2]);
loca($H{p3_desc}, $TIER[2]);
loca($H{awake_name}, '8 - Strength');
loca($H{awake_desc}, 'Awakened as the Aspect of Courage until combat ends.');
loca($H{$_}, 'Awakening Progress') for qw(prog_name prog1_name prog2_name prog3_name);
loca($H{prog_desc}, "$COURAGE spent towards your next Awakening tier.");
loca($H{prog1_desc}, "$COURAGE left to spend to awaken " . tag($NS[0], $TN[0]) . " and $INFINITY.");
loca($H{prog2_desc}, "$COURAGE left to spend to awaken " . tag($NS[1], $TN[1]) . '.');
loca($H{prog3_desc}, "$COURAGE left to spend to awaken " . tag($NS[2], $TN[2]) . '.');

# ---------------------------------------------------------------- F1 + damage: Lion's Pounce
$p .= "\n# F1, damage: Lion's Pounce leaps without opportunity attacks; +1d6 (+1d6 per slot level above 1)\n\@file Spell_Projectile\n";
my $PO = 'Projectile_Arcana_Created_Spell_PounceShelter_Pounce';
expect($PO, 'SpellFlags', 'IsJump;IgnoreVisionBlock;IsHarmful'); set($PO, 'SpellFlags', 'IsJump;IgnoreVisionBlock;IsHarmful;IgnoreAoO');
expect($PO, 'DescriptionParams', '2d6'); set($PO, 'DescriptionParams', '1d6');
for my $s (2 .. 6) { expect("${PO}_$s", 'DescriptionParams', ($s + 1) . 'd6'); set("${PO}_$s", 'DescriptionParams', "${s}d6") }
$p .= "\@file Status_BOOST\n";
for my $s (1 .. 6) {
    my $n = $s == 1 ? 'LIONHEART_POUNCE' : "LIONHEART_POUNCE_$s";
    swap($n, 'Boosts', 'CharacterWeaponDamage(' . ($s + 1) . 'd6)', "CharacterWeaponDamage(${s}d6)");
    expect($n, 'DescriptionParams', ($s + 1) . 'd6'); set($n, 'DescriptionParams', "${s}d6");
}

# ---------------------------------------------------------------- damage: Lion's Rend +1d8 (+1d8 per slot level above 1)
$p .= "\n# damage: Lion's Rend\n\@file Spell_Target\n";
my $RE = 'Target_Arcana_Created_Spell_RendThrow_Rend';
for my $s (1 .. 6) {
    my $n = $s == 1 ? $RE : "${RE}_$s"; my ($o, $w) = (($s + 1) . 'd8', "${s}d8");
    swap($n, 'SpellSuccess', "MainMeleeWeapon+$o,", "MainMeleeWeapon+$w,");
    swap($n, 'TooltipDamageList', "MainMeleeWeapon+$o,", "MainMeleeWeapon+$w,");
}

# ---------------------------------------------------------------- F2: Maiden's Throw targets up to Large
$p .= "\n# F2: the vanilla size test\n";
swap('Target_Arcana_Created_Spell_RendThrow_Throw', 'TargetConditions', 'SizeEqualOrSmaller(Size.Large)', 'TargetSizeEqualOrSmaller(Size.Large) and CanShoveWeight() and IsMovable()');

# ---------------------------------------------------------------- F4: Unbowed as a status the Lion gives
$p .= "\n# F4: Unbowed is LIONHEART_UNBOWED, given by the Lion with The Garland I, taken by the Maiden\n\@file Passive\n";
my $GB = get('Arcana_Passive_TheGarland_I', 'Boosts');
my $GW = "IF(HasAnyStatus({'LIONHEART_LION','LIONHEART_LION_4','LIONHEART_LION_8'},{},{},context.Source)):StatusImmunity(SG_Prone);IF(HasAnyStatus({'LIONHEART_LION','LIONHEART_LION_4','LIONHEART_LION_8'},{},{},context.Source)):Tag(CANT_SHOVE_THROW);UnlockInterrupt(Interrupt_Arcana_Inner_Reaction_TurnTheBlow)";
die "Garland I Boosts: '$GB'\n" unless $GB eq $GW;
set('Arcana_Passive_TheGarland_I', 'Boosts', 'UnlockInterrupt(Interrupt_Arcana_Inner_Reaction_TurnTheBlow)');
$p .= "\@file Status_BOOST\n";
for my $n (qw(LIONHEART_LION LIONHEART_LION_4 LIONHEART_LION_8)) {
    my $v = get($n, 'OnApplyFunctors'); die "$n OnApply: $v\n" unless $v =~ /^\Q${NOT_INF}RemoveStatus(LIONHEART_MAIDEN)/;
    set($n, 'OnApplyFunctors', "IF(HasPassive('Arcana_Passive_TheGarland_I')):ApplyStatus(LIONHEART_UNBOWED,100,-1);$v");
    # the Lion leaving without the Maiden (Infinity ends, the fight ends): a rank change keeps a Lion on, so Unbowed stays
    expect($n, 'OnRemoveFunctors', '');
    set($n, 'OnRemoveFunctors', "IF(not HasAnyStatus({'LIONHEART_LION','LIONHEART_LION_4','LIONHEART_LION_8'})):RemoveStatus(LIONHEART_UNBOWED)");
}
for my $n (qw(LIONHEART_MAIDEN LIONHEART_MAIDEN_4 LIONHEART_MAIDEN_8)) {
    my $v = get($n, 'OnApplyFunctors'); die "$n OnApply: $v\n" unless $v =~ /\Q${NOT_INF}RemoveStatus(LIONHEART_LION_8)\E$/;
    set($n, 'OnApplyFunctors', "$v;${NOT_INF}RemoveStatus(LIONHEART_UNBOWED)");
}

# ---------------------------------------------------------------- Awakening (_SUBCLASS_STANDARD 7.1)
$p .= "\n# Awakening on the Windborn model: icons, tier statuses with their own texts\n";
for my $n (qw(ASPECT_AWAKENED_STRENGTH ASPECT_PROGRESS_STRENGTH ASPECT_PROGRESS_STRENGTH_I ASPECT_PROGRESS_STRENGTH_II ASPECT_PROGRESS_STRENGTH_III)) {
    set($n, 'Icon', 'Action_Mag_SpellSlotRestoration') }
for my $i (0 .. 2) {
    my $n = "ASPECT_AWAKENED_STRENGTH_$R[$i]";
    set($n, 'Icon', 'Action_Mag_SpellSlotRestoration_' . ($i + 1));
    set($n, 'DisplayName', "{{LH_AWAKENED_$R[$i]_NAME}}");
    set($n, 'Description', "{{LH_AWAKENED_$R[$i]_DESC}}");
}
$p .= "\@file Passive\n";
set('Arcana_Passive_Aspect_Strength_Awakening', 'Icon', 'Action_Mag_SpellSlotRestoration');
set("Arcana_Passive_Aspect_Strength_$R[$_]", 'Icon', 'Action_Mag_SpellSlotRestoration_' . ($_ + 1)) for 0 .. 2;

# ---------------------------------------------------------------- F5: Turn the Blow pushes through an inner spell
$p .= "\n# F5: Turn the Blow casts Target_Arcana_Inner_Spell_TurnTheBlow at the attacker (vanilla Riposte's UseSpell(SWAP,...))\n\@file Interrupt\n";
expect('Interrupt_Arcana_Inner_Reaction_TurnTheBlow', 'Properties', 'Force(OBSERVER_SOURCE,1.5,OriginToEntity,Aggressive)');
set('Interrupt_Arcana_Inner_Reaction_TurnTheBlow', 'Properties', 'UseSpell(SWAP,Target_Arcana_Inner_Spell_TurnTheBlow,true,true,true)');

# ---------------------------------------------------------------- new entries
my $ttb_n = get('Interrupt_Arcana_Inner_Reaction_TurnTheBlow', 'DisplayName');
my $ttb_d = get('Interrupt_Arcana_Inner_Reaction_TurnTheBlow', 'Description');
my $shove = get('Target_Arcana_Created_Spell_PounceShelter_Shelter', 'SpellAnimation') || die "Shelter has no SpellAnimation\n";
my $new = '';
sub entry { my ($name, $type, @kv) = @_; my $s = qq{new entry "$name"\ntype "$type"\n};
    while (my ($k, $v) = splice @kv, 0, 2) { die "$name $k: quote\n" if $v =~ /"/; $s .= qq{data "$k" "$v"\n} } "$s\n" }
$new .= "\n\@file Spell_Target\n\@section Target_LIONHEART SPELLS\n\n";
$new .= entry('Target_Arcana_Inner_Spell_TurnTheBlow', 'SpellData', SpellType => 'Target', Level => '0', SpellSchool => 'Evocation',
    TargetRadius => '3', TargetConditions => 'Character() and not Self() and not Dead()',
    SpellProperties => 'Force(1.5,OriginToEntity,Aggressive)',
    Icon => 'Action_Shove', DisplayName => $ttb_n, Description => $ttb_d, DescriptionParams => 'Distance(1.5)',
    CastTextEvent => 'Cast', SpellAnimation => $shove, SpellAnimationIntentType => 'Aggressive',
    SpellFlags => 'IsMelee;IsHarmful', HitAnimationType => 'PhysicalDamage');
$new .= "\@file Status_BOOST\n\@section LIONHEART STATUS\n\n";
$new .= entry('LIONHEART_UNBOWED', 'StatusData', StatusType => 'BOOST', DisplayName => '{{LH_UNBOWED_NAME}}',
    Description => '{{LH_UNBOWED_DESC}}', StackId => 'LIONHEART_UNBOWED', StackType => 'Overwrite',
    Boosts => 'StatusImmunity(SG_Prone);Tag(CANT_SHOVE_THROW)',
    StatusPropertyFlags => "IgnoreResting;$HIDDEN", StatusGroups => 'SG_RemoveOnRespec');
$new .= entry('LIONHEART_MANY_HEADS', 'StatusData', StatusType => 'BOOST', DisplayName => '{{LH_MANY_HEADS_NAME}}',
    Description => '{{LH_MANY_HEADS_DESC}}', StackId => 'LIONHEART_MANY_HEADS', StackType => 'Overwrite', StatusPropertyFlags => $HIDDEN);

open my $o, '>:raw', $OUT or die "$OUT: $!";
print $o "# ARC-0040 (Lionheart fixes): built by make_patch.pl from the game's live entries -- do not edit by hand.\n"
       . "# Apply: perl stats_add.pl arc0040.patch --apply (game and Toolkit closed), then sort_stats.pl.\n\n"
       . $loca . $new . $p;
close $o;
my $n = () = $p =~ /^\@set /mg; my $l = () = $loca =~ /^\@loca /mg; my $e = () = $new =~ /^new entry /mg;
print "$OUT: $e new entries, $n sets, $l strings\n";
