# Pokemon Gilded — Game Design Document

## 1. Overview

**Engine:** Pokemon Essentials v21.1 (RPG Maker XP / Ruby)
**Genre:** Pokemon-style JRPG
**Setting:** Sornfall — a mountainous festival region built over the Underveil,
a vast ancient cave network.
**Tone:** Pokemon Reborn / Rejuvenation. Mature, emotionally grounded, morally
grey antagonist, bittersweet resolution.
**Target length:** ~65–70 hours (main story ~40 hrs, post-game ~20 hrs,
side content ~10 hrs).

---

## 2. Core Premise

A travelling Carnival run by the charismatic ringmaster **Solenne Marette** has
been harvesting a golden mineral (Gilded) from deep underground. The Gilded was
the active substrate of an ancient regulation system — a grid of 18 Mask nodes
that kept the surface ecosystem and the Underveil in balance. By removing those
nodes (which her Carnival thought were decorative relics), Solenne has been
slowly destabilising both worlds.

**The twist:** the two mysterious phenomena the player encounters — Masks (held
items granting a type overlay in battle) and Veil Forms (underground alternate
Pokemon forms) — are the same system. Masks are the nodes. Veil Forms are Pokemon
re-tuning themselves to the degraded underground field. They're not two mysteries;
they're one.

---

## 3. Story: Four Acts

### Act 1 — Veilmarch (Masques 1–3, Locations 1–10)
The player arrives in Sornfall for the Veilmarch festival. They meet **Cord
Ashveil** (rival), **Prof. Vellan** (starter giver), and **Linas** (Carnival
performer, first ally). First descent into the Underveil at Tessaveil Crossing —
the cave feels wrong, but the player can't articulate why. Carnival chalk
markings appear on every cave signpost. By Allervast, the player discovers the
gilded fountain is contaminated. The Outskirts mining facility is the source.

### Act 2 — Contamination (Masques 4–7, Locations 11–18)
Contamination spreads to Lake Gildmere. **Ashe** (Masque 4) helps trace it.
Linas's belief in Solenne begins fracturing at Ferrenveil. **Maren** (Masque 7)
is an ex-Carnival mine engineer who sealed the deepest route and re-opens it
for the player. Thornspire Village holds ancient civilization records. The
hidden underground community **Deepmere** is frightened — **Dorlan** (Masque 10)
fights the player on sight, believing them to be Carnival agents.

### Act 3 — The Grid (Masques 8–11, Locations 19–26)
The Fungal Gallery's murals, translated by **Verik** (Masque 9), reveal the
truth: the 18 Masks were regulation nodes, not relics. Cord's vision in the
Resonance Chamber. Solenne descends alone, believing she can replace the nodes
herself. Linas goes after her. The player follows.

### Act 4 — Root Veil (Masque 12, Locations 26–27)
Cord waits at The Ascent entrance. Masque 12 battle. Three-way effort at the
Root Vein to stabilise the grid alongside Solenne (who is not a boss — she's
been trying to fix it for days). Final battle: the destabilised Root Vein entity
(Aureveil/Vaundral overlap). Bittersweet ending — the system holds, but not at
full capacity. Some areas don't fully recover.

**Ending:** Cord activates 7 of 9 shrine relays. "It's enough. It'll hold."
Whether that's true is left uncertain. Linas stays underground to monitor the
grid. Solenne leaves Sornfall without saying goodbye.

---

## 4. Post-Game

1. **The Unveiled Circuit** — 6 battles covering the remaining 6 types
   (Ghost/Dark/Steel/Ice/Flying/Dragon). Unlocks True Underveil Extension.
2. **True Unveiling cutscene** — triggers after all 6 Unveiled battles.
   The 18-node grid acknowledged for the first time by any living character.
3. **True Underveil Extension** — 5+ extra floors; fully awakened Aureveil +
   Vaundral; revelation about the ancient civilization's end.
4. **Leader Rematches** — all 12 Masques at full 6-Pokemon difficulty.
5. **Veil Archive** — collectible tracker (60+ Veil Forms, 30 Masks,
   25 Carnival Forms, 15 Ancient Forms, 18 Ancient Terminals).
