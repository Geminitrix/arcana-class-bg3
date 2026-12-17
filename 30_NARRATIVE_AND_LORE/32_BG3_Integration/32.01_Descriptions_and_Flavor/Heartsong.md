---
id: 32.01/Heartsong
owner: Lore Writer
source: game loca (51 Mods/…/Localization/English/english.xml) + Stats ids, extracted 2026-12-17 with dossier_texts.pl (the game after ARC-0046, R86–R89); 21.04/Heartsong/DESIGN.md §8–§10, §12; DECISIONS.md R1–R83
reviewed: 2026-10-16 ARC-0014 — texts the R49–R68 build needs (drafts) added at the end; 2026-10-16 ARC-0021 — display name *Heartsong* (R69); 2026-12-09 ARC-0038 — subclass names checked, no change; 2026-12-15 ARC-0046 — regenerated from the game (the R49–R68 drafts are in the game since ARC-0017, so they leave this file); review notes rechecked; drafts for the ARC-0046 build (R72, R75, R79–R83) at the end; 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-15 ARC-0046 — R85 (Awe does not stack), nothing here to change; 2026-12-17 ARC-0046 — R86–R89: Overloaded's duration sentence, the four glossary texts and the tags come with the apply; regenerate with dossier_texts.pl after it; 2026-12-17 ARC-0046 — applied: regenerated from the game, the drafts are in it and leave this file, a UI passives table for the numbered ids, review notes closed
---

# 32.01 · Player-facing text — The Heartsong

Every name and description the player reads, **as it is in the game today** (English; `[n]` are the game's
parameters, numbers come from `25`). The 15 other languages do not have these strings yet (Localization).
Polishing the English waits for the end of the rework (Owner, ARC-0006); the moulds are in `DESIGN.md` §12.

## Review notes (Lore Writer, rechecked 2026-12-17)

| Text | Issue | Fix |
|---|---|---|
| Emotional Contagion — spell and `HEARTSONG_CONTAGION` | Says *every creature* within range catches the mood; since R35 only **the target's allies** do | Fixed in the game (ARC-0046, 2026-12-15) |
| Awakening texts | *Aspect of Empathy* names Tier III and the Awakening; Tier III becomes *The Golden Ewer* (R80), and the goals 3 / 5 / 8 (R79) | Fixed in the game (ARC-0046): *The Golden Ewer*, *Awakening Progress* |
| Narrative gate | No approval recorded in `32.04` for the ARC-0002 texts (they shipped before the gate existed) | Recorded at the ARC-0046 Narrative gate |

The 2026-10-15 note on Emotional Overload ("this fight") is fixed in the game. Since ARC-0046 (R89) every Heartsong text tags the first mention of
emotion, mood, reaction, feeling, Weave Surge, Overloaded, Mental Fatigue and Catharsis; the tables strip the tags.


## Spells and cards

