# ARC-0025: move the constant tables of ARCANA_Starchild_Outpouring.txt into an Init PROC (check_osiris rule),
# name every written DB in the header, cancel each realtime timer before it is launched; CRLF.
use strict; use warnings;
my $f = 'ARCANA_Starchild_Outpouring.txt';
open my $in, '<:raw', $f or die; local $/; my $s = <$in>; close $in; $s =~ s/\r\n/\n/g;
my ($init, $kb) = $s =~ /\nINITSECTION\n(.*?)\nKBSECTION\n(.*)$/s or die "shape";
my ($pins, $tables) = $init =~ /^(.*?\n)\n(\/\/ Outpouring's children.*)$/s or die "init shape";
$tables =~ s/\n+$//;
my @db = qw(DB_ARCANA_Starchild_Pour DB_ARCANA_Starchild_PourShape DB_ARCANA_Starchild_Starfall DB_ARCANA_Starchild_Spark);
my %arity = (DB_ARCANA_Starchild_Pour => 3, DB_ARCANA_Starchild_PourShape => 5, DB_ARCANA_Starchild_Starfall => 3, DB_ARCANA_Starchild_Spark => 3);
my @v = qw(_A _B _C _D _E);
my $region = "//REGION Tables\n";
for my $d (@db) { my $a = join ', ', @v[0..$arity{$d}-1];
    $region .= "PROC\nPROC_ARCANA_Starchild_Outpouring_Init()\nAND\n$d($a)\nTHEN\nNOT $d($a);\n\n" }
$region .= "PROC\nPROC_ARCANA_Starchild_Outpouring_Init()\nTHEN\n$tables\n\nIF\nSavegameLoaded()\nTHEN\nPROC_ARCANA_Starchild_Outpouring_Init();\n//END_REGION\n\n";
# header DB lines
my $old = qr{// DBs: DB_ARCANA_Starchild_Pour\(Spell.*?// Calls}s;
my $new = join "\n",
 "// DBs: DB_ARCANA_Starchild_Pour(Spell, Hymn, N)                  constant: Outpouring's children.",
 "//      DB_ARCANA_Starchild_PourShape(N, Tide, Eclipse, Spill, SpillDouble) constant: the shapes at slot level N.",
 "//      DB_ARCANA_Starchild_Starfall(Hymn, Status, Status12)      constant.",
 "//      DB_ARCANA_Starchild_Spark(Spell, Splash, N)               constant: Comet Sunspark.",
 "//      DB_ARCANA_Starchild_PourTarget(SC, Ally, ID)              transient, from UsingSpellOnTarget to CastSpell.",
 "//      DB_ARCANA_Starchild_PourCast(SC, Ally, Hymn, N, ID)       transient, from CastSpell to CastedSpell.",
 "//      DB_ARCANA_Starchild_PourAnswer(SC, ID, Mark)              transient, the mark the cast answers.",
 "//      DB_ARCANA_Starchild_PourFirst(SC, ID)                     transient, the cast is her first heal of the turn.",
 "//      DB_ARCANA_Starchild_Sparking(SC, Splash, N)               her last Sunspark; replaced by the next.",
 "// Calls";
$kb =~ s/$old/$new/ or die "header";
$kb =~ s{(\n//REGION Outpouring: the target)}{\n$region//REGION Outpouring: the target}s or die "region";
$kb =~ s{\n\n//REGION Tables}{\n\n//REGION Tables}; 
$kb =~ s/\nRealtimeObjectTimerLaunch\((_\w+), "(\w+)", 1500\);/\nRealtimeObjectTimerCancel($1, "$2");\nRealtimeObjectTimerLaunch($1, "$2", 1500);/g;
$s = "INITSECTION\n${pins}PROC_ARCANA_Starchild_Outpouring_Init();\n\nKBSECTION\n$kb";
$s = "Version 1\nSubGoalCombiner SGC_AND\n$s";
$s =~ s/\n/\r\n/g;
open my $out, '>:raw', $f or die; print $out $s; close $out; print "ok\n";
