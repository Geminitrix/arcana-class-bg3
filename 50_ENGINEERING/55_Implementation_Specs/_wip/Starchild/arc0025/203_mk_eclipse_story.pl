#!/usr/bin/perl
# ARC-0025 -- the Eclipse spill of Hesperus, Cleansing Rain and Rekindle moves to ARCANA_Starchild_Outpouring.txt
# (Owner 2026-12-13, "Sim, mover já"; the same suspect as Outpouring's second ally: a CreateExplosion in the list).
# Hesperus is cast by UseSpell from its interrupt, so the goal does not wait for the cast events: the spell puts
# STARCHILD_SPILL_TECH and STARCHILD_ECLIPSE_SPILL_TECH_<N> on the ally (Tier III, first heal), and the goal answers
# the second with CreateExplosion(ally, Projectile_Arcana_Inner_Spell_EclipseSpill_<N>) and takes both off.
# Reads the game's current Public stats and writes 203_eclipse_story.patch for stats_add.pl.
use strict; use warnings;

my $PUB = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
open my $fh, '<:raw', "$PUB/Spell_Target.txt" or die; local $/; my $s = <$fh>; close $fh; $s =~ s/\r\n/\n/g;
my %sp; for my $b (split /\n\n+/, $s) { next unless $b =~ /^new entry "([^"]+)"/m; my $n = $1;
    $sp{$n} = $1 if $b =~ /^data "SpellProperties" "(.*)"$/m }

my $G3 = "IF(HasStatus('ASPECT_AWAKENED_STAR_III',context.Source) and not HasStatus('STARCHILD_FIRST_HEAL_TECH',context.Source))";
my $old = qr/ApplyStatus\(STARCHILD_SPILL_TECH,100,1\);\Q$G3\E:CreateExplosion\(Projectile_Arcana_Inner_Spell_EclipseSpill_(\d)\);RemoveStatus\(STARCHILD_SPILL_TECH\)/;
my (@out, %used, $errors);
for my $n (sort grep { $sp{$_} =~ /EclipseSpill/ } keys %sp) {
    my $v = $sp{$n}; my $c = () = $v =~ /$old/g;
    if ($c != 1) { print STDERR "ERROR $n: pattern found $c times\n"; $errors++; next }
    $v =~ s/$old/$G3:ApplyStatus(STARCHILD_SPILL_TECH,100,1);$G3:ApplyStatus(STARCHILD_ECLIPSE_SPILL_TECH_$1,100,1)/;
    $used{$1}++;
    if ($v =~ /EclipseSpill|CreateExplosion/) { print STDERR "ERROR $n: an explosion is left\n"; $errors++ }
    push @out, "\@set $n SpellProperties \"$v\"";
}
die "$errors error(s)\n" if $errors;
my @n = sort keys %used;
push @out, '', '@file Status_BOOST', '@section STARCHILD STATUS';
for my $k (@n) { push @out, '', "new entry \"STARCHILD_ECLIPSE_SPILL_TECH_$k\"", 'type "StatusData"', 'data "StatusType" "BOOST"',
    'data "Icon" "GenericIcon_Intent_Healing"', "data \"StackId\" \"STARCHILD_ECLIPSE_SPILL_TECH_$k\"",
    'data "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator;NonExtendable"' }
open my $o, '>:raw', '203_eclipse_story.patch' or die;
print $o "# ARC-0025 -- Eclipse spill of Hesperus, Cleansing Rain and Rekindle through ARCANA_Starchild_Outpouring (Owner\n",
    "# 2026-12-13). Written by 203_mk_eclipse_story.pl from the game's current stats. The spell marks the ally\n",
    "# (STARCHILD_SPILL_TECH + STARCHILD_ECLIPSE_SPILL_TECH_N); the goal casts the spill around them and clears both.\n\n",
    "\@file Spell_Target\n", join("\n", @out), "\n";
close $o;
printf "%d children; N used: %s\n", scalar(grep { /^\@set/ } @out), join(',', map { "$_ x$used{$_}" } @n);
