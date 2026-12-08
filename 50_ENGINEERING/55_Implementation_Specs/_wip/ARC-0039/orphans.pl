#!/usr/bin/perl
# Usage: perl orphans.pl <51_Mod_Source> <dir of root templates converted to .lsx with Divine>; OUT=<file> for the chain list.
# orphans.pl <51_Mod_Source root> <converted root templates dir>
# Lists Stats entries that nothing references (outside their own block).
use strict; use warnings;
my ($root, $rtdir) = @ARGV;
my $mod = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $stats = "$root/Public/$mod/Stats/Generated/Data";

sub slurp { my $f = shift; local $/; open my $h, '<:raw', $f or return ''; my $t = <$h>; close $h; return $t; }

# 1. parse stats blocks
my (%block, %file, %type, @order, %root_of, %container_of, %using);
for my $f (sort glob("\"$stats\"/*.txt")) {
    my $t = slurp($f); my ($bn) = $f =~ m{([^/]+)\.txt$};
    my @parts = split /^(?=new entry ")/m, $t;
    for my $p (@parts) {
        next unless $p =~ /^new entry "([^"]+)"/;
        my $n = $1; next if $n =~ / /;   # section headers
        $block{$n} = $p; $file{$n} = $bn; push @order, $n;
        ($type{$n}) = $p =~ /^type "([^"]+)"/m;
        $root_of{$n} = $1 if $p =~ /"RootSpellID" "([^"]+)"/;
        $container_of{$n} = $1 if $p =~ /"SpellContainerID" "([^"]+)"/;
        $using{$n} = $1 if $p =~ /^using "([^"]+)"/m;
    }
}

# 2. corpora
my %corp;
$corp{stats_other} = '';   # handled per entry
my @lsx = (glob("\"$root/Public/$mod\"/*/*.lsx"), glob("\"$rtdir\"/*.lsx"));
$corp{lsx} = join "\n", map { slurp($_) } @lsx;
$corp{osiris} = join "\n", map { my $t = slurp($_); $t =~ s{//[^\n]*}{}g; $t } glob("\"$root/Mods/$mod/Story/RawFiles/Goals\"/*.txt");
my @lua; my @stack = ("$root/Mods/$mod/ScriptExtender");
while (@stack) { my $d = pop @stack; for (glob("\"$d\"/*")) { if (-d) { push @stack, $_ } elsif (/\.(lua|json)$/i) { push @lua, $_ } } }
$corp{lua} = join "\n", map { my $t = slurp($_); $t =~ s{--[^\n]*}{}g; $t } @lua;
$corp{khonsu} = join "\n", map { slurp($_) } glob("\"$root/Mods/$mod/Scripts/thoth/helpers\"/*.khn");
$corp{loca} = slurp("$root/Mods/$mod/Localization/English/english.xml");
my @other_stats = glob("\"$root/Editor/Mods/$mod/Stats/TreasureTable\"/*.stats");
$corp{treasure} = join "\n", map { slurp($_) } @other_stats;

my $all_stats = join "\n", map { $block{$_} } @order;

sub count { my ($text, $n) = @_; my $c = () = $text =~ /(?<![A-Za-z0-9_])\Q$n\E(?![A-Za-z0-9_])/g; return $c; }

my %refs;   # name -> {source => count}
for my $n (@order) {
    my $own = $block{$n};
    my $in_stats = count($all_stats, $n) - count($own, $n);
    $refs{$n}{stats} = $in_stats if $in_stats > 0;
    for my $k (qw(lsx osiris lua khonsu treasure loca)) { my $c = count($corp{$k}, $n); $refs{$n}{$k} = $c if $c; }
}

# 3. implicit use: a variant is used if its root is; a container child if its container is
my %used;
for my $n (@order) { my %r = %{ $refs{$n} || {} }; delete $r{loca}; $used{$n} = 1 if %r; }
my $changed = 1;
while ($changed) { $changed = 0;
    for my $n (@order) { next if $used{$n};
        for my $p ($root_of{$n}, $container_of{$n}) { if (defined $p && $used{$p}) { $used{$n} = 1; $changed = 1; } } } }

# 4. report
my %lua_prefix_hint;
for my $n (@order) {
    next if $used{$n};
    my $loca = $refs{$n}{loca} ? "loca-tooltip x$refs{$n}{loca}" : '';
    my $dn = ''; if ($block{$n} =~ /"DisplayName" "([^";]+)/) { my $h = $1; ($dn) = $corp{loca} =~ /contentuid="\Q$h\E"[^>]*>([^<]*)/; $dn //= ''; }
    printf "%s\t%s\t%s\t%s\t%s\n", $file{$n}, $type{$n} // '', $n, $dn, $loca;
}
printf STDERR "entries: %d, unreferenced: %d, lua files: %d, lsx: %d\n", scalar(@order), scalar(grep { !$used{$_} } @order), scalar(@lua), scalar(@lsx);

# 5. reachability: roots = referenced from lsx/osiris/lua/khonsu/treasure; edges = stats text of reachable entries
my %reach; my @q;
for my $n (@order) { my %r = %{ $refs{$n} || {} }; if (grep { $r{$_} } qw(lsx osiris lua khonsu treasure)) { $reach{$n} = 1; push @q, $n; } }
my %names = map { $_ => 1 } @order;
while (@q) { my $n = shift @q;
    my $b = $block{$n};
    while ($b =~ /(?<![A-Za-z0-9_])([A-Za-z][A-Za-z0-9_]{3,})(?![A-Za-z0-9_])/g) { my $m = $1; if ($names{$m} && !$reach{$m}) { $reach{$m} = 1; push @q, $m; } }
    for my $c (@order) { next if $reach{$c};
        if ((defined $root_of{$c} && $root_of{$c} eq $n) || (defined $container_of{$c} && $container_of{$c} eq $n)) { $reach{$c} = 1; push @q, $c; } }
}
open my $o, '>', "$ENV{OUT}" or die;
for my $n (@order) { next if $reach{$n} || !$used{$n}; my @by = grep { $_ ne $n && count($block{$_}, $n) } @order; printf $o "%s\t%s\t%s\tonly via: %s\n", $file{$n}, $type{$n}//'', $n, join(',', @by); }
close $o;
