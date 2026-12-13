#!/usr/bin/perl
# ARC-0025 -- QA notes 2026-12-13 (fourth round), Owner answers the same day:
#  - Dusk and Nightfall stay while the ally is below the line, even after her heal (Owner: "tem que ser persistentes
#    mesmo apos a cura do Starchild"). Every heal on a marked ally still answers ("Toda cura responde"). So the heals
#    stop removing the mark: every IF(...):RemoveStatus(STARCHILD_DUSK|STARCHILD_NIGHTFALL) functor goes (the goal's
#    Answered -> Lift rule goes too, in the _wip copy of ARCANA_Starchild_Dusk.txt). The crossings still move the mark:
#    up past 1/4 Nightfall steps back to Dusk, up past 1/2 either lifts, Downed clears.
#  - Sunshower: allies within 3 m lose what the target lost ("Igual ao alvo"). On a marked target the card puts a
#    1-turn hidden STARCHILD_RAIN_FULL_TECH on her; the spill (cast by the goal with her as source) then applies
#    STARCHILD_RAIN_CLEANSE (the full list) on each ally it reaches. Unmarked target: the short list, as before.
# Reads the 51 copy of the Public stats (synced with the game); writes 213_marks_stay.patch for stats_add.pl.
use strict; use warnings;

my $PUB = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/51_Mod_Source/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
sub entries { my $f = shift; open my $fh, '<:raw', "$PUB/$f.txt" or die "$f: $!"; local $/; my $s = <$fh>; $s =~ s/\r\n/\n/g;
    my (%e, @order); for my $b (split /\n\n+/, $s) { next unless $b =~ /^new entry "([^"]+)"/m; my $n = $1; push @order, $n;
        $e{$n}{$1} = $2 while $b =~ /^data "(\w+)" "(.*)"$/mg; } return (\%e, \@order) }

my @out;
my $mark = qr/(?:AOE:)?IF\((?:[^()]|\((?:[^()]|\([^()]*\))*\))*\):RemoveStatus\(STARCHILD_(?:DUSK|NIGHTFALL)\)/;
my %count;
for my $file (qw(Spell_Target Spell_Shout Spell_Projectile Interrupt)) {
    my ($E, $O) = entries($file); my @sets;
    for my $n (@$O) { for my $fld (qw(SpellProperties SpellSuccess SpellFail)) { my $sp = $E->{$n}{$fld} // next; next unless $sp =~ $mark;
        my @f = split /;/, $sp; my $before = @f;
        # a functor never holds a ';' inside its IF(...) in these entries; check the split is clean
        die "$n: unbalanced functor\n" if grep { (() = /\(/g) != (() = /\)/g) } @f;
        @f = grep { !/^$mark$/ } @f; $count{$file} += $before - @f;
        die "$n: a mark removal left behind\n" if join(';', @f) =~ /RemoveStatus\(STARCHILD_(?:DUSK|NIGHTFALL)\)/;
        push @sets, [$n, join(';', @f), $fld] } }
    next unless @sets; push @out, "\@file $file"; push @out, "\@set $_->[0] $_->[2] \"$_->[1]\"" for @sets }

# Sunshower: mark her when the target is marked, before the spill status goes on
my ($T) = entries('Spell_Target'); my ($P) = entries('Spell_Projectile');
my $cond = "IF((HasStatus('STARCHILD_DUSK') or HasStatus('STARCHILD_NIGHTFALL'))):ApplyStatus(SELF,STARCHILD_RAIN_FULL_TECH,100,1)";
my @sun;
for my $k ('', '_3', '_4', '_5', '_6') {
    my $n = "Target_Arcana_Created_Spell_CleansingRain_Sunshower$k";
    # the stripped version from above, if it was there
    my ($line) = grep { /^\@set \Q$n\E SpellProperties / } @out;
    my $sp = $line ? ($line =~ /SpellProperties "(.*)"$/)[0] : $T->{$n}{SpellProperties} // die "no $n\n";
    my $spill = "ApplyStatus(STARCHILD_RAIN_SPILL_TECH$k,100,1)";
    my $c = () = $sp =~ /\Q$spill\E/g; die "$n: spill status found $c times\n" unless $c == 1;
    $sp =~ s/\Q$spill\E/$cond;$spill/;
    if ($line) { $_ = "\@set $n SpellProperties \"$sp\"" for grep { $_ eq $line } @out } else { push @sun, "\@set $n SpellProperties \"$sp\"" } }
push @out, '@file Spell_Target', @sun if @sun;

my $add = "AOE:IF(Ally() and not Self() and not Dead() and not HasStatus('STARCHILD_SPILL_TECH') and HasStatus('STARCHILD_RAIN_FULL_TECH',context.Source)):ApplyStatus(STARCHILD_RAIN_CLEANSE,100,0)";
push @out, '@file Spell_Projectile';
for my $k ('', '_3', '_4', '_5', '_6') {
    my $n = "Projectile_Arcana_Inner_Spell_CleansingRain_Spill$k";
    my $sp = $P->{$n}{SpellProperties} // die "no $n SpellProperties\n";
    die "$n already has it\n" if $sp =~ /STARCHILD_RAIN_FULL_TECH/;
    push @out, "\@set $n SpellProperties \"$add;$sp\"" }

push @out, '@file Status_BOOST', '@section STARCHILD STATUS', <<'EOS';
new entry "STARCHILD_RAIN_FULL_TECH"
type "StatusData"
data "StatusType" "BOOST"
data "Icon" "GenericIcon_Intent_Healing"
data "StackId" "STARCHILD_RAIN_FULL_TECH"
data "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator;NonExtendable"
EOS

open my $o, '>:raw', '213_marks_stay.patch' or die; print $o "# ARC-0025 QA round 4 -- written by 213_mk_marks_stay.pl; apply in a [fechado] ARC-0025 turn.\n", join("\n", @out), "\n"; close $o;
printf "ok: removed %s mark functors; Sunshower 5 + spill 5; 1 new status\n", join(', ', map { "$_ $count{$_}" } sort keys %count);
