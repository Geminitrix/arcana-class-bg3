---
id: QA_ARC-0045
title: Playtest — The Veilwalker — only her own spells burst her Seed (any level from 5)
type: playtest
subclass: deceiver
build: ARC-0045
status: ready
owner: QA Lead
created: 2026-12-10
---

# QA_ARC-0045 · The Veilwalker — only her own spells burst her Seed (any level from 5)

**Goal:** play every test and mark it on Arcana Test Guides (https://claude.ai/artifact/3us5sESX9EbPDksY6H7W1E); results come
back here at `/sync-test-guides`. **Intent:** ARC-0045 made the Seed check who deals the damage (`IsSeedOwnerHit()`,
DV47): her spells and her Doubles' still burst it; another Arcana's spells, and other damage on a bound target, never do.

## Before you start

- ARC-0045 is applied; the Stats are reloaded (Toolkit *Reload Stats*, or a fresh load of the game).
- The Veilwalker at level 5 or more, and a second Arcana of another subclass in the party (a respecced companion);
  a fight with two or more enemies.

## Any level from 5 — full run

**Setup:** The Veilwalker (level 5+) and another Arcana in a fight with two or more enemies.

### A.1 · Another Arcana's card does not burst her Seed

- **Rule:** DV47
- **Steps:** The Veilwalker casts Seed of Doubt on an enemy; the other Arcana hits that enemy with one of its cards
- **Expected:** The card's damage only: the Seed stays, no Psychic burst, no Doubt
- **Fails if:** The Seed bursts
- **Result:**

### A.2 · Her own card still bursts it

- **Rule:** DESIGN §4.4
- **Steps:** On the same Seeded enemy, the Veilwalker hits it with Malicious Whispers or another card of hers
- **Expected:** The Seed bursts: Psychic damage and 1 Doubt
- **Fails if:** The Seed stays
- **Result:**

### A.3 · A Double's Reflected spell bursts it

- **Rule:** DESIGN §4.4 (a Double's *Reflected* spell); ARC-0045 (`GetSummoner` path)
- **Steps:** Seed an enemy; a Double casts Reflected Falsehood (or Reflected Seed) on it
- **Expected:** The Seed bursts: Psychic damage and 1 Doubt
- **Fails if:** The Seed stays
- **Result:**

### A.4 · Binding Falsehood bursts it; a companion's weapon on a bound enemy does not

- **Rule:** DESIGN §4.4; DV47
- **Steps:** Seed an enemy and hit it with a companion's weapon attack while it is bound by Binding Falsehood (the Seed
  laid after the binding); then Seed a second enemy and cast Binding Falsehood on it
- **Expected:** The weapon hit leaves the Seed; Binding Falsehood bursts the second Seed
- **Fails if:** The weapon hit bursts the Seed, or Binding Falsehood no longer does (then plan B in ARC-0045)
- **Result:**

### A.5 · Veilstep's explosion bursts it; a Splinter still never does

- **Rule:** DESIGN §4.4; ARC-0020 DV21 (a Splinter never bursts a Seed)
- **Steps:** Seed an enemy and let a Double's Splinter catch it; then Veilstep beside it
- **Expected:** The Splinter leaves the Seed; Veilstep's explosion bursts it
- **Fails if:** The Splinter bursts it, or the explosion does not
- **Result:**
