# Pokemon Gilded

A fan-made Pokemon RPG set in **Sornfall** — a mountainous festival region built over
a vast ancient cave network called the Underveil.

Built on **Pokemon Essentials v21.1** (RPG Maker XP).

---

## Story summary

A travelling Carnival run by the charismatic Solenne has been harvesting an
energy-rich mineral from deep underground — not knowing it was regulating the
balance between the surface ecosystem and the Underveil below. Two strange
phenomena — Masks (type-overlay items) and Veil Forms (underground alternate
Pokemon forms) — turn out to be the same ancient system, breaking apart.

**Tone:** Pokemon Reborn / Rejuvenation. Mature, morally grey, bittersweet.

---

## Features

| Feature | Description |
|---|---|
| **Mask System** | Hold a Mask item to gain a type overlay in battle — extra STAB, layered defense, unique passive. 30 Masks, 3 tiers. |
| **Veil Forms** | Underground exposure transforms Pokemon. Veil Meter (0–100%) tracked on party screen. Full = Veil Lock. |
| **Carnival Forms** | 25 surface forms shaped by Gilded mineral energy. Gold-accent aesthetics. |
| **Ancient Forms** | 15 pre-civilization geometric variants, found only deep underground. |
| **18-type coverage** | All 18 types appear in major battles: 12 Masque Leaders + 6 Unveiled post-game circuit. |
| **200+ Fakemon** | Sornfall-native species outnumber existing Pokemon. |
| **30 locations** | 17 surface + 13 underground. Every area has story involvement. |
| **~65–70 hrs** | Main story ~40 hrs; post-game ~20 hrs; side content ~10 hrs. |
| **4 difficulty modes** | Casual / Standard / Challenge / Nuzlocke-Assist. |

---

## Setup

### Requirements

- RPG Maker XP (any version — free on Steam)
- Pokemon Essentials v21.1 ([pokemonessentials.fandom.com](https://pokemonessentials.fandom.com))

### Steps

1. Install RPG Maker XP.
2. Download and extract Pokemon Essentials v21.1 into a folder (e.g. `PE_Base/`).
3. Clone this repo into the same folder so it overlays the base project:
   ```
   git clone https://github.com/casimbahadar/pokemon-rpg-fan-project.git PE_Base
   ```
4. Open `Game.rxproj` in RPG Maker XP.
5. Press **F12** or click **Play** — Essentials will compile PBS files on first launch.
6. If compilation errors appear, check the `PBS/` files listed in the error and
   compare them against the format notes in `docs/GDD.md`.

### Plugin installation

The four plugins in `Plugins/` are self-contained Ruby files. Pokemon Essentials
v21.1 auto-loads everything inside `Plugins/` on startup — no extra steps needed.

Plugins:
- `Plugins/MaskSystem/` — type overlay mechanic
- `Plugins/VeilForms/` — Veil Form transformations and Veil Lock timer
- `Plugins/FieldEffects/` — zone and arena field effects
- `Plugins/QoL/` — Poketch overlay, Veil Meter UI, bag improvements

---

## Repo structure

```
Pokemon-RPG-Fan-Project/
├── .gitignore
├── README.md
├── docs/
│   ├── GDD.md              Full game design document
│   ├── pokemon_roster.md   Complete Pokemon + Fakemon roster
│   ├── mask_system.md      Mask mechanic technical reference
│   └── region_map.md       All 30 locations with NPC and event lists
├── PBS/                    Pokemon Essentials data files (human-readable)
│   ├── pokemon.txt         Starters, Fakemon, Veil/Carnival/Ancient forms
│   ├── moves.txt           Custom moves
│   ├── items.txt           Masks as held items
│   ├── abilities.txt       Custom abilities
│   ├── trainers.txt        Masque Leaders, Unveiled, rivals, ensemble
│   ├── trainer_types.txt
│   ├── metadata.txt
│   ├── type_chart.txt
│   ├── encounters.txt
│   ├── tm.txt
│   ├── townmap.txt         All 30 locations registered
│   ├── connections.txt     Map exit connections
│   └── ribbons.txt
└── Plugins/
    ├── MaskSystem/
    ├── VeilForms/
    ├── FieldEffects/
    └── QoL/
```

---

## Region: Sornfall at a glance

```
SURFACE (17 areas)                 UNDERGROUND (13 areas)
──────────────────                 ─────────────────────
Calder Hollow (start)              The Shallow Veil
  │ Hollow Pass                      │ Underveil Transit
Tessaveil Crossing ──────────────── ──┘
  │ Fernway                        The Fungal Gallery  [Masque 9]
Mercavell [Masque 1]               Gildmere Grotto
  │ The Caul (ruin)                Deepmere (hidden) [Masque 10]
  │ Saltwater Cliffs               Underveil Deep
Droven Shelf [Masque 2]            The Resonance Chamber
  │ The Veiled Road                The Flooded Passages
Allervast [Masque 3]               The Ascent ──── [Masque 12]
  │ Allervast Outskirts            The Root Veil (endgame)
  │ Ashveil Plateau                Ancient Threshold (post)
Lake Gildmere [Masque 4]           The Hollow Warren (post)
Ferrenveil [Masques 5+6]           True Underveil Ext. (post)
  │ Ferrenveil Heights [Masque 7]
Thornspire Village [Masque 8]
The Summit Reaches
```

---

## Masques (replaces Gyms)

| # | Leader | Type | Location |
|---|--------|------|----------|
| 1 | Brisca | Fairy | Mercavell |
| 2 | Halvris | Rock | Droven Shelf |
| 3 | Tovi | Normal | Allervast |
| 4 | Ashe | Grass | Lake Gildmere |
| 5 | Sela | Water | Ferrenveil |
| 6 | Brennu | Fire | Ferrenveil |
| 7 | Maren | Ground | Ferrenveil Heights |
| 8 | Callum | Electric | Thornspire Village |
| 9 | Verik | Bug | The Fungal Gallery |
| 10 | Dorlan | Fighting | Deepmere |
| 11 | Orret | Poison | Tessaveil Crossing (optional) |
| 12 | Cord | Psychic | The Ascent |

Post-game **Unveiled Circuit** covers the remaining 6 types:
Ghost (Sera Voss), Dark (Pell), Steel (Armont), Ice (Wren), Flying (Linas), Dragon (Hollow Warden).

---

## Contributing

This is a personal fan project. Issues and discussion welcome; pull requests
accepted for PBS data corrections and plugin bug fixes.
