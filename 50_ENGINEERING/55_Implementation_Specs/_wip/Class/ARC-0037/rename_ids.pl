#!/usr/bin/perl
# ARC-0037 — taxonomy v2: rename every Arcana spell id (and four passives) in place, keeping each entry's position.
#
#   perl rename_ids.pl --out <dir>      dry run: reads the game files, writes renamed copies under <dir>
#                                       (same relative paths) and <dir>/REPORT.md. Touches nothing in Data.
#   perl rename_ids.pl --apply <dir>    copies the files of a dry run back into Data (needs `[fechado] ARC-0037`,
#                                       a backup first, and the Toolkit closed).
#   perl rename_ids.pl --docs <file>... renames the ids in project documents, in place.
#
# The table is rename_table.tsv (approved by the Owner 2026-12-07). Each row maps a root; `_N` variants and any
# `_Suffix` ride along. Names are matched without their type prefix, so the `.stats` Name (which omits it) and the
# full id both change. One rest-of-name is shared by two types with different targets (Gale Deflection's projectile
# and interrupt): it is renamed by full id, and in `SpellData/Projectile.stats` by file.
# Text files only. Compiled Story (story.div, goals.raw, story_ac.dat) is left to the Story Editor (OR-15);
# root templates (.lsf) are reported, not changed. Loca: only LSTag Tooltip="…" ids change, never the prose.
use strict; use warnings;
use File::Find; use File::Path qw(make_path); use File::Copy qw(copy); use File::Basename qw(dirname);

my $DATA = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $MOD  = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $PROJ = 'C:/Lumox Studios/Arcana Class';
my $HERE = dirname(__FILE__);
my @ROOTS = ("Public/$MOD", "Mods/$MOD", "Editor/Mods/$MOD");
my $TEXT  = qr/\.(txt|stats|lsx|tbl|lua|khn|xml|md|json)$/i;
my $SKIP  = qr{(?:^|/)(?:story\.div|goals\.raw|story_ac\.dat)$}i;
my $TYPES = qr/(?:Projectile|Shout|Target|Rush|Zone|Teleportation|Interrupt)/;

my ($mode, $dir) = @ARGV; die "usage: --out <dir> | --apply <dir> | --docs <file>...\n" unless $mode && $dir && $mode =~ /^--(out|apply|docs)$/;

# ---- the table -------------------------------------------------------------------------------------------
my (%full, %bare, %bareTargets, %newOf);
open my $t, '<', "$HERE/rename_table.tsv" or die "rename_table.tsv: $!";
<$t>;
while (<$t>) {
  s/\r?\n$//; my @f = split /\t/;
  my ($old, $new) = @f[1, 2]; next if !$old || $old eq $new;
  $full{$old} = $new; $newOf{$old} = $new;
  my ($ot, $orest) = $old =~ /^([A-Za-z]+)_(.*)$/; my ($nt, $nrest) = $new =~ /^([A-Za-z]+)_(.*)$/;
  die "type changes in $old -> $new\n" if $ot ne $nt;
  $bareTargets{$orest}{$nrest}{$ot} = 1;
}
close $t;
my %byType;   # rest-name shared by two types with different targets: renamed per type
for my $o (keys %bareTargets) {
  my @n = keys %{ $bareTargets{$o} };
  if (@n == 1) { $bare{$o} = $n[0] } else { for my $n (@n) { $byType{$_}{$o} = $n for keys %{ $bareTargets{$o}{$n} } } }
}
# passives off the pattern (approved table, "Passives" section)
my %passive = (
  'Arcana_Passive_Court_Level7'   => 'Arcana_Passive_Court_7',
  'Arcana_Passive_Court_Level9'   => 'Arcana_Passive_Court_9',
  'Arcana_Passive_BetheLeaf'      => 'Arcana_Passive_BeTheLeaf',
  'Arcana_Passive_Comprehend_Art' => 'Arcana_Passive_ComprehendArt',
);