| Internal id | Name | Description |
|---|---|---|
| `Shout_Arcana_Drawn_Reaction_Compassion` | Ready: Compassion | Until the end of the fight, when an ally within [1] takes damage, you can use your reaction to cast Trust on it. |
| `Shout_Arcana_Drawn_Spell_SharedHeart` | Shared Heart | Bind your heart to your allies' until the end of the fight. You and every ally within [1] are linked: a feeling braided in one linked creature is braided in all of them, and a Catharsis on one heals them all. |
| `Shout_Arcana_Created_Spell_Aspect_TwoCups` | The Two Cups | Pour one cup into the other. Every creature within [3] that carries a mood undergoes Catharsis at once: an enemy takes [1] and 1d8 more, an ally regains [2] and 1d8 more. Their moods are spent. |
| `Target_Arcana_Drawn_Spell_Heartstring` | Heartstring | Pluck the string a creature's heart hangs from. It takes [1], and 1d4 more for each feeling it carries. |
| `Target_Arcana_Drawn_Spell_Temper` | Temper | Spend a creature's mood to make it relive the emotion it came from for 1 turn. That emotion leaves nothing behind when it fades. A creature that is not your ally can resist with a Wisdom Saving Throw. |
| `Target_Arcana_Created_Spell_EmotionalOverload` | Emotional Overload | Pour everything you feel into a creature's mind. Every feeling it carries is spent. If it fails a Wisdom Saving Throw, each feeling deals [1] and it dances helplessly for 1 turn; if it succeeds, each feeling deals half. Either way it suffers Mental Fatigue. Ends Overloaded. |
| `Target_Arcana_Drawn_Gen_WeaveSurge` | Weave Surge | Pour an emotion into a creature's Weave. Choose the emotion. |
| `Target_Arcana_Created_Spell_WeaveSurge_Anger` | Anger | Set a red thread of fury alight in a creature's mind. The target bears a grudge: it attacks the last creature that hurt it, or the nearest one if nobody has. Strike it first to draw its rage.When the surge fades, it leaves the target Annoyed for 5 turns, with its Armour Class reduced by 1. |
| `Target_Arcana_Created_Spell_WeaveSurge_Anticipation` | Anticipation | Pull a taut thread of anticipation through an ally's Weave. The target stands on guard and strikes the first enemy that comes within reach.When the surge fades, it leaves the target Interested for 5 turns, with its movement speed increased by [1]. |
| `Target_Arcana_Created_Spell_WeaveSurge_Disgust` | Disgust | Twist a creature's Weave into revulsion. The target can't take actions and has Disadvantage on Constitution Saving Throws.When the surge fades, it leaves the target Bored for 5 turns, unable to take reactions. |
| `Target_Arcana_Created_Spell_WeaveSurge_Fear` | Fear | Wrap a creature in a cold thread of fear. The target can't move and has Disadvantage on Ability Checks and Attack Rolls.When the surge fades, it leaves the target Apprehensive for 5 turns, subtracting 1d4 from its Wisdom Saving Throws. |
| `Target_Arcana_Created_Spell_WeaveSurge_Joy` | Joy | Pluck a bright thread of joy in an ally's Weave. The target's joy is contagious: it and allies near it have Advantage on their next attack.When the surge fades, it leaves the target Serene for 5 turns, with Advantage on Wisdom Saving Throws. |
| `Target_Arcana_Created_Spell_WeaveSurge_Sadness` | Sadness | Weigh a creature down with a grey thread of sorrow. The target lets go of what it holds: it loses Concentration and its bonus action.When the surge fades, it leaves the target Pensive for 5 turns, with its movement speed reduced by [1]. |
| `Target_Arcana_Created_Spell_WeaveSurge_Surprise` | Surprise | Snap a thread of surprise before a creature's eyes. The target is caught off guard: it loses its reaction, and the next attack against it has Advantage.When the surge fades, it leaves the target Distracted for 5 turns, with Disadvantage on Saving Throws to maintain Concentration. |
| `Target_Arcana_Created_Spell_WeaveSurge_Trust` | Trust | Steady an ally with a thread of trust. The target stands shoulder to shoulder with its allies, sharing the blows meant for them.When the surge fades, it leaves the target Accepting for 5 turns, with a +1 bonus to Armour Class. |
| `Target_Arcana_Drawn_Spell_EmotionalContagion` | Emotional Contagion | Let the mood of a creature spill over: every ally of it within [1] catches the same mood, and catches it again each turn. No saving throw. |

## Passives

