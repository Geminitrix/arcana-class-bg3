# ARC-0025: DB_ARCANA_Starchild_EclipseTech becomes DB_ARCANA_Starchild_Burst and takes the Sun children's spills too
# (205_goal_rows.txt). CRLF kept.
use strict; use warnings;
my $f = 'ARCANA_Starchild_Outpouring.txt';
open my $in, '<:raw', $f or die; local $/; my $s = <$in>; close $in; $s =~ s/\r\n/\n/g;
open my $r, '<:raw', '205_goal_rows.txt' or die; my $rows = <$r>; close $r; $rows =~ s/\r\n/\n/g;
sub rep { my ($o, $n) = @_; my $c = () = $s =~ /\Q$o\E/g; die "found $c: ".substr($o,0,60)."\n" unless $c == 1; $s =~ s/\Q$o\E/$n/ }
my $c = $s =~ s/DB_ARCANA_Starchild_EclipseTech/DB_ARCANA_Starchild_Burst/g; die "renamed $c\n" unless $c == 9;
rep("// Hesperus, Cleansing Rain, Rekindle (Tier III, first heal): the spell puts STARCHILD_SPILL_TECH and\n// STARCHILD_ECLIPSE_SPILL_TECH_<N> on the ally (Hesperus is cast by UseSpell from its interrupt, so no cast events);\n// the Eclipse spill bursts around them, then both statuses come off.\n",
    "// Hesperus, Cleansing Rain, Rekindle: the spell puts STARCHILD_SPILL_TECH and a burst status on the ally -- the\n// Eclipse spill (STARCHILD_ECLIPSE_SPILL_TECH_<N>, Tier III, first heal) or the Sun child's own spill (Last Ray,\n// Sunshower, Phoenix Light: STARCHILD_<CARD>_SPILL_TECH[_k]; they lost their AreaRadius, which ran their whole list on\n// every ally around). Hesperus is cast by UseSpell from its interrupt, so no cast events: the burst status sets the\n// explosion off around the ally, then both statuses come off.\n");
rep("//      DB_ARCANA_Starchild_Burst(Status, Spill, N)         constant: the other cards' Eclipse spill.\n",
    "//      DB_ARCANA_Starchild_Burst(Status, Spill, N)               constant: the other cards' spills, by burst status.\n");
rep("// Hesperus, Cleansing Rain, Rekindle: their Eclipse spill at slot level N\n",
    "// Hesperus, Cleansing Rain, Rekindle: burst status, spill, slot level (Eclipse; then the Sun children)\n");
rep("DB_ARCANA_Starchild_Burst(\"STARCHILD_ECLIPSE_SPILL_TECH_6\", \"Projectile_Arcana_Inner_Spell_EclipseSpill_6\", 6);\n",
    "DB_ARCANA_Starchild_Burst(\"STARCHILD_ECLIPSE_SPILL_TECH_6\", \"Projectile_Arcana_Inner_Spell_EclipseSpill_6\", 6);\n$rows");
rep("//REGION Hesperus, Cleansing Rain, Rekindle: the Eclipse spill around the ally\n",
    "//REGION Hesperus, Cleansing Rain, Rekindle: the spill around the ally\n");
$s =~ s/\n/\r\n/g; open my $o, '>:raw', $f or die; print $o $s; close $o; print "ok\n";
