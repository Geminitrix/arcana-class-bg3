---
id: ARC-0010
title: Resonant balance playtest: Overload frequency, Harmony, Shared Heart
type: research
epic: EPIC_Rework_Subclasses
subclass: resonant
status: done
owner: QA Lead
implementation: pending
priority: wont
value: 4
effort: 2
inputs: [22.05/Resonant.md, 26.01/Resonant.md, 61.02/Resonant/QA_ARC-0002.md]
outputs: []
blocked_by: []
sprint:
created: 2026-10-15
---

# ARC-0010 · Resonant balance playtest: Overload frequency, Harmony, Shared Heart

**Goal:** run the three fights of `22.05/Resonant.md` (a full day at level 5–7; level 7–9 after Tier II; level 11 with the party close).
**Intent:** confirm or fix the two ⚠️ rows — Emotional Overload up to 3–4 times a day since the meter carries over (R31), and Harmony's free Surge.

## Acceptance criteria
- [ ] Emotional Overload uses per adventure day recorded (≥ 3 → open a design change)
- [ ] Surges per turn and enemies controlled after Tier II recorded
- [ ] Shared Heart: feelings braided per reaction recorded
- [ ] Results in `63_Balance_Testing`, verdicts updated in `22.05/Resonant.md`
- [ ] After the ARC-0014 build: the verification rows V1–V13 of `61.02/Resonant/QA_ARC-0017.md` (releases per day, ride vs release, feelings at release, loops closed)

## Log

- 2026-10-15 — created by the Producer from the Resonant propagation (ARC-0002, 00.08).
- 2026-10-16 — ARC-0014 refining (R49–R68) adds its verification rows: `61.02/Resonant/TC_ARC-0014.md` (run after that build; the R1–R48 rows above still describe today's game).
- 2026-12-09 — **Closed, superseded** (Owner, 2026-12-09: "the Heartsong and the Palerider go through a mini rework (audit) to the new subclass standards; everything related to them can become obsolete, a new QA will be written"). Its open criteria are dropped; the audit ticket takes over whatever still applies.