| Internal id | Name | Description |
|---|---|---|
| `Arcana_Passive_EmotionalAlchemy` | Emotional Alchemy | When your Weave Surge touches a creature that already carries a mood, the threads react instead of surging, and the mood is spent. Only an emotion that fades on its own leaves a mood.Neighbouring emotions braid into a feeling, such as Love, that lasts 2 turns.When your Weave Surge causes a reaction, you regain the spell slot it used. Once per turn.Weave Surges cast for you never braid a hindering feeling into an ally. |
| `Arcana_Passive_EmpathicSight` | Empathic Sight | You read the threads of feeling in others. You have Advantage on Insight checks. |
| `Arcana_Passive_Overload` | Overload | You feel what you make others feel. Each emotion that takes hold fills your Overload a little, and each reaction fills it more. At 100% you become Overloaded, and Emotional Overload pours it out. After a fight, your Overload settles to half. |
| `Arcana_Passive_FeelingMorbidness` | Morbidness |  |
| `Arcana_Passive_FeelingRemorse` | Remorse |  |
| `Arcana_Passive_Opposites` | Opposites | A Weave Surge poured into the mood of its opposite emotion snaps into Catharsis: an enemy takes [1] and an ally regains [2], and the mood is spent. |
| `Arcana_Passive_ComplexFeelings` | Complex Feelings | Emotions two steps apart on the wheel now braid into complex feelings, such as Hope or Despair. |
| `Arcana_Passive_Overwhelm` | Overwhelm | A Weave Surge on a creature whose mood echoes the same emotion pulls the thread tight into its overwhelming form, such as Ecstasy or Terror. |
| `Arcana_Passive_MixedFeelings` | Mixed Feelings | Emotions three steps apart on the wheel now braid into mixed feelings, such as Delight or Shame. |
| `Arcana_Passive_Aspect_Temperance_I` | Resonance | Catharsis deals or restores an extra 1d8. |
| `Arcana_Passive_Aspect_Temperance_II` | Harmony | Feelings you braid last 2 turns longer. Once per turn, a Weave Surge costs no action, and the emotion it leaves brings its mood at once. |
| `Arcana_Passive_Aspect_Temperance_III` | The Golden Ewer | When it awakens, your Overload fills at once, and creatures dancing from your Emotional Overload dance for 2 turns. |
| `Arcana_Passive_Aspect_Temperance_Awakening` | 14 - Temperance: Awakening | Cause reactions during a fight to awaken the Aspect of Empathy until combat ends. Every feeling you braid, every emotion you intensify and every Catharsis counts. Each goal you reach awakens one more tier.Level 3: cause 3 reactions to gain Resonance and The Two Cups.Level 7: cause 5 reactions to also gain Harmony.Level 12: cause 8 reactions to gain The Golden Ewer.The Awakening Progress status shows how much is left to the next tier. |

## Statuses

