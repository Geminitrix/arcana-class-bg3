#!/usr/bin/perl
# ARC-0025 -- QA notes 2026-12-15 (round 7). Writes 219_round7.patch (stats_add.pl format).
#   Owner, corrections: LSTags on Light in the Dark, Tether, Stillness, Flare, Long Twilight, Dawnbringer (and Daystar);
#   Flare Moonburn's "slowed" is Undertow; Flare Supernova says how much more the centre takes.
#   Change: Stillness High Noon keeps the normal zone (the larger one did not match its visual) and sets every enemy
#   still inside at the end Burning for 2 turns, save or not (Owner: "Todos no fim: Burning").
#   Tether: the Owner fixed its stats in the Toolkit (kept as they are; only its text changes here).
# Texts are edited in the live strings (the Owner's Toolkit edits are kept); every replacement must match once.
#   ARC_LOC  english.xml (default: the 51 copy; the game in a [fechado] turn)
use strict; use warnings;
my $MOD = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/51_Mod_Source';
my $M   = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $LOC = $ENV{ARC_LOC} // "$MOD/Mods/$M/Localization/English/english.xml";
my $OUT = 'C:/Lumox Studios/Arcana Class/50_ENGINEERING/55_Implementation_Specs/_wip/Starchild/arc0025/219_round7.patch';

my %loc; { open my $i, '<:raw', $LOC or die "$LOC: $!"; local $/; my $s = <$i>; $s =~ s/\r\n/\n/g;
  while ($s =~ /<content contentuid="([^"]+)"[^>]*>(.*?)<\/content>/gs) { my ($h, $t) = ($1, $2);
    $t =~ s/&lt;/</g; $t =~ s/&gt;/>/g; $t =~ s/&quot;/"/g; $t =~ s/&apos;/'/g; $t =~ s/&amp;/&/g; $loc{$h} = $t } }

my %T = (
  DUSK => '<LSTag Type="Status" Tooltip="STARCHILD_DUSK">Dusk</LSTag>',
  NF   => '<LSTag Type="Status" Tooltip="STARCHILD_NIGHTFALL">Nightfall</LSTag>',
  DAWN => '<LSTag Type="Status" Tooltip="STARCHILD_DAWN">Dawn</LSTag>',
  HP   => '<LSTag Tooltip="HitPoints">hit points</LSTag>',
  OA   => '<LSTag Tooltip="OpportunityAttack">Opportunity Attacks</LSTag>',
  DIS  => '<LSTag Tooltip="Disadvantage">Disadvantage</LSTag>',
  STUN => '<LSTag Type="Status" Tooltip="STUNNED">Stunned</LSTag>',
  REST => '<LSTag Type="Status" Tooltip="RESTRAINED">Restrained</LSTag>',
  PARA => '<LSTag Type="Status" Tooltip="PARALYZED">Paralysed</LSTag>',
  SIL  => '<LSTag Type="Status" Tooltip="SILENCED">Silenced</LSTag>',
  BURN => '<LSTag Type="Status" Tooltip="BURNING">Burning</LSTag>',
  UNDT => '<LSTag Type="Status" Tooltip="STARCHILD_UNDERTOW">Undertow</LSTag>',
);
sub t { my $s = shift; $s =~ s/\{(\w+)\}/$T{$1} \/\/ die "tag $1\n"/ge; $s }

