#!/usr/bin/perl
# Read-only: proposes new ids (taxonomy v2) for every Arcana spell/interrupt root in the mod stats.
use strict; use warnings; use File::Glob qw(bsd_glob);
my $data = shift or die "usage: map.pl <Data dir> <out.tsv>\n";
my $out  = shift or die;
my $P = "$data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7";
my $M = "$data/Mods/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7";
my $SD = "$P/Stats/Generated/Data";

my (%e, @order);
for my $f ((sort { $a cmp $b } bsd_glob("$SD/Spell_*.txt")), "$SD/Interrupt.txt") {
    open my $h, '<', $f or die $f; my $cur;
    (my $fn = $f) =~ s{.*/}{};
    while (<$h>) {
        s/\r//;
        if (/^new entry "([^"]+)"/) { $cur = $1; $e{$cur} = { file => $fn }; push @order, $cur; next }
        next unless $cur;
        if (/^using "([^"]+)"/) { $e{$cur}{using} = $1 }
        elsif (/^data "(\w+)" "(.*)"\s*$/) { $e{$cur}{$1} = $2 }
    }
}
# parent of container children
my %parent;
for my $id (@order) {
    my $c = $e{$id}{ContainerSpells} or next;
    next if $id =~ /_\d+$/;
    for my $k (grep { $_ ne '' } split /;/, $c) { $parent{$k} //= $id }
}
# text corpora for references
sub slurp { local $/; open my $h, '<', $_[0] or return ''; my $s = <$h>; $s }
my %corp;
$corp{lists} = join "\n", map { slurp($_) } bsd_glob("$P/Lists/*.lsx");
$corp{prog}  = join "\n", map { slurp($_) } bsd_glob("$P/Progressions/*.lsx");
$corp{stats} = join "\n", map { slurp($_) } bsd_glob("$SD/*.txt");
$corp{osi}   = join "\n", map { slurp($_) } bsd_glob("$M/Story/RawFiles/Goals/*.txt");
my @lua = split /\n/, `find "$M/ScriptExtender" -name "*.lua"`;
$corp{lua}   = join "\n", map { slurp($_) } @lua;
my @khn = split /\n/, `find "$M/Scripts" -name "*.khn"`;
$corp{khn}   = join "\n", map { slurp($_) } @khn;

sub cnt { my ($k, $id) = @_; my $n = () = $corp{$k} =~ /\Q$id\E(?![A-Za-z0-9])/g; $n }

open my $o, '>', $out or die;
print $o join("\t", qw(file old new rule flag lists prog stats osi lua khn)), "\n";
for my $id (@order) {
    next if $id =~ / /;                 # Toolkit header entries
    next if $id =~ /_\d+$/ && exists $e{ ($id =~ s/_\d+$//r) };   # upcast variants follow their root
    my $x = $e{$id};
    my ($type, $rest) = $id =~ /^([A-Za-z]+)_(.*)$/ or next;
    my ($new, $rule, $flag) = ('', '', '');
    my $isCont = ($x->{ContainerSpells} // '') =~ /\S/;
    my $par = $parent{$id};
    my $pname = $par ? ($par =~ s/^[A-Za-z]+_Arcana_(?:Card_Spell|Card_Passive|Card_Ability|Created|Util)_//r) : '';
    my $nocombat = ($x->{Requirements} // '') =~ /!Combat/ ? 1 : 0;
    if ($rest =~ /^Arcana_Card_Spell_(.*)$/) {
        my $n = $1;
        if ($isCont)   { ($new, $rule) = ("Arcana_Drawn_Gen_$n", 'card container = Gen') }
        elsif ($par)   { (my $opt = $n) =~ s/^\Q$pname\E_?//; $opt =~ s/^Emotion//; ($new, $rule) = ("Arcana_Created_Spell_${pname}_$opt", "option of $par") }
        else           { ($new, $rule) = ("Arcana_Drawn_Spell_$n", 'deck card') }
    } elsif ($rest =~ /^Arcana_Card_Passive_(.*)$/) {
        my $n = $1; my $sp = $x->{SpellProperties} // '';
        if ($sp =~ /_READY/) { ($new, $rule) = ("Arcana_Drawn_Reaction_$n", 'Ready card arms a reaction') }
        else                 { ($new, $rule) = ("Arcana_Drawn_Passive_$n", 'Ready card turns on an effect') }
    } elsif ($rest =~ /^Arcana_Card_Ability_(.*)$/) {
        my $n = $1;
        if ($n =~ /^Fly_(.*)/) { ($new, $rule) = ("Arcana_Inner_Spell_${1}_Fly", 'flight granted by the status') }
        else                   { ($new, $rule, $flag) = ("Arcana_Util_Spell_$n", 'Owner 2026-12-07: out of combat only', 'add Requirements !Combat') }
    } elsif ($rest =~ /^Arcana_Created_(.*)$/) {
        my $n = $1;
        if ($isCont)   { ($new, $rule) = ("Arcana_Created_Gen_$n", 'created container = Gen') }
        elsif ($par)   { (my $opt = $n) =~ s/^\Q$pname\E_?//; ($new, $rule) = ("Arcana_Created_Spell_${pname}_$opt", "option of $par") }
        else           { ($new, $rule) = ("Arcana_Created_Spell_$n", 'created card') }
    } elsif ($rest =~ /^Arcana_Util_(.*)$/) {
        my $n = $1;
        if ($isCont)   { ($new, $rule) = ("Arcana_Util_Group_$n", 'utility organiser = Group') }
        elsif ($par)   { ($new, $rule) = ("Arcana_Util_Spell_$n", "grouped by $par (keeps its name)") }
        else           { ($new, $rule) = ("Arcana_Util_Spell_$n", 'utility') }
        if ($n =~ /^DEBUG_(.*)/) { ($new, $rule, $flag) = ("Arcana_Inner_Spell_DEBUG_$1", 'debug tool', 'debug') }
    } elsif ($rest =~ /^Arcana_Reaction_(.*)$/) {
        ($new, $rule) = $type eq 'Interrupt' ? ("Arcana_Inner_Reaction_$1", 'reaction machinery (interrupt)') : ("Arcana_Inner_Spell_$1", 'reaction helper (not an interrupt)');
    } elsif ($rest =~ /^Arcana_Aspect_(.*)$/) {
        ($new, $rule) = ("Arcana_Inner_Reaction_$1", 'Aspect interrupt');
    } elsif ($rest =~ /^Arcana_Double_(.*)$/) {
        ($new, $rule) = ("Arcana_Inner_Spell_Double_$1", 'summon spell');
    } elsif ($rest =~ /^Arcana_Equip_(.*)$/) {
        ($new, $rule, $flag) = ("Arcana_Equip_$1", 'equipment (outside the grid)', 'check');
    } elsif ($rest =~ /^Arcana_(.*)$/) {
        my $n = $1;
        ($new, $rule) = $type eq 'Interrupt' ? ("Arcana_Inner_Reaction_$n", 'interrupt') : ("Arcana_Inner_Spell_$n", 'helper / sub-spell');
    } elsif ($rest =~ /^DEBUG_(.*)$/) {
        ($new, $rule, $flag) = ("Arcana_Inner_Spell_DEBUG_$1", 'debug tool', 'debug');
    } else {
        ($new, $rule, $flag) = ($rest, 'vanilla override - kept', 'vanilla');
    }
    $flag .= ($flag ? ',' : '') . 'NoCombat' if $nocombat && $new !~ /_Util_/;
    $flag .= ($flag ? ',' : '') . 'not-learned' if $new =~ /_(Drawn|Util|Created)_/ && !cnt('lists', $id) && !cnt('prog', $id) && !$par && cnt('stats', $id) <= 1;
    my $newid = "${type}_$new";
    print $o join("\t", $x->{file}, $id, $newid, $rule, $flag, map { cnt($_, $id) } qw(lists prog stats osi lua khn)), "\n";
}
close $o;
