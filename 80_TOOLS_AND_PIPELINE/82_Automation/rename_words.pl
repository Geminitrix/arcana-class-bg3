#!/usr/bin/perl
# rename_words — case-sensitive find and replace of whole words or parts of ids across the mod in the game's Data
# folder, file and folder names included (ARC-0038). A word is matched inside ids too (`ARCANA_Deceiver_Doubt`,
# `UnboundDeck`), so the dry run lists every id it would touch: read it before applying.
#
#   perl 80_TOOLS_AND_PIPELINE/82_Automation/rename_words.pl --out DIR Old=New [Old=New ...]   dry run (reads Data only)
#   perl 80_TOOLS_AND_PIPELINE/82_Automation/rename_words.pl --apply DIR                       write it ([fechado] only)
#   perl 80_TOOLS_AND_PIPELINE/82_Automation/rename_words.pl --docs Old=New ... -- FILE ...     project files, in place
#
# Every pair also swaps its CAPS form (Deceiver=Veilwalker adds DECEIVER=VEILWALKER); --no-caps turns that off.
# Lowercase is never touched ("eternal" in a sentence stays). --out writes the changed files under DIR with their new
# paths, `_removals.txt` (old paths to delete) and REPORT.md (counts, renames, every id before -> after).
# Skipped: *.bak* files, .git, and the compiled Story (story.div, goals.raw, story_ac.dat, *.osi), which the Story
# Editor rebuilds. Binary .lsf files go through Divine (lsf -> lsx, swap, lsx -> lsf); other binaries (.DDS) are only
# renamed. Line endings and encoding are kept: the files are read and written as bytes.
use strict; use warnings;
use File::Find; use File::Path qw(make_path); use File::Basename qw(dirname); use File::Copy qw(copy);

my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my @PARTS = ("Mods/$M", "Public/$M", "Editor/Mods/$M", "Projects/$M");
my $DIVINE = $ENV{DIVINE} // 'C:/Softwares/ExportTool/Packed/Tools/Divine.exe';
my $SKIP = qr{(?:\.bak|/\.git/|/Story/(?:story\.div|goals\.raw|story_ac\.dat)$|\.osi$)}i;

my $mode = shift @ARGV // '';
my $caps = 1; @ARGV = grep { $_ eq '--no-caps' ? ($caps = 0, 0) : 1 } @ARGV;
die "usage: --out DIR Old=New ... | --apply DIR | --docs Old=New ... -- FILE ...\n" unless $mode =~ /^--(out|apply|docs)$/;

sub slurp { open my $h, '<:raw', $_[0] or die "$_[0]: $!"; local $/; my $s = <$h>; close $h; $s }
sub spew  { make_path(dirname($_[0])); open my $h, '>:raw', $_[0] or die "$_[0]: $!"; print $h $_[1]; close $h }

