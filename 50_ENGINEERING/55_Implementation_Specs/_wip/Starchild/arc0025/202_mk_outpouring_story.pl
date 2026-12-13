#!/usr/bin/perl
# ARC-0025 -- Outpouring and Comet Sunspark hit one target; the rest moves to ARCANA_Starchild_Outpouring.txt
# (Owner 2026-12-13: "Mover para o Story"). Also QA L1.13 (the cost is at least 1 when maximum HP is below 10, and
# then the spell can't be cast at 1 HP), QA L1.16 (Afterglow always 2 turns: StarchildMarkedAllyNear removed) and the
# Gale Deflection handle warning (4 hidden statuses lose their DisplayName, "Tirar o nome").
# Reads the game's current Public stats (the truth: the Owner's Toolkit re-saved Spell_Projectile) and writes
# 202_outpouring_story.patch for stats_add.pl.
#   perl 202_mk_outpouring_story.pl     (then stats_add.pl 202_outpouring_story.patch [--apply])
use strict; use warnings;

my $PUB = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
sub entries { my $f = shift; open my $fh, '<:raw', "$PUB/$f.txt" or die "$f: $!"; local $/; my $s = <$fh>; $s =~ s/\r\n/\n/g;
    my %e; for my $b (split /\n\n+/, $s) { next unless $b =~ /^new entry "([^"]+)"/m; my $n = $1;
        $e{$n}{$1} = $2 while $b =~ /^data "(\w+)" "(.*)"$/mg; } \%e }
my $T = entries('Spell_Target');
my $P = entries('Spell_Projectile');
my @out; my $errors = 0;
sub fail { print STDERR "ERROR: @_\n"; $errors++ }

my $SC = 'context.Source';
my $SMALL = "ArcanaMaxHPLessThan(10,$SC)";
my $REQ_ADD = " and not ($SMALL and HasHPLessThan(2,$SC))";

# ---------- Outpouring ----------
my @children;
for my $h (qw(LodestarBalm NoondayPour RisingTide)) { push @children, "Target_Arcana_Created_Spell_Outpouring_$h",
    map { "Target_Arcana_Created_Spell_Outpouring_${h}_$_" } 2..6 }
push @out, '@file Spell_Target';
my $sac_old = "IF(not HasStatus('STARCHILD_AFTERGLOW',$SC)):DealDamage(SELF,MaxHP/10,,)";
my @sac_new = ("IF(not HasStatus('STARCHILD_AFTERGLOW',$SC) and not $SMALL):DealDamage(SELF,MaxHP/10,,)",
               "IF(not HasStatus('STARCHILD_AFTERGLOW',$SC) and $SMALL):DealDamage(SELF,1,,)",
               "ApplyStatus(STARCHILD_SPILL_TECH,100,1)");
my %report;
for my $n (@children) {
    my $sp = $T->{$n}{SpellProperties} // do { fail("$n: no SpellProperties"); next };
    my @keep; my $sac = 0;
    for my $f (split /;/, $sp) {
        $f =~ s/^TARGET://;
        if ($f eq $sac_old) { push @keep, @sac_new; $sac++; next }
        next if $f =~ /ANSWERED_/;                                         # the answer: the goal
        next if $f =~ /^IF\(HasStatus\('STARCHILD_(?:NIGHTFALL|DUSK)'\)\):RemoveStatus\(STARCHILD_(?:NIGHTFALL|DUSK)\)$/;
        next if $f =~ /STARFALL_/;                                         # Tier II / III riders: the goal
        next if $f =~ /SPILL_TECH/;                                        # the old spill signals
        next if $f =~ /^AOE:/;                                             # Noonday Pour's spill: the goal
        next if $f =~ /CreateExplosion/;                                   # Sunburn, Eclipse spill: the goal
        next if $f =~ /STARCHILD_TIDE_\d/ && $f =~ /ASPECT_AWAKENED_STAR_III/;   # Eclipse's tide: the goal
        next if $f =~ /^ApplyStatus\(SELF,STARCHILD_FIRST_HEAL_TECH,100,1\)$/;   # the gate: the goal
        push @keep, $f;
    }
    fail("$n: sacrifice found $sac times") unless $sac == 1;
    my $new = join ';', @keep;
    fail("$n: line too long") if length($new) > 3900;
    push @out, "\@set $n SpellProperties \"$new\"";
    $report{$n} = \@keep;
}
for my $n ('Target_Arcana_Drawn_Gen_Outpouring', @children) {
    my $rc = $T->{$n}{RequirementConditions} // next;
    fail("$n: RequirementConditions already patched") if $rc =~ /ArcanaMaxHPLessThan/;
    push @out, "\@set $n RequirementConditions \"$rc$REQ_ADD\"";
}
push @out, '@unset Target_Arcana_Created_Spell_Outpouring_NoondayPour AreaRadius';
for my $n (@children) { fail("$n: AreaRadius") if $n ne 'Target_Arcana_Created_Spell_Outpouring_NoondayPour' && exists $T->{$n}{AreaRadius} }
push @out, '@loca h845507bagbbe6g4262g58e8g4b82265acf8e Costs [1] of your maximum hit points, at least 1, unless you have <LSTag Type="Status" Tooltip="STARCHILD_AFTERGLOW">Afterglow</LSTag>. Can\'t be cast at [2] hit points or fewer, or at 1 hit point.';

