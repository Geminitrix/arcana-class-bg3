#!/usr/bin/perl
# ARC-0025 -- QA notes 2026-12-13 (second round), Owner answers the same day:
#  - Lantern texts: LSTags on Long Rest and the six skills (vanilla tooltip ids, checked in the game's english.loca).
#  - Hesperus: the Stars child is named "Evening Star" (one loca string, shared by the card child, its interrupt and its
#    heal; ids stay -- Owner: "Only the shown name").
#  - Hesperus interrupt never fired (osirislog 18:00-18:53: three Dusk marks with STARCHILD_HESPERUS up, no reaction).
#    Its condition used StatusId(); vanilla OnStatusApplied interrupts read HasStatus(..., context.Target). Swapped
#    (Owner: "Swap to HasStatus"); the Story fallback (SPEC P9 plan B) stays the next step if it still fails.
#  - Last Ray, Sunshower, Phoenix Light get the 3 m preview the Owner gave Noonday Pour (AreaRadius 3 + AoEConditions
#    HasStatus('NO_ONE')): the area shows, the list still runs on the chosen ally only.
# Reads the game's current Public stats; writes 207_qa_notes2.patch for stats_add.pl.
use strict; use warnings;

my $PUB = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';
sub entries { my $f = shift; open my $fh, '<:raw', "$PUB/$f.txt" or die "$f: $!"; local $/; my $s = <$fh>; $s =~ s/\r\n/\n/g;
    my %e; for my $b (split /\n\n+/, $s) { next unless $b =~ /^new entry "([^"]+)"/m; my $n = $1;
        $e{$n}{$1} = $2 while $b =~ /^data "(\w+)" "(.*)"$/mg; } \%e }
my $I = entries('Interrupt'); my $T = entries('Spell_Target');

my $int = 'Interrupt_Arcana_Inner_Reaction_Hesperus_Hesperus';
my $c = $I->{$int}{Conditions} // die "no $int Conditions";
my $old = "(StatusId('STARCHILD_DUSK') or StatusId('STARCHILD_NIGHTFALL'))";
my $new = "(HasStatus('STARCHILD_DUSK',context.Target) or HasStatus('STARCHILD_NIGHTFALL',context.Target))";
my $n = () = $c =~ /\Q$old\E/g; die "StatusId pair found $n times\n" unless $n == 1;
$c =~ s/\Q$old\E/$new/;
for my $k (qw(Interrupt_Arcana_Inner_Reaction_Hesperus_LastRay Interrupt_Arcana_Inner_Reaction_Hesperus_Moonrise)) {
    die "$k sets its own Conditions\n" if exists $I->{$k}{Conditions} }

my $noon = $T->{'Target_Arcana_Created_Spell_Outpouring_NoondayPour'};
die "Noonday Pour has no preview to copy\n" unless ($noon->{AreaRadius} // '') eq '3' && $noon->{AoEConditions};
my @sun = qw(Target_Arcana_Inner_Spell_Hesperus_LastRay Target_Arcana_Created_Spell_CleansingRain_Sunshower Target_Arcana_Created_Spell_Rekindle_PhoenixLight);
for my $s (@sun) { die "$s missing\n" unless $T->{$s}; die "$s has AreaRadius already\n" if exists $T->{$s}{AreaRadius} }

my @out = ('# ARC-0025 -- QA notes 2026-12-13 (second round). Written by 207_mk_qa_notes2.pl from the game\'s current stats.', '',
  '@loca h6e9ac8edg94d0g81dfg176dg3de75aa6ecc2 Become the light until your next <LSTag Tooltip="LongRest">Long Rest</LSTag>. You and allies nearby gain a bonus to two skills outside combat.',
  '@loca h09907c0ag448ageb4cg7f24g884c9349b0c8 A steady light; <LSTag Tooltip="Perception">Perception</LSTag> and <LSTag Tooltip="Investigation">Investigation</LSTag>.',
  '@loca hafc2cf7agd755g3593gc698g518d460669fa The brightest light; <LSTag Tooltip="Insight">Insight</LSTag> and <LSTag Tooltip="Persuasion">Persuasion</LSTag>.',
  '@loca h0d8059a4g7ef6g7e0cgc83eg3a7b3632465a A dim, small light; <LSTag Tooltip="Deception">Deception</LSTag> and <LSTag Tooltip="SleightOfHand">Sleight of Hand</LSTag>.',
  '@loca h1f2a7edfgb02ag2456g04feg0204c194c5f6 Evening Star', '',
  '@file Interrupt', "\@set $int Conditions \"$c\"", '',
  '@file Spell_Target');
for my $s (@sun) { push @out, "\@set $s AreaRadius \"3\"", "\@set $s AoEConditions \"$noon->{AoEConditions}\"" }
open my $o, '>:raw', '207_qa_notes2.patch' or die; print $o join("\n", @out), "\n"; close $o;
print "ok: 5 loca, 1 interrupt, ", scalar(@sun), " previews (AoEConditions \"$noon->{AoEConditions}\")\n";
