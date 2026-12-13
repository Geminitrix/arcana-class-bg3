#!/usr/bin/perl
# check_enums — every enumeration value in the mod's Toolkit stats (.stats) must be one the Toolkit knows, as listed
# in Data/Editor/Config/Stats/Enumerations.xml. An unknown value makes the Toolkit stop reading the table at the entry
# before it: every later entry vanishes from the Toolkit, and a save rewrites the table without them. The game loads
# the .txt anyway, so nothing shows in play (ARC-0040: HitAnimationType "PhysicalDirect" hid half the Target table).
# An Integer field holding a non-integer ("1.5") does the same (ARC-0042: the six Throw landings hid themselves and
# everything after them, twice: WEAPON SPELLS and Moonstone included).
# A line of 4096 characters or more stops the Toolkit from opening at all ("Destination buffer too small to read
# line! Buffer size 4096", ls::FileReader::ReadLine; ARC-0025: a long SpellProperties), in the .stats and in the .txt.
# Run it after every stats_add --apply, before the Owner opens the Toolkit.
#   perl 80_TOOLS_AND_PIPELINE/82_Automation/stats/check_enums.pl            (exit 1 on an invalid value)
use strict; use warnings; use File::Find;
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $XML = "$G/Editor/Config/Stats/Enumerations.xml";
my $DIR = "$G/Editor/Mods/$M/Stats";

my %ok;   # enumeration -> { value -> 1 }
{ open my $h, '<:raw', $XML or die "$XML: $!\n"; local $/; my $s = <$h>;
  while ($s =~ /<enumeration [^>]*name="(\w+)">(.*?)<\/enumeration>/sg) {
      my ($n, $b) = ($1, $2); $ok{$n}{$1} = 1 while $b =~ /value="([^"]*)"/g } }
die "no enumerations read from $XML\n" unless %ok;

my @files; find(sub { push @files, $File::Find::name if /\.stats$/ }, $DIR);
my ($bad, $seen) = (0, 0);
for my $f (sort @files) {
    open my $h, '<:raw', $f or die "$f: $!\n"; my $name = ''; (my $short = $f) =~ s|^\Q$DIR\E/||;
    while (<$h>) {
        $name = $1 if /name="Name"[^>]*value="([^"]*)"/;
        if (length($_) >= 4000) { printf "LINE TOO LONG  %s  %s  %d characters (the Toolkit reads 4096)\n", $short, $name, length; $bad++ }
        while (/name="(\w+)" type="IntegerTableFieldDefinition" value="([^"]*)"/g) {
            my ($field, $v) = ($1, $2); $seen++;
            next if $v =~ /^-?\d+$/;
            print "NOT AN INTEGER  $short  $name  $field=\"$v\"\n"; $bad++;
        }
        while (/name="(\w+)" type="Enumeration(List)?TableFieldDefinition" value="([^"]*)" enumeration_type_name="(\w+)"/g) {
            my ($field, $list, $v, $enum) = ($1, $2, $3, $4);
            unless ($ok{$enum}) { print "UNKNOWN ENUM  $short  $name  $field ($enum)\n"; $bad++; next }
            for my $x ($list ? split(/;/, $v) : ($v)) {
                next if $x eq ''; $seen++;
                next if $ok{$enum}{$x};
                print "INVALID  $short  $name  $field=\"$x\" (not in $enum)\n"; $bad++;
            }
        }
    }
}
my $PUB = "$G/Public/$M/Stats/Generated/Data";
for my $f (sort glob(qq{"$PUB/*.txt"})) {
    open my $h, '<:raw', $f or die "$f: $!\n"; my $name = ''; (my $short = $f) =~ s|^.*/||;
    while (<$h>) { $name = $1 if /^new entry "([^"]*)"/;
        if (length($_) >= 4000) { printf "LINE TOO LONG  %s  %s  %d characters (the Toolkit reads 4096)\n", $short, $name, length; $bad++ } } }
print $bad ? "$bad invalid of $seen values\n" : "OK -- $seen enum and integer values, all valid\n";
exit($bad ? 1 : 0);
