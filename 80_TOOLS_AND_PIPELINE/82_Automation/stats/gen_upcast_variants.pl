# Gera as variantes de nivel superior de cada carta.
#
# POR QUE ISSO EXISTE
# O BG3 nao paga um custo de nivel N com um espaco de nivel maior. O que ele faz -- e o que faz o
# Warlock parecer flexivel -- e trocar a magia por uma VARIANTE cujo custo bate com o espaco que voce
# tem. O jogo base traz 1208 dessas (Projectile_MagicMissile_2 ... _6). Como os espacos da Arcana sobem
# de nivel com o personagem, cada carta precisa das suas.
#
# As variantes daqui sao IDENTICAS a carta base, menos o custo: a potencia continua vindo do LevelMap,
# que escala pelo nivel do personagem. Conjurar com espaco maior nao deixa a carta mais forte, so
# permite conjura-la.
#
# RODE DE NOVO depois de acrescentar, renomear ou mudar o nivel de qualquer carta. E idempotente:
# apaga as variantes anteriores antes de gerar.
#
#   perl gen_upcast_variants.pl            # mostra o que faria
#   perl gen_upcast_variants.pl --apply    # grava (jogo e Toolkit fechados)
#
# DANO NO UPCAST (ARC-0008): carta com `game_ids` e `upcast_die` no seu arquivo de 25.01 ganha, em cada
# variante, os dados a mais nos campos de dano (secao 4a). BG3_DATA troca a pasta do jogo (teste numa copia).

use strict; use warnings;
use File::Glob ':bsd_glob';

my $base    = $ENV{BG3_DATA} // 'C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data';
my $mod     = 'AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7';
my $MAXSLOT = 6;                       # maior nivel de espaco que a progressao concede
my $DRY     = (grep { $_ eq '--apply' } @ARGV) ? 0 : 1;

# TODA entrada que paga com espaco precisa de variante, sem excecao. Eu tinha deixado Created e
# Card_Passive de fora porque "so existem em combate, onde o ARCANA_WEAVING zera o custo do espaco" --
# mas o ARCANA_WEAVING so existe na edicao com SE. No console o custo vale como esta, e como o
# personagem so tem espaco de UM nivel por vez, do 11 em diante nada abaixo de 6 seria conjuravel.
# Taxonomy v2 (ARC-0037): deck cards, Ready cards, created cards and Untethered (the v1 flex card, a utility since
# ARC-0037 that still pays a slot). Other utilities stay out, as before the rename.
my $KINDS          = qr/Drawn_(?:Spell|Gen|Passive|Reaction)|Created_(?:Spell|Gen)|Util_Spell(?=_Untethered(?:_|$))/;
# The deck-test debug cards sit outside the grid (`<Type>_DEBUG_<Name>`) but pay a slot like any card.
my $DEBUG_CARDS    = qr/(?:^|_)DEBUG_(?:Fated|Fleeting|Unique|Tangler|Tangle)(?=_|$)/;
my $WANTS_VARIANTS = qr/_Arcana_(?:$KINDS)_|$DEBUG_CARDS/;
my $IS_VARIANT     = qr/(?:_Arcana_(?:$KINDS)_|$DEBUG_CARDS).*_[1-9]$/;

# Derivado do nome da variante: a mesma variante ganha o mesmo UUID em toda execucao. Com UUID
# aleatorio, cada rodada do gerador reescrevia os 190 UUIDs e o diff do .stats virava ruido.
use Digest::MD5 qw(md5_hex);
sub uuid {
    my @h = unpack '(A4)8', md5_hex("arcana-upcast-variant:" . shift);
    $h[3] = sprintf("4%03x", hex($h[3]) & 0x0fff);
    $h[4] = sprintf("%04x", (hex($h[4]) & 0x3fff) | 0x8000);
    return "$h[0]$h[1]-$h[2]-$h[3]-$h[4]-$h[5]$h[6]$h[7]";
}

# ---------- 1. o que gerar, lido do .txt ----------
my (%plan, %fileOf, %allRoots, %blk, %fileAny);
for my $f (bsd_glob("$base/Public/$mod/Stats/Generated/Data/Spell_*.txt")) {
    open my $fh,'<:raw',$f or die "$f: $!"; local $/; my $s=<$fh>; close $fh;
    for my $b (split /(?=new entry )/, $s) {
        next unless $b =~ /^new entry "([^"]+)"/; my $n = $1;
        $blk{$n} = $b; $fileAny{$n} = $f;
        next unless $n =~ $WANTS_VARIANTS;
        next if $n =~ $IS_VARIANT;                       # nunca gerar variante de variante
        $allRoots{$n} = 1;                               # toda carta entra na tabela do Osiris
        my ($l) = $b =~ /data "Level" "([^"]*)"/;
        my ($u) = $b =~ /data "UseCosts" "([^"]*)"/;
        # Forma do vanilla: SpellSlotsGroup:min:max:nivel. O ArcanaSpellSlot e membro desse grupo --
        # o mod redefine o grupo do jogo base acrescentando um quarto membro aos tres originais.
        # Foi preciso porque com um grupo PROPRIO o motor registrava variantes de niveis que nao
        # existem: o Gale, com o mesmo estado de recurso (nv1 0/0, nv2 0/0, nv3 x/x), registrava so
        # a do nivel 3, enquanto a Arcana registrava _2 e _3 -- e duas opcoes viram caixa de escolha.
        next unless defined $u && $u =~ /SpellSlotsGroup:\d+:\d+:\d/;
        next unless defined $l && $l =~ /^[1-9]$/ && $l < $MAXSLOT;
        $plan{$n} = { level => $l, usecosts => $u };
        $fileOf{$n} = $f;
    }
}

