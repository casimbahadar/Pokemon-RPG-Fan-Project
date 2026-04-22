# Mask System — Technical Reference

## What a Mask does

A Mask is a held item. In battle it applies a **type overlay** on top of the
holder's natural typing. It does three things simultaneously:

1. **STAB bonus** — all moves get +50% power as if the Mask type were a natural
   type (stacks with genuine STAB, so a Fire-type using Fire moves with a
   Warmask gets 2× STAB, not 1.5×).
2. **Defensive overlay** — incoming moves are calculated against a blended
   defensive typing (multiplicative, not additive). A pure Normal-type holding
   a Watermask takes reduced Fire damage but gains a Water weakness.
3. **Passive ability** — each Mask has a unique passive that activates on entry
   or on specific triggers. See Tier tables below.

The Mask does NOT change the holder's displayed type — it overlays it. This
matters for moves and abilities that check the holder's type (e.g., Normalize,
Color Change, Protean).

---

## The 30 Masks

### Tier 1 — Common (18 Masks, one per type)

Dropped by wild Pokemon, sold late-game, found in overworld.

| Mask | Type Overlay | Passive |
|------|-------------|---------|
| Warmask | Fire | Fire moves +10% power |
| Wavemask | Water | Water moves ignore Rain halving |
| Rootmask | Grass | Absorbs Grass-type moves (heals 1/4 HP) |
| Boltmask | Electric | Speed +1 on Electric move hit |
| Icemask | Ice | Resists Freeze status |
| Fistmask | Fighting | Contact moves deal +5% damage |
| Venommask | Poison | Poison-type moves always land (ignores immunity) |
| Earthmask | Ground | Immune to hazard damage on switch-in |
| Wingmask | Flying | Immune to Arena Trap and Spider Web |
| Mindmask | Psychic | Protects from Taunt |
| Bugmask | Bug | Bug moves +10% power vs Psychic/Dark |
| Stonemask | Rock | Sp.Def +1 in Sandstorm |
| Hauntmask | Ghost | Can hit Normal types with Ghost moves |
| Scalemask | Dragon | Dragon moves +10% power |
| Shadowmask | Dark | Immune to Prankster-priority moves |
| Ironmask | Steel | Resists Poison and Burn status |
| Lightmask | Fairy | Fairy moves weaken Dark/Dragon moves on the field |
| Plainmask | Normal | EXP gain +10% |

### Tier 2 — Masque Rewards & Key Locations (8 Masks)

Awarded by Masque Leaders or found in locked chests.

| Mask | Type Overlay | Passive |
|------|-------------|---------|
| **Anchormask** | Psychic | Prevents flinch; holder always moves last in tie-speed situations |
| **Stagefront** | Fairy | Charm/Attract effects apply to both sides of field on entry |
| **Hollow Core** | Ghost | Switches out safely from any trapping effect |
| **Veinmask** | Ground | Rootpulse and Veilstrike gain +15 BP when held |
| **Deepscale** | Dragon | Dragon moves cannot be resisted (but not super-effective boost) |
| **Pyre Face** | Fire | Burns attacker on contact move (20% chance) |
| **Tidecrown** | Water | Summons Rain for 4 turns on battle entry (once per battle) |
| **Ashen Veil** | Grass | Grass moves restore 1/8 HP to holder each turn while active |

### Tier 3 — Post-Game / Legendary (4 Masks)

Not obtainable in main story. Resonance Hall prize, legendary drops, Mirror Collection reward.

| Mask | Type Overlay | Passive |
|------|-------------|---------|
| **Solenne's Mask** | Fire + Psychic dual overlay | +1 to all stats on battle entry (once) |
| **Aureveil Mask** | Psychic + Fairy | Sets Gilded Ground terrain on entry; can't be knocked off |
| **Vaundral Mask** | Ghost + Ground | Sets Deep Veil terrain on entry; can't be knocked off |
| **Root Mask** | All-type (neutral) | Moves never miss; 1.1× all damage; can't be held by opponents |

---

## Mask Fusion

Unlocked post-Masque 3 at the **Mask Exchange** in Allervast.

- Combine two **Tier 1** Masks → one **Tier 2** Mask.
- Recipes are fixed (shown in the Exchange UI).
- Fusion is irreversible — you lose both inputs.
- Some Tier 2 Masks are only obtainable via fusion, not found in the world.

Example fusions:
```
Warmask + Mindmask   → Pyre Face
Wavemask + Earthmask → Veinmask
Hauntmask + Wingmask → Hollow Core
Stonemask + Scalemask → Deepscale
Rootmask + Lightmask → Ashen Veil
Boltmask + Wavemask  → Tidecrown
Stagefront: Lightmask + Plainmask
Anchormask: Mindmask + Ironmask (Tier 2 — also Cord's gift)
```

---

## Difficulty interactions

| Mode | Mask behaviour |
|------|---------------|
| Casual | Can be swapped mid-battle from the bag |
| Standard | Cannot be swapped mid-battle; must choose before battle |
| Challenge | Same as Standard; AI always holds optimal Mask for coverage |
| Nuzlocke-Assist | Same as Standard |

---

## Implementation location

Plugin: `Plugins/MaskSystem/MaskSystem.rb`

Key methods:
- `MaskSystem.overlay_type(pokemon)` — returns the active overlay type symbol
- `MaskSystem.apply_stab(move, user)` — called in damage calculation hook
- `MaskSystem.apply_defense(move, target)` — called in type effectiveness hook
- `MaskSystem.passive_trigger(event, pokemon)` — dispatches passive effects
- `MaskSystem.fuse(mask_a, mask_b)` — returns resulting Tier 2 item symbol or nil

---

## PBS item format for Masks

Each Mask is defined in `PBS/items.txt` with a custom `MASKTYPE` tag that the
plugin reads. Example:

```
[WARMASK]
Name = Warmask
PluralName = Warmaskes
Price = 800
Description = A held item imbued with fire energy. Overlays the Fire type and boosts Fire moves.
Pocket = 8
Use = 0
BattleUse = 4
Tags = MASKTYPE_FIRE,MASKTIER_1
```

The `Tags` field is parsed by `MaskSystem.rb` to determine overlay type and tier.
