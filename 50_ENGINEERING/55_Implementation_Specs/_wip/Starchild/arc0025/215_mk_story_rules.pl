#!/usr/bin/perl
# ARC-0025 -- card rules to the Story (design 214_story_rules_design.md, plan 214_story_rules_plan.md; Owner 2026-12-13:
# heals stay in the spells, the spell keeps reading the mark, the rest moves to goals).
#  - First-heal riders: the 27 entries of Cleansing Rain, Rekindle and the Hesperus heals lose their Tier II / Tier III
#    rider functors and the FIRST_HEAL gate; they apply STARCHILD_HEAL_TECH_<N> instead and ARCANA_Starchild_Outpouring
#    runs PROC_ARCANA_Starchild_FirstHeal (the rules Outpouring already uses). Tier III's focused heal stays.
#  - The Great Star: _Answer keeps the 2d10 band; _Answer_5/_7/_9/_11 carry 3d10..6d10; the goal picks by level.
#  - Cleansing Rain's short list becomes STARCHILD_RAIN_PURGE (children and spills).
# Reads the 51 copy of the Public stats (synced with the game); writes 215_story_rules.patch for stats_add.pl.
use strict; use warnings;

my $PUB = $ENV{ARC_PUB} // 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/51_Mod_Source/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';   # ARC_PUB: read another copy (the game, in a [fechado] turn)
sub entries { my $f = shift; open my $fh, '<:raw', "$PUB/$f.txt" or die "$f: $!"; local $/; my $s = <$fh>; $s =~ s/\r\n/\n/g;
    my (%e, @o); for my $b (split /\n\n+/, $s) { next unless $b =~ /^new entry "([^"]+)"/m; my $n = $1; push @o, $n;
        $e{$n}{$1} = $2 while $b =~ /^data "(\w+)" "(.*)"$/mg; } return (\%e, \@o) }
my ($T, $TO) = entries('Spell_Target'); my ($P) = entries('Spell_Projectile'); my ($S) = entries('Status_BOOST');

my %HYMN = (Hesperus_Hesperus => 'STARS', Hesperus_LastRay => 'SUN', Hesperus_Moonrise => 'MOON',
    CleansingRain_Starwater => 'STARS', CleansingRain_Sunshower => 'SUN', CleansingRain_Moondew => 'MOON',
    Rekindle_Nova => 'STARS', Rekindle_PhoenixLight => 'SUN', Rekindle_NewMoon => 'MOON');
my %OTHER = (STARS => [qw(SUN MOON)], SUN => [qw(STARS MOON)], MOON => [qw(STARS SUN)]);
my $gate = qr/not HasStatus\('STARCHILD_FIRST_HEAL_TECH',context\.Source\)/;
my $short = qr/^(AOE:IF\([^:]*\):)?RemoveStatus\((SG_Poisoned|SG_Disease|SG_Paralyzed|SG_Blinded|ASTARION_WEAK)\)$/;

my (@set, %usedN, $nfirst, $npurge);
for my $n (@$TO) {
    my $sp = $T->{$n}{SpellProperties} // next;
    (my $base = $n) =~ s/^Target_Arcana_(?:Created|Inner)_Spell_//; $base =~ s/_\d$//;
    my @f = split /;/, $sp; my $changed = 0;
    if ($sp =~ $gate && $base !~ /^Outpouring_/) {   # Outpouring keeps its focused heal; its riders are already in the goal
        my $hymn = $HYMN{$base} // die "$n: unknown first-heal card\n";
        my ($N) = map { /STARCHILD_(?:TIDE|ECLIPSE_SPILL_TECH)_(\d),100/ ? $1 : () } grep { $_ =~ $gate } @f;   # from the riders only (Moonrise has its own TIDE_1)
        die "$n: no N\n" unless $N;
        # what the rule gives, as the spell has it today
        my %want = map { $_ => 1 } (
            "II<12:STARCHILD_STARFALL_$hymn", "II12:STARCHILD_STARFALL_${hymn}_12",
            (map { "III:STARCHILD_STARFALL_${_}_12" } @{$OTHER{$hymn}}),
            ($hymn ne 'MOON' ? "III:STARCHILD_TIDE_$N" : ()),
            ($hymn ne 'SUN' ? ("III:STARCHILD_SPILL_TECH", "III:STARCHILD_ECLIPSE_SPILL_TECH_$N") : ()));
        my (%have, @keep);
        for my $x (@f) {
            if ($x eq 'ApplyStatus(SELF,STARCHILD_FIRST_HEAL_TECH,100,1)') { next }
            if ($x =~ $gate && $x =~ /:ApplyStatus\((\w+),100,\d\)$/) { my $st = $1;
                my $t = $x =~ /STAR_II'/ ? ($x =~ /not ClassLevelHigherOrEqualThan\(12/ ? 'II<12' : 'II12') : 'III';
                $have{"$t:$st"} = 1; next }
            die "$n: gated functor not understood: $x\n" if $x =~ $gate && $x !~ /:RegainHitPoints\(\d+d4\)$/;
            push @keep, $x }
        my $a = join ',', sort keys %have; my $b = join ',', sort keys %want;
        die "$n: riders differ from the rule\n  have $a\n  want $b\n" unless $a eq $b;
        push @keep, "ApplyStatus(STARCHILD_HEAL_TECH_$N,100,1)"; $usedN{$N} = 1; $nfirst++;
        @f = @keep; $changed = 1 }
    if ($base =~ /^CleansingRain_/) {
        my @k = grep { $_ !~ $short } @f; die "$n: short list has ".(@f - @k)." lines\n" unless @f - @k == 5;
        @f = ('ApplyStatus(STARCHILD_RAIN_PURGE,100,0)', @k); $npurge++; $changed = 1 }
    push @set, "\@set $n SpellProperties \"" . join(';', @f) . '"' if $changed;
}