| Internal id | Name | Description |
|---|---|---|
| `HARMONY` | Harmony | Feelings you braid last 2 turns longer. Once per turn, a Weave Surge costs no action, and the emotion it leaves brings its mood at once. |
| `RESONANCE` | Resonance | Catharsis deals or restores an extra 1d8. |
| `THE_GOLDEN_EWER` | The Golden Ewer | When it awakens, your Overload fills at once, and creatures dancing from your Emotional Overload dance for 2 turns. |
| `FEELING_AGGRESSIVENESS` | Feeling: Aggressiveness | Anger and Anticipation, braided together. Weapon attacks deal an additional [1]. Has an additional reaction. |
| `FEELING_ANXIETY` | Feeling: Anxiety | Fear and Anticipation, braided together. Loses Concentration. Can't take reactions and has Disadvantage on Saving Throws to maintain Concentration. |
| `FEELING_CONTEMPT` | Feeling: Contempt | Disgust and Anger, braided together. Vulnerable to Psychic damage. |
| `FEELING_CURIOSITY` | Feeling: Curiosity | Trust and Surprise, braided together. Has Advantage on Ability Checks, movement speed increased by [1], and can see Invisible creatures. |
| `FEELING_CYNICISM` | Feeling: Cynicism | Disgust and Anticipation, braided together. Can't regain hit points. |
| `FEELING_DELIGHT` | Feeling: Delight | Joy and Surprise, braided together. Regains [1] at the end of each turn. |
| `FEELING_DESPAIR` | Feeling: Despair | Fear and Sadness, braided together. Subtracts 1d4 from Attack Rolls and Saving Throws. |
| `FEELING_DISAPPROVAL` | Feeling: Disapproval | Surprise and Sadness, braided together. Its allies within [1] have Disadvantage on Attack Rolls. |
| `FEELING_DOMINANCE` | Feeling: Dominance | Trust and Anger, braided together. Has Advantage on Athletics and Intimidation checks. Armour Class increased by 1. |
| `FEELING_ENVY` | Feeling: Envy | Sadness and Anger, braided together. Will attack the nearest creature, other than the spellcaster. |
| `FEELING_GUILT` | Feeling: Guilt | Joy and Fear, braided together. Can't take bonus actions. Has Disadvantage on Wisdom Saving Throws. |
| `FEELING_HOPE` | Feeling: Hope | Trust and Anticipation, braided together. Adds 1d4 to Attack Rolls and Saving Throws. |
| `FEELING_LOVE` | Feeling: Love | Joy and Trust, braided together. Armour Class and Saving Throws increased by 1, and Resistant to all damage. The spellcaster takes the same damage. |
| `FEELING_MORBIDNESS` | Feeling: Morbidness | Joy and Disgust, braided together. The first time it deals damage with a weapon each turn, it regains [1]. |
| `FEELING_OPTIMISM` | Feeling: Optimism | Joy and Anticipation, braided together. Cannot be Frightened. Gains temporary hit points each turn. |
| `FEELING_OUTRAGE` | Feeling: Outrage | Surprise and Anger, braided together. Has Disadvantage on Attack Rolls, and attacks against it have Advantage. |
| `FEELING_PESSIMISM` | Feeling: Pessimism | Sadness and Anticipation, braided together. Subtracts 1d6 from Saving Throws and Ability Checks. |
| `FEELING_PRIDE` | Feeling: Pride | Joy and Anger, braided together. Scores a Critical Hit on a roll of 19 or 20. |
| `FEELING_REMORSE` | Feeling: Remorse | Sadness and Disgust, braided together. The first time it deals damage each turn, it takes [1]. |
| `FEELING_SENTIMENTALITY` | Feeling: Sentimentality | Trust and Sadness, braided together. Resistant to Psychic damage. Cannot be Charmed. |
| `FEELING_SHAME` | Feeling: Shame | Fear and Disgust, braided together. Can't take reactions. Has Disadvantage on Attack Rolls. |
| `FEELING_SUBMISSION` | Feeling: Submission | Trust and Fear, braided together. Knocked Prone and can't harm the spellcaster. |
| `FEELING_UNBELIEF` | Feeling: Unbelief | Surprise and Disgust, braided together. Can't cast spells. |
| `MOOD_ANNOYED` | Mood: Annoyed | The fading echo of Anger. Armour Class reduced by 1. Poured into it: Joy makes Pride (level 6); Trust makes Dominance (level 9); Fear makes Catharsis; Surprise makes Outrage (level 9); Sadness makes Envy (level 6); Disgust makes Contempt; Anger makes Rage (level 7); Anticipation makes Aggressiveness. |
| `MOOD_INTERESTED` | Mood: Interested | The fading echo of Anticipation. Movement speed increased by [1]. Poured into it: Joy makes Optimism; Trust makes Hope (level 6); Fear makes Anxiety (level 9); Surprise makes Catharsis; Sadness makes Pessimism (level 9); Disgust makes Cynicism (level 6); Anger makes Aggressiveness; Anticipation makes Vigilance (level 7). |
| `MOOD_APPREHENSIVE` | Mood: Apprehensive | The fading echo of Fear. Subtracts 1d4 from Wisdom Saving Throws. Poured into it: Joy makes Guilt (level 6); Trust makes Submission; Fear makes Terror (level 7); Surprise makes Awe; Sadness makes Despair (level 6); Disgust makes Shame (level 9); Anger makes Catharsis; Anticipation makes Anxiety (level 9). |
| `MOOD_DISTRACTED` | Mood: Distracted | The fading echo of Surprise. Has Disadvantage on Saving Throws to maintain Concentration. Poured into it: Joy makes Delight (level 9); Trust makes Curiosity (level 6); Fear makes Awe; Surprise makes Amazement (level 7); Sadness makes Disapproval; Disgust makes Unbelief (level 6); Anger makes Outrage (level 9); Anticipation makes Catharsis. |
| `MOOD_BORED` | Mood: Bored | The fading echo of Disgust. Can't take reactions. Poured into it: Joy makes Morbidness (level 9); Trust makes Catharsis; Fear makes Shame (level 9); Surprise makes Unbelief (level 6); Sadness makes Remorse; Disgust makes Loathing (level 7); Anger makes Contempt; Anticipation makes Cynicism (level 6). |
| `MOOD_ACCEPTING` | Mood: Accepting | The fading echo of Trust. Armour Class increased by 1. Poured into it: Joy makes Love; Trust makes Admiration (level 7); Fear makes Submission; Surprise makes Curiosity (level 6); Sadness makes Sentimentality (level 9); Disgust makes Catharsis; Anger makes Dominance (level 9); Anticipation makes Hope (level 6). |
| `MOOD_SERENE` | Mood: Serene | The fading echo of Joy. Has Advantage on Wisdom Saving Throws. Poured into it: Joy makes Ecstasy (level 7); Trust makes Love; Fear makes Guilt (level 6); Surprise makes Delight (level 9); Sadness makes Catharsis; Disgust makes Morbidness (level 9); Anger makes Pride (level 6); Anticipation makes Optimism. |
| `MOOD_PENSIVE` | Mood: Pensive | The fading echo of Sadness. Movement speed reduced by [1]. Poured into it: Joy makes Catharsis; Trust makes Sentimentality (level 9); Fear makes Despair (level 6); Surprise makes Disapproval; Sadness makes Grief (level 7); Disgust makes Remorse; Anger makes Envy (level 6); Anticipation makes Pessimism (level 9). |
| `FEELING_DISAPPROVED` | Disapproved | Shaken by an ally's Disapproval. Has Disadvantage on Attack Rolls. |
| `FEELING_MORBIDNESS_TECH` | Morbidness |  |
| `FEELING_REMORSE_TECH` | Remorse |  |
| `EMOTION_ANGER` | Emotion: Anger | Surging with Anger. Bears a grudge: attacks the last creature that hurt it, or the nearest one if nobody has. |
| `EMOTION_ANTICIPATION` | Emotion: Anticipation | Surging with Anticipation. On guard: when an enemy enters its reach, it can use its reaction to attack first. |
| `EMOTION_DISGUST` | Emotion: Disgust | Surging with Disgust. Can't take actions. Has Disadvantage on Constitution Saving Throws. |
| `EMOTION_FEAR` | Emotion: Fear | Surging with Fear. Frozen with fear: can't move. Has Disadvantage on Ability Checks and Attack Rolls. |
| `EMOTION_JOY` | Emotion: Joy | Surging with Joy. Its joy is contagious: it and its allies within [1] have Advantage on their next attack. |
| `EMOTION_SADNESS` | Emotion: Sadness | Surging with Sadness. Lets go of what it holds: loses Concentration and can't take bonus actions. |
| `EMOTION_SURPRISE` | Emotion: Surprise | Surging with Surprise. Caught off guard: can't take reactions, and the next attack against it has Advantage. |
| `EMOTION_TRUST` | Emotion: Trust | Surging with Trust. Shoulder to shoulder: when an ally within [1] is hit by an attack, it can use its reaction to share the blow. The ally is Resistant to it, and it takes the same damage. |
| `HEARTSONG_REPLAY` | Replayed emotion |  |
| `HEARTSONG_SURGE_FREE` | Harmony | Your next Weave Surge this turn costs no action, and the emotion it leaves brings its mood at once. |
| `HEARTSONG_JOY_CONTAGION` | Contagious Joy | Has Advantage on the next attack. |
| `HEARTSONG_SURPRISE_OPENING` | Off Guard | The next attack against it has Advantage. |
| `HEARTSONG_TRUST_SHOULDERED` | Shouldered | Resistant to the blow an ally is sharing with it. |
| `HEARTSONG_FATIGUE_TECH` | Mental Fatigue |  |
| `HEARTSONG_OVERLOAD_FULL` | Overloaded | Your own feelings overwhelm you. You have a penalty to Intelligence, Wisdom and Charisma Saving Throws and take Psychic damage at the start of each turn, both growing at levels 4 and 8. Once per turn, a Weave Surge that takes hold of an enemy also deals it the same Psychic damage. Lasts a number of turns equal to your level. Emotional Overload pours it out. |
| `HEARTSONG_OVERLOAD_SPENT_TECH` | Overload spent |  |
| `CATHARSIS` | Catharsis | Opposing emotions, snapped at once. Every mood is spent. |
| `EMOTION_RAGE` | Emotion: Rage | Anger surged again on its own echo. Bears a grudge: attacks the last creature that hurt it, or the nearest one if nobody has, with Advantage. Attacks against it also have Advantage. |
| `HEARTSONG_EXCESS_SPENT` | Excess felt |  |
| `HEARTSONG_TIER2` | Harmony |  |
| `EMOTION_VIGILANCE` | Emotion: Vigilance | Anticipation surged again on its own echo. Has 2 additional reactions and Advantage on Dexterity Saving Throws. |
| `EMOTION_LOATHING` | Emotion: Loathing | Disgust surged again on its own echo. Can't take actions or bonus actions. Has Disadvantage on Attack Rolls and Ability Checks. |
| `EMOTION_ECSTASY` | Emotion: Ecstasy | Joy surged again on its own echo. Has an additional action. |
| `EMOTION_ADMIRATION` | Emotion: Admiration | Trust surged again on its own echo. Resistant to all damage. Cannot be Charmed or Frightened. |
| `HEARTSONG_CONTAGION` | Emotional Contagion | Its mood spills over: every ally within [1] catches it, again each turn. |
| `HEARTSONG_ANGER_FALLBACK` | Lashing Out | Angry with no one to blame: attacks the nearest creature, other than the spellcaster. |
| `HEARTSONG_GRUDGE` | Grudge | Bears a grudge against whoever hurt it last and attacks them. |
| `HEARTSONG_OVERLOAD` | Overload | Everything you made others feel, felt again. The number shows how full it is: at 100% you become Overloaded. After a fight it settles to half. |
| `HEARTSONG_REFUND_TECH` | Refund |  |
| `HEARTSONG_REFUND_USED` | Refund used |  |
| `HEARTSONG_SHARED_CATHARSIS` | Catharsis | Opposing emotions, snapped through a Shared Heart. Heals, and every mood is spent. |
| `HEARTSONG_TERM_EMOTION` | Emotion | What a Weave Surge pours into a creature, one at a time: Joy, Trust, Fear, Surprise, Sadness, Disgust, Anger or Anticipation. An emotion poured into its own mood grows into its overwhelming form: Ecstasy, Admiration, Terror, Amazement, Grief, Loathing, Rage or Vigilance. An emotion that fades on its own leaves a mood. |
| `HEARTSONG_TERM_FEELING` | Feeling | Two emotions braided together by a reaction. A creature can carry several feelings at once. Neighbouring emotions braid Love, Submission, Awe, Disapproval, Remorse, Contempt, Aggressiveness and Optimism; Complex Feelings adds Guilt, Curiosity, Despair, Unbelief, Envy, Cynicism, Pride and Hope; Mixed Feelings adds Delight, Sentimentality, Shame, Outrage, Pessimism, Morbidness, Dominance and Anxiety. |
| `HEARTSONG_TERM_MOOD` | Mood | The fading echo of an emotion, one at a time: Serene (Joy), Accepting (Trust), Apprehensive (Fear), Distracted (Surprise), Pensive (Sadness), Bored (Disgust), Annoyed (Anger) or Interested (Anticipation). A Weave Surge that touches a creature with a mood causes a reaction, and the mood is spent. |
| `HEARTSONG_TERM_REACTION` | Reaction | What happens when a Weave Surge touches a creature that carries a mood: the mood is spent, and the Surge's emotion meets the one the mood echoes. Neighbouring emotions braid into a feeling. With Opposites, opposite emotions snap into Catharsis. With Complex Feelings and Mixed Feelings, emotions further apart braid into feelings too, and with Overwhelm the same emotion grows into its overwhelming form. |
| `ASPECT_AWAKENED_TEMPERANCE_III` | 14 - Temperance: Awakened III | Resonance: Catharsis deals or restores an extra 1d8.Harmony: Feelings you braid last 2 turns longer. Once per turn, a Weave Surge costs no action, and the emotion it leaves brings its mood at once.The Golden Ewer: When it awakens, your Overload fills at once, and creatures dancing from your Emotional Overload dance for 2 turns. |
| `ASPECT_AWAKENED_TEMPERANCE` | 14 - Temperance | Awakened as the Aspect of Empathy until combat ends. |
| `ASPECT_AWAKENED_TEMPERANCE_I` | 14 - Temperance: Awakened I | Resonance: Catharsis deals or restores an extra 1d8. |
| `ASPECT_AWAKENED_TEMPERANCE_II` | 14 - Temperance: Awakened II | Resonance: Catharsis deals or restores an extra 1d8.Harmony: Feelings you braid last 2 turns longer. Once per turn, a Weave Surge costs no action, and the emotion it leaves brings its mood at once. |
| `HEARTSONG_TWO_CUPS_CATHARSIS` | Catharsis | Opposing emotions, snapped at once by The Two Cups. Every mood is spent. |
| `ASPECT_PROGRESS_TEMPERANCE` | Awakening Progress | Reactions you have caused this fight, towards your next Awakening tier. |
| `ASPECT_PROGRESS_TEMPERANCE_I` | Awakening Progress | Reactions left to cause to awaken Resonance and The Two Cups. |
| `ASPECT_PROGRESS_TEMPERANCE_II` | Awakening Progress | Reactions left to cause to awaken Harmony. |
| `ASPECT_PROGRESS_TEMPERANCE_III` | Awakening Progress | Reactions left to cause to awaken The Golden Ewer. |
| `EMOTION_TERROR` | Emotion: Terror | Fear surged again on its own echo. Flees in terror. Has Disadvantage on Ability Checks and Attack Rolls. |
| `FEELING_AWE` | Feeling: Awe | Fear and Surprise, braided together. Incapacitated: can't move or take actions, bonus actions or reactions. Taking damage ends the effect. |
| `EMOTION_GRIEF` | Emotion: Grief | Sadness surged again on its own echo. Incapacitated: can't move or take actions, bonus actions or reactions. |
| `EMOTION_AMAZEMENT` | Emotion: Amazement | Surprise surged again on its own echo. Stunned: can't move or take actions or reactions. Automatically fails Strength and Dexterity Saving Throws, and attacks against it have Advantage. |