6. **Solenne's Arc** — 4 quiet optional scenes; no clean redemption.
7. **Orret's Certification** — builds a Masque Arena at Tessaveil; 5-battle
   quest; Mask Archive UI reward.
8. **Linas's Tour** — 5 post-game locations; story about rebuilding from
   collapsed belief.
9. **Cord's Silence** — optional shrine conversations; no quest structure.
10. **Mirror Collection** — 12-Pokemon trade quest → Gildveil mythical +
    ancient civilization POV cutscene in The Mirror Galleries.
11. **Resonance Hall** — Battle Tower equivalent; rotating weekly field effect;
    top prize: Solenne's Mask (Tier 3).
12. **Expedition System** — send Pokemon on timed underground expeditions for
    rare items and form-trigger minerals.
13. **Seasonal Carnival Events** — rotating content in Allervast; exclusive
    Carnival Form triggers per in-game season.
14. **Photo Dex** — photograph wild Fakemon for full Dex entries; 30 legendary
    shots tracked.
15. **Relationship Log** — major choices affect Cord/Linas/Orret/Vellan/Solenne;
    unlocks unique post-game scenes.

---

## 5. Characters

### Core
| Character | Role | Notes |
|---|---|---|
| Player | Protagonist | Curious outsider, defined by persistence |
| Cord Ashveil | Rival / Masque 12 (Psychic) | Inherits responsibility he didn't ask for; chooses it anyway |
| Solenne Marette | Antagonist (Fire/Psychic) | Right about freedom; catastrophically wrong about the system |
| Prof. Vellan | Professor/Ally | Empiricist in a philosophical conflict; gives starters |
| Linas | Ally / Unveiled 5 (Flying) | True believer whose turn is slow, messy, and costs her something |
| Ost | Historian | Professionally excited about disasters; runs Veil Archive post-game |
| Elder Ashveil | Cord's grandparent | Dies offscreen Act 3→post-game; her absence defines Cord's ending |

### Masque Leaders
| # | Name | Type | Arc |
|---|------|------|-----|
| 1 | Brisca | Fairy | Solenne's oldest friend; left with full information; never bitter |
| 2 | Halvris | Rock | Knew something was wrong longest; blames himself for staying quiet |
| 3 | Tovi | Normal | Left the Carnival a decade ago; gave testimony no one acted on |
| 4 | Ashe | Grass | Botanist who noticed the Lake contamination first; early Act 2 ally |
| 5 | Sela | Water | Converted grief into action; watching springs recover slowly |
| 6 | Brennu | Fire | Grief comes out as laughter; hand-made one of the masks |
| 7 | Maren | Ground | Ex-Carnival mine engineer; sealed the deep route; re-opens it herself |
| 8 | Callum | Electric | Carnival defector who now powers Thornspire; holds ancient documents |
| 9 | Verik | Bug | Entomologist who decoded the Fungal Gallery murals |
| 10 | Dorlan | Fighting | Deepmere champion; protects her community; misreads the player |
| 11 | Orret | Poison | Ordinary person in an ideological movement; accountability without self-destruction |

### The Unveiled (post-game)
| # | Name | Type | Notes |
|---|------|------|-------|
| U1 | Sera Voss | Ghost | Silent deep guardian; earns respect through battle |
| U2 | Pell | Dark | Ex-Carnival shadow-act performer; first of the ensemble to suspect Solenne |
| U3 | Armont | Steel | Lives in the ruins; gives most Ancient Form lore |
| U4 | Wren | Ice | Summit recluse; opens sub-legendary sky guardian questline |
| U5 | Linas | Flying | Post-game reunion; Carnival disbanded |
| U6 | Hollow Warden | Dragon | Underground sub-legendary; true Unveiled champion |

### Carnival Ensemble (6)
Pell, Dorantha, Viron, Issa, Carren, Morven — all present in Allervast; all
reappear in post-game in different contexts. None are cleanly heroic or villainous.

---

## 6. World: 30 Locations

See `docs/region_map.md` for full location breakdowns with NPC lists.