# The Great Star's answer, one spell per level band
my $gs = 'Target_Arcana_Inner_Spell_TheGreatStar_Answer';
my @g = split /;/, $T->{$gs}{SpellProperties};
my @fixed = grep { !/ClassLevelHigherOrEqualThan/ } @g;
my @band = grep { /ClassLevelHigherOrEqualThan/ } @g; die "Great Star: ".scalar(@band)." band lines\n" unless @band == 10;
my @answer;
for ([1, 2, ''], [5, 3, '_5'], [7, 4, '_7'], [9, 5, '_9'], [11, 6, '_11']) { my ($lvl, $k, $suf) = @$_;
    my @mine = grep { /RegainHitPoints\(${k}d10\+/ } @band; die "Great Star ${k}d10: ".scalar(@mine)."\n" unless @mine == 2;
    s/^IF\((?:not )?ClassLevelHigherOrEqualThan\(\d+,'Arcana',context\.Source\) and (?:not ClassLevelHigherOrEqualThan\(\d+,'Arcana',context\.Source\) and )?/IF(/ for @mine;
    die "Great Star: level guard left\n" if grep { /ClassLevel/ } @mine;
    my $sp = join ';', @mine, @fixed;
    if ($suf eq '') { push @set, "\@set $gs SpellProperties \"$sp\"" }
    else { push @answer, "new entry \"$gs$suf\"\ntype \"SpellData\"\ndata \"SpellType\" \"Target\"\nusing \"$gs\"\ndata \"SpellProperties\" \"$sp\"\n" } }

my @spill;
for my $k ('', '_3', '_4', '_5', '_6') { my $n = "Projectile_Arcana_Inner_Spell_CleansingRain_Spill$k";
    my @f = split /;/, $P->{$n}{SpellProperties} // die "no $n\n";
    my ($guard) = map { /^(AOE:IF\([^:]*\):)RemoveStatus\(SG_Poisoned\)$/ ? $1 : () } @f; die "$n: no guard\n" unless $guard;
    my @k = grep { $_ !~ $short } @f; die "$n: short list\n" unless @f - @k == 5;
    my $i = 0; $i++ while $i < @k && $k[$i] !~ /RegainHitPoints/;   # keep the cleanse lines before the heal
    splice @k, $i, 0, "${guard}ApplyStatus(STARCHILD_RAIN_PURGE,100,0)";
    push @spill, "\@set $n SpellProperties \"" . join(';', @k) . '"' }

die "STARCHILD_RAIN_PURGE exists\n" if $S->{STARCHILD_RAIN_PURGE};
my $tech = $S->{STARCHILD_RAIN_SPILL_TECH} // die; my @status;
for my $N (sort keys %usedN) { push @status, "new entry \"STARCHILD_HEAL_TECH_$N\"\ntype \"StatusData\"\ndata \"StatusType\" \"BOOST\"\n"
    . "data \"Icon\" \"$tech->{Icon}\"\ndata \"StackId\" \"STARCHILD_HEAL_TECH_$N\"\ndata \"StatusPropertyFlags\" \"$tech->{StatusPropertyFlags}\"\n" }
push @status, "new entry \"STARCHILD_RAIN_PURGE\"\ntype \"StatusData\"\ndata \"StatusType\" \"BOOST\"\ndata \"Icon\" \"GenericIcon_Intent_Healing\"\n"
    . "data \"StackId\" \"STARCHILD_RAIN_PURGE\"\ndata \"StatusPropertyFlags\" \"DisableOverhead;DisableCombatlog;DisablePortraitIndicator\"\n"
    . "data \"OnApplyFunctors\" \"RemoveStatus(SG_Poisoned);RemoveStatus(SG_Disease);RemoveStatus(SG_Paralyzed);RemoveStatus(SG_Blinded);RemoveStatus(ASTARION_WEAK)\"\n";
my @remove = map { "\@remove STARCHILD_ECLIPSE_SPILL_TECH_$_" } 2 .. 6;

my $out = join "\n", '# ARC-0025 card rules to the Story -- written by 215_mk_story_rules.pl; apply in a [fechado] ARC-0025 turn.',
    '@file Spell_Target', @set, '@section Target_STARCHILD SPELLS', @answer, '@file Spell_Projectile', @spill,
    '@file Status_BOOST', @remove, '@section STARCHILD STATUS', @status;
$out =~ s/\n+$/\n/;
die "a line over 4095\n" if grep { length > 4095 } split /\n/, $out;
die "a gate left\n" if $out =~ /FIRST_HEAL_TECH/ && $out =~ /ApplyStatus\(SELF,STARCHILD_FIRST_HEAL_TECH/;
open my $o, '>:raw', '215_story_rules.patch' or die; print $o $out; close $o;
printf "ok: %d first-heal entries (N %s), %d Cleansing Rain children + 5 spills purged, Great Star 1 + %d new, %d statuses, 5 removed\n",
    $nfirst, join(',', sort keys %usedN), $npurge, scalar(@answer), scalar(@status);