## Reactions

| Internal id | Name | Description |
|---|---|---|
| `Interrupt_Arcana_Inner_Reaction_Compassion` | Compassion | An ally within [1] took damage. Cast Trust on it. |

## UI passives

Numbered ids, which `dossier_texts.pl` skips as upcast variants; texts read from the same loca.

| Internal id | Name | Description |
|---|---|---|
| `Arcana_Passive_WeaveSurge_2` | Weave Surge: Anticipation | Your Weave Surge can now pour Anticipation. It braids with Joy and Anger, and snaps against Surprise. |
| `Arcana_Passive_WeaveSurge_3` | Weave Surge: Surprise and Sadness | Your Weave Surge can now pour Surprise and Sadness. Opposite emotions now snap into Catharsis. |
| `Arcana_Passive_WeaveSurge_5` | Weave Surge: Disgust and Anger | Your Weave Surge can now pour Disgust and Anger: the whole wheel of emotions is yours. |
| `Arcana_Passive_EmotionalOverload_5` | Emotional Overload II | Emotional Overload now reaches 2 creatures. |
| `Arcana_Passive_EmotionalOverload_9` | Emotional Overload III | Emotional Overload now reaches every enemy within [1] of a point. |
| `Arcana_Passive_DeeperFeelings_4` | Deeper Feelings | Your moods and feelings grow stronger. |
| `Arcana_Passive_DeeperFeelings_8` | Deeper Feelings | Your moods and feelings grow stronger. |