# ---------- Comet ----------
push @out, '', '@file Spell_Projectile';
my $pair = "IF(StarchildMarkedAllyNear()):ApplyStatus(SELF,STARCHILD_AFTERGLOW,100,3);IF(not StarchildMarkedAllyNear()):ApplyStatus(SELF,STARCHILD_AFTERGLOW,100,2)";
my $glow = 'ApplyStatus(SELF,STARCHILD_AFTERGLOW,100,2)';
for my $h (qw(ShootingStar CrescentDart Sunspark)) {
    for my $i ('', map { "_$_" } 2..6) {
        my $n = "Projectile_Arcana_Created_Spell_Comet_$h$i";
        my $ss = $P->{$n}{SpellSuccess} // do { fail("$n: no SpellSuccess"); next };
        my $c = () = $ss =~ /\Q$pair\E/g; fail("$n: Afterglow pair found $c times") unless $c == 1;
        if ($h eq 'Sunspark') {
            my ($d) = $ss =~ /^TARGET:DealDamage\((\d+)d8,Radiant,Magical\);/ or do { fail("$n: dice"); next };
            $ss = "DealDamage(${d}d8,Radiant,Magical);ApplyStatus(STARCHILD_COMET_SLOW,100,1);ApplyStatus(STARCHILD_SUNSPARK_TECH,100,1);$glow";
        } else { $ss =~ s/\Q$pair\E/$glow/ }
        push @out, "\@set $n SpellSuccess \"$ss\"";
    }
}
for my $n (keys %$P) { for my $k (keys %{$P->{$n}}) {
    next if $n =~ /^Projectile_Arcana_Created_Spell_Comet_/;
    fail("$n.$k still calls StarchildMarkedAllyNear") if $P->{$n}{$k} =~ /StarchildMarkedAllyNear/ } }
for my $n (keys %$T) { for my $k (keys %{$T->{$n}}) { fail("$n.$k calls StarchildMarkedAllyNear") if $T->{$n}{$k} =~ /StarchildMarkedAllyNear/ } }
push @out, '@unset Projectile_Arcana_Created_Spell_Comet_Sunspark AreaRadius', '@unset Projectile_Arcana_Created_Spell_Comet_Sunspark ExplodeRadius';
for my $i (map { "_$_" } 2..6) { for my $k (qw(AreaRadius ExplodeRadius)) {
    fail("Sunspark$i sets $k") if exists $P->{"Projectile_Arcana_Created_Spell_Comet_Sunspark$i"}{$k} } }

# new projectiles: Noonday Pour's spill (plain / answered at Nightfall) and the Sunspark splash
push @out, '@section Projectile_STARCHILD SPELLS';
my $sun = $P->{'Projectile_Arcana_Inner_Spell_Outpouring_Sunburn'} or fail('no Sunburn');
my $ALLY = "Ally() and not Self() and not Dead() and not HasStatus('STARCHILD_SPILL_TECH')";
sub spill { my ($d, $double) = @_; my $heal = $double ? "${d}d4+${d}d4" : "${d}d4";
    "AOE:IF($ALLY):RegainHitPoints($heal);AOE:IF($ALLY and HasStatus('STARCHILD_DAWNBRINGER_SUNRISE',$SC)):RegainHitPoints(${d}d4)" }
