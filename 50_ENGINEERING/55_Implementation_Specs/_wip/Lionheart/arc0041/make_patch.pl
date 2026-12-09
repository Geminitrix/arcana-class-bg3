#!/usr/bin/perl
# ARC-0041: builds arc0041.patch (for stats_add.pl) from the game's live Lionheart entries, the way arc0040's script
# does: every change is computed from the live value, and the script dies when that value is not the expected one.
# gen_lionheart.pl carries the same changes (OR-5).
#   G1  Maiden's Shelter: RestoreResource(SELF,Movement,9,0) only refills spent movement up to the maximum, so it gave
#       nothing at full movement. Shelter now applies LIONHEART_SHELTER_STRIDE (Boost ActionResource(Movement,9,0),
#       TickType EndTurn, like vanilla DASH), visible, with the Shelter's name and icon.
#   G2  Lion's Pounce enters the Lion (a jump is not a weapon attack, so Drawing Steel never caught it).
#
#   perl make_patch.pl            # writes arc0041.patch next to this file; only READS the game
use strict; use warnings;
use File::Basename qw(dirname);

my $G = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $D = "$G/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data";
my $OUT = dirname(__FILE__) . '/arc0041.patch';

my %E;
for my $f (qw(Spell_Target Spell_Projectile Status_BOOST)) {
    open my $h, '<:raw', "$D/$f.txt" or die "$f: $!"; local $/; (my $s = <$h>) =~ s/\r\n/\n/g;
    for my $e (split /(?=^new entry )/m, $s) {
        next unless $e =~ /^new entry "([^"]+)"/; my $n = $1;
        $E{$n}{$1} = $2 while $e =~ /^data "(\w+)" "(.*)"$/mg;
    }
}
die "LIONHEART_SHELTER_STRIDE already exists\n" if $E{LIONHEART_SHELTER_STRIDE};
sub get { my ($n, $k) = @_; die "$n: no entry\n" unless $E{$n}; $E{$n}{$k} // '' }
my $p = '';
sub set { my ($n, $k, $v) = @_; die "$n $k: quote\n" if $v =~ /"/; $p .= "\@set $n $k $v\n" }
sub swap { my ($n, $k, $old, $new) = @_; my $v = get($n, $k);
    my $c = () = $v =~ /\Q$old\E/g; die "$n $k: '$old' found $c times in '$v'\n" unless $c == 1;
    $v =~ s/\Q$old\E/$new/; set($n, $k, $v) }

# the Lion's entry, as gen_lionheart.pl's enter('LION') writes it
sub lvl { "ClassLevelHigherOrEqualThan($_[0],'Arcana',context.Source)" }
my $ENTER_LION = join ';', "IF(" . lvl(8) . "):ApplyStatus(SELF,LIONHEART_LION_8,100,-1)",
    "IF(" . lvl(4) . " and not " . lvl(8) . "):ApplyStatus(SELF,LIONHEART_LION_4,100,-1)",
    "IF(not " . lvl(4) . "):ApplyStatus(SELF,LIONHEART_LION,100,-1)";

my $SH = 'Target_Arcana_Created_Spell_PounceShelter_Shelter';
my $PO = 'Projectile_Arcana_Created_Spell_PounceShelter_Pounce';
my $loca = "\@loca LH_SHELTER_STRIDE_DESC Movement speed increased by [1].\n";

my $new = "\@file Status_BOOST\n\@section LIONHEART STATUS\n\n"
  . qq{new entry "LIONHEART_SHELTER_STRIDE"\ntype "StatusData"\n}
  . join('', map { qq{data "$_->[0]" "$_->[1]"\n} }
      [StatusType => 'BOOST'], [DisplayName => get($SH, 'DisplayName')], [Description => '{{LH_SHELTER_STRIDE_DESC}}'],
      [DescriptionParams => 'Distance(9)'], [Icon => get($SH, 'Icon')], [StackId => 'LIONHEART_SHELTER_STRIDE'],
      [StackType => 'Overwrite'], [TickType => 'EndTurn'], [Boosts => 'ActionResource(Movement,9,0)'])
  . "\n";

$p .= "\n# G1: Maiden's Shelter applies LIONHEART_SHELTER_STRIDE instead of RestoreResource\n\@file Spell_Target\n";
for my $s ('', map { "_$_" } 2 .. 6) {
    swap("$SH$s", 'SpellProperties', 'RestoreResource(SELF,Movement,9,0)', 'ApplyStatus(SELF,LIONHEART_SHELTER_STRIDE,100,1)');
}
$p .= "\n# G2: Lion's Pounce enters the Lion\n\@file Spell_Projectile\n";
for my $i (1 .. 6) {
    my ($n, $st) = $i == 1 ? ($PO, 'LIONHEART_POUNCE') : ("${PO}_$i", "LIONHEART_POUNCE_$i");
    my $want = "ApplyStatus(SELF,$st,100,1)";
    my $v = get($n, 'SpellProperties'); die "$n SpellProperties: is '$v', expected '$want'\n" unless $v eq $want;
    set($n, 'SpellProperties', "$want;$ENTER_LION");
}

open my $o, '>:raw', $OUT or die "$OUT: $!";
print $o "# ARC-0041 (Lionheart: Shelter's movement, Pounce's form): built by make_patch.pl from the game's live entries -- do not edit by hand.\n"
       . "# Apply: perl stats_add.pl arc0041.patch --apply (game and Toolkit closed), then sort_stats.pl.\n\n"
       . $loca . "\n" . $new . $p;
close $o;
my $n = () = $p =~ /^\@set /mg; my $e = () = $new =~ /^new entry /mg;
print "$OUT: $e new entries, $n sets, 1 string\n";
