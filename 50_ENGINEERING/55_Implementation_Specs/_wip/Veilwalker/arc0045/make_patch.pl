#!/usr/bin/perl
# ARC-0045 -- builds the two patches of the proposal from the live game files. READ ONLY on Data: it copies each file
# it changes into a staging folder (outside Data), edits the copy and writes `diff -u` next to this script.
#   10_seed_owner.patch  the SEED bursts only on damage from the Veilwalker whose Seed it is, or from one of her Doubles
#                        (new Khonsu helper IsSeedOwnerHit + the SEED's RemoveConditions, both copies; the goal's comment)
#   20_marks_out.patch   ARCANA_IS_SPELL leaves the four spells outside the Veilwalker (9 entries with the variants)
# Usage: perl make_patch.pl <staging_dir>
# Applying a patch to Data is a write: only under [fechado] (OR-11), after the OR-12 backup, then sync_data.
use strict; use warnings;
use File::Path qw(make_path); use File::Basename qw(dirname); use File::Copy qw(copy);

my $DATA = 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $M    = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
use Cwd qw(abs_path);
my $OUT  = dirname(abs_path(__FILE__));
my $STG  = shift or die "usage: perl make_patch.pl <staging_dir>\n";

sub slurp { open my $h, '<:raw', $_[0] or die "$_[0]: $!"; local $/; my $s = <$h>; close $h; $s }
sub spew  { make_path(dirname($_[0])); open my $h, '>:raw', $_[0] or die "$_[0]: $!"; print $h $_[1]; close $h }
sub once  { my ($s, $re, $to, $what) = @_; my $n = () = $$s =~ /$re/g; die "$what: $n matches, want 1\n" unless $n == 1;
            $$s =~ s/$re/$to/ }