my @FULL  = sort { length($b) <=> length($a) || $a cmp $b } keys %full;
my @BARE  = sort { length($b) <=> length($a) || $a cmp $b } (keys %bare, keys %passive);
my %BAREMAP = (%bare, %passive);
my $LB = qr/(?<![A-Za-z0-9])/;       # an underscore may precede (type prefix)
my $RB = qr/(?![A-Za-z0-9])/;        # an underscore may follow (_N variants, _Suffix)

sub rename_ids {
  my ($s, $n, $rel) = @_;
  $rel //= '';
  for my $o (@FULL) { $$n += $s =~ s/(?<![A-Za-z0-9_])\Q$o\E$RB/$full{$o}/g; }
  if ($rel =~ m{/Stats/SpellData/(\w+)\.stats$} && $byType{$1}) {
    my $ty = $1; for my $o (keys %{ $byType{$ty} }) { $$n += $s =~ s/(?<![A-Za-z0-9_])\Q$o\E$RB/$byType{$ty}{$o}/g; }
  }
  for my $o (@BARE) { $$n += $s =~ s/$LB\Q$o\E$RB/$BAREMAP{$o}/g; }
  return $s;
}

# old words that must not survive (patterns exclude the new names)
my $LEFT = qr/
    Arcana_(?:Card_Spell|Card_Passive|Card_Ability|Reaction|Aspect|Double)_
  | Arcana_Created_(?!Spell_|Gen_)
  | Arcana_Util_(?!Spell_|Group_)
  | Arcana_Equip_(?!Spell_)
  | $TYPES _Arcana_(?!Drawn_|Created_|Util_|Inner_|Equip_)[A-Z]
  | Court_Level[79] | BetheLeaf | Comprehend_Art | ComprehendMistery
/x;

sub entries {   # entry names in file order (.txt "new entry", .stats Name field)
  my ($s) = @_;
  my @e = $s =~ /^new entry "([^"]+)"/mg;
  push @e, $s =~ /<field name="Name"[^>]*value="([^"]+)"/g;
  return @e;
}
sub expected {   # what an entry name must become, from the table alone
  my ($e, $rel) = @_;
  return $passive{$e} if $passive{$e};
  my $root = $e; my $suf = '';
  until ($full{$root} || $bare{$root} || ($rel =~ m{/SpellData/(\w+)\.stats$} && $byType{$1} && $byType{$1}{$root})) {
    last unless $root =~ s/(_[A-Za-z0-9]+)$//; $suf = $1 . $suf;
  }
  return $full{$root} . $suf if $full{$root};
  return $byType{$1}{$root} . $suf if $rel =~ m{/SpellData/(\w+)\.stats$} && $byType{$1} && $byType{$1}{$root};
  return $bare{$root} . $suf if $bare{$root};
  return $e;
}

sub slurp { open my $f, '<:raw', $_[0] or die "$_[0]: $!"; local $/; <$f> }
sub spew  { make_path(dirname($_[0])); open my $f, '>:raw', $_[0] or die "$_[0]: $!"; print $f $_[1]; close $f }

if ($mode eq '--docs') {
  shift @ARGV;
  for my $p (@ARGV) { my $s = slurp($p); my $n = 0; my $r = rename_ids($s, \$n, $p); next unless $n; spew($p, $r); print "$n\t$p\n"; }
  exit 0;
}

