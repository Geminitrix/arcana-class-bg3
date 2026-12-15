#!/usr/bin/perl
# Test of 64_progression_arc0046.pl on a scratch copy of the four files (SPEC_ARC-0046 feature 6).
#   perl t_progression_arc0046.t
use strict; use warnings;
use Test::More;
use File::Temp qw(tempdir);
use File::Path qw(make_path);
use File::Basename qw(dirname);
use File::Copy qw(copy);
use Cwd qw(abs_path);

my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my @FILES = ("Public/$M/Progressions/Progressions.lsx", "Editor/Mods/$M/Progressions/Progressions.tbl",
             "Public/$M/Lists/SpellLists.lsx", "Editor/Mods/$M/Lists/SpellLists.tbl");
my $script = abs_path(dirname(__FILE__)) . '/64_progression_arc0046.pl';
ok(-e $script, 'the script exists') or do { done_testing(); exit };

my $T = tempdir(CLEANUP => 1);
for my $f (@FILES) { make_path(dirname("$T/$f")); copy("$G/$f", "$T/$f") or die "$f: $!" }
sub rd { my $f = shift; open my $h, '<:raw', $f or die "$f: $!"; local $/; my $s = <$h>; close $h; $s }
sub run { local $ENV{BG3_DATA} = $T; my $o = `perl "$script" @_ 2>&1`; ($o, $? >> 8) }
my %before = map { $_ => rd("$T/$_") } @FILES;

my ($dry, $rc0) = run();
is($rc0, 0, 'dry run: every anchor found');
is_deeply({ map { $_ => rd("$T/$_") } @FILES }, \%before, 'dry run writes nothing');
my ($out, $rc) = run('--apply');
is($rc, 0, 'apply runs') or diag $out;

# the Heartsong's progression, level by level (LSX and TBL must agree)
sub lsx_levels { my %l; my $s = rd("$T/$FILES[0]");
    while ($s =~ /<node id="Progression">(.*?)\n\s*<\/node>/sg) { my $b = $1; next unless $b =~ /id="Name" type="LSString" value="Heartsong"/;
        my ($lv) = $b =~ /id="Level" type="uint8" value="(\d+)"/; next if $l{$lv};
        my ($p) = $b =~ /PassivesAdded" type="LSString" value="([^"]*)"/; my ($sel) = $b =~ /Selectors" type="LSString" value="([^"]*)"/;
        $l{$lv} = [$p // '', $sel // ''] } %l }
sub tbl_levels { my %l; my $s = rd("$T/$FILES[1]");
    while ($s =~ /<stat_object[^>]*>((?:(?!<\/stat_object>).)*?)<\/stat_object>/sg) { my $b = $1; next unless $b =~ /name="FSName" type="StringTableFieldDefinition" value="Heartsong"/;
        my ($lv) = $b =~ /name="Level" type="ByteTableFieldDefinition" value="(\d+)"/; next if $l{$lv};
        my ($p) = $b =~ /name="PassivesAdded" type="StringTableFieldDefinition" value="([^"]*)"/; my ($sel) = $b =~ /name="Selectors" type="StringTableFieldDefinition" value="([^"]*)"/;
        $l{$lv} = [$p // '', $sel // ''] } %l }
my %lx = lsx_levels(); my %tb = tbl_levels();
my $P = 'Arcana_Passive_';
my %want = (2 => "${P}WeaveSurge_2", 3 => "${P}Aspect_Temperance_I;${P}Aspect_Temperance_Awakening;${P}Opposites;${P}WeaveSurge_3",
            4 => "${P}DeeperFeelings_4", 5 => "${P}WeaveSurge_5;${P}EmotionalOverload_5", 8 => "${P}DeeperFeelings_8",
            9 => "${P}MixedFeelings;${P}EmotionalOverload_9");
for my $l (sort { $a <=> $b } keys %want) {
    is($lx{$l}[0], $want{$l}, "L$l passives (LSX)");
    is($tb{$l}[0], $want{$l}, "L$l passives (TBL)");
}
is($lx{9}[1], '', 'L9 grants no spell list (LSX)');
is($tb{9}[1], '', 'L9 grants no spell list (TBL)');
like($lx{10}[1], qr/AddSpells\(e9fb9260-2979-4c45-b326-59886e342963,/, 'L10 keeps its list');
{   # the levels this build does not touch stay as they were
    my %lx0; { my $s = $before{$FILES[0]}; while ($s =~ /<node id="Progression">(.*?)\n\s*<\/node>/sg) { my $b = $1; next unless $b =~ /value="Heartsong"/;
        my ($lv) = $b =~ /id="Level" type="uint8" value="(\d+)"/; next if $lx0{$lv}; $lx0{$lv} = $b } }
    my %lx1; { my $s = rd("$T/$FILES[0]"); while ($s =~ /<node id="Progression">(.*?)\n\s*<\/node>/sg) { my $b = $1; next unless $b =~ /value="Heartsong"/;
        my ($lv) = $b =~ /id="Level" type="uint8" value="(\d+)"/; next if $lx1{$lv}; $lx1{$lv} = $b } }
    my @changed = grep { $lx0{$_} ne $lx1{$_} } sort { $a <=> $b } keys %lx0;
    is_deeply(\@changed, [2, 3, 4, 5, 8, 9], 'only levels 2, 3, 4, 5, 8 and 9 change');
}

# the lists
my $sl = rd("$T/$FILES[2]"); my $st = rd("$T/$FILES[3]");
like($sl, qr/value="Heartsong Level 10"\/>\s*<attribute id="Spells" type="LSString" value="Target_Arcana_Drawn_Spell_EmotionalContagion;Shout_Arcana_Drawn_Reaction_Compassion"\/>/, 'L10: Contagion and Compassion (LSX)');
like($st, qr/value="Heartsong Level 10" \/>\s*<field name="Spells" type="StringTableFieldDefinition" value="Target_Arcana_Drawn_Spell_EmotionalContagion;Shout_Arcana_Drawn_Reaction_Compassion" \/>/, 'L10: Contagion and Compassion (TBL)');
unlike($sl, qr/f015022c-43e0-42f3-8f0a-0ab542e8641d|Heartsong Level 9/, 'the level-9 list is gone (LSX)');
unlike($st, qr/f015022c-43e0-42f3-8f0a-0ab542e8641d|Heartsong Level 9/, 'the level-9 list is gone (TBL)');
is(scalar(() = $sl =~ /<node id="SpellList">/g), scalar(() = $before{$FILES[2]} =~ /<node id="SpellList">/g) - 1, 'exactly one list less (LSX)');
is(scalar(() = $st =~ /<stat_object/g), scalar(() = $before{$FILES[3]} =~ /<stat_object/g) - 1, 'exactly one list less (TBL)');
is(scalar(() = $sl =~ /<node /g), scalar(() = $sl =~ /<\/node>/g) + scalar(() = $sl =~ /<node [^>]*\/>/g), 'LSX nodes balanced');
ok(($sl =~ /\r\n/) == ($before{$FILES[2]} =~ /\r\n/), 'line endings kept');

my ($again) = run('--apply');
like($again, qr/^nothing to change$/m, 'a second run changes nothing (idempotent)');

done_testing();