### Surface (17)
1. Calder Hollow — start town
2. Hollow Pass — first route
3. Tessaveil Crossing — Masque 11 (Orret, optional)
4. Fernway — forest route
5. Mercavell — Masque 1 (Brisca, Fairy)
6. The Caul — haunted ruin, ghost sidequest
7. Saltwater Cliffs — coastal route
8. Droven Shelf — Masque 2 (Halvris, Rock)
9. The Veiled Road — route with Carnival camp event
10. Allervast — Masque 3 (Tovi, Normal), full Carnival, Act 2 climax
11. Allervast Outskirts — hidden mining facility
12. Ashveil Plateau — Cord family sidequest
13. Lake Gildmere — Masque 4 (Ashe, Grass)
14. Ferrenveil — Masques 5+6 (Sela/Water, Brennu/Fire)
15. Ferrenveil Heights — Masque 7 (Maren, Ground)
16. Thornspire Village — Masque 8 (Callum, Electric)
17. The Summit Reaches — extreme weather, sub-legendary encounter

### Underground (13)
18. The Shallow Veil — first cave, Veil Meter introduced
19. Underveil Transit — mining operation evidence
20. The Fungal Gallery — Masque 9 (Verik, Bug), mural lore
21. Gildmere Grotto — underwater cavern, flooding mechanic
22. Deepmere — hidden community, Masque 10 (Dorlan, Fighting)
23. Underveil Deep — ancient city, lore terminals
24. The Resonance Chamber — Act 3 climax, 18 mask niches
25. The Flooded Passages — late-game waterway dungeon
26. The Ascent — vertical dungeon, Masque 12 (Cord, Psychic)
27. The Root Veil — final battle, Root Vein
28. Ancient Threshold — Ancient Form Pokemon only, post-early access
29. The Hollow Warren — Dark sub-legendary domain (post-game)
30. True Underveil Extension — post-game, 5+ floors

---

## 7. Mechanics Summary

See `docs/mask_system.md` for full Mask System spec.
See individual Plugin files for Ruby implementation.

### Mask System
- Masks are held items granting a type overlay in battle.
- 30 Masks: Tier 1 (18 common), Tier 2 (8 rewards/key locations),
  Tier 3 (4 post-game/legendary).
- Mask Fusion: combine two Tier 1 Masks → Tier 2 (unlocked post-Masque 3).

### Veil Forms
- Underground exposure fills a Veil Meter (0–100%) per Pokemon.
- At 100%: Veil Lock — permanent form change in this save file.
- Sealedmask item suppresses Veil Form.
- Veil Pulse ability: +1 Sp.Atk/Sp.Def in Underveil zones.

### Carnival Forms
- 25 forms — surface Pokemon absorbing excess Gilded mineral near Allervast.
- Gold accent palette, enhanced typings. Found post-Act 2.

### Ancient Forms
- 15 forms — pre-civilization geometric variants.
- Only in deepest Underveil and Ancient Threshold.

### Field Effects
- 4 zone effects (automatic by area) + 12 arena effects (Masque arenas).
- See `Plugins/FieldEffects/` for implementation.

### All 18 Types Covered
- Types 1–12: Masque Leaders 1–12.
- Types 13–18: The Unveiled Circuit (Ghost/Dark/Steel/Ice/Flying/Dragon).

---

## 8. Difficulty Modes

| Mode | Changes |
|------|---------|
| Casual | Masks swappable mid-battle; Veil Lock timer +50%; EXP Share on |
| Standard | Default. AI uses coverage and switches. No mid-battle Mask swap. |
| Challenge | Set Mode mandatory; 6-Pokemon leader teams; Veil Lock at 2 encounters; +0.1× damage in Root Zone |
| Nuzlocke-Assist | Toggle on any difficulty; fainted = Resting (unavailable); memorial box |

---

## 9. QoL Features

- Running shoes default on
- Autosave toggle
- Poketch overlay: map, Veil Meter, Mask inventory, active field effect
- EXP Candy from prize exchange
- Held Item Quick-Swap from party screen
- Move deletion and relearning available from Masque 1
- IV/Nature display from game start
- Repel auto-reuse prompt
- Dedicated Mask tab in bag
- Scrollable battle text log