if ($mode eq '--apply') {
    my $dir = shift @ARGV or die "--apply DIR\n";
    my @files; find({ no_chdir => 1, wanted => sub { push @files, $_ if -f && !m{/(?:REPORT\.md|_removals\.txt)$} } }, $dir);
    for my $src (sort @files) { (my $rel = $src) =~ s/^\Q$dir\E\/?//; make_path(dirname("$G/$rel")); copy($src, "$G/$rel") or die "$rel: $!"; print "wrote   $rel\n" }
    if (-f "$dir/_removals.txt") {
        for my $rel (grep { length } split /\r?\n/, slurp("$dir/_removals.txt")) { unlink "$G/$rel" or die "$rel: $!"; print "removed $rel\n" }
    }
    exit 0;
}

# ---- the pairs
my $dir; $dir = shift @ARGV if $mode eq '--out';
my (@pairs, @docs);
while (@ARGV) { my $a = shift @ARGV; if ($a eq '--') { @docs = @ARGV; last } push @pairs, $a }
my %to;
for (@pairs) {
    my ($o, $n) = /^([A-Za-z0-9_]+)=([A-Za-z0-9_]+)$/ or die "bad pair: $_ (Old=New, letters, digits, _)\n";
    $to{$o} = $n; $to{uc $o} = uc $n if $caps && uc $o ne $o;
}
die "no pairs\n" unless %to;
my $alt = join '|', map { quotemeta } sort { length $b <=> length $a || $a cmp $b } keys %to;
my $RE = qr/($alt)/;
my (%count, %tokens);
sub swap {   # text -> (new text, number of swaps); records counts and the ids touched
    my ($s, $where) = @_;
    my $n = 0;
    while ($s =~ /([A-Za-z0-9_]*(?:$alt)[A-Za-z0-9_]*)/g) { my $id = $1; (my $t = $id) =~ s/$RE/$to{$1}/g; $tokens{$id} //= $t }
    $s =~ s/$RE/$count{$1}++; $n++; $to{$1}/ge;
    ($s, $n);
}

if ($mode eq '--docs') {
    for my $f (@docs) { my ($s, $n) = swap(slurp($f), $f); next unless $n; spew($f, $s); print "$n\t$f\n" }
    exit 0;
}

# ---- dry run
die "--out DIR\n" unless $dir;
die "$dir is not empty\n" if -d $dir && glob("$dir/*");
my (@changed, @renamed, @binary, @lsf_bad, %per);
my @files;
for my $p (@PARTS) { next unless -d "$G/$p"; find({ no_chdir => 1, wanted => sub { push @files, $_ if -f } }, "$G/$p") }
for my $abs (sort @files) {
    (my $rel = $abs) =~ s/^\Q$G\E\///;
    next if "/$rel" =~ $SKIP;
    (my $newrel = $rel) =~ s/$RE/$to{$1}/g;   # file and folder names
    my $raw = slurp($abs);
    my ($out, $n) = ($raw, 0);
    if (index($raw, "\0") < 0) {
        ($out, $n) = swap($raw, $rel);
    } elsif ($rel =~ /\.lsf$/i && $raw =~ $RE) {
        ($out, $n) = lsf_swap($abs, $rel);
    } elsif ($raw =~ $RE) {
        push @binary, $rel;   # a binary we cannot edit that still holds a word
    }
    next unless $n || $newrel ne $rel;
    spew("$dir/$newrel", $out);
    $per{$newrel} = $n;
    push @changed, $rel if $n;
    push @renamed, [$rel, $newrel] if $newrel ne $rel;
}
spew("$dir/_removals.txt", join('', map { "$_->[0]\n" } @renamed));

sub lsf_swap {   # Divine round trip; the untouched round trip must give the same bytes back
    my ($abs, $rel) = @_;
    my $tmp = "$dir/.lsf_tmp"; make_path($tmp);
    (my $base = $rel) =~ s{[/\\]}{__}g;
    my ($lsx, $back, $new_lsx, $new_lsf) = map { "$tmp/$base.$_" } qw(lsx back.lsf new.lsx new.lsf);
    for ([$abs, $lsx], [$lsx, $back]) {
        system($DIVINE, '-g', 'bg3', '-a', 'convert-resource', '-s', $_->[0], '-d', $_->[1]) == 0 or die "Divine failed on $_->[0]\n";
    }
    if (slurp($back) ne slurp($abs)) {   # bytes differ: is it only the encoding (same lsx back) or the content?
        my $again = "$tmp/$base.again.lsx";
        system($DIVINE, '-g', 'bg3', '-a', 'convert-resource', '-s', $back, '-d', $again) == 0 or die "Divine failed on $back\n";
        push @lsf_bad, $rel . (slurp($again) eq slurp($lsx) ? ' — same content (encoding only)' : ' — CONTENT DIFFERS')
            . sprintf(' [%d → %d bytes, header %s → %s]', -s $abs, -s $back, map { unpack('H16', substr(slurp($_), 0, 8)) } $abs, $back);
    }
    my ($s, $n) = swap(slurp($lsx), $rel);
    spew($new_lsx, $s);
    system($DIVINE, '-g', 'bg3', '-a', 'convert-resource', '-s', $new_lsx, '-d', $new_lsf) == 0 or die "Divine failed on $new_lsx\n";
    (slurp($new_lsf), $n);
}
system('rm', '-rf', "$dir/.lsf_tmp");

# ---- report
my @r = ("# rename_words — dry run", '', 'Pairs (case-sensitive): ' . join(', ', map { "`$_`→`$to{$_}`" } sort keys %to), '',
    '## Swaps per word', '', '| Word | Swaps |', '|---|---|', (map { "| `$_` | " . ($count{$_} // 0) . ' |' } sort keys %to), '',
    "## Files changed (" . scalar(@changed) . ")", '', (map { "- $_ (" . ($per{$_} // '') . ')' } map { my $r = $_; (grep { $_->[0] eq $r } @renamed) ? (map { $_->[1] } grep { $_->[0] eq $r } @renamed) : $r } @changed), '',
    "## Files renamed (" . scalar(@renamed) . ")", '', (map { "- `$_->[0]` → `$_->[1]`" } @renamed), '',
    "## Binary files holding a word that are NOT edited (must be empty)", '', (@binary ? (map { "- $_" } @binary) : ('none')), '',
    "## .lsf whose plain round trip changes bytes (check in the Toolkit)", '', (@lsf_bad ? (map { "- $_" } @lsf_bad) : ('none')), '',
    "## Every id touched (" . scalar(keys %tokens) . ")", '', '| Before | After |', '|---|---|',
    (map { "| `$_` | `$tokens{$_}` |" } sort keys %tokens), '');
spew("$dir/REPORT.md", join("\n", @r));
printf "dry run: %d swaps in %d files, %d renamed, %d binary not edited, %d lsf round-trip diffs, %d ids -> %s/REPORT.md\n",
    eval { my $t = 0; $t += $_ for values %count; $t }, scalar(@changed), scalar(@renamed), scalar(@binary), scalar(@lsf_bad), scalar(keys %tokens), $dir;
