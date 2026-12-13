#!/usr/bin/perl
# ARC-0025 -- the Toolkit reads stats lines into a 4096-character buffer ("Destination buffer too small to read line",
# Owner 2026-12-13): feature 18's Dawn transform spelled "Dusk or Nightfall" as "(Dusk-only or Dawn)" (17-19 times in
# each Cleansing Rain child, up to 6384 characters), and The Great Star's answer had an unmarked branch (5501).
# Both are rewritten here with the same logic: (DUSK and not DB) or NIGHTFALL or (DUSK and DB) == DUSK or NIGHTFALL;
# the goal answers only marked allies. Writes 196_line_length.patch (@set on the base entries; variants regenerated).
use strict; use warnings;
my $W = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip/Starchild/arc0025';
my $D = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
my $DAWN = "(HasStatus('STARCHILD_NIGHTFALL') or (HasStatus('STARCHILD_DUSK') and HasStatus('STARCHILD_DAWNBRINGER',context.Source)))";
my $DUSK = "(HasStatus('STARCHILD_DUSK') and not HasStatus('STARCHILD_DAWNBRINGER',context.Source))";
my $L = "($DUSK or $DAWN)"; my $S = "(HasStatus('STARCHILD_DUSK') or HasStatus('STARCHILD_NIGHTFALL'))";
open my $h, '<:raw', "$D/Spell_Target.txt" or die $!; my $t = do { local $/; <$h> };
open my $o, '>:raw', "$W/196_line_length.patch" or die $!;
print $o "# ARC-0025 -- stats lines under the Toolkit's 4096-character limit (written by 196_mk_line_length.pl).\n\n\@file Spell_Target\n";
for my $id (map { "Target_Arcana_Created_Spell_CleansingRain_$_" } qw(Starwater Sunshower Moondew)) {
  my ($blk) = $t =~ /^new entry "\Q$id\E"\r?\n(.*?)(?=^new entry|\z)/ms or die "no $id";
  my ($v) = $blk =~ /^data "SpellProperties" "(.*)"\r?$/m or die "no props $id";
  my $n = () = $v =~ /\Q$L\E/g; die "$id: nothing to merge" unless $n; $v =~ s/\Q$L\E/$S/g;
  printf STDERR "%-48s %2d merged, %d chars\n", $id, $n, length $v;
  print $o qq{\@set $id SpellProperties "$v"\n} }
open my $p, '<:raw', "$W/190a_awakening.patch" or die $!; my $pt = do { local $/; <$p> };
my ($ans) = $pt =~ /^new entry "Target_Arcana_Inner_Spell_TheGreatStar_Answer"\n.*?^data "SpellProperties" "(.*?)"$/ms or die 'no answer';
printf STDERR "%-48s %d chars\n", 'TheGreatStar_Answer', length $ans;
print $o qq{\@set Target_Arcana_Inner_Spell_TheGreatStar_Answer SpellProperties "$ans"\n}; close $o;
