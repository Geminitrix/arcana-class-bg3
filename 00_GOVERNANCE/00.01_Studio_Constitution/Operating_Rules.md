---
id: 00.01/Operating_Rules
owner: Owner (changes need the Owner's OK)
updated: 2026-12-09 (OR-61 Stats organized by subclass and level, OR-62 3.1 entries deleted until 4.0 ships — Owner, ARC-0025; OR-16 one Osiris goal per feature — Owner, ARC-0009; OR-59 v2: origin + kind, debug `<Type>_DEBUG_` — Owner, ARC-0037; OR-59 subclass words = display names — Owner, ARC-0038)
replaces: Studio_Architecture_and_Agile_Flow_v0.4_PT.md (archived 2026-10-17, 93), 00.07 Implementation_Policy, the rule sections of AGENTS.md
---

# 00.01 · Operating Rules — Lumox Studios · Arcana Class

**The single home of every studio rule.** Other files (CLAUDE.md, AGENTS.md, `_AGENT.md`, agents, commands) point here by
number — `OR-12` — and never restate a rule. To change a rule: edit it here first (with the Owner's OK), record the
reason in an ADR (`00.04`) when it is structural, then fix the pointers. Claude's private memory never holds project rules.

**The studio:** the **Owner** decides, types in the Toolkit and plays; **one Claude main session** does the rest, switching
between the 9 active roles of `00.05_Agent_Registry`.

---

## 1. The work flow

Every piece of work — a subclass, a rework, a card, a system, an item — is one ticket that walks these stages. The status
is the ticket's `status:` field; the board (`/sync-board`) shows it.

| # | Stage | Status | Who | Output | Gate to the next stage |
|---|---|---|---|---|---|
| 1 | **Intake** | `backlog` → `ready` | Producer | Ticket `ARC-####` (`/novo-ticket`): goal, intent, inputs | Definition of Ready (`00.03`); picked for the sprint |
| 2 | **Ideation** | `in_progress` | Lead Class Designer with the Owner | Brainstorm (OR-51); every answer logged at once in `21.04/<S>/DECISIONS.md` | The Owner says the ideas are complete |
| 3 | **Design doc** | `in_progress` → `in_review` | Lead Class Designer · Balance · Lore | `DESIGN.md` (the whole design, present tense, no history) · numbers in `25` · texts in `32.01` · the draft `QA_ARC-####.md` (what must be proven) | **Design gate** (`_SUBCLASS_STANDARD` §15) + **Narrative gate** (`32.04`) + the Owner approves the design |
| 4 | **Build kit** | `spec_ready` | Mod Engineer · QA | `SPEC_ARC-####` (what) and **one** `TOOLKIT_ARC-####.md` (how to type it, `_TEMPLATE_TOOLKIT_GUIDE`), both **in implementation order, feature by feature** (OR-5) · **one** `QA_ARC-####.md` completed (the tests **level by level**, written **before** the build) · every id named by OR-59 | The Owner starts typing |
| 5 | **Build & test** | `in_qa` | Owner types · Claude verifies · Owner plays | The Owner types the `TOOLKIT_ARC` in its order (a part per sitting) → after each part Claude: `sync_data`, validators, compare with the spec item by item, **fix every divergence** (OR-11) → the Owner plays the `QA_ARC` **level by level**, levelling the character up as each level's tests pass | Every test passes |
| 6 | **Close** | `done` | Producer + every role | `/propagar`, `05` updated, a patch-notes line (`76.04`), `/fechar-ticket` | DoD (`00.03`), `check_propagation` OK |

- **OR-1** A failed test is either a **bug** (the build differs from the spec → fix it, stage 5) or **design feedback**
  (the spec is right but it doesn't play well → a new decision in `DECISIONS.md`, back to stage 3 for that part).
- **OR-2** Work that doesn't touch the game (a document, a tool, a page) skips stages 4–5.
- **OR-3** No stage is skipped silently: if the Owner wants to jump ahead, log it in the ticket.
- **OR-4** **One file per ARC for each job** (Owner, 2026-10-17): `55/TOOLKIT_ARC-####.md` is the only implementation
  file the Owner reads in the Toolkit (ordered by OR-5); `61.02/<S>/QA_ARC-####.md` is the only playtest file — the tests
  separated by level, their results, probes and drafts included — and it is also its card on the board's Playtests tab
  (`draft` → `ready` → `in_qa` → `done`). The Arcana Test Guides page shows it (an export, never edited). Format and ids:
  `61_Test_Plan/QA_ARC_FORMAT.md`, checked by `playtests.pl check`. A test with a result is never renumbered.
- **OR-5** **Level by level is for testing, never for implementing** (Owner, 2026-10-18). The `QA_ARC` is a map of tests
  level by level, so the Owner tests a level and then levels the character up. The `SPEC_ARC` and the `TOOLKIT_ARC` follow
  **the best order to implement**: dependencies first (status → passive → spell → interrupt → list → progression →
  class → loca → Osiris), then **feature by feature, each feature complete in one place** — every level form of it (a
  passive that grows at 3 and 7, a card and its upcasts, a status family and its steps) is written in the same entry or
  block, never split across levels and never "revisited" later. What each level grants appears once, at the end, in the
  lists and progressions part. Complete, but above all correct and practical: someone typing it top to bottom never
  goes back to an entry they already finished.

## 2. The game and the write gate

- **OR-10** The mod lives in the game's `Data` folder and never moves (ADR-0003). `50_ENGINEERING/51_Mod_Source` is a
  copy filled only by `sync_data`. Nothing but the mod lives in `Data`: documents, backups and outputs go to the
  project. Vanilla data is packed there (no loose files) — read the local extraction or use `Divine.exe` with absolute
  paths (`57.06/Environment_and_Workflows.md`). The folder name and the `ARCANA_` / `Arcana_` / `<Type>_Arcana_*` prefixes are fixed
  (ADR-0002); a published entry is never renamed or deleted (until 4.0 ships, see OR-62).
- **OR-11** **The Owner implements everything in the Toolkit.** Claude writes in the game copy only to fix a divergence
  found in verification (stage 5) or when the Owner asks for a specific change — and only when the message starts with
  **`[fechado]`** and names the ticket (`ARC-####`, `implementation: owner`). `[aberto]` or no tag = game or Toolkit open
  → read only; changes go as copy-paste blocks. The tag covers that message only. The `jt-gate` hook enforces it (ADR-0007);
  a script that writes to `Data` is a write too — check the gate yourself, never work around it.
- **OR-12** Outside the Toolkit every table has two copies (`Public/…/*.lsx` + `Editor/Mods/…/*.tbl`; Stats `.txt` +
  `.stats`): change both, back them up first in `94_Safety_Backups/ARC-####_<date>/`, then `sync_data`.
- **OR-13** Game files are the truth; documents are a map. Never name a function, event, field or value from memory: find
  a real vanilla example (`56`, the local extraction `C:\Projetos\BG3\Base Game BG3\`) or the tool's documentation, cite
  it, or say "I don't know". A BG3 fact = bg3.wiki page + game file; the file wins.
- **OR-14** Two editions: PC = Script Extender, Lua only manages the deck; console = no SE. Every gameplay effect lives in
  Stats / LSX / Khonsu / Osiris so both share it.
- **OR-15** Osiris: the Owner compiles in the Story Editor; Claude reads `Story/log.txt` afterwards.
- **OR-16** **One Osiris goal per feature** (Owner, 2026-12-07, ARC-0009; the Kingmaker's pattern). Each feature that needs
  Osiris has its own goal, named after it (`ARCANA_<Subclass>_<Feature>`, e.g. `ARCANA_Kingmaker_CrownTheKing`); the
  Awakening's goal is `ARCANA_Aspect_<Arcanum>` for every subclass. A goal opens with a header: what it runs, its DBs,
  what it reads from other goals and the PROCs it calls. A feature whole in Stats has no goal. Goals answer one event
  in alphabetical order, so a rule that must follow another goal's work runs through a PROC hook, never through its
  own copy of the event.
- **OR-61** **The Stats stay organized by subclass and level** (Owner, 2026-12-09, ARC-0025). In every Stats file each subclass
  has its own block, opened by a separator entry (`STARCHILD SPELLS`, `STARCHILD STATUS`, `STARCHILD PASSIVES`,
  `STARCHILD INTERRUPTS`). A new entry goes in its subclass's block of the file of its type, in the order of the level the
  player receives it; each card is followed by its variants (`_2`…`_6`) and then its children; a status follows the feature
  that creates it, the Awakening's last; a parent comes before the entries that inherit from it (`using`). Both copies
  (`.txt` and `.stats`) keep the same order.
- **OR-62** **Until 4.0 ships, a 3.1 entry that leaves a subclass is deleted** (Owner, 2026-12-09, ARC-0025; an exception to
  OR-10's "never deleted"). 4.0 already breaks 3.1 saves (ARC-0037 renamed every id), so a leaving entry is deleted from
  both copies with every reference to it (lists, progressions, Osiris, `CardDB.lua`) and its strings when no other entry
  uses them; the OR-12 backup keeps it. Once 4.0 is published, OR-10 holds again for every published entry.

## 3. Where each truth lives (write it once)

| What | The one place |
|---|---|
| Decisions | `21.04_Subclasses/<S>/DECISIONS.md`, logged the moment they are taken |
| The current design | `21.04_Subclasses/<S>/DESIGN.md` |
| Every number | `25_Master_Data` (ADR-0005) — never typed anywhere else |
| Player-facing text · terms | `32.01` · `33.03` |
| The mod as it is today | `05_LIVE_CONTEXT` |
| Tickets, sprint, board | `10_PRODUCTION` |
| Build kit · tests | `55` · `61.02/<S>/` |
| Rules | this file |

- **OR-20** A proposal waiting for the Owner (`status: proposal`, undated name) is not a decision; nothing downstream
  changes until it is logged in `DECISIONS.md`.
- **OR-21** `55/_wip/` is engineering scratch only — never the home of decisions or texts.

## 4. Roles and propagation

- **OR-25** The main session plays every role, following the role's file in `.claude/agents/` and the folder's
  `_AGENT.md`. **No subagents unless the Owner asks** (cost).
- **OR-26** Each folder has one owner role and each ticket one `owner:` — always one of the 9 active roles of `00.05`
  (the table "Folder owners" there is the source; `_AGENT.md` / `_INDEX.md` copy it). Anyone reads anything.
- **OR-27** A handoff (`HANDOFF_<from>_to_<to>.md` in the destination folder) is executed **in the same session** by
  switching to the destination role, then marked `status: done` (or `deferred` with reason and ticket). Nobody waits.
  Done handoffs move to `91_Closed_Sprints/<sprint>/handoffs/` when the sprint closes.
- **OR-28** **Propagation:** at the end of every session each artifact downstream of a changed source is updated, or its
  `reviewed:` line refreshed (`/propagar`, map `00.08`, ADR-0009). `check_propagation.pl` must print OK before a ticket
  closes; a Stop hook reminds you.

## 5. Production

- **OR-35** Every piece of work has a ticket; every commit message starts with its id (`ARC-0142: …`).
- **OR-36** One sprint at a time (`10.02/SPRINT_GOAL.md`). **WIP limit 3**: at most three tickets in `in_progress` or
  `in_qa` at once; finish before starting. `in_review` is the Owner's queue (work waiting for an approval) and doesn't
  count, but keep it short. A sprint lasts one week; at its end `/retro` archives it in `91_Closed_Sprints/`.
- **OR-37** A session that changes anything ends with a daily-log entry (`10.02/daily_logs/`) and `/sync-board`.
- **OR-38** The README is checked whenever a subclass state, the version or the structure changes (`check_readme.pl`).

## 6. Git

- **OR-40** Commit and push to `main` after every change, without asking. After changing `Data`: `sync_data` first.
- **OR-41** Several sessions share `main`: `git add` only the paths you wrote, check `git diff --cached --stat`,
  `git fetch` before picking a new `ARC-####` or ADR number, never rewrite pushed history.

## 7. Writing and conversation

- **OR-50** Talk to the Owner in Portuguese; everything in the repository and everything that ships is in English.
- **OR-51** Design questions: one per message, three options that are all genuinely good, compared on the same worked
  turn, then a separate recommendation. A rework or refining brings the audit **and** 2–3 alternative kits.
- **OR-52** Player text follows `31.03` and `33.03`; never copy a vanilla line; numbers come from `25` through `[n]`.
- **OR-53** Reports ≤ 10 lines; tests are one assertion per rule; read an `_INDEX.md` before opening files.

## 8. Names and ids

- **OR-56** Cite files by their Johnny.Decimal id (`22.04`, `ARC-0142`). Folders `ID_Name_In_Snake_Case`; tickets
  `ARC-####`, its Toolkit and playtest files `TOOLKIT_ARC-####` / `QA_ARC-####`; design ids `SPL_`, `FEAT_`, `STA_`, `ICO_`; shipped mod ids keep their prefixes (OR-10).
- **OR-57** No spaces or accents in any file that ships with the mod.
- **OR-59** **Every id written in a SPEC, TOOLKIT_ARC or QA_ARC follows the mod's patterns** (taxonomy **v2** of 2026-12-07,
  ARC-0037, after ADR-0002; the code side reads origin and kind from the name, so a wrong word breaks the deck export).
  Spells read **`<Type>_Arcana_<Origin>_<Kind>_<Name>[_N]`**: every spell carries both words. The game holds the v2 names
  since 2026-12-07 (ARC-0037; its table maps each old v1 name, `Card_Spell`, `Card_Passive`, `Card_Ability`…):

  | What | Pattern | Example |
  |---|---|---|
  | Origin `Drawn` — in the deck (combat via Threads, out of combat via `ArcanaSpellSlot`) | `<Type>_Arcana_Drawn_<Kind>_X` | `Target_Arcana_Drawn_Spell_Veilstep` |
  | Origin `Created` — made during play, never in the deck (Aspect cards, a Gen's options, tokens) | `<Type>_Arcana_Created_<Kind>_X` | `Shout_Arcana_Created_Spell_RotaFortunae` |
  | Origin `Util` — out of combat only (lore, roleplay, utilities; `Requirements "!Combat"`) | `<Type>_Arcana_Util_<Kind>_X` | `Shout_Arcana_Util_Spell_Untethered` |
  | Origin `Inner` — not a card: interrupts, helpers, sub-projectiles, a summon's own spells | `<Type>_Arcana_Inner_<Kind>_X` | `Interrupt_Arcana_Inner_Reaction_TurnTheBlow`, `Projectile_Arcana_Inner_Spell_Double_ReflectedSeed` |
  | Kind `Spell` (does its effect now) · `Passive` (Ready card that turns on a combat effect) · `Reaction` (Ready card that arms a reaction; on `Inner`, the interrupt) | `…_<Origin>_Spell_X` · `_Passive_X` · `_Reaction_X` | `Shout_Arcana_Drawn_Passive_ImmortalBlood`, `Shout_Arcana_Drawn_Reaction_GaleDeflection` |
  | Kind `Gen` (container whose children are the card's options; children `Created_Spell_<Parent>_<Option>`) · `Group` (container that only organises the bar; children keep their names) | `…_<Origin>_Gen_X` · `_Group_X` | `Target_Arcana_Drawn_Gen_Command` → `Target_Arcana_Created_Spell_Command_Halt`; `Shout_Arcana_Util_Group_Faceless` |
  | Equipment spell (granted by an item) | `<Type>_Arcana_Equip_Spell_X` | `Projectile_Arcana_Equip_Spell_Moonstone` |
  | Debug tool (never ships; outside the grid) | `<Type>_DEBUG_X` (passive `DEBUG_X`) | `Target_DEBUG_Kill`, `Shout_DEBUG_Fated` |
  | Passive (`Arcana_Passive_Equip_X` for items) | `Arcana_Passive_X` | `Arcana_Passive_TheRota` |
  | **Status** | **UPPER_SNAKE_CASE, no `ARCANA_` prefix**; hidden technical ones end `_TECH` / `_HELPER`; a subclass word only to avoid a vanilla collision | `WINDSWEPT`, `KINGMAKER_RISING`, `KINGMAKER_STEP_TECH` |
  | Osiris goal files, `DB_` / `PROC_` / `QRY_`, item stats | `ARCANA_` | `ARCANA_Kingmaker_Wheel`, `DB_ARCANA_Courage`, `ARCANA_CC_EQP_Robe_Veilwalker` |
  | Design documents only (never in the game) | `SPL_`, `FEAT_`, `STA_`, `CLS_`, `ICO_` | `SPL_Kingmaker_Coronation` |

  A subclass word in an id is its display name: `Veilwalker`, `Starchild`, `Windborn`, `Palerider`, `Heartsong`, `Kingmaker`,
  `Lionheart` (`VEILWALKER_` … in statuses; ADR-0011, ARC-0038).
  `X` is PascalCase English. Variants of one entry end `_N` (its level or slot band: `_3`), never `_SlotN`. In `.stats` the spell `Name` omits the type prefix (`Arcana_Drawn_Spell_X`). Before writing an
  id, check the glossary (`33.03`) and the vanilla extraction for a clash. A published entry is never renamed (OR-10); an
  unpublished one with a wrong name is renamed before release.

## 9. Only the Owner

- **OR-58** Only the Owner approves an ADR, a rule change, a design (stage 3), and any publishing on a platform.

## 10. Archive

- **OR-60** Never hard-delete. Retired material goes to `90_ARCHIVE` (`93_Old_Versions` with date and reason in its
  README and `_INDEX`). `_LEGACY/` is the pre-migration copy — read only, never a source of current facts.