# ---------- 1a. FIRST_SLOT: o primeiro espaco que cada carta pode ver ----------
# Os espacos da Arcana tem um nivel so, metade do nivel do personagem arredondada para cima. Uma carta
# concedida no nivel G nunca e conjurada abaixo de ceil(G/2): variante abaixo disso e peso morto (e
# uma caixa de escolha a mais). As variantes comecam em max(Level+1, ceil(G/2)).
#
# G, nesta ordem:
#   1. a progressao concede direto (lista de magias ou passivas, UnlockSpell num Boost): o nivel dela.
#      Referencia vinda de outra entrada nao conta -- uma condicao que cita o nome nao ensina a magia.
#   2. senao, o menor nivel de concessao que a alcanca pelas referencias dos campos dos stats ou pelos
#      `conjures` do CardDB.lua (Withdraw, criado pela Distortion).
#   3. quem mora num container (SpellContainerID) so e conjuravel por ele: o nivel do container. As
#      opcoes do Mimic sao conjuradas pelo Sigil (nivel 1), mas so existem no Mimic (nivel 7).
# Conferido em 2026-10-04 contra as 60 cartas: reproduz exatamente as variantes do commit 8aad9c5.
use POSIX qw(ceil);
my (%grantLevel, %firstSlot, @warnEarly);
{
    my $VARIANT = qr/_[1-9]$/;
    my %ref;
    for my $n (keys %blk) { next if $n =~ $VARIANT; my %r;
        while ($blk{$n} =~ /^data "(\w+)" "([^"]*)"/mg) { my ($k, $v) = ($1, $2);
            next if $k =~ /^(?:DisplayName|Description|ExtraDescription|Icon|RootSpellID|DescriptionParams|TooltipUpcastDescription)$/;
            for my $w ($v =~ /([A-Za-z][A-Za-z0-9_]*)/g) { $w =~ s/$VARIANT//; $r{$w} = 1 if $w ne $n && $blk{$w} } }
        $ref{$n} = [ sort keys %r ] }
    my $slurp = sub { open my $h, '<:raw', $_[0] or die "$_[0]: $!"; local $/; my $s = <$h>; close $h; $s =~ s/\r\n/\n/g; $s };
    my $db = "$base/Mods/$mod/ScriptExtender/Lua/Server/Cards/CardDB.lua";
    if (-e $db) { my $s = $slurp->($db);
        while ($s =~ /\["(\w+)"\]\s*=\s*\{((?:(?!\n    \["|\n\}).)*?conjures\s*=\s*\{.*?)\n    \}/sg) {
            my ($card, $b) = ($1, $2); push @{ $ref{$card} }, $b =~ /id\s*=\s*"(\w+)"/g } }
    my (%list, %plist, @roots);
    my $s = $slurp->("$base/Public/$mod/Lists/SpellLists.lsx");
    while ($s =~ /<node id="SpellList">(.*?)<\/node>/sg) { my $b = $1;
        my ($sp) = $b =~ /id="Spells" type="\w+" value="([^"]*)"/; my ($u) = $b =~ /id="UUID" type="\w+" value="([^"]*)"/;
        $list{$u} = [ grep { length } split /[;,]/, ($sp // '') ] if $u }
    $s = $slurp->("$base/Public/$mod/Lists/PassiveLists.lsx");
    while ($s =~ /<node id="PassiveList">(.*?)<\/node>/sg) { my $b = $1;
        my ($ps) = $b =~ /id="Passives" type="\w+" value="([^"]*)"/; my ($u) = $b =~ /id="UUID" type="\w+" value="([^"]*)"/;
        $plist{$u} = [ grep { length } split /[;,]/, ($ps // '') ] if $u }
    $s = $slurp->("$base/Public/$mod/Progressions/Progressions.lsx");
    while ($s =~ /<node id="Progression">(.*?)<\/node>/sg) { my $b = $1; my %a;
        $a{$1} = $2 while $b =~ /id="(\w+)" type="\w+" value="([^"]*)"/g;
        next unless ($a{Name} // '') =~ /^(?:Arcana|Veilwalker|Starchild|Windborn|Palerider|Lionheart|Kingmaker)$/; my $L = $a{Level};
        push @roots, [$_, $L] for grep { length } split /;/, ($a{PassivesAdded} // '');
        for my $sel (split /;/, ($a{Selectors} // '')) {
            if    ($sel =~ /^(?:AddSpells|SelectSpells)\(([0-9a-f-]{36})/)     { push @roots, [$_, $L] for @{ $list{$1}  // [] } }
            elsif ($sel =~ /^(?:SelectPassives|AddPassives)\(([0-9a-f-]{36})/) { push @roots, [$_, $L] for @{ $plist{$1} // [] } } }
        push @roots, [$_, $L] for ($a{Boosts} // '') =~ /UnlockSpell\((\w+)/g }
    my %direct;
    for (@roots) { my ($n, $L) = @$_; $direct{$n} = $L if !defined $direct{$n} || $L < $direct{$n} }
    %grantLevel = %direct;
    for my $r (sort { $a->[1] <=> $b->[1] } @roots) { my ($n0, $L) = @$r; my @q = @{ $ref{$n0} // [] }; my %seen = ($n0 => 1);
        while (@q) { my $n = shift @q;
            next if $seen{$n}++ || !$blk{$n} || defined $direct{$n} || (defined $grantLevel{$n} && $grantLevel{$n} <= $L);
            $grantLevel{$n} = $L; push @q, @{ $ref{$n} // [] } } }
    my $own = sub { my ($n, $k) = @_; my $i = 0;
        while ($n && $blk{$n} && $i++ < 10) { return $1 if $blk{$n} =~ /^data "$k" "([^"]*)"/m; ($n) = $blk{$n} =~ /^using "([^"]+)"/m } undef };
    for my $n (keys %blk) { next if $n =~ $VARIANT; my $c = $own->($n, 'SpellContainerID');
        $grantLevel{$n} = $grantLevel{$c} if defined $c && length $c && defined $grantLevel{$c} }
    for my $n (keys %plan) {
        my $g = $grantLevel{$n};
        unless (defined $g) { push @warnEarly, "  $n: nenhuma progressao a concede -- variantes desde Level+1"; $firstSlot{$n} = $plan{$n}{level} + 1; next }
        my $f = ceil($g / 2);
        $firstSlot{$n} = $f > $plan{$n}{level} + 1 ? $f : $plan{$n}{level} + 1;
    }
}

# ---------- 1b. containers com upcast ----------
# O jogo base faz assim (Target_EnhanceAbility): a variante do container, "_3", lista as variantes
# dos filhos, "..._BearsEndurance_3", e cada filho ganha a propria "_3", com SpellContainerID apontando
# para o container "_3" e o custo do nivel 3. Antes a variante do container herdava a lista dos filhos
# BASE, que apontam para o container base -- e o Hemoplague abria vazio (2026-09-27).
sub resolved_field { my ($n, $k) = @_; my $i = 0;
    while ($n && $i++ < 10) { return undef unless $blk{$n};
        return $1 if $blk{$n} =~ /data "$k" "([^"]*)"/; ($n) = $blk{$n} =~ /using "([^"]+)"/ } undef }
my (%childLevels);
for my $n (sort keys %plan) {
    my $cs = resolved_field($n, 'ContainerSpells');
    next unless defined $cs && $cs =~ /\S/;
    my @kids = grep { length } split /;/, $cs;
    for my $c (@kids) {
        unless ($blk{$c}) { push @{ $plan{$n}{missing} }, $c; next }
        # filho que tambem e carta com variantes (as emocoes do Weave Surge, ARC-0017): as variantes dele saem
        # aqui, dentro das do container, e nao mais sozinhas -- senao o container "_L" lista os filhos base
        $plan{$c}{inContainer} = $n if $plan{$c};
        push @{ $plan{$n}{children} }, $c;
        $childLevels{$c} = [ $firstSlot{$n} .. $MAXSLOT ];
    }
}

# ---------- 2. UUID da base, lido do .stats ----------
my (%baseUuid, %statsFileOf);
for my $f (bsd_glob("$base/Editor/Mods/$mod/Stats/SpellData/*.stats")) {
    open my $fh,'<:raw',$f or die "$f: $!"; local $/; my $s=<$fh>; close $fh;
    # \s no fim: sem ele o split casa tambem o <stat_objects> que abre a lista
    for my $b (split /(?=<stat_object\s)/, $s) {
        next unless $b =~ /<field name="Name"[^>]*value="([^"]+)"/; my $k = $1;
        my ($u) = $b =~ /<field name="UUID"[^>]*value="([^"]+)"/;
        next unless $u;
        $baseUuid{$k} = $u; $statsFileOf{$k} = $f;
    }
}

# ---------- 3. limpar variantes antigas ----------
# Nada é gravado antes do fim: uma gravação parcial deixa metade dos arquivos com as variantes
# novas e metade sem, e foi exatamente assim que eu truncei três .stats numa tentativa anterior.
#
# CAMPOS EDITADOS A MAO SOBREVIVEM. O gerador e dono so do que ele escreve (SpellType, using,
# RootSpellID, PowerLevel e UseCosts no .txt; UUID, Name, Using, RootSpellID, PowerLevel e UseCosts no
# .stats). Qualquer outro campo que alguem ponha numa variante -- duracao de status, numero de alvos
# por nivel de upcast, como o jogo base faz nas dele -- e guardado aqui e escrito de volta na variante
# recriada, dos dois lados. Pedido do usuario em 2026-09-27.
my %pending;
my $removed = 0;
my (%keepTxt, %keepStats, %generated, %generatedKey);
# ARC-0025 (2026-12-09): the old text of each variant, to write it back as it was when the new one says the same
# thing (same lines, any order) -- a run that changes nothing must leave the files as they are (OR-61).
my (%oldTxt, %oldStats);
my %OWN_TXT  = map { $_ => 1 } qw(SpellType RootSpellID PowerLevel UseCosts ContainerSpells SpellContainerID);
my %OWN_STATS = map { $_ => 1 } qw(UUID Name Using RootSpellID PowerLevel UseCosts ContainerSpells SpellContainerID);
for my $f (bsd_glob("$base/Public/$mod/Stats/Generated/Data/Spell_*.txt")) {
    open my $fh,'<:raw',$f or die $!; local $/; my $s=<$fh>; close $fh; my $o=$s;
    my @keep;
    for my $b (split /(?=new entry )/, $s) {
        # o nome sai de $1 ANTES do proximo regex, que zera o $1 -- armadilha que ja pegou o lint
        my ($v) = $b =~ /^new entry "([^"]+)"/;
        if (defined $v && $v =~ $IS_VARIANT && $b =~ /data "RootSpellID"/) {
            my @extra = grep { /^data "(\w+)"/ && !$OWN_TXT{$1} } map { s/\r$//r } split /\n/, $b;
            $keepTxt{$v} = \@extra if @extra;
            $oldTxt{$v} = $b;
            $removed++; next;
        }
        push @keep, $b;
    }
    $s = join '', @keep;
    $pending{$f} = $s if $s ne $o;
}
for my $f (bsd_glob("$base/Editor/Mods/$mod/Stats/SpellData/*.stats")) {
    open my $fh,'<:raw',$f or die $!; local $/; my $s=<$fh>; close $fh; my $o=$s;
    my @chunks = split /(?=<stat_object\s)/, $s;
    # O fechamento do arquivo vem grudado na ultima entrada. Se ela for uma variante a remover,
    # o rodapé ia embora junto e o XML ficava truncado -- por isso ele sai daqui antes.
    my $tail = '';
    if (@chunks && $chunks[-1] =~ s{(</stat_object>)(.*)$}{$1}s) { $tail = $2 }
    my @keep;
    for my $b (@chunks) {
        my ($v) = $b =~ /<field name="Name"[^>]*value="([^"]+)"/;
        if (defined $v && "_$v" =~ $IS_VARIANT && $b =~ /name="RootSpellID"/) {
            my @extra = grep { /<field name="(\w+)"/ && !$OWN_STATS{$1} } map { s/\r$//r } split /\n/, $b;
            $keepStats{$v} = \@extra if @extra;
            $oldStats{$v} = $b;
            next;
        }
        push @keep, $b;
    }
    $s = join('', @keep) . $tail;
    $pending{$f} = $s if $s ne $o;
}

# ---------- 4. gerar ----------
my (%txtAdd, %statsAdd, @log, $khnNote);
my @warn = @warnEarly;
my $TYPES = qr/^(Target|Shout|Projectile|Zone|Teleportation)_/;
# uma variante, dos dois lados. $extra: campos de container, como [nome, valor]
# ---------- 4a. dano que sobe com o espaco (ARC-0008, 2026-10-14) ----------
# Uma carta cujo arquivo em 25.01 traz `game_ids` e um valor `upcast_die` (ex.: 1d6) ganha, em cada
# variante, um dado daquele tamanho a mais por nivel acima do nivel da carta, em todo termo NdX com esse
# X dos campos abaixo. Esses campos passam a ser do gerador nessas cartas: o que estiver preservado neles
# e descartado (campo repetido faz o Toolkit truncar o .stats). O numero mora so no 25 (ADR-0005).
# `upcast_die: { value: each }` (2026-11-16): todo termo NdX ganha um dado do proprio tamanho por nivel
# (Atropos' Cut: 1d4 / 1d8 / 2d8 / 3d8 -> 2d4 / 2d8 / 3d8 / 4d8 no nivel 3).
my @SCALED = qw(SpellSuccess SpellFail SpellProperties TooltipDamageList DescriptionParams ExtraDescriptionParams);
my %SCALED = map { $_ => 1 } @SCALED;
my %UPCAST;   # carta -> [quantos dados por nivel, tamanho do dado]
my %UPSTATUS; # carta -> prefixo do status que escala com o nivel (upcast_status)
my %UPRES;    # carta -> [passo, teto] do Resurrect(chance,pct) que sobe com o nivel (upcast_resurrect)
{
    my $md = $ENV{ARCANA_ROOT} // 'C:/Lumox Studios/Arcana Class';
    for my $y (bsd_glob("$md/20_GAME_DESIGN/25_Master_Data/25.01_spells/*.yaml")) {
        open my $h, '<:raw', $y or die "$y: $!"; local $/; my $s = <$h>; close $h;
        my ($die) = $s =~ /^\s*upcast_die:\s*\{\s*value:\s*(\d*d\d+|each)\b/m or next;
        my ($ids) = $s =~ /^game_ids:\s*\[([^\]]*)\]/m;
        unless ($ids) { push @warn, "  $y: upcast_die sem game_ids -- ignorado"; next }
        my ($cnt, $size) = $die eq 'each' ? ('', 0) : $die =~ /^(\d*)d(\d+)$/;   # size 0 = each term, its own die
        my @g = grep { length } map { s/^\s+|\s+$//gr } split /,/, $ids;
        $UPCAST{$_} = [ ($cnt eq '' ? 1 : $cnt), $size ] for @g;
        # `upcast_status: { value: PREFIX }` (ARC-0025, the Starchild's tide): a status PREFIX_<m> written for the card's
        # level scales with the slot like the dice -- PREFIX_<m * slot / card level> (STARCHILD_TIDE_1 -> _3, _2 -> _6).
        # Several prefixes, space-separated (ARC-0025 19b: "STARCHILD_TIDE Projectile_Arcana_Inner_Spell_EclipseSpill").
        if (my ($p) = $s =~ /^\s*upcast_status:\s*\{\s*value:\s*"?(\w+(?: \w+)*)"?/m) { $UPSTATUS{$_} = [split / /, $p] for @g }
        # `upcast_resurrect: { value: STEP, cap: MAX }` (ARC-0025, Rekindle): every Resurrect(chance,P) gets STEP more per slot
        # level above the card's, never above MAX (10% at slot 3 -> 15 / 20 / 24).
        if (my ($st, $cap) = $s =~ /^\s*upcast_resurrect:\s*\{\s*value:\s*(\d+)\s*,\s*cap:\s*(\d+)/m) { $UPRES{$_} = [$st, $cap] for @g }
    }
}
sub field_of { my ($n, $k) = @_; my $i = 0;
    while ($n && $blk{$n} && $i++ < 10) { return $1 if $blk{$n} =~ /^data "$k" "([^"]*)"/m; ($n) = $blk{$n} =~ /^using "([^"]+)"/m } undef }
sub xml_attr { my $v = shift; $v =~ s/&/&amp;/g; $v =~ s/"/&quot;/g; $v =~ s/</&lt;/g; $v =~ s/>/&gt;/g; $v }
# [campo, valor] escalados da variante de nivel $L da carta $n (vazio se a carta nao escala)
sub scaled_fields { my ($n, $L) = @_;
    my $u = $UPCAST{$n} or return ();
    my $k = ($L - $plan{$n}{level}) * $u->[0]; my $size = $u->[1];
    my @out;
    for my $f (@SCALED) {
        my $v = field_of($n, $f); next unless defined $v;
        my $w = $v;
        if ($size) { $w =~ s/\b(\d+)d$size\b/($1 + $k) . "d$size"/ge }
        else       { $w =~ s/\b(\d+)d(\d+)\b/($1 + $k) . "d$2"/ge }
        for my $p (@{ $UPSTATUS{$n} || [] }) {
            my $lv = $plan{$n}{level};
            $w =~ s/\b(\Q$p\E_)(\d+)\b/ ($2 * $L) % $lv ? do { push @warn, "  $n: ${p}_$2 x $L \/ $lv nao e inteiro"; "$1$2" } : $1 . ($2 * $L \/ $lv) /ge;
        }
        if (my $r = $UPRES{$n}) {
            my $up = $L - $plan{$n}{level};
            $w =~ s/\bResurrect\((\d+),(\d+)\)/ my $pc = $2 + $r->[0] * $up; "Resurrect($1," . ($pc > $r->[1] ? $r->[1] : $pc) . ")" /ge;
        }
        push @out, [$f, $w] if $w ne $v;
    }
    push @warn, "  $n: upcast_die d$size nao achou nenhum termo d$size para escalar" unless @out;
    @out;
}

sub emit_variant { my ($n, $L, $cost, @extra) = @_;
    my @sc = scaled_fields($n, $L);
    my @ktxt   = grep { !(/^data "(\w+)"/ && @sc && $SCALED{$1}) } @{ $keepTxt{"${n}_$L"} || [] };
    (my $key = $n) =~ s/$TYPES//;
    my ($sptype) = $n =~ $TYPES;
    unless ($sptype) { push @warn, "  $n: nao consegui deduzir o SpellType"; return }
    unless ($fileAny{$n}) { push @warn, "  $n: nao achei no .txt"; return }
    unless ($baseUuid{$key}) { push @warn, "  $n sem UUID no Editor -- variante so no .txt"; }
    # O SpellType vai explicito e antes do `using`, como o vanilla escreve em 2276 de 2276
    # variantes. Herdar pelo `using` parece funcionar, mas nenhuma variante do jogo base faz isso.
    # Each variant is kept under its base card ($txtAdd{file}{base} / $statsAdd{file}{key}), so step 5 can put it
    # right after the base, in level order, instead of at the end of the file (OR-61).
    my $t = join("\n",
        qq{new entry "${n}_$L"}, q{type "SpellData"}, qq{data "SpellType" "$sptype"},
        qq{using "$n"},
        (map { qq{data "$_->[0]" "$_->[1]"} } @extra),
        qq{data "RootSpellID" "$n"}, qq{data "PowerLevel" "$L"},
        qq{data "UseCosts" "$cost"}, (map { qq{data "$_->[0]" "$_->[1]"} } @sc), @ktxt) . "\n\n";
    $t = ($oldTxt{"${n}_$L"} =~ s/\s+\z//r) . "\n\n" if same_lines($oldTxt{"${n}_$L"}, $t);
    push @{ $txtAdd{$fileAny{$n}}{$n} }, $t;
    $generated{"${n}_$L"} = 1;
    if (my $bu = $baseUuid{$key}) {
        my $sf = $statsFileOf{$key};
        my $o =
            qq{    <stat_object is_substat="false">\n      <fields>\n}
          . qq{        <field name="UUID" type="IdTableFieldDefinition" value="}.uuid("${key}_$L").qq{" />\n}
          . qq{        <field name="Name" type="NameTableFieldDefinition" value="${key}_$L" />\n}
          . qq{        <field name="Using" type="BaseClassTableFieldDefinition" value="$bu" />\n}
          . join('', map { qq{        <field name="$_->[0]" type="StringTableFieldDefinition" value="$_->[1]" />\n} } @extra)
          . qq{        <field name="RootSpellID" type="StringTableFieldDefinition" value="$n" />\n}
          . qq{        <field name="PowerLevel" type="IntegerTableFieldDefinition" value="$L" />\n}
          . qq{        <field name="UseCosts" type="StringTableFieldDefinition" value="$cost" />\n}
          . join('', map { qq{        <field name="$_->[0]" type="StringTableFieldDefinition" value="} . xml_attr($_->[1]) . qq{" />\n} } @sc)
          . join('', map { "$_\n" } grep { !(/<field name="(\w+)"/ && @sc && $SCALED{$1}) } @{ $keepStats{"${key}_$L"} || [] })
          . qq{      </fields>\n    </stat_object>\n};
        $o = '    ' . ($oldStats{"${key}_$L"} =~ s/\s+\z//r) . "\n" if same_lines($oldStats{"${key}_$L"}, $o);
        push @{ $statsAdd{$sf}{$key} }, $o;
        $generatedKey{"${key}_$L"} = 1;
    }
    push @log, sprintf("  %-50s nivel %s", "${n}_$L", $L);
}
for my $n (sort keys %plan) {
    my ($lvl, $uc) = @{$plan{$n}}{qw(level usecosts)};
    next if $plan{$n}{inContainer};   # emitido pelo container
    push @warn, "  $n: filho '$_' do container nao existe" for @{ $plan{$n}{missing} || [] };
    push @warn, "  $n: filho '$_' tem variantes proprias -- o container nao as liga" for @{ $plan{$n}{ownPlan} || [] };
    my @kids = @{ $plan{$n}{children} || [] };
    for my $L ($firstSlot{$n} .. $MAXSLOT) {
        (my $cost = $uc) =~ s/(SpellSlotsGroup:\d+:\d+):\d/$1:$L/;
        emit_variant($n, $L, $cost, @kids ? (['ContainerSpells', join(';', map { "${_}_$L" } @kids)]) : ());
        # cada filho: a sua "_L", dentro do container "_L", com o custo do nivel L
        emit_variant($_, $L, $cost, ['SpellContainerID', "${n}_$L"]) for @kids;
    }
}

# (4b, o helper IsVeilwalkerOneTargetSpell.khn com a lista de SpellId do Mirrored Charm, saiu em
# 2026-09-27: o Mirrored Self passou a escolher as magias por propriedade, em IsMirroredSelfSpell.khn,
# como o Twinned do jogo base, e nao precisa mais de lista nem de variante enumerada.)

# variante que era preservada e nao foi gerada de novo: a carta mudou de nivel ou de nome
for my $v (sort keys %keepTxt)   { push @warn, "  campos editados em $v se perderam: a variante nao existe mais" unless $generated{$v} }
for my $v (sort keys %keepStats) { push @warn, "  campos editados em $v (Editor) se perderam: a variante nao existe mais" unless $generatedKey{$v} }
$khnNote = sprintf("%d variante(s) com campos editados preservados", scalar keys %keepTxt);

# ---------- 4c. tabela de familias para o Osiris ----------
# O evento de conjurar (UsingSpell, CastSpell, UsingSpellOnTarget) entrega o nome da VARIANTE que o
# personagem pagou -- "..._5" --, nao o da carta. Confirmado no jogo em 2026-09-24: Distortion com
# upcast nao liberava o Withdraw, e Sigil/Ethereal nao aplicavam o status do Mimic. Por isso nenhuma
# regra do Story deve comparar nome de carta direto; ela pergunta
#     DB_ARCANA_CardFamily(_ArcanaSpell, "<carta>")
# e a tabela abaixo liga cada carta e cada variante a raiz. Ela e montada numa PROC chamada pelo
# INITSECTION (jogo novo) e pelo SavegameLoaded (save existente -- INITSECTION nao roda de novo em
# save antigo). O goal ARCANA_CardFamilies e so dela e e reescrito inteiro a cada execucao; a DB e
# global, entao qualquer goal a consulta.
{
    my $dir  = "$base/Mods/$mod/Story/RawFiles/Goals";
    my $goal = "$dir/ARCANA_CardFamilies.txt";
    # Os goals sao CRLF. O cat -A do Git Bash esconde o CR e ja enganou uma checagem minha, entao o
    # fim de linha e lido de um goal existente em vez de assumido.
    my $w = "$dir/ARCANA_Veilwalker_Veilstep.txt";   # was ARCANA_Spell_Withdraw, then ARCANA_Deceiver_Withdraw (ARC-0020 split the goals; ARC-0038 renamed Deceiver)
    my $g = exists $pending{$w} ? $pending{$w} : do { open my $h,'<:raw',$w or die "$w: $!"; local $/; my $x=<$h>; close $h; $x };
    my $nl = ($g =~ /\r\n/) ? "\r\n" : "\n";
    my @facts;
    for my $r (sort keys %allRoots) {
        push @facts, qq{DB_ARCANA_CardFamily("$r", "$r");};
        push @facts, qq{DB_ARCANA_CardFamily("${r}_$_", "$r");}
            for ($plan{$r} ? ($firstSlot{$r} .. $MAXSLOT) : @{ $childLevels{$r} || [] });
    }
    # O goal segue o padrao da casa (57.05/OSIRIS.md secao 13, check_osiris.pl): comentarios em ingles,
    # regiao, tabela limpa antes de ser preenchida (um save antigo guarda as linhas de variantes que sumiram).
    my $pin = 'DB_ARCANA_CardFamily("", "");';
    $pending{$goal} = join($nl,
        "Version 1", "SubGoalCombiner SGC_AND", "INITSECTION", $pin, "NOT $pin", "PROC_ARCANA_CardFamilies();", "",
        "KBSECTION",
        "// Card families: every card and every one of its upcast variants, linked to the card (its root). A cast event",
        "// (UsingSpell, CastSpell, UsingSpellOnTarget) gives the name of the variant the character paid for (..._5), not",
        "// the card's, so a rule that reacts to a card asks DB_ARCANA_CardFamily(_ArcanaSpell, \"<card>\").",
        "// Generated by gen_upcast_variants.pl (rewritten whole on every --apply): edit the generator, not this file.",
        "//",
        "// DBs (table, rebuilt by PROC_ARCANA_CardFamilies on a new game and on every load):",
        "//   DB_ARCANA_CardFamily(Spell, Card)   read by every goal that reacts to a card.",
        "",
        "//REGION Tables",
        "// Cleared before it is filled: an old save keeps the rows of variants that no longer exist.",
        "PROC", "PROC_ARCANA_CardFamilies()", "AND", "DB_ARCANA_CardFamily(_Spell, _Card)", "THEN", "NOT DB_ARCANA_CardFamily(_Spell, _Card);", "",
        "PROC", "PROC_ARCANA_CardFamilies()", "THEN", @facts, "",
        "// INITSECTION does not run again in an existing save.",
        "IF", "SavegameLoaded()", "THEN", "PROC_ARCANA_CardFamilies();", "//END_REGION",
        "EXITSECTION", "", "ENDEXITSECTION", "");
    # Ate 2026-09-26 a tabela morava no goal do Withdraw. Tira de la se ainda estiver.
    my $START = '//REGION Gerado por gen_upcast_variants.pl';
    my $o = $g;
    $g =~ s{\Q$START\E.*?//END_REGION\r?\n(?:\r?\n)?}{}s;
    $g =~ s{(INITSECTION\r?\n)PROC_ARCANA_CardFamilies\(\);\r?\n}{$1};
    $pending{$w} = $g if $g ne $o;
    $khnNote .= sprintf("; familias do Osiris (ARCANA_CardFamilies): %d cartas, %d linhas", scalar keys %allRoots, scalar @facts);
}

# ---------- 5. juntar tudo em memória, conferir, e só então gravar ----------
sub current { my $f = shift;
    return $pending{$f} if exists $pending{$f};
    open my $h,'<:raw',$f or die "$f: $!"; local $/; my $s=<$h>; close $h; $s;
}
# Variants go right after their base card, in level order (OR-61: card, its variants, then what it uses). Until
# ARC-0025 they were appended at the end of the file and the order had to be fixed by hand after every run.
sub same_lines { my ($old, $new) = @_; return 0 unless defined $old;
    my $k = sub { join "\n", sort grep { /\S/ && !/^<stat_object\b/ } map { s/^\s+|\s+$//gr } split /\r?\n/, $_[0] };
    $k->($old) eq $k->($new) }
sub place_txt { my ($s, $add) = @_; my %left = %$add; my $out = '';
    for my $b (split /(?=^new entry ")/m, $s) {
        my ($n) = $b =~ /^new entry "([^"]+)"/;
        my $v = defined $n ? delete $left{$n} : undef;
        $out .= $v ? ($b =~ s/\s*\z/\n\n/r) . join('', @$v) : $b }
    $out = ($out =~ s/\s*\z/\n\n/r) . join('', map { @{ $left{$_} } } sort keys %left) if %left;   # base not found
    $out }
sub place_stats { my ($s, $add) = @_; my %left = %$add;
    my ($head, $body, $tail) = $s =~ m{\A(.*?<stat_objects>)(.*?)(\s*</stat_objects>.*)\z}s or return undef;
    my $out = $head;
    for my $o ($body =~ /(\s*<stat_object\b.*?<\/stat_object>)/sg) {
        $out .= $o;
        my ($n) = $o =~ /<field name="Name"[^>]*value="([^"]+)"/;
        my $v = defined $n ? delete $left{$n} : undef;
        $out .= join '', map { "\n" . s/\s+\z//r } @$v if $v }
    $out .= join '', map { "\n" . s/\s+\z//r } map { @{ $left{$_} } } sort keys %left;
    $out . $tail }
for my $f (keys %txtAdd)   { $pending{$f} = place_txt(current($f), $txtAdd{$f}) }
for my $f (keys %statsAdd) {
    my $s = place_stats(current($f), $statsAdd{$f});
    if (defined $s) { $pending{$f} = $s } else { push @warn, "  $f: fechamento </stat_objects> nao encontrado" }
}
# Arrumacao de espaco em branco. Os arquivos sao CRLF e as variantes eram montadas com LF, e cada
# execucao deixava para tras uma linha em branco no .txt e uma linha so de espacos no .stats -- ja
# havia trechos com 15 quebras seguidas. Aqui o fim de linha vira o do proprio arquivo, o .txt fica
# com exatamente uma linha em branco entre entradas, e o .stats perde as linhas vazias.
for my $f (grep { /\.(?:txt|stats)$/ && !m{/Goals/} } keys %pending) {
    my $s = $pending{$f};
    my $nl = ($s =~ /\r\n/) ? "\r\n" : "\n";
    $s =~ s/\r?\n/$nl/g;
    if ($f =~ /\.txt$/) {
        $s =~ s/(?:[ \t]*\Q$nl\E){3,}/$nl$nl/g;
    } else {
        $s =~ s{</stat_object>[ \t]*<stat_object}{</stat_object>$nl    <stat_object}g;
        $s =~ s/(?<=\n)[ \t]*\Q$nl\E//g;
    }
    $pending{$f} = $s;
}

# uma âncora perdida significaria variante só de um lado -- melhor não gravar nada
if (grep { /stat_objects/ } @warn) {
    print "== ABORTADO, nada foi gravado ==\n", map {"$_\n"} @warn;
    exit 1;
}
unless ($DRY) {
    for my $f (sort keys %pending) { open my $x,'>:raw',$f or die $!; print $x $pending{$f}; close $x }
}

printf "== %s variantes para %s cartas (antigas removidas: %s) ==\n", scalar @log, scalar keys %plan, $removed;
my $all = grep { $_ eq '--list' } @ARGV;     # --list: todas as variantes, para conferir contra os arquivos
print "$_\n" for $all ? @log : @log[0..($#log > 7 ? 7 : $#log)];
print "  ...\n" if @log > 8 && !$all;
print "  $khnNote\n" if $khnNote;
print "== AVISOS (", scalar @warn, ") ==\n", map {"$_\n"} @warn;
print $DRY ? "*** DRY RUN ***\n" : "*** GRAVADO ***\n";