if ($mode eq '--apply') {
  my @files; find(sub { push @files, $File::Find::name if -f && $File::Find::dir =~ m{/(?:Public|Mods|Editor)/} }, $dir);
  for my $src (@files) { (my $rel = $src) =~ s/^\Q$dir\E\/?//; copy($src, "$DATA/$rel") or die "$rel: $!"; print "applied $rel\n"; }
  exit 0;
}

my (@rep, @left, @order_bad, $total, %clash, @lsf);
my %newset = map { $_ => 1 } (values %full, map { "X_$_" } values %bare);
my @files;
for my $r (@ROOTS) { find(sub { push @files, $File::Find::name if -f }, "$DATA/$r") if -d "$DATA/$r"; }
for my $p (sort @files) {
  (my $rel = $p) =~ s/^\Q$DATA\E\///;
  if ($rel =~ /\.lsf$/i) {
    my $raw = slurp($p); my %h; $h{$1}++ while $raw =~ /([A-Za-z_]*(?:$LEFT)[A-Za-z0-9_]*)/g;
    push @lsf, "$rel: " . join(', ', sort keys %h) if %h; next;
  }
  next unless $rel =~ $TEXT; next if $rel =~ $SKIP;
  my $s = slurp($p); my $n = 0; my $r;
  for my $nw (values %full, values %passive) {   # a new name already in use would merge two ids
    $clash{$nw}{$rel}++ if $s =~ /(?<![A-Za-z0-9_])\Q$nw\E(?![A-Za-z0-9])/;
  }
  if ($rel =~ m{/Localization/}) {
    $r = $s; $r =~ s/(Tooltip=(?:"|&quot;))([^"&]+)/$1 . rename_ids($2, \$n, $rel)/ge;
  } else { $r = rename_ids($s, \$n, $rel); }
  my @b = entries($s); my @a = entries($r);
  if (@b) {
    my @want = map { expected($_, $rel) } @b;
    if (@a != @b) { push @order_bad, "$rel: count " . scalar(@b) . " → " . scalar(@a) }
    else { for my $i (0 .. $#a) { push @order_bad, "$rel: `$b[$i]` → `$a[$i]`, table says `$want[$i]`" if $a[$i] ne $want[$i] } }
  }
  my %h; my $chk = $rel =~ m{/Localization/} ? join(' ', $r =~ /Tooltip=(?:"|&quot;)([^"&]+)/g) : $r;
  $h{$1}++ while $chk =~ /([A-Za-z_]*(?:$LEFT)[A-Za-z0-9_]*)/g;
  push @left, "$rel: " . join(', ', map { "$_ ×$h{$_}" } sort keys %h) if %h;
  next unless $n;
  $total += $n; push @rep, sprintf("| `%s` | %d | %d |", $rel, $n, scalar @b);
  spew("$dir/$rel", $r);
}

my @tools; find(sub { push @tools, $File::Find::name if -f && /\.(pl|py|lua|json|yaml|yml|sh)$/ }, "$PROJ/80_TOOLS_AND_PIPELINE");
my @toolhits; for my $p (@tools) { my $s = slurp($p); my %h; $h{$1}++ while $s =~ /([A-Za-z_]*(?:$LEFT)[A-Za-z0-9_]*)/g; push @toolhits, ($p =~ s/^\Q$PROJ\E\///r) . ': ' . join(', ', sort keys %h) if %h; }

my @cl = map { my $k = $_; "- `$k`: " . join(', ', sort keys %{$clash{$k}}) } sort keys %clash;
my $out = "# ARC-0037 — dry run of rename_ids.pl\n\nRoots in the table: " . scalar(keys %full) . " (+ " . scalar(keys %passive)
  . " passives). Shared rest-names renamed per type: " . join(', ', map { my $ty = $_; map { "$ty:$_" } sort keys %{$byType{$ty}} } sort keys %byType) . ".\n\n"
  . "Replacements: $total in " . scalar(@rep) . " files.\n\n"
  . "## Files changed\n\n| File | Replacements | Entries |\n|---|---|---|\n" . join("\n", @rep) . "\n\n"
  . "## Entry order and names (must be empty)\n\n" . (@order_bad ? join("\n", map {"- $_"} @order_bad) : "OK — every Stats file keeps its entries, count and sequence, and each name is the table's.") . "\n\n"
  . "## New names already in use before the rename (must be empty)\n\n" . (@cl ? join("\n", @cl) : "None.") . "\n\n"
  . "## Old words left in game files (to review)\n\n" . (@left ? join("\n", map {"- $_"} @left) : "None.") . "\n\n"
  . "## Binary files (.lsf) that still say an old word\n\n" . (@lsf ? join("\n", map {"- $_"} @lsf) : "None.") . "\n\n"
  . "## Project tools that still say an old word\n\n" . (@toolhits ? join("\n", map {"- $_"} @toolhits) : "None.") . "\n";
spew("$dir/REPORT.md", $out);
print "dry run: $total replacements in " . scalar(@rep) . " files; order issues " . scalar(@order_bad) . "; clashes " . scalar(@cl) . "; leftovers " . scalar(@left) . "\n";
