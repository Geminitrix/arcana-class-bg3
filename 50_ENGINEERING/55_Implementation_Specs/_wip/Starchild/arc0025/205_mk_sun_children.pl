#!/usr/bin/perl
# ARC-0025 -- the Sun children of Hesperus (Last Ray), Cleansing Rain (Sunshower) and Rekindle (Phoenix Light) hit one
# target (Owner 2026-12-13, "Sim, incluir"). They carried AreaRadius 3, which ran the whole list (heal, answer, riders,
# first-heal gate) on every creature in the area -- the cause of Noonday Pour's doubled cost, heal and answer.
# Now: no AreaRadius, no TARGET:; the spill (every AOE: functor, as it was) becomes its own projectile,
# Projectile_Arcana_Inner_Spell_<Card>_Spill[_k]; the spell puts STARCHILD_SPILL_TECH and STARCHILD_<CARD>_SPILL_TECH[_k]
# on the ally, and ARCANA_Starchild_Outpouring answers the second with the explosion (Hesperus is cast by UseSpell from
# its interrupt, so the goal does not rely on cast events) and clears both.
# Reads the game's current Public stats; writes 205_sun_children.patch (stats_add.pl) and 205_goal_rows.txt (the goal's
# DB_ARCANA_Starchild_Burst rows).
use strict; use warnings;

my $PUB = $ENV{ARC_PUB} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
sub entries { my $f = shift; open my $fh, '<:raw', "$PUB/$f.txt" or die "$f: $!"; local $/; my $s = <$fh>; $s =~ s/\r\n/\n/g;
    my %e; for my $b (split /\n\n+/, $s) { next unless $b =~ /^new entry "([^"]+)"/m; my $n = $1;
        $e{$n}{$1} = $2 while $b =~ /^data "(\w+)" "(.*)"$/mg; } \%e }
my $T = entries('Spell_Target');
my $P = entries('Spell_Projectile');
my $sun = $P->{'Projectile_Arcana_Inner_Spell_Outpouring_Sunburn'} or die 'no Sunburn template';

my @cards = (   # root spell, card word for ids, status word
    ['Target_Arcana_Inner_Spell_Hesperus_LastRay',             'Hesperus',      'HESPERUS'],
    ['Target_Arcana_Created_Spell_CleansingRain_Sunshower',    'CleansingRain', 'RAIN'],
    ['Target_Arcana_Created_Spell_Rekindle_PhoenixLight',      'Rekindle',      'REKINDLE'],
);
my (@spells, @proj, @stat, @rows, $errors);
sub fail { print STDERR "ERROR: @_\n"; $errors++ }
for my $c (@cards) {
    my ($root, $word, $sw) = @$c;
    fail("$root: no AreaRadius") unless ($T->{$root}{AreaRadius} // '') eq '3';
    push @spells, "\@unset $root AreaRadius";
    my @names = sort grep { $_ eq $root || /^\Q$root\E_\d$/ } keys %$T;
    my $first = 1;
    for my $n (@names) {
        my ($k) = $n =~ /_(\d)$/; my $sfx = $n eq $root ? '' : "_$k";
        fail("$n sets AreaRadius") if $n ne $root && exists $T->{$n}{AreaRadius};
        my $sp = $T->{$n}{SpellProperties} // do { fail("$n: no SpellProperties"); next };
        my (@keep, @aoe, $tech);
        for my $f (split /;/, $sp) {
            $f =~ s/^TARGET://;
            if ($f =~ /^AOE:/) { push @aoe, $f; next }
            next if $f eq 'RemoveStatus(STARCHILD_SPILL_TECH)';
            push @keep, $f;
            if ($f eq 'ApplyStatus(STARCHILD_SPILL_TECH,100,1)') { push @keep, "ApplyStatus(STARCHILD_${sw}_SPILL_TECH$sfx,100,1)"; $tech++ }
        }
        fail("$n: spill status found ".($tech // 0)." times") unless ($tech // 0) == 1;
        fail("$n: no AOE functor") unless @aoe;
        fail("$n: a functor still reaches an area") if grep { /AOE:|CreateExplosion/ } @keep;
        my $new = join ';', @keep; fail("$n: long line") if length($new) > 3900;
        push @spells, "\@set $n SpellProperties \"$new\"";
        my $pn = "Projectile_Arcana_Inner_Spell_${word}_Spill$sfx";
        my $props = join ';', @aoe;
        if ($first) {
            push @proj, '', "new entry \"$pn\"", 'type "SpellData"', 'data "SpellType" "Projectile"',
                "data \"SpellProperties\" \"$props\"", 'data "ExplodeRadius" "3"', 'data "TargetConditions" "not Dead()"',
                (map { "data \"$_\" \"$sun->{$_}\"" } qw(Trajectories Icon)),
                "data \"DisplayName\" \"$T->{$root}{DisplayName}\"", 'data "CastTextEvent" "Cast"',
                "data \"SpellAnimation\" \"$sun->{SpellAnimation}\"";
        } else {
            push @proj, '', "new entry \"$pn\"", 'type "SpellData"', 'data "SpellType" "Projectile"',
                "using \"Projectile_Arcana_Inner_Spell_${word}_Spill\"", "data \"SpellProperties\" \"$props\"";
        }
        fail("$pn exists already") if $P->{$pn};
        my $lvl = $T->{$n}{PowerLevel} // $T->{$n}{Level} // 1;
        push @stat, '', "new entry \"STARCHILD_${sw}_SPILL_TECH$sfx\"", 'type "StatusData"', 'data "StatusType" "BOOST"',
            'data "Icon" "GenericIcon_Intent_Healing"', "data \"StackId\" \"STARCHILD_${sw}_SPILL_TECH$sfx\"",
            'data "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator;NonExtendable"';
        push @rows, "DB_ARCANA_Starchild_Burst(\"STARCHILD_${sw}_SPILL_TECH$sfx\", \"$pn\", $lvl);";
        $first = 0;
        printf "%-55s spill: %d functor(s), level %s\n", $n, scalar(@aoe), $lvl;
    }
}
die "$errors error(s)\n" if $errors;
open my $o, '>:raw', '205_sun_children.patch' or die;
print $o "# ARC-0025 -- Last Ray, Sunshower and Phoenix Light hit one target; their spill bursts from ARCANA_Starchild_Outpouring\n",
    "# (Owner 2026-12-13). Written by 205_mk_sun_children.pl from the game's current stats.\n\n",
    "\@file Spell_Target\n", join("\n", @spells), "\n\n\@file Spell_Projectile\n\@section Projectile_STARCHILD SPELLS\n",
    join("\n", @proj), "\n\n\@file Status_BOOST\n\@section STARCHILD STATUS\n", join("\n", @stat), "\n";
close $o;
open my $r, '>:raw', '205_goal_rows.txt' or die; print $r join("\n", @rows), "\n"; close $r;
print scalar(@rows), " spills\n";
