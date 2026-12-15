#!/usr/bin/perl
# ARC-0046: the Heartsong's progression and lists after the standards pass (SPEC_ARC-0046 feature 6, R81-R83).
#   L2  + Weave Surge: Anticipation (UI)          L3  + Weave Surge: Surprise and Sadness (UI)
#   L4  Deeper Feelings (was 5)                   L5  Weave Surge: Disgust and Anger + Emotional Overload II (UI)
#   L8  Deeper Feelings (was 9)                   L9  Mixed Feelings + Emotional Overload III (UI); no spell list
#   L10 Emotional Contagion joins Ready: Compassion; the list "Heartsong Level 9" (Contagion alone) is deleted (OR-62)
# Every change goes to the game's LSX and the Toolkit's TBL together; the Heartsong's nodes exist at every level, so
# only attributes change. Idempotent (a second run changes nothing); stops at a missing anchor before writing.
# Test: t_progression_arc0046.t (a scratch copy).
#   perl 64_progression_arc0046.pl            # shows what it would do
#   perl 64_progression_arc0046.pl --apply    # writes (game and Toolkit closed, [fechado] ARC-0046)
use strict; use warnings;
my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $apply = grep { $_ eq '--apply' } @ARGV;

my $P = 'Arcana_Passive_';
my $L9 = 'f015022c-43e0-42f3-8f0a-0ab542e8641d'; my $L10 = 'e9fb9260-2979-4c45-b326-59886e342963';
# the target PassivesAdded of the levels this build touches (the others stay as they are)
my %pass = (
    2 => "${P}WeaveSurge_2",
    3 => "${P}Aspect_Temperance_I;${P}Aspect_Temperance_Awakening;${P}Opposites;${P}WeaveSurge_3",
    4 => "${P}DeeperFeelings_4",
    5 => "${P}WeaveSurge_5;${P}EmotionalOverload_5",
    8 => "${P}DeeperFeelings_8",
    9 => "${P}MixedFeelings;${P}EmotionalOverload_9",
);
my $L10_SPELLS = 'Target_Arcana_Drawn_Spell_EmotionalContagion;Shout_Arcana_Drawn_Reaction_Compassion';

my ($bad, $changes) = (0, 0);
sub rd { my $f = shift; open my $h, '<:raw', $f or die "$f: $!"; local $/; my $s = <$h>; close $h; $s }
sub wr { my ($f, $s) = @_; return unless $apply; open my $h, '>:raw', $f or die "$f: $!"; print $h $s; close $h }
sub say_ { $changes++; print(($apply ? 'write    ' : 'would    ') . "$_[0]\n") }
sub anchor { print "ANCHOR   $_[0]\n"; $bad++ }
sub nl { $_[0] =~ /\r\n/ ? "\r\n" : "\n" }
sub drop_l9 { join ';', grep { length && !/^AddSpells\(\Q$L9\E,/ } split /;/, $_[0] // '' }

my %out;   # file => new text, written only if every anchor was found

# ---- Progressions (LSX: PassivesAdded before ProgressionType; TBL: fields before </fields>)
{
    my $f = "$G/Public/$M/Progressions/Progressions.lsx"; my $s = rd($f); my $n = nl($s); my %seen;
    $s =~ s{(<node id="Progression">)(.*?)(\s*</node>)}{ my ($o, $b, $c) = ($1, $2, $3);
        if ($b =~ /id="Name" type="LSString" value="Heartsong"/ && $b =~ /id="Level" type="uint8" value="(\d+)"/ && ($pass{$1} || $1 == 9)) {
            my $l = $1; $seen{$l}++; my ($ind) = $b =~ /\n([ \t]*)<attribute/;
            my ($op) = $b =~ /id="PassivesAdded" type="LSString" value="([^"]*)"/;
            if (($op // '') ne $pass{$l}) { say_("L$l passives: '" . ($op // '') . "' -> '$pass{$l}' (LSX)");
                $b =~ s/\r?\n[ \t]*<attribute id="PassivesAdded" [^\n]*//;
                $b =~ s/(\r?\n[ \t]*<attribute id="ProgressionType")/$n$ind<attribute id="PassivesAdded" type="LSString" value="$pass{$l}"\/>$1/ or anchor("L$l ProgressionType (LSX)") }
            my ($os) = $b =~ /id="Selectors" type="LSString" value="([^"]*)"/;
            if ($l == 9 && defined $os && drop_l9($os) ne $os) { my $ns = drop_l9($os); say_("L9 selectors: '$os' -> '$ns' (LSX)");
                $b =~ s/\r?\n[ \t]*<attribute id="Selectors" [^\n]*//;
                $b =~ s/(\r?\n[ \t]*<attribute id="TableUUID")/$n$ind<attribute id="Selectors" type="LSString" value="$ns"\/>$1/ if length $ns }
        }
        "$o$b$c" }sge;
    $seen{$_} or anchor("Heartsong level $_ (LSX)") for sort { $a <=> $b } keys %pass;
    $out{$f} = $s;
}
{
    my $f = "$G/Editor/Mods/$M/Progressions/Progressions.tbl"; my $s = rd($f); my $n = nl($s); my %seen;
    $s =~ s{(<stat_object[^>]*>)(.*?)(</stat_object>)}{ my ($o, $b, $c) = ($1, $2, $3);
        if ($b =~ /name="FSName" type="StringTableFieldDefinition" value="Heartsong"/ && $b =~ /name="Level" type="ByteTableFieldDefinition" value="(\d+)"/ && ($pass{$1} || $1 == 9)) {
            my $l = $1; $seen{$l}++; my ($ind) = $b =~ /\n([ \t]*)<field/;
            my ($op) = $b =~ /name="PassivesAdded" type="StringTableFieldDefinition" value="([^"]*)"/;
            if (($op // '') ne $pass{$l}) { say_("L$l passives (TBL)");
                $b =~ s/\r?\n[ \t]*<field name="PassivesAdded" [^\n]*//;
                $b =~ s/(\r?\n[ \t]*<\/fields>)/$n$ind<field name="PassivesAdded" type="StringTableFieldDefinition" value="$pass{$l}" \/>$1/ or anchor("L$l </fields> (TBL)") }
            my ($os) = $b =~ /name="Selectors" type="StringTableFieldDefinition" value="([^"]*)"/;
            if ($l == 9 && defined $os && drop_l9($os) ne $os) { my $ns = drop_l9($os); say_("L9 selectors (TBL)");
                $b =~ s/\r?\n[ \t]*<field name="Selectors" [^\n]*//;
                $b =~ s/(\r?\n[ \t]*<\/fields>)/$n$ind<field name="Selectors" type="StringTableFieldDefinition" value="$ns" \/>$1/ if length $ns }
        }
        "$o$b$c" }sge;
    $seen{$_} or anchor("Heartsong level $_ (TBL)") for sort { $a <=> $b } keys %pass;
    $out{$f} = $s;
}