sub splash { my $d = shift; "AOE:IF(Enemy() and not Dead() and not HasStatus('STARCHILD_SUNSPARK_TECH')):DealDamage(${d}d4,Radiant,Magical)" }
sub root { my ($n, $props, $radius, $name, $dmg) = @_;
    my @l = ("new entry \"$n\"", 'type "SpellData"', 'data "SpellType" "Projectile"', "data \"SpellProperties\" \"$props\"",
        "data \"ExplodeRadius\" \"$radius\"", 'data "TargetConditions" "not Dead()"');
    push @l, map { "data \"$_\" \"$sun->{$_}\"" } qw(Trajectories Icon);
    push @l, "data \"DisplayName\" \"$name\"", 'data "CastTextEvent" "Cast"', "data \"SpellAnimation\" \"$sun->{SpellAnimation}\"";
    push @l, "data \"DamageType\" \"$dmg\"" if $dmg;
    ('', @l) }
sub child { my ($n, $parent, $props) = @_;
    ('', "new entry \"$n\"", 'type "SpellData"', 'data "SpellType" "Projectile"', "using \"$parent\"", "data \"SpellProperties\" \"$props\"") }
my $NOON = 'h17e2b908g3d46g740fg9aa2ge31fd0e75a5c;1';
my $SPARK = $P->{'Projectile_Arcana_Created_Spell_Comet_Sunspark'}{DisplayName} or fail('no Sunspark name');
my $S = 'Projectile_Arcana_Inner_Spell_Outpouring_Spill';
my $D = 'Projectile_Arcana_Inner_Spell_Outpouring_SpillDouble';
my $K = 'Projectile_Arcana_Inner_Spell_Comet_SunsparkSplash';
push @out, root($S, spill(1, 0), 3, $NOON, '');
push @out, child("${S}_$_", $S, spill($_, 0)) for 2..6;
push @out, child($D, $S, spill(1, 1));
push @out, child("${D}_$_", $D, spill($_, 1)) for 2..6;
push @out, root($K, splash(1), 2, $SPARK, 'Radiant');
push @out, child("${K}_$_", $K, splash($_)) for 2..6;
for my $n ($S, $D, $K) { fail("$n exists already") if $P->{$n} }

# ---------- statuses ----------
push @out, '', '@file Status_BOOST';
for my $n (qw(WANDERLUST_HIT_TECH PALERIDER_DREAD_AURA HARVEST_SPENT FINAL_TOLL_TECH)) { push @out, "\@unset $n DisplayName" }
push @out, '@section STARCHILD STATUS', '', 'new entry "STARCHILD_SUNSPARK_TECH"', 'type "StatusData"', 'data "StatusType" "BOOST"',
    'data "Icon" "GenericIcon_Intent_Damage"', 'data "StackId" "STARCHILD_SUNSPARK_TECH"',
    'data "StatusPropertyFlags" "DisableOverhead;DisableCombatlog;DisablePortraitIndicator;NonExtendable"';

die "$errors error(s)\n" if $errors;
my $head = <<'EOF';
# ARC-0025 -- Outpouring and Comet Sunspark hit one target (Owner 2026-12-13, QA_ARC-0025 notes). Written by
# 202_mk_outpouring_story.pl from the game's current stats.
# - An AreaRadius / ExplodeRadius on a spell runs its whole property list on every creature in the area
#   (osirislog 2026-12-13 16:19): Noonday Pour paid the 10% and burned once per ally, Sunspark hit its own target twice
#   and allies too, and Lodestar Balm / Rising Tide reached a second ally. Each spell now hits one target.
# - The spells keep the cost, the heal (with Daystar, her own mark, Rising Tide's tide and Tier III's focused heal) and
#   STARCHILD_SPILL_TECH on the ally; ARCANA_Starchild_Outpouring.txt answers the mark, adds the Tier II / III riders,
#   Noonday Pour's spill and Sunburn, the Eclipse spill and the first-heal gate, and Sunspark's splash
#   (STARCHILD_SUNSPARK_TECH keeps the target out).
# - QA L1.13: below 10 maximum HP the cost is 1 and the spell can't be cast at 1 HP (ArcanaMaxHPLessThan, khn).
# - QA L1.16: Afterglow always lasts 2 turns (the extra turn near a marked ally is removed).
# - Gale Deflection's handle warning: 4 hidden statuses of other subclasses carried its name at version 1.
EOF
open my $o, '>:raw', '202_outpouring_story.patch' or die; print $o $head, "\n", join("\n", @out), "\n"; close $o;
for my $n (qw(Target_Arcana_Created_Spell_Outpouring_LodestarBalm Target_Arcana_Created_Spell_Outpouring_NoondayPour_2 Target_Arcana_Created_Spell_Outpouring_RisingTide_6)) {
    print "== $n\n", map { "  $_\n" } @{$report{$n}} }
print "written: ", scalar(@out), " lines\n";