# ---------- part 1: the Seed's owner ----------
# The owner test gates the whole trigger, the Binding Falsehood branch too: that branch exists because BF's damage comes
# from its status (no spell), and without the gate ANY damage on a bound target burst the Seed. Plan B, if probe P4
# fails (BF no longer bursts): gate only the spell branch -- ((IsArcanaSpell() and IsSeedOwnerHit()) or HasAnyStatus(..)).
my $OLDRC = q~'TWICE_TOLD_BINDING_FALSEHOOD_6'})) and (HasStatus('SEED'~;
my $NEWRC = q~'TWICE_TOLD_BINDING_FALSEHOOD_6'})) and IsSeedOwnerHit() and (HasStatus('SEED'~;

my %p1 = (
  "Public/$M/Stats/Generated/Data/Status_BOOST.txt" => sub {
      my $s = shift; once(\$s, qr/\Q$OLDRC\E/, $NEWRC, 'SEED .txt'); $s },
  "Editor/Mods/$M/Stats/StatusData/Status_BOOST.stats" => sub {
      my $s = shift; once(\$s, qr/\Q$OLDRC\E/, $NEWRC, 'SEED .stats'); $s },
  "Mods/$M/Scripts/thoth/helpers/ArcanaHelpers.khn" => sub {
      my $s = shift;
      my $fn = join "\r\n",
        '-- ===== IsSeedOwnerHit =====',
        '-- What may burst a SEED (ARC-0045): damage from the Veilwalker whose Seed it is, or from one of her Doubles -- never',
        '-- another Arcana\'s (Owner, 2026-12-10). In a status\'s RemoveConditions context.Source is the status\'s source (the',
        '-- Veilwalker the Seed was laid for, ARCANA_Veilwalker_SeedOfDoubt), not whoever deals the damage: that one is',
        '-- context.HitDescription.InflicterObject. Built like the vanilla IsInflicterEqualToSource (CommonConditions.khn), which',
        '-- ENTROPIC_WARD\'s RemoveConditions uses for the same question. A Double is a summon, so GetSummoner names its owner.',
        'function IsSeedOwnerHit()',
        '    local inflicter = context.HitDescription.InflicterObject',
        '    if inflicter == context.Source then',
        '        return ConditionResult(true)',
        '    end',
        '    return ConditionResult(GetSummoner(inflicter) == context.Source)',
        'end', '', '';
      once(\$s, qr/(?=-- ===== IsArcanaAttackSpell =====)/, $fn, 'khn insert');
      once(\$s, qr/-- Used by the SEED mark \(what detonates it\) and by IsMirroredSelfSpell\./,
           '-- Used by the SEED (what bursts it, with IsSeedOwnerHit) and by IsMirroredSelfSpell.', 'khn comment');
      $s },
  "Mods/$M/Story/RawFiles/Goals/ARCANA_Veilwalker_SeedOfDoubt.txt" => sub {
      my $s = shift;
      once(\$s, qr{// The mark only detonates on damage from whoever applied it or a summon of theirs \(HasStatus\('SEED',\r\n// context\.Target, context\.Source\) in its RemoveConditions\)\. A Double marks in its owner's name, so the two can\r\n// detonate each other's marks: the Veilwalker as the mark's source, the Double through GetSummoner\.},
        join("\r\n",
          "// The mark only detonates on damage from whoever it was laid for or a summon of theirs (IsSeedOwnerHit in its",
          "// RemoveConditions, ARC-0045: it compares the damage's inflicter with the status's source). A Double marks in its",
          "// owner's name, so the two can detonate each other's marks: the Veilwalker as the inflicter, the Double through",
          "// GetSummoner."), 'goal comment');
      $s },
);

# ---------- part 2: ARCANA_IS_SPELL out of the other subclasses ----------
my @gone = (qw(Projectile_Arcana_Inner_Spell_GaleDeflection Target_Arcana_Created_Spell_EmotionalOverload
               Target_Arcana_Util_Spell_DeadWhispers Projectile_Arcana_Inner_Spell_RendThrow_Landing),
            map { "Projectile_Arcana_Inner_Spell_RendThrow_Landing_$_" } 2..6);
my $MARK = q{not HasPassive('ARCANA_IS_SPELL', context.Source)};

sub unmark_txt {
    my $s = shift; my $hit = 0;
    my @b = split /(?=new entry ")/, $s;
    for (@b) {
        my ($n) = /^new entry "([^"]+)"/ or next; next unless grep { $_ eq $n } @gone;
        # a condition that is only the mark goes whole (the mark is always true: no condition is the same)
        $hit++ if s/data "TargetConditions" "\Q$MARK\E"\r\n// or s/ and \Q$MARK\E"/"/;
    }
    return (join('', @b), $hit);
}
sub unmark_stats {
    my $s = shift; my $hit = 0;
    my @b = split /(?=    <stat_object )/, $s;
    for (@b) {
        my ($n) = /name="Name" type="NameTableFieldDefinition" value="([^"]+)"/ or next;
        next unless grep { /_\Q$n\E$/ } @gone;
        $hit++ if s/ *<field name="TargetConditions" type="StringTableFieldDefinition" value="\Q$MARK\E" \/>\r\n//
               or s/ and \Q$MARK\E" \/>/" \/>/;
    }
    return (join('', @b), $hit);
}
my %p2 = (
  "Public/$M/Stats/Generated/Data/Spell_Projectile.txt"  => [\&unmark_txt,   7],
  "Public/$M/Stats/Generated/Data/Spell_Target.txt"      => [\&unmark_txt,   2],
  "Editor/Mods/$M/Stats/SpellData/Projectile.stats"      => [\&unmark_stats, 7],
  "Editor/Mods/$M/Stats/SpellData/Target.stats"          => [\&unmark_stats, 2],
);

sub build {
    my ($name, $edits) = @_;
    my $a = "$STG/$name/a"; my $b = "$STG/$name/b";
    for my $rel (sort keys %$edits) {
        my $src = slurp("$DATA/$rel");
        spew("$a/$rel", $src);
        my $e = $edits->{$rel}; my $new;
        if (ref $e eq 'ARRAY') { my ($f, $want) = @$e; my $hit; ($new, $hit) = $f->($src);
                                 die "$rel: $hit entries changed, want $want\n" unless $hit == $want }
        else { $new = $e->($src) }
        spew("$b/$rel", $new);
    }
    my $patch = "$OUT/$name.patch";
    system(qq{cd "$STG/$name" && diff -ruN a b > "$patch"});
    print "$name.patch: ", (-s $patch), " bytes\n";
}
build('10_seed_owner', \%p1);
build('20_marks_out',  \%p2);