# handle => [ [from, to], ... ] on the live text; or a plain string = the whole new text
my %edit = (
  # Light in the Dark (passive)
  he6c2b038gc884g16b6gae59gc7ad77c623ac => [['fall into Dusk and Nightfall yourself', t('fall into {DUSK} and {NF} yourself')]],
  # Tether (container)
  h34819c38g58cdg3166g7c7ag12e0f9622c83 => [['provoking Opportunity Attacks', t('provoking {OA}')],
    ['in Dusk or Nightfall', t('in {DUSK} or {NF}')], ['Stunned, Restrained and Paralysed', t('{STUN}, {REST} and {PARA}')]],
  # Stillness (container and its aura status share the text; the stillness on an enemy)
  h02c74a8egafafg397bg430cg951e052f0ff2 => [['are Silenced', t('are {SIL}')], ['are Restrained', t('are {REST}')],
    ['have Disadvantage', t('have {DIS}')], ['in Dusk or Nightfall', t('in {DUSK} or {NF}')]],
  h28c303a2g7534g59edg9bdege84f0fd71e20 => [['is Silenced and has Disadvantage', t('is {SIL} and has {DIS}')],
    ['in Dusk or Nightfall', t('in {DUSK} or {NF}')], ['be Restrained', t('be {REST}')]],
  h9b46d2bcga452g2355ga1degb0c025ac4450 => t('Enemies still inside at the end are also set {BURN} for 2 turns.'),
  # Flare
  h73fe19fbgd5d3g4247gdd54g7adc69a023e9 => [['setting them Burning', t('setting them {BURN}')], ['in Dusk or Nightfall', t('in {DUSK} or {NF}')]],
  h3e6a8c5fg5b5bg985bg2192g9b65bf264056 => 'Enemies within 1m of the centre take an additional [1], halved on a successful Dexterity saving throw.',
  hab2880bfg228fgdb0eg05ffgcf6ccc1f9708 => [['Burning lasts longer, and the burnt are slowed.', t('{BURN} lasts longer, and the burnt are caught in the {UNDT}.')]],
  # Long Twilight (container, statuses)
  h02fb46fag80dag29ddg318fg6b7940b3b617 => [['fall into Dusk below two thirds of their hit points', t('fall into {DUSK} below two thirds of their {HP}')]],
  h656e65eag36dcg6294g0f66geca681ff0218 => [['falls into Dusk below two thirds of its hit points', t('falls into {DUSK} below two thirds of its {HP}')]],
  h0a028ad0g637fg0947g7bb4gddc91e0fea7f => [['falls into Dusk below two thirds of its hit points', t('falls into {DUSK} below two thirds of its {HP}')],
    ['into Nightfall below', t('into {NF} below')]],
  # Dawnbringer (container, status), Daystar (child, status)
  h11d8377egef85gcf0bgfa7fgc70dbd01485e => [['your heals answer Dusk as if it were Nightfall.', t('your heals answer {DUSK} as they answer {NF}, with {DAWN}.')]],
  hbe8b63b0ga907g5bf6g54d7g7fbd42c3a2b8 => [['Your heals answer Dusk as if it were Nightfall.', t('Your heals answer {DUSK} as they answer {NF}, with {DAWN}.')]],
  h3482019egf72bg81b9g1c84g2db95e42a27e => [['The Dawn heals more.', t('The {DAWN} heals more.')]],
  he9ed9f62g0e48g8be3g0469g38837792f09d => [['The Dawn heals more.', t('The {DAWN} heals more.')]],
);
my @p = ('# written by 219_mk_round7.pl -- do not edit by hand', '');
my %new;
for my $h (sort keys %edit) {
  my $old = $loc{$h} // die "$h: not a live handle\n";
  my $e = $edit{$h}; my $t = $old;
  if (ref $e) { for my $r (@$e) { my ($f, $to) = @$r; my $n = () = $t =~ /\Q$f\E/g;
      die "$h: '$f' x$n in: $old\n" unless $n == 1; $t =~ s/\Q$f\E/$to/ } }
  else { $t = $e }
  $new{$h} = $t; push @p, "\@loca $h $t" }
# High Noon's stillness on an enemy: the Stillness text (as tagged above) plus the burn
{ my $s = $new{h28c303a2g7534g59edg9bdege84f0fd71e20}; my $f = 'When the stillness leaves it, it must succeed';
  my $n = () = $s =~ /\Q$f\E/g; die "noon: '$f' x$n\n" unless $n == 1;
  $s =~ s/\Q$f\E/When the stillness leaves it, it is set $T{BURN} for 2 turns and must succeed/;
  push @p, "\@loca STARCHILD_STILLNESS_NOON_DESC $s" }
push @p, '';

push @p, '@file Spell_Target',
  '@set Target_Arcana_Created_Spell_Stillness_HighNoon AreaRadius "6"',
  '@set Target_Arcana_Created_Spell_Stillness_HighNoon SpellProperties "GROUND:Summon(edca6656-dc8c-410b-9f16-fcc02d5ed803,1,Projectile_AiHelper_Silence,,,STARCHILD_STILLNESS_AURA_NOON)"',
  '@set Target_Arcana_Created_Spell_Stillness_HighNoon TooltipStatusApply "ApplyStatus(STARCHILD_STILLNESS_NOON,100,1);ApplyStatus(BURNING,100,2);ApplyStatus(RESTRAINED,100,1)"',
  '@set Target_Arcana_Created_Spell_Flare_Supernova DescriptionParams "DealDamage(3d6,Fire)"', '';
push @p, '@file Status_BOOST', '@remove STARCHILD_STILLNESS_AURA_WIDE', '',
  'new entry "STARCHILD_STILLNESS_AURA_NOON"', 'type "StatusData"', 'data "StatusType" "BOOST"', 'using "STARCHILD_STILLNESS_AURA"',
  'data "AuraStatuses" "IF(Enemy() and not Dead()):ApplyStatus(STARCHILD_STILLNESS_NOON)"', '',
  'new entry "STARCHILD_STILLNESS_NOON"', 'type "StatusData"', 'data "StatusType" "BOOST"', 'using "STARCHILD_STILLNESS"',
  'data "Description" "{{STARCHILD_STILLNESS_NOON_DESC}}"',
  'data "OnRemoveFunctors" "IF(not Dead()):ApplyStatus(BURNING,100,2);IF(not Dead() and not SavingThrow(Ability.Strength, SourceSpellDC())):ApplyStatus(RESTRAINED,100,1)"', '';
# the "Silenced" etc. in the Stillness text are already on the statuses above through the shared handles

open my $o, '>:raw', $OUT or die; print $o join("\n", @p); close $o;
printf "ok: %d texts + 1 new, High Noon, Supernova params, 2 statuses (1 removed)\n", scalar keys %new;
