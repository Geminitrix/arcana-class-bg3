#!/usr/bin/perl
# cmp_gen — compares a generator's output (patch files: new entries, @set, @loca) with the live game.
#   MISSING  an entry the generator writes and the game lacks: a failure (exit 1). A Toolkit save can drop a table's
#            tail without a word (ARC-0042: the Throw's six landings and Moonstone, lost on 2026-12-08), so a build
#            never goes on past one.
#   DIFF     a field that differs; TEXT  a text that differs. Usually the Owner's Toolkit edits: read, not a failure.
# Run it after every stats_add --apply of a generated subclass.
#   perl 80_TOOLS_AND_PIPELINE/82_Automation/stats/cmp_gen.pl <gen_out_dir>     (e.g. gen_lionheart.pl --out <dir>)
use strict; use warnings; use Digest::MD5 qw(md5_hex);
my $dir = shift or die "usage: cmp_gen.pl <gen_out_dir>\n";
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $D = "$G/Public/$M/Stats/Generated/Data";
# stats_add.pl's deterministic handle of a text key
sub dh { my $h = md5_hex("arcana-aspect-loca:" . shift);
    'h' . substr($h, 0, 8) . 'g' . substr($h, 8, 4) . 'g' . substr($h, 12, 4) . 'g' . substr($h, 16, 4) . 'g' . substr($h, 20, 12) }
sub rd { my $f = shift; open my $h, '<:raw', $f or die "$f: $!\n"; local $/; (my $s = <$h>) =~ s/\r\n/\n/g; $s }
sub entries { my ($s, $to) = @_;
    for my $e (split /(?=^new entry )/m, $s) { next unless $e =~ /^new entry "([^"]+)"/; my $n = $1;
        $to->{$n}{$1} = $2 while $e =~ /^data "(\w+)" "(.*)"$/mg; ($to->{$n}{using}) = $e =~ /^using "(.*)"$/m } }

my (%E, %T, %gen, %loca);
opendir my $dh, $D or die "$D: $!\n"; entries(rd("$D/$_"), \%E) for grep /\.txt$/, readdir $dh;
{ my $s = rd("$G/Mods/$M/Localization/English/english.xml");
  while ($s =~ /contentuid="(h[0-9a-g]+)"[^>]*>(.*?)<\/content>/g) {
      my ($k, $t) = ($1, $2); $t =~ s/&lt;/</g; $t =~ s/&gt;/>/g; $t =~ s/&amp;/&/g; $T{$k} = $t } }
my @p = sort glob("$dir/*.patch"); die "no .patch in $dir\n" unless @p;
for my $f (@p) { my $s = rd($f);
    $loca{$1} = $2 while $s =~ /^\@loca (\S+) (.*)$/mg;
    entries($s, \%gen);
    $gen{$1}{$2} = $3 while $s =~ /^\@set (\S+) (\S+) ?(.*)$/mg }

sub norm { my $v = shift // ''; $v =~ s/\{\{(\w+)\}\}/dh($1)/ge; $v =~ s/^(h[0-9a-g]{36});\d+$/$1/; $v }
my ($missing, $diff) = (0, 0);
for my $n (sort keys %gen) {
    if (!$E{$n}) { print "MISSING  $n\n"; $missing++; next }
    for my $k (sort keys %{ $gen{$n} }) { my ($a, $b) = (norm($gen{$n}{$k}), norm($E{$n}{$k})); next if $a eq $b;
        print "DIFF     $n.$k\n  gen:  ", substr($a, 0, 300), "\n  game: ", substr($b, 0, 300), "\n"; $diff++ } }
for my $k (sort keys %loca) { my $h = $k =~ /^h[0-9a-g]{36}$/ ? $k : dh($k); my $g = $T{$h} // '(none)';
    next if $g eq $loca{$k};
    print "TEXT     $k ($h)\n  gen:  ", substr($loca{$k}, 0, 300), "\n  game: ", substr($g, 0, 300), "\n"; $diff++ }
print "missing $missing, differences $diff\n";
exit($missing ? 1 : 0);
