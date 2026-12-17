#!/usr/bin/perl
# Tests for gen_awakening_progress.pl (ARC-0007).   perl t/gen_awakening_progress.t
use strict; use warnings; no warnings 'once';
use Test::More;
use File::Basename qw(dirname);
use Cwd qw(abs_path);
require(abs_path(dirname(__FILE__)) . '/../gen_awakening_progress.pl');
sub none { my ($name, @bad) = @_; is_deeply(\@bad, [], $name) }
sub block { my ($p, $id) = @_; my ($b) = $p =~ /(^new entry "\Q$id\E"\n.*?)\n\n/ms; $b // '' }

my %goals = Awake::goals();
is_deeply($goals{TEMPERANCE}, [3, 5, 8], 'goals read from the live ARCANA_Aspect_Common rows (Temperance; ARC-0046 N1: 3 / 5 / 8)');
is_deeply($goals{FOOL}, [3, 5, 8], 'goals: Fool');
is_deeply($goals{STAR}, [3, 5, 8], 'goals: Star (marks answered, ARC-0025)');

my ($p, %lt) = Awake::build_patch();
my @ids = map { my $a = $_; map { "ASPECT_PROGRESS_${a}_$_" } qw(I II III) } @Awake::ORDER;
is(scalar(@ids), 21, '7 Aspects x 3 tiers');
none('every tier has its progress status', grep { block($p, $_) eq '' } @ids);
none('progress statuses share the Aspect\'s StackId, so the next tier replaces the last', map { my $a = $_;
    grep { block($p, "ASPECT_PROGRESS_${a}_$_") !~ /^data "StackId" "ASPECT_PROGRESS_$a"$/m } qw(I II III) } @Awake::ORDER);
none('progress statuses: a frozen number, shown, gone with the combat', grep { my $b = block($p, $_);
    $b !~ /"StatusPropertyFlags" "FreezeDuration;IgnoreResting;ForceOverhead"/ || $b !~ /"RemoveEvents" "OnCombatEnded"/ || $b !~ /"StackType" "Overwrite"/ } @ids);
my %is_model = map { $_ => 1 } grep { $Awake::A{$_}{model} } @Awake::ORDER;
none('named Awakening (Awakening Progress on the Windborn model)', grep { my ($a) = /^ASPECT_PROGRESS_(\w+?)_I+$/;
    ($lt{"AW_${_}_NAME"} // '') ne ($is_model{$a} ? 'Awakening Progress' : 'Awakening') } @ids);
# ARC-0040: the Lionheart on the Windborn model
is($Awake::A{STRENGTH}{tiers}[2], 'The Twelfth Labour', 'Strength: Tier III is The Twelfth Labour');
is($lt{AW_ASPECT_PROGRESS_STRENGTH_III_DESC}, '<LSTag Type="Status" Tooltip="LIONHEART_COURAGE_1">Courage</LSTag> left to spend to awaken <LSTag Type="Status" Tooltip="LIONHEART_TWELFTH_LABOUR">The Twelfth Labour</LSTag>.', 'Strength: the progress text opens the tier status');
unlike($p, qr/^\@loca \S+ Spend .*Courage.* during a fight/m, 'Strength: its Awakening passive belongs to gen_lionheart (not in this patch)');
like(block($p, 'ASPECT_PROGRESS_STRENGTH_I'), qr/^data "Icon" "Action_Mag_SpellSlotRestoration"$/m, 'Strength: the Awakening icon');
is($lt{AW_ASPECT_PROGRESS_HIGHPRIESTESS_I_DESC}, 'Stacks of Doubt left to apply to awaken Veiled.', 'text: what is left and the next tier');
# ARC-0046 (R75, R80): the Heartsong on the Windborn model
ok($Awake::A{TEMPERANCE}{model}, 'Temperance: the Windborn model (its passive belongs to gen_emotion_alchemy)');
is($Awake::A{TEMPERANCE}{tiers}[2], 'The Golden Ewer', 'Temperance: Tier III is The Golden Ewer');
is($lt{AW_ASPECT_PROGRESS_TEMPERANCE_I_DESC}, '<LSTag Type="Status" Tooltip="HEARTSONG_TERM_REACTION">Reactions</LSTag> left to cause to awaken <LSTag Type="Status" Tooltip="RESONANCE">Resonance</LSTag> and <LSTag Type="Spell" Tooltip="Shout_Arcana_Created_Spell_Aspect_TwoCups">The Two Cups</LSTag>.', 'Temperance: the progress text opens the tier and the card');
is($lt{AW_ASPECT_PROGRESS_TEMPERANCE_III_DESC}, '<LSTag Type="Status" Tooltip="HEARTSONG_TERM_REACTION">Reactions</LSTag> left to cause to awaken <LSTag Type="Status" Tooltip="THE_GOLDEN_EWER">The Golden Ewer</LSTag>.', 'N6: Temperance Tier III');
like(block($p, 'ASPECT_PROGRESS_TEMPERANCE_II'), qr/^data "Icon" "Action_Mag_SpellSlotRestoration"$/m, 'Temperance: the Awakening icon');
like($lt{AW_ASPECT_PROGRESS_STAR_II_DESC}, qr/^Answers left to awaken <LSTag Type="Status" Tooltip="STARFALL">Starfall<\/LSTag>\./, 'text: Star in answers (the Windborn model)');
is($lt{AW_ASPECT_PROGRESS_DEATH_III_DESC}, 'Hit points left to lose to awaken the Aspect of Sorrow.', 'text: Death in hit points');
is($lt{AW_ASPECT_PROGRESS_FOOL_I_DESC}, 'Different enemies left to strike this round to awaken Wanderlust.', 'text: Fool, this round');
none('progress texts are one line, ASCII', grep { $lt{$_} =~ /<br>|[^\x00-\x7F]/ } grep { /^AW_ASPECT_PROGRESS_/ } keys %lt);

# the five Awakening passives, one shape
my %pt = Awake::passive_texts();
for my $a (grep { !$is_model{$_} } @Awake::ORDER) {
    my $t = $pt{$a};
    like($t, qr/during a fight to awaken the Aspect of \w+ until combat ends\./, "$a: what you do, then the Aspect");
    like($t, qr/Each goal you reach awakens one more tier\.<br><br>Level 3: [^<]+<LSTag Type="Passive" Tooltip="Arcana_Passive_Aspect_\w+_I">[^<]+<\/LSTag>\.<br><br>Level 7: [^<]+ to also gain <LSTag Type="Passive" Tooltip="Arcana_Passive_Aspect_\w+_II">[^<]+<\/LSTag>\.<br><br>Level 12: [^<]+ to awaken as the <LSTag Type="Passive" Tooltip="Arcana_Passive_Aspect_\w+_III">Aspect of \w+<\/LSTag>\./, "$a: one line per tier");
    like($t, qr/<br><br>The Awakening status shows how much is left to the next tier\.$/, "$a: says what the number means");
}
like($pt{STAR}, qr/Level 7: answer marks worth 5 to also gain/, 'Star: goal from the rows');
like($pt{DEATH}, qr/Level 12: lose 70% of your hit point maximum to awaken/, 'Death: 700 -> 70%');
like($pt{FOOL}, qr/If fewer enemies stand when your turn begins than a goal asks for, strikes on any enemy count towards that goal instead\./, 'Fool keeps its rule');
like($p, qr/^\@loca h76abef56g542egceedg9549gf86ef239edc5 /m, 'Fool\'s passive text changes in place (its handle)');
unlike($p, qr/^\@loca \S+ .*14 - Temperance/m, 'Temperance\'s passive belongs to gen_emotion_alchemy (not in this patch)');

# the countdown in ARCANA_Aspect_Common
my $d = Awake::display_block();
like($d, qr/IntegerSubtract\(_Goal, _Value, _Left\)/, 'left = goal - value');
like($d, qr/DB_ARCANA_AspectShow\(_Aspect, "HEAL"\)\r?\nAND\r?\nGetLevel\(_Char, _Level\)\r?\nAND\r?\nIntegerProduct\(_Left, _Level, _X\)\r?\nAND\r?\nIntegerSum\(_X, 99, _Up\)\r?\nAND\r?\nIntegerDivide\(_Up, 100, _HP\)/, 'Star: left x level / 100, rounded up');
like($d, qr/DB_ARCANA_AspectShow\(_Aspect, "LOSS"\)\r?\nAND\r?\nGetMaxHitpoints\(_Char, _Max\)\r?\nAND\r?\nIntegerProduct\(_Left, _Max, _X\)\r?\nAND\r?\nIntegerSum\(_X, 999, _Up\)\r?\nAND\r?\nIntegerDivide\(_Up, 1000, _HP\)/, 'Death: left x max HP / 1000, rounded up');
unlike($d, qr/_N < 100/, 'no 99 cap (it was for percentages)');
is(scalar(() = $d =~ /DB_ARCANA_AspectProgress\("\w+", [123], "ASPECT_PROGRESS_\w+_I+"\);/g), 21, 'the 21 progress rows');
like($d, qr/PROC_ARCANA_Aspect_Reset\(\(CHARACTER\)_Char\)\r?\nAND\r?\nDB_ARCANA_AspectProgress\(_Aspect, _Tier, _Status\)\r?\nTHEN\r?\nRemoveStatus\(_Char, _Status, _Char\);/, 'leaving the combat removes every progress status');
unlike($d, qr/[^\x00-\x7F]/, 'ASCII');
like($d, qr/\r\n/, 'CRLF');

# Temperance's named statuses are written by gen_emotion_alchemy.pl (stage 5): the progress texts open those ids
require(abs_path(dirname(__FILE__)) . '/../gen_emotion_alchemy.pl');
none('Temperance: each progress text opens the status gen_emotion_alchemy names for its tier', grep {
    $lt{"AW_ASPECT_PROGRESS_TEMPERANCE_$Awake::ROMAN[$_]_DESC"} !~ /Tooltip="$Alchemy::NAMED_TIER[$_]">\Q$Awake::A{TEMPERANCE}{tiers}[$_]\E</ } 0 .. 2);

done_testing();
