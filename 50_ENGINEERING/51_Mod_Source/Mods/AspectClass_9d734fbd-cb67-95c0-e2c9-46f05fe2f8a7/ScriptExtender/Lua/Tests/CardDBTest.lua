local T = Req("Tests/T.lua")
local U = Req("Server/Core/Util.lua")
local D = Req("Server/Cards/CardDB.lua")

return {
    name = "CardDB",
    cases = {
        ["ARC-0017 R54: Weave Surge is one card with its eight emotions"] = function()
            local WS = "Target_Arcana_Drawn_Gen_WeaveSurge"
            T.eq(#D.containers[WS], 8)
            T.eq(D.parentOf["Target_Arcana_Created_Spell_WeaveSurge_Trust"], WS)
            T.eq(D.Get(WS).aspect, "Heartsong")
        end,
        ["CostOf le o Level da magia, nao a tabela"] = function()
            local saved = D.io.spellLevel
            D.io.spellLevel = function(id) return id == "NV2" and 2 or nil end
            T.eq(D.CostOf("NV2"), 2, "o Level manda -- era isso que fazia o Olhar Hipnotico dizer 1")
            D.io.spellLevel = function() return nil end
            T.eq(D.CostOf("Projectile_Arcana_Drawn_Spell_SeedOfDoubt"), 1, "sem Level, cai na tabela")
            D.io.spellLevel = saved
        end,
        ["CostOf falls back to the default"] = function()
            T.eq(D.CostOf("Unknown_Spell"), 1)
            T.eq(D.CostOf("Shout_DEBUG_Tangler"), 2)
        end,
        ["A card costs its level, with no once-per-rest discount"] = function()
            T.eq(D.CostOf("Projectile_Arcana_Drawn_Spell_SeedOfDoubt"), 1)
            T.eq(D.CostOf("Target_Arcana_Drawn_Spell_BindingFalsehood"), 2)
            T.eq(D.CostOf("Target_Arcana_Drawn_Spell_Veilstep"), 3)
            T.eq(D.CostOf("Shout_Arcana_Created_Spell_Withdraw"), 1)
            T.eq(D.CostOf("Target_Arcana_Created_Spell_TwiceTold_Veilstep"), 2)
        end,
        ["Container children the deck ignores are skipped"] = function()
            T.eq(D.Skipped("Shout_Arcana_Util_Spell_Faceless_Elf_Male"), true)
            T.eq(D.Skipped("Target_Arcana_Util_Spell_Faceless_Copy"), true)
            T.eq(D.Skipped("Shout_Arcana_Util_Group_Faceless"), false, "the container itself stays")
            T.eq(D.Skipped("Target_Arcana_Drawn_Spell_Veilstep"), false)
        end,
        ["A cantrip costs 1 Thread: nothing to zero, the status only adds"] = function()
            T.eq(D.CostOf("Target_Arcana_Drawn_Spell_MaliciousWhispers"), 1)
            T.eq(D.CostOf("Target_Arcana_Drawn_Spell_SplinterOnCommand"), 1, "Splinter on Command (DV32)")
            T.eq(D.CostOf("Shout_Arcana_Drawn_Spell_HowlOfTheDead"), 1)
        end,
        ["Every reaction card is a Passive card; only the once-a-round ones are Unique"] = function()
            local n = 0
            for id, r in pairs(D.reactions) do
                n = n + 1
                T.eq(U.Category(id), "Passive", id)
                T.eq(D.Has(id, "Unique"), r.perRound == 1, id .. " Unique iff once a round")
                T.eq(D.reactionByUsed[r.used], id, r.used)
            end
            T.eq(n, 2, "two reaction cards: Which One? and Compassion")
            -- WB63 (2026-10-23): Gale Deflection is a normal card now, one copy; its reaction refills once a turn
            T.eq(D.reactions["Shout_Arcana_Drawn_Reaction_GaleDeflection"], nil, "Gale Deflection is no reaction card")
            T.eq(D.Has("Shout_Arcana_Drawn_Reaction_GaleDeflection", "Unique"), true, "Gale Deflection is Unique")
        end,
        ["The Heartsong (ARC-0002): costs, Unique, the reaction, the conjured cards"] = function()
            T.eq(D.CostOf("Target_Arcana_Drawn_Spell_Heartstring"), 1, "a cantrip card: 1 Thread")
            T.eq(D.CostOf("Target_Arcana_Drawn_Spell_Temper"), 1, "level 0: 1 Thread, as every level-0 card (R45)")
            T.eq(D.Has("Shout_Arcana_Drawn_Spell_SharedHeart", "Unique"), true, "the capstone, once per long rest (R43)")
            local r = D.reactions["Shout_Arcana_Drawn_Reaction_Compassion"]
            T.ok(r ~= nil, "Compassion is a reaction card")
            T.eq(r.ready, "COMPASSION_READY")
            T.eq(r.resource, "ArcanaReactCompassion")
            T.eq(r.used, "COMPASSION_USED_TECH")
            T.eq(r.perRound, 1)
            T.eq(D.statusConjures.ASPECT_AWAKENED_TEMPERANCE.id, "Shout_Arcana_Created_Spell_Aspect_TwoCups", "the Aspect card at Tier I")
            T.eq(D.statusConjures.HEARTSONG_OVERLOAD_FULL.id, "Target_Arcana_Created_Spell_EmotionalOverload", "the ultimate while Overloaded (a Created spell is locked unless in hand)")
            T.eq(D.CostOf("Target_Arcana_Created_Spell_EmotionalOverload"), 0, "no slot, no Thread (R22)")
            for _, id in ipairs({ "Target_Arcana_Drawn_Spell_Heartstring", "Target_Arcana_Drawn_Spell_Temper", "Shout_Arcana_Drawn_Spell_SharedHeart",
                    "Shout_Arcana_Drawn_Reaction_Compassion", "Shout_Arcana_Created_Spell_Aspect_TwoCups", "Target_Arcana_Created_Spell_EmotionalOverload" }) do
                T.eq(D.Get(id).aspect, "Heartsong", id)
            end
        end,
        ["The Starchild (ARC-0025): 13 container cards, Unique where a cooldown is, the Aspect card, Sing a Hymn unlocked"] = function()
            local cards = { "Comet", "Outpouring", "Hesperus", "CleansingRain", "Rekindle", "Halo", "GuidingLight", "ElpisJar",
                "Tether", "Stillness", "LongTwilight", "Flare", "Dawnbringer" }
            local unique = { CleansingRain = true, Rekindle = true, ElpisJar = true, Dawnbringer = true }
            for _, name in ipairs(cards) do
                local id = "Target_Arcana_Drawn_Gen_" .. name
                T.eq(D.Get(id).aspect, "Starchild", id)
                T.eq(D.Has(id, "Choose"), true, id .. " is a container")
                T.eq(D.Has(id, "Unique"), unique[name] == true, id .. " Unique")
                T.eq(#(D.containers[id] or {}), 3, id .. " has the three children")
            end
            T.eq(D.parentOf["Target_Arcana_Created_Spell_Outpouring_NoondayPour"], "Target_Arcana_Drawn_Gen_Outpouring")
            T.eq(D.statusConjures.ASPECT_AWAKENED_STAR.id, "Shout_Arcana_Created_Spell_Aspect_TheGreatStar", "the Aspect card at Tier I")
            T.eq(D.Get("Shout_Arcana_Created_Spell_Aspect_TheGreatStar").aspect, "Starchild")
            T.eq(D.Skipped("Target_Arcana_Util_Gen_SingAHymn"), true, "Sing a Hymn works in combat (DESIGN 5.1)")
            T.eq(D.Skipped("Shout_Arcana_Created_Spell_SingAHymn_Moon"), true)
            T.eq(D.Skipped("Target_Arcana_Util_Gen_Lantern"), false, "Lantern does nothing in combat: locked as any utility")
        end,
        ["Has reads keyword flags"] = function()
            T.eq(D.Has("Shout_DEBUG_Fated", "Fated"), true)
            T.eq(D.Has("Shout_DEBUG_Fated", "Unique"), false)
            T.eq(D.Has("Unknown_Spell", "Fated"), false)
        end,
        ["ConjuresOn lists the Veilstep tokens"] = function()
            local c = D.ConjuresOn("Target_Arcana_Drawn_Spell_Veilstep")
            T.eq(#c, 2)
            T.eq(c[1].id, "Shout_Arcana_Created_Spell_Withdraw")
            T.eq(c[1].lasts, 2)
            T.eq(#D.ConjuresOn("Unknown_Spell"), 0)
        end,
        ["Every conjured card is a Token"] = function()
            for _, card in pairs(D.cards) do
                for _, c in ipairs(card.conjures or {}) do T.eq(U.Category(c.id), "Created", c.id) end
            end
            -- a reaction card conjured by an Awakening (Which One?) stays a Passive card: the reaction system reads it
            for _, c in pairs(D.statusConjures) do T.eq(U.Category(c.id), D.reactions[c.id] and "Passive" or "Created", c.id) end
            -- a container is either a Created card (Twice-Told) or a deck card whose Choose options
            -- are Created (Hemoplague); the children are always Created
            for container, subs in pairs(D.containers) do
                local cat = U.Category(container)
                T.ok(cat == "Created" or cat == "Card", container .. " category " .. tostring(cat))
                for _, id in ipairs(subs) do
                    -- ARC-0017 R54: Weave Surge's emotions are its options (Created_Spell_WeaveSurge_X since ARC-0037);
                    -- Po.Cards skips every child, so the container is the only card
                    local ccat = U.Category(id)
                    T.ok(ccat == "Created" or (cat == "Card" and ccat == "Card"), id .. " category " .. tostring(ccat))
                    T.eq(D.parentOf[id], container, id .. " points back at its container")
                end
            end
        end,
    },
}