# ---- Spell lists: Level 10 gains Contagion; Level 9 goes
{
    my $f = "$G/Public/$M/Lists/SpellLists.lsx"; my $s = rd($f);
    if ($s =~ /(<node id="SpellList">(?:(?!<\/node>).)*?value="\Q$L10\E"(?:(?!<\/node>).)*?<\/node>)/s) {
        my $old = $1; (my $new = $old) =~ s/(id="Spells" type="LSString" value=")[^"]*"/$1$L10_SPELLS"/;
        if ($new ne $old) { say_("list Heartsong Level 10 = $L10_SPELLS (LSX)"); $s =~ s/\Q$old\E/$new/ }
    } else { anchor('list Heartsong Level 10 (LSX)') }
    if ($s =~ s/\r?\n[ \t]*<node id="SpellList">(?:(?!<\/node>).)*?value="\Q$L9\E"(?:(?!<\/node>).)*?<\/node>//s) { say_('- list Heartsong Level 9 (LSX)') }
    $out{$f} = $s;
}
{
    my $f = "$G/Editor/Mods/$M/Lists/SpellLists.tbl"; my $s = rd($f);
    if ($s =~ /(<stat_object[^>]*>(?:(?!<\/stat_object>).)*?value="\Q$L10\E"(?:(?!<\/stat_object>).)*?<\/stat_object>)/s) {
        my $old = $1; (my $new = $old) =~ s/(name="Spells" type="StringTableFieldDefinition" value=")[^"]*"/$1$L10_SPELLS"/;
        if ($new ne $old) { say_('list Heartsong Level 10 (TBL)'); $s =~ s/\Q$old\E/$new/ }
    } else { anchor('list Heartsong Level 10 (TBL)') }
    if ($s =~ s/\r?\n[ \t]*<stat_object[^>]*>(?:(?!<\/stat_object>).)*?value="\Q$L9\E"(?:(?!<\/stat_object>).)*?<\/stat_object>//s) { say_('- list Heartsong Level 9 (TBL)') }
    $out{$f} = $s;
}

if ($bad) { print "STOPPED: $bad anchor(s) missing -- nothing written\n"; exit 1 }
for my $f (sort keys %out) { wr($f, $out{$f}) if $out{$f} ne rd($f) }
print "nothing to change\n" unless $changes;
exit 0;
