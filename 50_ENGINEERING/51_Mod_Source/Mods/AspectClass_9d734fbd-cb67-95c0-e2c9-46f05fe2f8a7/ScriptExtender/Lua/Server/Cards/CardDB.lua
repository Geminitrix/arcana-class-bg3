local C = Req("Server/Core/Const.lua")

local D = {}
local EMPTY = {}

-- The two piles a card can go to (see D.DestinationOf): the discard and the exile.
D.PILE_FRAYED, D.PILE_UNRAVEL = "frayed", "unravel"

-- cost = Threads spent in combat. Rule: X = the card's level, no exceptions.
-- The engine is what actually charges it. Out of combat a card costs one SpellSlotsGroup slot of its own level (the group now holds ArcanaSpellSlot);
-- in combat ARCANA_WEAVING zeroes that and adds X Threads in its place, one boost per level. The
-- number here is the Lua's own bookkeeping (tests, !arcanahand, previews), so it has to match the
-- spell's UseCosts: when a card's level changes, both move together.
D.cards = {
    ["Target_Arcana_Drawn_Spell_Veilstep"] = {
        aspect = "Veilwalker",
        cost = 3,
        conjures = {
            { id = "Shout_Arcana_Created_Spell_Withdraw", lasts = 2 },
            { id = "Target_Arcana_Created_Spell_TwiceTold_Veilstep", lasts = 1 },
        },
    },
    ["Target_Arcana_Created_Spell_TwiceTold_Veilstep"] = {
        aspect = "Veilwalker",
        cost = 2,
        conjures = { { id = "Shout_Arcana_Created_Spell_TwiceTold_Withdraw", lasts = 2 } },
    },
    ["Projectile_Arcana_Drawn_Spell_SeedOfDoubt"] = {
        aspect = "Veilwalker",
        cost = 1,
        conjures = { { id = "Projectile_Arcana_Created_Spell_TwiceTold_SeedOfDoubt", lasts = 1 } },
    },
    ["Target_Arcana_Drawn_Spell_BindingFalsehood"] = {
        aspect = "Veilwalker",
        cost = 2,
        conjures = { { id = "Target_Arcana_Created_Spell_TwiceTold_BindingFalsehood", lasts = 1 } },
    },
    -- Choose: the engine's own spell container shows the 6 diseases, so there is no Lua for it.
    -- The children carry the cost (they inherit the parent's UseCosts) and are Created, so they
    -- never enter the deck; parentOf keeps them lit while the card itself is in hand.
    ["Target_Arcana_Drawn_Gen_Hemoplague"] = {
        aspect = "Palerider",
        cost = 4,
        keywords = { Choose = true },
    },

    ["Target_Arcana_Created_Gen_TwiceTold"] = { aspect = "Veilwalker", cost = 2 },
    ["Projectile_Arcana_Created_Spell_TwiceTold_SeedOfDoubt"] = { aspect = "Veilwalker", cost = 1 },
    ["Target_Arcana_Created_Spell_TwiceTold_BindingFalsehood"] = { aspect = "Veilwalker", cost = 1 },
    ["Shout_Arcana_Created_Spell_Withdraw"] = { aspect = "Veilwalker", cost = 1 },
    ["Shout_Arcana_Created_Spell_TwiceTold_Withdraw"] = { aspect = "Veilwalker", cost = 1 },
    ["Target_Arcana_Created_Spell_ZephyrStrike"] = { aspect = "Windborn", cost = 1 },
    ["Rush_Arcana_Created_Spell_ZephyrRush"] = { aspect = "Windborn", cost = 1 },
    ["Shout_Arcana_Created_Spell_Reweave"] = { cost = 0 },

    -- A cantrip has no slot cost, so ARCANA_WEAVING has nothing to zero on it and only adds: it is
    -- the one case that tests the Add half of the mechanism on its own. 1 Thread, like any card.
    ["Target_Arcana_Drawn_Spell_MaliciousWhispers"] = { aspect = "Veilwalker", cost = 1 },
    -- Splinter on Command (DV32): a level-0 deck card, 1 Thread like a cantrip.
    ["Target_Arcana_Drawn_Spell_SplinterOnCommand"] = { aspect = "Veilwalker", cost = 1 },
    ["Shout_Arcana_Drawn_Spell_HowlOfTheDead"] = { aspect = "Palerider", cost = 1 },

    -- Ready: Gale Deflection (WB63): a normal card, one copy. Played, it keeps GALE_DEFLECTION_READY until combat
    -- ends; the reaction refills once a turn by itself (ArcanaReactGaleDeflection, ReplenishType Turn).
    ["Shout_Arcana_Drawn_Reaction_GaleDeflection"] = { aspect = "Windborn", cost = 3, keywords = { Unique = true } },
    -- Tier III of the High Priestess: conjured to the hand when she awakens it (statusConjures), never in the deck.
    ["Shout_Arcana_Drawn_Reaction_WhichOne"] = { aspect = "Veilwalker", cost = 3, keywords = { Unique = true } },

    -- Spells with a cooldown of their own: a second copy would only ever be drawn dead.
    ["Target_Arcana_Drawn_Spell_VeiledPrison"] = { aspect = "Veilwalker", keywords = { Unique = true } },
    ["Target_Arcana_Drawn_Spell_Marionette"] = { aspect = "Veilwalker", keywords = { Unique = true } },
    ["Shout_Arcana_Drawn_Spell_GrandDeception"] = { aspect = "Veilwalker", keywords = { Unique = true } },

    -- Their status lasts until the next long rest, so once played they have nothing left to do in
    -- this fight: straight to the exile.
    ["Shout_Arcana_Drawn_Passive_MirroredSpell"] = {
        aspect = "Veilwalker", keywords = { Unique = true }, destination = D.PILE_UNRAVEL,
    },
    ["Shout_Arcana_Drawn_Passive_ImmortalBlood"] = {
        aspect = "Palerider", keywords = { Unique = true }, destination = D.PILE_UNRAVEL,
    },
    ["Shout_Arcana_Drawn_Passive_InescapableDestruction"] = {
        aspect = "Palerider", keywords = { Unique = true }, destination = D.PILE_UNRAVEL,
    },
    ["Shout_Arcana_Drawn_Passive_Unbroken"] = {
        aspect = "Palerider", keywords = { Unique = true }, destination = D.PILE_UNRAVEL,
    },
    ["Shout_Arcana_Drawn_Passive_InuredToUndeath"] = {
        aspect = "Palerider", keywords = { Unique = true }, destination = D.PILE_UNRAVEL,
    },
    ["Target_Arcana_Drawn_Spell_DeathWard"] = { aspect = "Palerider", keywords = { Unique = true } },
    -- Blood Offering replaced the Darkness Rise card on 2026-09-28: Darkness Rise is now Tier I of the
    -- Palerider's Aspect. A normal spell card, so it goes back to the discard.
    ["Shout_Arcana_Drawn_Spell_BloodOffering"] = { aspect = "Palerider" },

    -- Aspect cards (2026-09-28): created when the subclass awakens its Aspect (ASPECT_AWAKENED_*, see
    -- D.statusConjures). Level 0 and no slot, so they cost no Threads; being conjured sends them to the
    -- exile, and the engine's own OncePerCombat cooldown does the same job on the console.
    ["Shout_Arcana_Created_Spell_TheCalm"] = { aspect = "Windborn" },
    -- The Windborn's ultimate (WB11): a Created ability, conjured while she has a mark to release (BAG_READY,
    -- D.statusConjures), no slot, no Thread -- otherwise the lock of non-cards would keep it out of combat.
    ["Shout_Arcana_Created_Gen_AeolusBag"] = { aspect = "Windborn", cost = 0 },
    ["Shout_Arcana_Created_Spell_Aspect_VeilLifts"] = { aspect = "Veilwalker" },
    ["Target_Arcana_Created_Spell_Aspect_FinalToll"] = { aspect = "Palerider" },
    ["Shout_Arcana_Created_Spell_Aspect_TwoCups"] = { aspect = "Heartsong" },

    -- The Heartsong (ARC-0002, 2026-10-12). Only what leaves the default; the eight Weave Surges and Emotional
    -- Contagion cost their level, as any card.
    -- Cantrip cards: 1 Thread. Temper too (R45): level 0 and a Bonus Action, free on the console, but every
    -- level-0 card costs a Thread in combat here.
    ["Target_Arcana_Drawn_Spell_Heartstring"] = { aspect = "Heartsong", cost = 1 },
    ["Target_Arcana_Drawn_Spell_Temper"] = { aspect = "Heartsong", cost = 1 },
    -- The capstone, once per long rest (R43): a second copy would only ever be drawn dead.
    ["Shout_Arcana_Drawn_Spell_SharedHeart"] = { aspect = "Heartsong", keywords = { Unique = true } },
    -- A reaction card (see D.reactions), once a round, so Unique.
    ["Shout_Arcana_Drawn_Reaction_Compassion"] = { aspect = "Heartsong", cost = 3, keywords = { Unique = true } },
    -- The ultimate is a Created ability, not a card: conjured while Overloaded (D.statusConjures), no slot, no
    -- Thread (R22) -- otherwise the lock of non-cards would keep it out of combat.
    ["Target_Arcana_Created_Spell_EmotionalOverload"] = { aspect = "Heartsong", cost = 0 },
    -- ARC-0017 R54/R55: the eight emotions in one container card, 3 copies per emotion known (an exception to
    -- the 3 copies per card, this card only): 3 emotions at level 1, 4 at 2, 6 at 3, 8 at 5 (R59).
    ["Target_Arcana_Drawn_Gen_WeaveSurge"] = { aspect = "Heartsong", copiesByLevel = { [1] = 9, [2] = 12, [3] = 18, [5] = 24 } },

    -- The Lionheart. Two-sided cards are containers (Choose: Lion / Maiden; the sides are Created and listed in
    -- D.containers); the other cards cost their level. Claw / Grip is a cantrip: 1 Thread, like any level-0 card.
    ["Target_Arcana_Drawn_Gen_ClawGrip"] = { aspect = "Lionheart", cost = 1, keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_PounceShelter"] = { aspect = "Lionheart", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_RendThrow"] = { aspect = "Lionheart", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_RoarSeal"] = { aspect = "Lionheart", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_FangPalm"] = { aspect = "Lionheart", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Spell_StrangleTheLion"] = { aspect = "Lionheart" },
    -- The capstone, once per long rest: one copy.
    ["Target_Arcana_Drawn_Spell_LionsJudgement"] = { aspect = "Lionheart", keywords = { Unique = true } },
    ["Shout_Arcana_Created_Spell_Aspect_Infinity"] = { aspect = "Lionheart" },
    -- The Starchild (ARC-0025). Every card is a container (Choose: Stars / Sun / Moon; the children are Created, greyed
    -- out by the Hymn she sings, and listed in D.containers); every card costs its level. The cards with a cooldown of
    -- their own are Unique: a second copy would only ever be drawn dead.
    ["Target_Arcana_Drawn_Gen_Comet"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_Outpouring"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_Hesperus"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_CleansingRain"] = { aspect = "Starchild", keywords = { Choose = true, Unique = true } },
    ["Target_Arcana_Drawn_Gen_Rekindle"] = { aspect = "Starchild", keywords = { Choose = true, Unique = true } },
    ["Target_Arcana_Drawn_Gen_Halo"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_GuidingLight"] = { aspect = "Starchild", keywords = { Choose = true } },
    -- the ultimate, once per combat
    ["Target_Arcana_Drawn_Gen_ElpisJar"] = { aspect = "Starchild", keywords = { Choose = true, Unique = true } },
    ["Target_Arcana_Drawn_Gen_Tether"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_Stillness"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_LongTwilight"] = { aspect = "Starchild", keywords = { Choose = true } },
    ["Target_Arcana_Drawn_Gen_Flare"] = { aspect = "Starchild", keywords = { Choose = true } },
    -- the capstone, once per long rest
    ["Target_Arcana_Drawn_Gen_Dawnbringer"] = { aspect = "Starchild", keywords = { Choose = true, Unique = true } },
    ["Shout_Arcana_Created_Spell_Aspect_TheGreatStar"] = { aspect = "Starchild" },

    ["Shout_DEBUG_Fated"] = { keywords = { Fated = true } },
    ["Shout_DEBUG_Fleeting"] = { keywords = { Fleeting = true } },
    ["Shout_DEBUG_Unique"] = { keywords = { Unique = true } },
    ["Shout_DEBUG_Tangler"] = { cost = 2, tangle = "Shout_DEBUG_Tangle" },
    ["Shout_DEBUG_Tangle"] = { unplayable = true },
}

D.statusConjures = {
    ZEPHYR_STRIKE = { id = "Target_Arcana_Created_Spell_ZephyrStrike", lasts = 1 },
    ZEPHYR_RUSH = { id = "Rush_Arcana_Created_Spell_ZephyrRush", lasts = 1 },
    ZEPHYR_RUSH_STORM = { id = "Rush_Arcana_Created_Spell_ZephyrRush_Storm", lasts = 1 },
    BAG_READY = { id = "Shout_Arcana_Created_Gen_AeolusBag", lasts = 99 },
    -- the Aspect card stays playable for the rest of the fight
    ASPECT_AWAKENED_FOOL = { id = "Shout_Arcana_Created_Spell_TheCalm", lasts = 99 },
    ASPECT_AWAKENED_HIGHPRIESTESS = { id = "Shout_Arcana_Created_Spell_Aspect_VeilLifts", lasts = 99 },
    ASPECT_AWAKENED_HIGHPRIESTESS_III = { id = "Shout_Arcana_Drawn_Reaction_WhichOne", lasts = 99 },
    ASPECT_AWAKENED_DEATH = { id = "Target_Arcana_Created_Spell_Aspect_FinalToll", lasts = 99 },
    ASPECT_AWAKENED_TEMPERANCE = { id = "Shout_Arcana_Created_Spell_Aspect_TwoCups", lasts = 99 },
    ASPECT_AWAKENED_STRENGTH = { id = "Shout_Arcana_Created_Spell_Aspect_Infinity", lasts = 99 },
    ASPECT_AWAKENED_STAR = { id = "Shout_Arcana_Created_Spell_Aspect_TheGreatStar", lasts = 99 },
    -- the Heartsong's ultimate: in hand while Overloaded; its RequirementConditions grey it out after
    HEARTSONG_OVERLOAD_FULL = { id = "Target_Arcana_Created_Spell_EmotionalOverload", lasts = 99 },
}

-- Reaction cards (2026-09-30). Both editions share one rule: a reaction has a limit of uses per round,
-- which is also the maximum of its own resource, and every use takes one charge.
--   * console: the card is cast as a Shout. It applies `ready` (which unlocks the interrupt) and adds
--     one charge, up to the limit.
--   * SE: the card is never cast (its RequirementConditions refuse it under ARCANA_WEAVING). Holding it
--     IS the charge: Economy/Reactions.lua keeps `ready` on while a copy is in hand and sets the
--     resource to the copies in hand, capped by what is left of the round's limit. Using the reaction
--     applies `used` (from the interrupt's own Properties), which discards one copy.
D.reactions = {
    ["Shout_Arcana_Drawn_Reaction_WhichOne"] = {
        ready = "WHICH_ONE_READY", resource = "ArcanaReactWhichOne",
        used = "WHICH_ONE_USED_TECH", perRound = 1,
    },
    -- the Heartsong (ARC-0002): Weave Surge: Trust on an ally that takes damage
    ["Shout_Arcana_Drawn_Reaction_Compassion"] = {
        ready = "COMPASSION_READY", resource = "ArcanaReactCompassion",
        used = "COMPASSION_USED_TECH", perRound = 1,
    },
}

-- `used` status -> the card it belongs to
D.reactionByUsed = {}
for id, r in pairs(D.reactions) do D.reactionByUsed[r.used] = id end

D.containers = {
    ["Target_Arcana_Created_Gen_TwiceTold"] = {
        "Projectile_Arcana_Created_Spell_TwiceTold_SeedOfDoubt",
        "Target_Arcana_Created_Spell_TwiceTold_BindingFalsehood",
        "Target_Arcana_Created_Spell_TwiceTold_Veilstep",
    },
    ["Target_Arcana_Drawn_Gen_Hemoplague"] = {
        "Target_Arcana_Created_Spell_Hemoplague_BlindingSickness",
        "Target_Arcana_Created_Spell_Hemoplague_FilthFever",
        "Target_Arcana_Created_Spell_Hemoplague_FleshRot",
        "Target_Arcana_Created_Spell_Hemoplague_Mindfire",
        "Target_Arcana_Created_Spell_Hemoplague_Seizure",
        "Target_Arcana_Created_Spell_Hemoplague_SlimyDoom",
    },
    -- ARC-0017 R54: Weave Surge and its emotions (the children keep their own ids: Compassion, IsWeaveSurge, Osiris)
    ["Target_Arcana_Drawn_Gen_WeaveSurge"] = {
        "Target_Arcana_Created_Spell_WeaveSurge_Joy", "Target_Arcana_Created_Spell_WeaveSurge_Trust", "Target_Arcana_Created_Spell_WeaveSurge_Fear",
        "Target_Arcana_Created_Spell_WeaveSurge_Surprise", "Target_Arcana_Created_Spell_WeaveSurge_Sadness", "Target_Arcana_Created_Spell_WeaveSurge_Disgust",
        "Target_Arcana_Created_Spell_WeaveSurge_Anger", "Target_Arcana_Created_Spell_WeaveSurge_Anticipation",
    },
    -- the Lionheart's two-sided cards: the Lion's side, then the Maiden's
    ["Target_Arcana_Drawn_Gen_ClawGrip"] = { "Target_Arcana_Created_Spell_ClawGrip_Claw", "Target_Arcana_Created_Spell_ClawGrip_Grip" },
    ["Target_Arcana_Drawn_Gen_PounceShelter"] = { "Projectile_Arcana_Created_Spell_PounceShelter_Pounce", "Target_Arcana_Created_Spell_PounceShelter_Shelter" },
    ["Target_Arcana_Drawn_Gen_RendThrow"] = { "Target_Arcana_Created_Spell_RendThrow_Rend", "Target_Arcana_Created_Spell_RendThrow_Throw" },
    ["Target_Arcana_Drawn_Gen_RoarSeal"] = { "Shout_Arcana_Created_Spell_RoarSeal_Roar", "Target_Arcana_Created_Spell_RoarSeal_Seal" },
    ["Target_Arcana_Drawn_Gen_FangPalm"] = { "Target_Arcana_Created_Spell_FangPalm_Fang", "Target_Arcana_Created_Spell_FangPalm_Palm" },
    -- the Starchild's cards: the Stars' child, the Sun's, the Moon's
    ["Target_Arcana_Drawn_Gen_Comet"] = { "Projectile_Arcana_Created_Spell_Comet_ShootingStar", "Projectile_Arcana_Created_Spell_Comet_Sunspark", "Projectile_Arcana_Created_Spell_Comet_CrescentDart" },
    ["Target_Arcana_Drawn_Gen_Outpouring"] = { "Target_Arcana_Created_Spell_Outpouring_LodestarBalm", "Target_Arcana_Created_Spell_Outpouring_NoondayPour", "Target_Arcana_Created_Spell_Outpouring_RisingTide" },
    ["Target_Arcana_Drawn_Gen_Hesperus"] = { "Shout_Arcana_Created_Spell_Hesperus_Hesperus", "Shout_Arcana_Created_Spell_Hesperus_LastRay", "Shout_Arcana_Created_Spell_Hesperus_Moonrise" },
    ["Target_Arcana_Drawn_Gen_CleansingRain"] = { "Target_Arcana_Created_Spell_CleansingRain_Starwater", "Target_Arcana_Created_Spell_CleansingRain_Sunshower", "Target_Arcana_Created_Spell_CleansingRain_Moondew" },
    ["Target_Arcana_Drawn_Gen_Rekindle"] = { "Target_Arcana_Created_Spell_Rekindle_Nova", "Target_Arcana_Created_Spell_Rekindle_PhoenixLight", "Target_Arcana_Created_Spell_Rekindle_NewMoon" },
    ["Target_Arcana_Drawn_Gen_Halo"] = { "Target_Arcana_Created_Spell_Halo_Starshield", "Target_Arcana_Created_Spell_Halo_Corona", "Target_Arcana_Created_Spell_Halo_MoonRing" },
    ["Target_Arcana_Drawn_Gen_GuidingLight"] = { "Target_Arcana_Created_Spell_GuidingLight_Polaris", "Target_Arcana_Created_Spell_GuidingLight_SunDog", "Target_Arcana_Created_Spell_GuidingLight_Moonpath" },
    ["Target_Arcana_Drawn_Gen_ElpisJar"] = { "Shout_Arcana_Created_Spell_ElpisJar_WishingStar", "Shout_Arcana_Created_Spell_ElpisJar_Midsummer", "Shout_Arcana_Created_Spell_ElpisJar_HarvestMoon" },
    ["Target_Arcana_Drawn_Gen_Tether"] = { "Target_Arcana_Created_Spell_Tether_Starline", "Target_Arcana_Created_Spell_Tether_SolarWake", "Target_Arcana_Created_Spell_Tether_Undertow" },
    ["Target_Arcana_Drawn_Gen_Stillness"] = { "Target_Arcana_Created_Spell_Stillness_FixedStars", "Target_Arcana_Created_Spell_Stillness_HighNoon", "Target_Arcana_Created_Spell_Stillness_Midnight" },
    ["Target_Arcana_Drawn_Gen_LongTwilight"] = { "Shout_Arcana_Created_Spell_LongTwilight_BlueHour", "Shout_Arcana_Created_Spell_LongTwilight_GoldenHour", "Shout_Arcana_Created_Spell_LongTwilight_LongNight" },
    ["Target_Arcana_Drawn_Gen_Flare"] = { "Target_Arcana_Created_Spell_Flare_Supernova", "Target_Arcana_Created_Spell_Flare_SolarFlare", "Target_Arcana_Created_Spell_Flare_Moonburn" },
    ["Target_Arcana_Drawn_Gen_Dawnbringer"] = { "Shout_Arcana_Created_Spell_Dawnbringer_Daystar", "Shout_Arcana_Created_Spell_Dawnbringer_Sunrise", "Shout_Arcana_Created_Spell_Dawnbringer_Moonset" },
}

-- A container and its children are one card: whichever side is in hand lights the other.
D.parentOf = {}
for parent, subs in pairs(D.containers) do
    for _, sub in ipairs(subs) do D.parentOf[sub] = parent end
end

-- Children of a container the deck does not care about. Faceless alone has 40-odd race/gender
-- variants: they flooded !arcanapool and cost 40 wasted lock boosts per combat. Locking them was
-- pointless anyway -- both the container and every child are already Requirements "!Combat".
-- Listed by prefix so that forgetting one only brings the noise back, never unlocks a card.
D.skipPrefixes = {
    "Shout_Arcana_Util_Spell_Faceless_",
    "Target_Arcana_Util_Spell_Faceless_",
    -- Familiars are out of the deck entirely and now carry Requirements "!Combat" in stats, so the
    -- game blocks them by itself, on console too. A lock boost on top would be redundant.
    "Target_Arcana_Util_Spell_ArcaneFamiliar_",
    -- Sing a Hymn (the Starchild, ARC-0025): a utility, not a card, that the design keeps usable in combat (a bonus
    -- action while she is Unsung, DESIGN 5.1). Its own once-per-rest cooldown limits it; a lock would only take it away.
    "Target_Arcana_Util_Gen_SingAHymn",
    "Shout_Arcana_Created_Spell_SingAHymn_",
}

-- Magias do jogo base que as listas da classe concedem. Nao sao cartas -- nao tem a marca
-- ARCANA_IS_CARD e nao entram no baralho --, mas em combate so se joga carta, entao elas sao
-- trancadas junto com as utilitarias. Fonte: as entradas sem prefixo proprio em
-- Public/<Mod>/Lists/SpellLists.lsx; conferir esta lista ao mexer nas listas de magia.
D.vanillaGranted = {
    ["Target_Light"]       = true,
    ["Target_TrueStrike"]  = true,
}

function D.Skipped(id)
    for _, p in ipairs(D.skipPrefixes) do
        if id:sub(1, #p) == p then return true end
    end
    return false
end

D.threadStartStatuses = {}

function D.Get(id)
    return D.cards[id] or EMPTY
end

-- Quem cobra de verdade e o ARCANA_WEAVING, e ele cobra IsSpellLevel(n) Threads -- ou seja, o Level
-- da magia. Ler o Level e a unica forma de a previsao nao mentir: a tabela abaixo estava dizendo 1
-- para o Olhar Hipnotico, que e nivel 2. A tabela fica so como rede para o que os testes offline
-- rodam sem Ext.
D.io = {
    spellLevel = function(id)
        local ok, stat = pcall(function() return Ext.Stats.Get(id) end)
        if not ok or stat == nil then return nil end
        local lvl = tonumber(stat.Level)
        if lvl == nil or lvl < 0 then return nil end
        return lvl
    end,
    -- SpellFlags comes back as a list of names; a string is accepted too, to be safe
    spellFlags = function(id)
        local ok, flags = pcall(function()
            local stat = Ext.Stats.Get(id)
            return stat and stat.SpellFlags
        end)
        if not ok then return nil end
        return flags
    end,
}

-- Asked for every spell in the spellbook on every sync, and a spell's flags never change during a
-- session, so the answer is kept.
local weaponAction = {}

function D.IsWeaponAction(id)
    local known = weaponAction[id]
    if known ~= nil then return known end
    local flags, yes = D.io.spellFlags(id), false
    if type(flags) == "string" then
        yes = flags:find(C.WEAPON_ACTION_FLAG, 1, true) ~= nil
    elseif flags ~= nil then
        for _, f in ipairs(flags) do
            if f == C.WEAPON_ACTION_FLAG then yes = true; break end
        end
    end
    weaponAction[id] = yes
    return yes
end

-- for the tests, which swap D.io between cases
function D.ForgetWeaponActions() weaponAction = {} end

function D.CostOf(id)
    -- A weapon action already costs its action or bonus action; the card in hand is the limit.
    if D.IsWeaponAction(id) then return 0 end
    local lvl = D.io.spellLevel(id)
    if lvl ~= nil then return lvl end
    return D.Get(id).cost or C.DEFAULT_COST
end

-- Where a card goes when it leaves the hand for a pile: "frayed" (the discard, shuffled back into
-- the deck when it runs out) or "unravel" (the exile, gone for the rest of the fight).
--
-- THE CARD WINS. A card that names its pile with `destination` in D.cards goes there, whatever put
-- it in motion: being played, a keyword that clears it from the hand (Fleeting at the end of the
-- turn), or a conjured card running out of turns. Keywords and mechanics only supply the default
-- for cards that say nothing. Every move from hand to a pile asks here -- none may hard-code one.
--
-- Two moves are not destinations and stay outside this: a card that overflows the hand never
-- entered it (always exiled), and Reweave returns the hand to the deck (a mulligan, not a pile).
-- (D.PILE_FRAYED / D.PILE_UNRAVEL are defined at the top, before D.cards uses them.)

function D.DestinationOf(id, default)
    return D.Get(id).destination or default
end

-- Default when played:
--   * a weapon action goes to the exile: the game's own cooldown (once per short rest) means it
--     could not be cast again this fight, so shuffling it back would only hand over a dead card;
--   * a conjured card goes to the exile;
--   * everything else goes to the discard.
function D.PlayedTo(id, conjured)
    local default = (conjured or D.IsWeaponAction(id)) and D.PILE_UNRAVEL or D.PILE_FRAYED
    return D.DestinationOf(id, default)
end

function D.Has(id, keyword)
    local k = D.Get(id).keywords
    return k ~= nil and k[keyword] == true
end

function D.ConjuresOn(id)
    return D.Get(id).conjures or EMPTY
end

return D
