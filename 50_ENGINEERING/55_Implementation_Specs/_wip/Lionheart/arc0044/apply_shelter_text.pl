#!/usr/bin/perl
# ARC-0044 — puts Maiden's Shelter's new text (LH96) in the mod's English loca.
#
#   perl apply_shelter_text.pl                      # dry run on the game copy: says what would change, writes nothing
#   perl apply_shelter_text.pl --target <xml>       # dry run on another copy (e.g. 51_Mod_Source)
#   perl apply_shelter_text.pl --apply              # writes the game copy, after a backup in 94_Safety_Backups
#
# --apply only under a `[fechado] ARC-0044` message (OR-11): game AND Toolkit closed — an open Toolkit keeps the loca
# in memory and its next save would put the old text back. One line changes; the file keeps its bytes otherwise
# (ASCII, CRLF, no BOM). Run it again after the apply: it says "already applied".
use strict; use warnings;
use File::Basename qw(dirname);
use File::Path qw(make_path);
use File::Copy qw(copy);
use Cwd qw(abs_path);

my $ROOT   = abs_path(dirname(__FILE__) . '/../../../../..');
my $MOD    = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $GAME   = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $apply  = grep { $_ eq '--apply' } @ARGV;
my ($tgt)  = map { $ARGV[$_ + 1] } grep { $ARGV[$_] eq '--target' } 0 .. $#ARGV;
die "--apply writes the game copy only; drop --target\n" if $apply && $tgt;
my $file   = $tgt // "$GAME/Mods/$MOD/Localization/English/english.xml";

my $H    = 'hbaf3d453gadf6g7be6g0bc7g17a3c85b93a5';
my $OLD  = qq{Pull an adjacent ally [1] behind you, out of harm's way, and gain [2] of movement.};
my $NEW  = qq{Pull an adjacent ally [1] behind you, out of harm's way. Their movement speed increases by [2] until the end of their next turn.};

open my $in, '<:raw', $file or die "$file: $!\n";
my $s = do { local $/; <$in> }; close $in;
my @hits = $s =~ /(<content contentuid="\Q$H\E" version="(\d+)">([^<]*)<\/content>)/g;
die "$file: the handle $H appears " . (@hits / 3) . " times, expected 1\n" unless @hits == 3;
my ($line, $ver, $text) = @hits;
if ($text eq $NEW) { print "already applied ($file, version $ver)\n"; exit 0 }
die "$file: the current text is not the one this ticket replaces:\n  $text\n" unless $text eq $OLD;

my $new_line = qq{<content contentuid="$H" version="} . ($ver + 1) . qq{">$NEW</content>};
(my $out = $s) =~ s/\Q$line\E/$new_line/ or die "replace failed\n";
die "size check failed\n" unless length($out) - length($s) == length($new_line) - length($line);
print "$file\n  - $line\n  + $new_line\n";
unless ($apply) { print "dry run: nothing written\n"; exit 0 }

my $bk = "$ROOT/90_ARCHIVE/94_Safety_Backups/ARC-0044_2026-12-09";
make_path($bk);
copy($file, "$bk/english.xml") or die "backup: $!\n";
open my $o, '>:raw', $file or die "$file: $!\n"; print $o $out; close $o;
print "applied; backup in $bk/english.xml\n";
