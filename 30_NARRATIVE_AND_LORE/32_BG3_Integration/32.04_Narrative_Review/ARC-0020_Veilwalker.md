---
id: 32.04/ARC-0020_Deceiver
owner: Lore Writer
ticket: ARC-0020
source: 55/_wip/Deceiver/arc0020/10_names.patch (drafts, 2026-10-16) · 32.01/Deceiver.md · 31.01 §5 · 31.03 · 33.03 · 32.01/Veilwalker.md (regenerated 2026-12-09 from the game)
reviewed: 2026-10-16 ARC-0020 — Narrative gate, stage 1 texts; 2026-12-09 ARC-0020 — final Narrative gate, the built Veilwalker (English)
---

# 32.04 · Narrative gate — The Deceiver, refining build stage 1 (ARC-0020)

Result: **pass** — Owner, 2026-10-16 ("todos aprovados"). Applied with stage 1; the final polish waits for ARC-0006.

| Item | Text | Verdict |
|---|---|---|
| Names (DV29, DV31) | Eidolon, Seed of Doubt / Seed, Veilstep, Binding Falsehood, Twice-Told, Splinter, Reflected Seed, Reflected Falsehood, *Twice-Told: X* | Owner-approved |
| The Veil — the core rule (DV19) | *Every lie an enemy believes plants Doubt in it. At the third, it becomes Deluded.* + the Doubles; ExtraDescription lists what counts as a lie, the Doubt penalty and the cap | Owner-approved |
| 43 replaced descriptions and names, 2 new strings | `10_names.patch` | Owner-approved; style checks clean (British spelling, no em dash, no double quotes, numbers through `[n]`) |
| Class description, 2nd sentence | *They scatter Doubles that splinter when struck, plant seeds of doubt until enemies can't trust their own eyes, and bind them with woven lies.* | Owner-approved |

**Not in this gate:** Tier III and Grand Deception texts (stage 3), Mirrored Self (stage 4), Splinter on command (stage 2).
**Translations affected:** the 15 other languages keep the old names until the localization round (ARC-0013).

## Addendum — the subclass name (DV33, ARC-0021, 2026-10-16)

The Owner renamed the subclass **The Veilwalker**. `10_names.patch` now also carries 9 strings that name it (class
name, panel line, Unveil, Doubt, the Double's passive, the debug Doubt spell, the robe) and the approved texts above
read *Veilwalker* where they said *Deceiver*. Panel line: *The Veilwalker steps through the veil of the Weave,
scattering Doubles and sowing Doubt until no enemy can tell which of them is real.* — mechanical change of a name the
Owner chose; "walks" became "steps through" so the line doesn't repeat the name. Verdict: pass.

## Addendum — Splinter on Command (stage 2 texts, 2026-10-16)

| Item | Text | Verdict |
|---|---|---|
| Name | *Splinter on Command* — DV31's name in Larian's title case ("on" lowercase) | Owner-approved, 2026-10-16 (DV34) |
| Description | *Command one of your Doubles to Splinter at once.* | Owner-approved |
| ExtraDescription | *The Double bursts where it stands, without spending its own turn.* | Owner-approved |

## Addendum — stage 3 texts (Tier III, Grand Deception), 2026-10-16

| Item | Text | Verdict |
|---|---|---|
| Aspect of Doubt (Tier III passive) | *A Double destroyed by an enemy splinters by itself, and your Splinters reach [1]. You can use Ready: Which One? until combat ends.* | Owner-approved, 2026-10-16 |
| Awakened III status, last line | *Aspect of Doubt: A Double destroyed by an enemy splinters by itself, your Splinters reach [2], and you can use Ready: Which One?.* (its Two Pillars line now names the Seed) | Owner-approved, 2026-10-16 |
| Grand Deception | *Surround yourself with Doubles until you reach your limit. Every nearby enemy that fails to see through the lie gains Doubt for each of your Doubles already standing beside it.* | Owner-approved, 2026-10-16 |
| Grand Deception, extra | *…Enemies within [1] that fail a Wisdom Saving Throw gain 1 stack of Doubt for each of your Doubles that stood within [2] of them before the cast. A third stack leaves a creature Deluded.* | Owner-approved, 2026-10-16 |

## Final gate — the built Veilwalker (2026-12-09)

Result: **pass** — Owner, 2026-12-09: after playing QA_ARC-0020 whole (levels 1–12, every text read in the game), the
Owner declared the Veilwalker finished and ready to play in English. The final polish of the English waits for ARC-0006.

| Item | Text | Verdict |
|---|---|---|
| Names added after stage 3 (DV40–DV45) | *The Veil: Doubt*, *The Veil: Double*, *Telepathy*, *Twice-Told: Eidolon*, *Twice-Told: Whispers*, *Pomegranates* (replaces *Aspect of Doubt*), *The Veil: Four Doubles* / *Five Doubles* | Written by the Owner in the Toolkit; played in the game; pass |
| Descriptions | Every spell, passive and status text of the build as `32.01/Veilwalker.md` lists it (the Owner's Toolkit edits included) | Played in the game; pass. *Pomegranates* drops "your Splinters reach [1]" (DV43) |
| Style | Every `[n]` has its parameter; no *Deceiver* left in the English loca (audit 2026-12-09) | Pass |

**Translations affected:** the 15 other languages do not carry the Veilwalker's new texts yet (localization round, ARC-0013).
