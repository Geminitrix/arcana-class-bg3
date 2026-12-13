# ARC-0025: add the Eclipse spill of Hesperus, Cleansing Rain and Rekindle to ARCANA_Starchild_Outpouring.txt (CRLF kept).
use strict; use warnings;
my $f = 'ARCANA_Starchild_Outpouring.txt';
open my $in, '<:raw', $f or die; local $/; my $s = <$in>; close $in; $s =~ s/\r\n/\n/g;
sub rep { my ($o, $n) = @_; my $c = () = $s =~ /\Q$o\E/g; die "found $c: ".substr($o,0,60)."\n" unless $c == 1; $s =~ s/\Q$o\E/$n/ }
rep("// Comet Sunspark: a hit puts STARCHILD_SUNSPARK_TECH",
    "// Hesperus, Cleansing Rain, Rekindle (Tier III, first heal): the spell puts STARCHILD_SPILL_TECH and\n// STARCHILD_ECLIPSE_SPILL_TECH_<N> on the ally (Hesperus is cast by UseSpell from its interrupt, so no cast events);\n// the Eclipse spill bursts around them, then both statuses come off.\n// Comet Sunspark: a hit puts STARCHILD_SUNSPARK_TECH");
rep("//      DB_ARCANA_Starchild_Spark(Spell, Splash, N)               constant: Comet Sunspark.\n",
    "//      DB_ARCANA_Starchild_Spark(Spell, Splash, N)               constant: Comet Sunspark.\n//      DB_ARCANA_Starchild_EclipseTech(Status, Spill, N)         constant: the other cards' Eclipse spill.\n");
rep("PROC\nPROC_ARCANA_Starchild_Outpouring_Init()\nTHEN\n",
    "PROC\nPROC_ARCANA_Starchild_Outpouring_Init()\nAND\nDB_ARCANA_Starchild_EclipseTech(_A, _B, _C)\nTHEN\nNOT DB_ARCANA_Starchild_EclipseTech(_A, _B, _C);\n\nPROC\nPROC_ARCANA_Starchild_Outpouring_Init()\nTHEN\n");
my $rows = join '', map { "DB_ARCANA_Starchild_EclipseTech(\"STARCHILD_ECLIPSE_SPILL_TECH_$_\", \"Projectile_Arcana_Inner_Spell_EclipseSpill_$_\", $_);\n" } 2..6;
rep("\n\nIF\nSavegameLoaded()", "\n// Hesperus, Cleansing Rain, Rekindle: their Eclipse spill at slot level N\n$rows\nIF\nSavegameLoaded()");
$s =~ s/\n\n\/\/ Hesperus, Cleansing Rain, Rekindle: their/\n\/\/ Hesperus, Cleansing Rain, Rekindle: their/;
$rows = '';
rep("//REGION Comet Sunspark: the splash around the target hit\n",
    "//REGION Hesperus, Cleansing Rain, Rekindle: the Eclipse spill around the ally\nIF\nStatusApplied((CHARACTER)_Ally, _Status, (CHARACTER)_SC, _)\nAND\nDB_ARCANA_Starchild_EclipseTech(_Status, _Spill, _N)\nTHEN\nCreateExplosion(_Ally, _Spill, _N, _SC);\nRemoveStatus(_Ally, _Status, _Ally);\nRealtimeObjectTimerCancel(_Ally, \"ARCANA_Starchild_Spill\");\nRealtimeObjectTimerLaunch(_Ally, \"ARCANA_Starchild_Spill\", 1500);\n//END_REGION\n\n//REGION Comet Sunspark: the splash around the target hit\n");
$s =~ s/\n/\r\n/g; open my $o, '>:raw', $f or die; print $o $s; close $o; print "ok\n";
