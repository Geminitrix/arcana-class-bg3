#!/usr/bin/perl
# ARC-0025 -- QA notes 2026-12-13 (round 5): the Dawn shows on the ally, and the Nightfall / Rekindle texts.
#   Owner: "Nightfall: precisa colocar a LSTag no primeiro 'hit points', e no 'Dawn'"; "Rekindle: ... LSTag no
#   'Nightfall', e ... dizer na descricao das filhas quantos porcento de HP o personagem e revivido. E o Rekindle Nova
#   precisa da LSTag no 'hit points'"; bug "Nao da pra saber quando o aliado esta com Dawn" -> "Status Dawn no aliado".
# Writes 216_dawn_texts.patch: the STARCHILD_DAWN status (also the LSTag tooltip for "Dawn"), the texts, and a
# DescriptionParams with the revive percentage on each Rekindle child, read from its own Resurrect(100,<pct>).
# The Story part (ARCANA_Starchild_Dusk.txt, region Dawn) is the copy in this folder.
use strict; use warnings;
my $PUB = $ENV{ARC_PUB} // 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/51_Mod_Source/Public/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Stats/Generated/Data';   # ARC_PUB: read another copy (the game, in a [fechado] turn)
my $OUT = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip/Starchild/arc0025/216_dawn_texts.patch';

open my $in, '<:raw', "$PUB/Spell_Target.txt" or die "$PUB/Spell_Target.txt: $!"; local $/; my $txt = <$in>; close $in;
$txt =~ s/\r\n/\n/g;
my %pct;
for my $b (split /\n\n+/, $txt) {
    next unless $b =~ /^new entry "(Target_Arcana_Created_Spell_Rekindle_(?:Nova|PhoenixLight|NewMoon)(?:_\d)?)"/m;
    my $n = $1; my ($sp) = $b =~ /^data "SpellProperties" "(.*)"$/m or die "$n: no SpellProperties\n";
    my @r = $sp =~ /Resurrect\(100,(\d+)\)/g; die "$n: " . scalar(@r) . " Resurrect\n" unless @r == 1;
    $pct{$n} = $r[0] }
die "found " . scalar(keys %pct) . " Rekindle children, want 12\n" unless keys %pct == 12;

my $HP = '<LSTag Tooltip="HitPoints">hit points</LSTag>';
my $NF = '<LSTag Type="Status" Tooltip="STARCHILD_NIGHTFALL">Nightfall</LSTag>';
my $DAWN = '<LSTag Type="Status" Tooltip="STARCHILD_DAWN">Dawn</LSTag>';
my @p = ("# written by 216_mk_dawn_texts.pl -- do not edit by hand", '');
push @p, '# texts (handles from the live entries)',
  "\@loca hd06de75bg9153g2802gb3d2g1e4feee5f389 Below a quarter of their $HP, an ally falls into $NF instead. Your heal answers it with $DAWN: your strongest heal, your Hymn at its peak.",
  "\@loca h4b82afa2g8d10g1cd5gc828g4c49a676e686 Relight the spark of a fallen ally. They return to life in $NF.",
  "\@loca h7e649311g73fdgc86eg3101gd1affb56f1fa They return with more $HP: [1] of their maximum.",
  "\@loca h708d301dg591dg287bg6a6fg347e421726e6 They return with [1] of their $HP. A burst heals allies nearby.",
  "\@loca h3bf95a8fgfbb2g4aa6g4f4eg1263d9269c02 They return with [1] of their $HP and keep a tide of healing for 2 turns.",
  '@loca STARCHILD_DAWN_NAME Dawn',
  '@loca STARCHILD_DAWN_DESC The Starchild\'s heal on this ally is a Dawn: it heals more, and her Hymn is at its peak.', '';
push @p, '@file Spell_Target';
push @p, "\@set $_ DescriptionParams \"$pct{$_}%\"" for sort keys %pct;
push @p, '', '@file Status_BOOST', '@section STARCHILD STATUS', '',
  'new entry "STARCHILD_DAWN"', 'type "StatusData"', 'data "StatusType" "BOOST"',
  'data "DisplayName" "{{STARCHILD_DAWN_NAME}}"', 'data "Description" "{{STARCHILD_DAWN_DESC}}"',
  'data "Icon" "Spell_Evocation_Sunbeam"', 'data "StackId" "STARCHILD_DAWN"',
  'data "StatusPropertyFlags" "ForceOverhead"', 'data "ManagedStatusEffectType" "Positive"', '';
open my $o, '>:raw', $OUT or die; print $o join("\n", @p); close $o;
printf "ok: 12 Rekindle children (%s), 7 texts, 1 status\n", join(' ', map { s/Target_Arcana_Created_Spell_Rekindle_//r . "=$pct{$_}" } sort keys %pct);
