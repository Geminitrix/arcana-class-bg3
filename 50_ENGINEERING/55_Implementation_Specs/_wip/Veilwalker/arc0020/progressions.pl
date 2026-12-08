#!/usr/bin/perl
# ARC-0020 part 2, steps 38-39: Veilwalker levels 7 and 8 gain Twice-Told passives.
# Edits Public Progressions.lsx (game) and Editor Progressions.tbl (Toolkit) alike (OR-12).
#   BG3_DATA=<Data root> perl progressions.pl [--apply]
use strict; use warnings;
my $GAME = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $MOD  = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $apply = grep { $_ eq '--apply' } @ARGV;
my @files = ("$GAME/Public/$MOD/Progressions/Progressions.lsx", "$GAME/Editor/Mods/$MOD/Progressions/Progressions.tbl");
# [progression UUID, old PassivesAdded, new PassivesAdded]
my @rows = (
  ['d355f68d-767d-42ed-81c6-b7c63e01d7f8', 'Arcana_Passive_Aspect_HighPriestess_II', 'Arcana_Passive_Aspect_HighPriestess_II;Arcana_Passive_TwiceTold_Eidolon'],
  ['b4abe228-1b61-4f53-872d-e294d4bc9925', 'Arcana_Passive_VeilCap4', 'Arcana_Passive_VeilCap4;Arcana_Passive_TwiceTold_Whispers'],
);
for my $f (@files) {
  open my $h, '<:raw', $f or die "$f: $!"; local $/; my $s = <$h>; close $h;
  for my $r (@rows) { my ($uuid, $old, $new) = @$r;
    # the node/stat_object that holds this UUID
    my $re = $f =~ /\.lsx$/ ? qr{(<node id="Progression">(?:(?!</node>).)*?</node>)}s : qr{(<stat_object\b(?:(?!</stat_object>).)*?</stat_object>)}s;
    my @hits = grep { /\Q$uuid\E/ } ($s =~ /$re/g);
    die "$f: $uuid found ".scalar(@hits)." times\n" unless @hits == 1;
    my $blk = $hits[0]; my $nb = $blk;
    my $n = ($nb =~ s/(PassivesAdded" type="\w+" value=")\Q$old\E(")/$1$new$2/);
    if (!$n) { die "$f: $uuid PassivesAdded is not '$old'\n" unless $blk =~ /value="\Q$new\E"/; print "already: $f $uuid\n"; next }
    $s =~ s/\Q$blk\E/$nb/; print "set: $f $uuid -> $new\n" }
  if ($apply) { open my $o, '>:raw', $f or die; print $o $s; close $o } }
print $apply ? "written.\n" : "dry run (--apply to write).\n";
