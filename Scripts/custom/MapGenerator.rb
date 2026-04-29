# =============================================================================
# MapGenerator.rb — Pokemon Gilded
# =============================================================================
# Run this ONCE from inside RPG Maker XP to generate all 30 maps.
#
# HOW TO RUN:
#   1. Open your project in RPG Maker XP.
#   2. Press F11 to open the Script Editor.
#   3. In any blank script section, type: MapGenerator.generate_all
#   4. Close the Script Editor and press F12 (Play) to execute.
#   5. When the game loads and shows "Maps generated!", close it.
#   6. Your 30 maps now exist in Data/ as MapXXX.rxdata files.
#   7. Open each map in the Map Editor and paint your tiles.
#
# What this creates for each map:
#   - Correct dimensions and tileset assignment
#   - Autoplay BGM from metadata
#   - Warp events at all connection edges
#   - NPC stub events (show "TODO: [NPC name]" until scripted)
#   - Masque arena trigger events (invisible, auto-run on battle start)
#   - Healing spot events for towns
# =============================================================================

module MapGenerator

  # ---------------------------------------------------------------------------
  # Tileset IDs — adjust these to match your RMXP project's tileset database.
  # File → Database → Tilesets in RMXP to find the correct IDs.
  # ---------------------------------------------------------------------------
  TS_TOWN       = 1   # Festival town tiles
  TS_ROUTE      = 2   # Outdoor routes and highlands
  TS_RUINS      = 3   # Ruined structures, The Caul
  TS_COASTAL    = 4   # Cliffs, water, coastal paths
  TS_CAVE       = 5   # Standard cave (Shallow Veil, Transit)
  TS_FUNGAL     = 6   # Bioluminescent cave (Fungal Gallery, Deep)
  TS_ANCIENT    = 7   # Ancient city, Resonance Chamber
  TS_INDUSTRIAL = 8   # Outskirts mining facility
  TS_UNDERWATER = 9   # Gildmere Grotto, Flooded Passages

  # ---------------------------------------------------------------------------
  # Map definitions.
  # id         => map file number (001–030)
  # name       => display name
  # w, h       => dimensions in tiles
  # tileset    => tileset ID constant above
  # bgm        => BGM filename (matches metadata.txt references)
  # outdoor    => true for surface maps
  # heal       => [x, y] position of healing spot (nil if none)
  # connections=> array of { dir:, target:, tx:, ty: }
  #              dir = :n/:s/:e/:w/:d/:u (North/South/East/West/Down/Up)
  #              target = target map number
  #              tx, ty = tile position the player arrives at
  # npcs       => array of { x:, y:, name: } stub NPCs
  # masque     => { x:, y:, leader: } arena trigger position (nil if no masque)
  # ---------------------------------------------------------------------------

  MAP_DEFS = [

    # ── Surface maps ──────────────────────────────────────────────────────────

    { id: 1,  name: "Calder Hollow",        w: 30, h: 20, tileset: TS_TOWN,
      bgm: "bgm_town_calder",   outdoor: true,  heal: [15, 10],
      connections: [
        { dir: :n, target: 2,  tx: 20, ty: 19 },
      ],
      npcs: [
        { x: 10, y: 12, name: "Prof. Vellan" },
        { x: 18, y: 8,  name: "Cord Ashveil" },
        { x: 5,  y: 15, name: "Shrine Keeper" },
        { x: 22, y: 14, name: "Villager A" },
        { x: 8,  y: 7,  name: "Villager B" },
      ],
      masque: nil },

    { id: 2,  name: "Hollow Pass",          w: 40, h: 15, tileset: TS_ROUTE,
      bgm: "bgm_route_surface", outdoor: true,  heal: nil,
      connections: [
        { dir: :s, target: 1,  tx: 20, ty: 1  },
        { dir: :n, target: 3,  tx: 20, ty: 13 },
      ],
      npcs: [
        { x: 15, y: 7,  name: "Hiker Tand" },
        { x: 28, y: 4,  name: "Ranger Ossel" },
        { x: 8,  y: 10, name: "Youngster" },
      ],
      masque: nil },

    { id: 3,  name: "Tessaveil Crossing",   w: 30, h: 20, tileset: TS_ROUTE,
      bgm: "bgm_town_tessaveil", outdoor: true,  heal: nil,
      connections: [
        { dir: :s, target: 2,  tx: 20, ty: 1  },
        { dir: :e, target: 4,  tx: 1,  ty: 10 },
        { dir: :d, target: 18, tx: 15, ty: 5  },
      ],
      npcs: [
        { x: 15, y: 10, name: "Orret" },
        { x: 22, y: 14, name: "Ferry Worker Dels" },
        { x: 8,  y: 5,  name: "Traveller" },
      ],
      masque: { x: 14, y: 16, leader: "Orret" } },

    { id: 4,  name: "Fernway",              w: 50, h: 15, tileset: TS_ROUTE,
      bgm: "bgm_route_forest",  outdoor: true,  heal: nil,
      connections: [
        { dir: :w, target: 3,  tx: 48, ty: 7  },
        { dir: :e, target: 5,  tx: 1,  ty: 12 },
      ],
      npcs: [
        { x: 20, y: 7,  name: "Linas" },
        { x: 35, y: 5,  name: "Carnival Scout Issa" },
        { x: 10, y: 10, name: "Hiker" },
        { x: 42, y: 9,  name: "Lass" },
      ],
      masque: nil },

    { id: 5,  name: "Mercavell",            w: 35, h: 25, tileset: TS_TOWN,
      bgm: "bgm_town_carnival", outdoor: true,  heal: [17, 12],
      connections: [
        { dir: :w, target: 4,  tx: 48, ty: 12 },
        { dir: :e, target: 6,  tx: 1,  ty: 12 },
        { dir: :n, target: 7,  tx: 22, ty: 13 },
      ],
      npcs: [
        { x: 17, y: 8,  name: "Brisca" },
        { x: 10, y: 15, name: "Mask Merchant Perel" },
        { x: 25, y: 18, name: "Carnival Poster NPC" },
        { x: 5,  y: 10, name: "Townsperson A" },
        { x: 28, y: 10, name: "Townsperson B" },
        { x: 20, y: 20, name: "Mask Exchange Preview NPC" },
      ],
      masque: { x: 17, y: 5, leader: "Brisca" } },

    { id: 6,  name: "The Caul",             w: 25, h: 20, tileset: TS_RUINS,
      bgm: "bgm_wild_ghost",    outdoor: true,  heal: nil,
      connections: [
        { dir: :w, target: 5,  tx: 33, ty: 12 },
      ],
      npcs: [
        { x: 12, y: 10, name: "Mourning Performer" },
        { x: 20, y: 5,  name: "Historian Ost" },
        { x: 6,  y: 15, name: "Ghost NPC" },
      ],
      masque: nil },

    { id: 7,  name: "Saltwater Cliffs",     w: 45, h: 15, tileset: TS_COASTAL,
      bgm: "bgm_route_coastal", outdoor: true,  heal: nil,
      connections: [
        { dir: :s, target: 5,  tx: 22, ty: 1  },
        { dir: :n, target: 8,  tx: 22, ty: 13 },
      ],
      npcs: [
        { x: 15, y: 7,  name: "Sailor Carren" },
        { x: 30, y: 10, name: "Fisherman A" },
        { x: 38, y: 5,  name: "Fisherman B" },
        { x: 8,  y: 3,  name: "Swimmer" },
      ],
      masque: nil },

    { id: 8,  name: "Droven Shelf",         w: 30, h: 25, tileset: TS_TOWN,
      bgm: "bgm_town_droven",   outdoor: true,  heal: [15, 12],
      connections: [
        { dir: :s, target: 7,  tx: 22, ty: 1  },
        { dir: :e, target: 9,  tx: 1,  ty: 12 },
      ],
      npcs: [
        { x: 12, y: 8,  name: "Halvris" },
        { x: 20, y: 15, name: "Historian Ost" },
        { x: 5,  y: 18, name: "Archive Librarian" },
        { x: 25, y: 10, name: "Cliff Dweller A" },
        { x: 8,  y: 20, name: "Cliff Dweller B" },
      ],
      masque: { x: 12, y: 5, leader: "Halvris" } },

    { id: 9,  name: "The Veiled Road",      w: 55, h: 15, tileset: TS_ROUTE,
      bgm: "bgm_route_veiled",  outdoor: true,  heal: nil,
      connections: [
        { dir: :w, target: 8,  tx: 53, ty: 7  },
        { dir: :e, target: 10, tx: 1,  ty: 20 },
      ],
      npcs: [
        { x: 25, y: 7,  name: "Linas" },
        { x: 38, y: 5,  name: "Carnival Enforcer Viron" },
        { x: 15, y: 10, name: "Camp Cook NPC" },
        { x: 45, y: 9,  name: "Youngster" },
        { x: 8,  y: 4,  name: "Hiker" },
      ],
      masque: nil },

    { id: 10, name: "Allervast",            w: 50, h: 40, tileset: TS_TOWN,
      bgm: "bgm_town_carnival", outdoor: true,  heal: [25, 20],
      connections: [
        { dir: :w, target: 9,  tx: 53, ty: 20 },
        { dir: :e, target: 11, tx: 1,  ty: 20 },
        { dir: :n, target: 12, tx: 25, ty: 38 },
        { dir: :s, target: 13, tx: 25, ty: 1  },
      ],
      npcs: [
        { x: 25, y: 15, name: "Tovi" },
        { x: 15, y: 25, name: "Solenne" },
        { x: 35, y: 20, name: "Linas" },
        { x: 20, y: 30, name: "Mask Exchange Operator Pell" },
        { x: 10, y: 18, name: "Carnival Ensemble Dorantha" },
        { x: 40, y: 18, name: "Carnival Ensemble Viron" },
        { x: 25, y: 35, name: "Carnival Ensemble Issa" },
        { x: 12, y: 35, name: "Carnival Ensemble Carren" },
        { x: 38, y: 35, name: "Carnival Ensemble Morven" },
        { x: 5,  y: 20, name: "Allervast Resident A" },
        { x: 45, y: 25, name: "Allervast Resident B" },
        { x: 25, y: 8,  name: "Gilded Fountain" },
      ],
      masque: { x: 25, y: 12, leader: "Tovi" } },

    { id: 11, name: "Allervast Outskirts",  w: 35, h: 25, tileset: TS_INDUSTRIAL,
      bgm: "bgm_industrial",    outdoor: true,  heal: nil,
      connections: [
        { dir: :w, target: 10, tx: 48, ty: 20 },
      ],
      npcs: [
        { x: 17, y: 12, name: "Carnival Admin Dorantha" },
        { x: 10, y: 18, name: "Mine Foreman NPC" },
        { x: 25, y: 8,  name: "Mining Worker A" },
        { x: 8,  y: 8,  name: "Mining Worker B" },
      ],
      masque: nil },

    { id: 12, name: "Ashveil Plateau",      w: 40, h: 30, tileset: TS_ROUTE,
      bgm: "bgm_ashveil",       outdoor: true,  heal: nil,
      connections: [
        { dir: :s, target: 10, tx: 25, ty: 1  },
      ],
      npcs: [
        { x: 20, y: 15, name: "Elder Ashveil" },
        { x: 30, y: 10, name: "Shrine Keeper Nara" },
        { x: 10, y: 20, name: "Cord Ashveil" },
        { x: 35, y: 22, name: "Pilgrim" },
      ],
      masque: nil },

    { id: 13, name: "Lake Gildmere",        w: 45, h: 35, tileset: TS_COASTAL,
      bgm: "bgm_lake_gildmere", outdoor: true,  heal: [22, 17],
      connections: [
        { dir: :n, target: 10, tx: 25, ty: 38 },
        { dir: :e, target: 14, tx: 1,  ty: 17 },
        { dir: :d, target: 21, tx: 15, ty: 12 },
      ],
      npcs: [
        { x: 22, y: 10, name: "Ashe" },
        { x: 35, y: 20, name: "Lake Ranger Solla" },
        { x: 10, y: 25, name: "Carnival Race Official" },
        { x: 30, y: 8,  name: "Fisherman" },
        { x: 5,  y: 15, name: "Botanist" },
      ],
      masque: { x: 22, y: 7, leader: "Ashe" } },

    { id: 14, name: "Ferrenveil",           w: 35, h: 25, tileset: TS_TOWN,
      bgm: "bgm_town_ferrenveil", outdoor: true, heal: [17, 12],
      connections: [
        { dir: :w, target: 13, tx: 43, ty: 17 },
        { dir: :n, target: 15, tx: 17, ty: 23 },
        { dir: :d, target: 25, tx: 15, ty: 10 },
      ],
      npcs: [
        { x: 10, y: 10, name: "Sela" },
        { x: 24, y: 10, name: "Brennu" },
        { x: 17, y: 18, name: "Linas" },
        { x: 5,  y: 18, name: "Hot Spring Attendant" },
        { x: 30, y: 18, name: "Ferrenveil Resident" },
        { x: 17, y: 5,  name: "Veil Rift Marker" },
      ],
      masque: { x: 10, y: 7,  leader: "Sela"   } },

    { id: 15, name: "Ferrenveil Heights",   w: 35, h: 20, tileset: TS_ROUTE,
      bgm: "bgm_route_heights", outdoor: true,  heal: nil,
      connections: [
        { dir: :s, target: 14, tx: 17, ty: 1  },
        { dir: :e, target: 16, tx: 1,  ty: 10 },
      ],
      npcs: [
        { x: 20, y: 10, name: "Maren" },
        { x: 30, y: 5,  name: "Mine Surveyor NPC" },
        { x: 8,  y: 15, name: "Climber" },
      ],
      masque: { x: 20, y: 7, leader: "Maren" } },

    { id: 16, name: "Thornspire Village",   w: 30, h: 20, tileset: TS_TOWN,
      bgm: "bgm_town_thornspire", outdoor: true, heal: [15, 10],
      connections: [
        { dir: :w, target: 15, tx: 33, ty: 10 },
        { dir: :n, target: 17, tx: 15, ty: 18 },
      ],
      npcs: [
        { x: 15, y: 8,  name: "Callum" },
        { x: 22, y: 14, name: "Village Elder Renne" },
        { x: 8,  y: 14, name: "Historian Ost" },
        { x: 5,  y: 5,  name: "Thornspire Villager A" },
        { x: 25, y: 5,  name: "Thornspire Villager B" },
      ],
      masque: { x: 15, y: 5, leader: "Callum" } },

    { id: 17, name: "The Summit Reaches",   w: 40, h: 30, tileset: TS_ROUTE,
      bgm: "bgm_summit",        outdoor: true,  heal: nil,
      connections: [
        { dir: :s, target: 16, tx: 15, ty: 1  },
        { dir: :d, target: 29, tx: 20, ty: 15 },
      ],
      npcs: [
        { x: 20, y: 15, name: "Cord Ashveil" },
        { x: 30, y: 8,  name: "Summit Hermit Wren" },
        { x: 10, y: 22, name: "Mountain Climber" },
      ],
      masque: nil },

    # ── Underground maps ──────────────────────────────────────────────────────

    { id: 18, name: "The Shallow Veil",     w: 30, h: 20, tileset: TS_CAVE,
      bgm: "bgm_cave_shallow",  outdoor: false, heal: nil,
      connections: [
        { dir: :u, target: 3,  tx: 15, ty: 18 },
        { dir: :s, target: 19, tx: 15, ty: 1  },
      ],
      npcs: [
        { x: 10, y: 5,  name: "Deepmere Scout Edren" },
        { x: 20, y: 12, name: "Veil Meter Tutorial Marker" },
      ],
      masque: nil },

    { id: 19, name: "Underveil Transit",    w: 50, h: 15, tileset: TS_CAVE,
      bgm: "bgm_cave_transit",  outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 18, tx: 15, ty: 13 },
        { dir: :s, target: 20, tx: 25, ty: 1  },
      ],
      npcs: [
        { x: 25, y: 7,  name: "Carnival Manifest Poster" },
        { x: 40, y: 5,  name: "Abandoned Equipment" },
        { x: 10, y: 10, name: "Deepmere Scout" },
      ],
      masque: nil },

    { id: 20, name: "The Fungal Gallery",   w: 40, h: 30, tileset: TS_FUNGAL,
      bgm: "bgm_cave_fungal",   outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 19, tx: 25, ty: 28 },
        { dir: :e, target: 22, tx: 1,  ty: 15 },
      ],
      npcs: [
        { x: 20, y: 15, name: "Verik" },
        { x: 30, y: 8,  name: "Mural Archivist Selm" },
        { x: 10, y: 22, name: "Mural Terminal A" },
        { x: 25, y: 22, name: "Mural Terminal B" },
        { x: 35, y: 22, name: "Mural Terminal C" },
      ],
      masque: { x: 20, y: 12, leader: "Verik" } },

    { id: 21, name: "Gildmere Grotto",      w: 30, h: 25, tileset: TS_UNDERWATER,
      bgm: "bgm_cave_underwater", outdoor: false, heal: nil,
      connections: [
        { dir: :u, target: 13, tx: 22, ty: 30 },
      ],
      npcs: [
        { x: 15, y: 12, name: "Gilded Vein Marker" },
        { x: 8,  y: 18, name: "Underwater Researcher" },
      ],
      masque: nil },

    { id: 22, name: "Deepmere",             w: 35, h: 25, tileset: TS_TOWN,
      bgm: "bgm_cave_deepmere", outdoor: false, heal: [17, 12],
      connections: [
        { dir: :w, target: 20, tx: 38, ty: 15 },
        { dir: :s, target: 23, tx: 17, ty: 1  },
      ],
      npcs: [
        { x: 17, y: 10, name: "Dorlan" },
        { x: 25, y: 18, name: "Community Elder Haes" },
        { x: 8,  y: 18, name: "Underground Market Vendor A" },
        { x: 28, y: 8,  name: "Underground Market Vendor B" },
        { x: 5,  y: 12, name: "Deepmere Resider A" },
        { x: 30, y: 15, name: "Deepmere Resider B" },
        { x: 17, y: 22, name: "Expedition Coordinator" },
      ],
      masque: { x: 17, y: 7, leader: "Dorlan" } },

    { id: 23, name: "Underveil Deep",       w: 50, h: 40, tileset: TS_ANCIENT,
      bgm: "bgm_wild_ancient",  outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 22, tx: 17, ty: 23 },
        { dir: :s, target: 24, tx: 25, ty: 1  },
        { dir: :e, target: 28, tx: 1,  ty: 20 },
      ],
      npcs: [
        { x: 10, y: 10, name: "Lore Terminal A" },
        { x: 25, y: 10, name: "Lore Terminal B" },
        { x: 40, y: 10, name: "Lore Terminal C" },
        { x: 10, y: 25, name: "Lore Terminal D" },
        { x: 25, y: 25, name: "Lore Terminal E" },
        { x: 40, y: 25, name: "Lore Terminal F" },
        { x: 25, y: 18, name: "Solenne Camp Remnant" },
      ],
      masque: nil },

    { id: 24, name: "The Resonance Chamber", w: 25, h: 20, tileset: TS_ANCIENT,
      bgm: "bgm_resonance",     outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 23, tx: 25, ty: 38 },
        { dir: :e, target: 25, tx: 1,  ty: 10 },
      ],
      npcs: [
        { x: 12, y: 10, name: "Cord Ashveil" },
        { x: 12, y: 5,  name: "Mask Niche Trigger" },
      ],
      masque: nil },

    { id: 25, name: "The Flooded Passages", w: 45, h: 20, tileset: TS_UNDERWATER,
      bgm: "bgm_cave_flooded",  outdoor: false, heal: nil,
      connections: [
        { dir: :w, target: 24, tx: 43, ty: 10 },
        { dir: :e, target: 26, tx: 1,  ty: 10 },
        { dir: :u, target: 14, tx: 17, ty: 22 },
      ],
      npcs: [
        { x: 22, y: 10, name: "Gilded Runoff Marker" },
        { x: 10, y: 5,  name: "Mine Surveyor Note" },
      ],
      masque: nil },

    { id: 26, name: "The Ascent",           w: 20, h: 50, tileset: TS_ANCIENT,
      bgm: "bgm_ascent",        outdoor: false, heal: nil,
      connections: [
        { dir: :w, target: 25, tx: 43, ty: 10 },
        { dir: :s, target: 27, tx: 10, ty: 1  },
      ],
      npcs: [
        { x: 10, y: 45, name: "Cord Ashveil" },
        { x: 5,  y: 25, name: "Shrine Relay A" },
        { x: 15, y: 25, name: "Shrine Relay B" },
      ],
      masque: { x: 10, y: 42, leader: "Cord" } },

    { id: 27, name: "The Root Veil",        w: 30, h: 25, tileset: TS_ANCIENT,
      bgm: "bgm_rootveil",      outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 26, tx: 10, ty: 48 },
        { dir: :s, target: 29, tx: 15, ty: 1  },
      ],
      npcs: [
        { x: 15, y: 12, name: "Solenne Marette" },
        { x: 15, y: 8,  name: "Root Vein Entity Trigger" },
        { x: 8,  y: 18, name: "Linas" },
      ],
      masque: nil },

    { id: 28, name: "Ancient Threshold",    w: 25, h: 20, tileset: TS_ANCIENT,
      bgm: "bgm_ancient",       outdoor: false, heal: nil,
      connections: [
        { dir: :w, target: 23, tx: 48, ty: 20 },
      ],
      npcs: [
        { x: 12, y: 10, name: "Armont" },
        { x: 20, y: 5,  name: "Ancient Artifact A" },
        { x: 5,  y: 5,  name: "Ancient Artifact B" },
        { x: 12, y: 18, name: "Ancient Form Tutorial Marker" },
      ],
      masque: nil },

    { id: 29, name: "The Hollow Warren",    w: 40, h: 30, tileset: TS_CAVE,
      bgm: "bgm_hollow_warren", outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 27, tx: 15, ty: 23 },
        { dir: :u, target: 17, tx: 20, ty: 27 },
        { dir: :s, target: 30, tx: 20, ty: 1  },
      ],
      npcs: [
        { x: 5,  y: 15, name: "Pell" },
        { x: 20, y: 22, name: "Hollow Warren Marker" },
        { x: 35, y: 10, name: "Dark Cave Researcher" },
      ],
      masque: nil },

    { id: 30, name: "True Underveil Extension", w: 40, h: 35, tileset: TS_ANCIENT,
      bgm: "bgm_true_underveil", outdoor: false, heal: nil,
      connections: [
        { dir: :n, target: 29, tx: 20, ty: 28 },
      ],
      npcs: [
        { x: 10, y: 8,  name: "Ancient Terminal 1" },
        { x: 20, y: 8,  name: "Ancient Terminal 2" },
        { x: 30, y: 8,  name: "Ancient Terminal 3" },
        { x: 10, y: 20, name: "Ancient Terminal 4" },
        { x: 20, y: 20, name: "Ancient Terminal 5" },
        { x: 20, y: 30, name: "Sera Voss" },
        { x: 30, y: 22, name: "Aureveil Trigger" },
        { x: 10, y: 22, name: "Vaundral Trigger" },
      ],
      masque: nil },

  ].freeze

  # ---------------------------------------------------------------------------
  # Entry point — run this to generate everything.
  # ---------------------------------------------------------------------------

  def self.generate_all
    print "Pokemon Gilded — Map Generator\n"
    print "Generating #{MAP_DEFS.length} maps...\n"

    MAP_DEFS.each_with_index do |defn, i|
      generate_map(defn)
      print "  [#{i + 1}/#{MAP_DEFS.length}] Map #{defn[:id].to_s.rjust(3, '0')} — #{defn[:name]}\n"
    end

    generate_map_infos
    print "Done. Open RPG Maker XP and paint your tiles!\n"
    pbMessage("All 30 maps generated successfully! Check the Map Editor.") rescue nil
  end

  # ---------------------------------------------------------------------------
  # Generate a single map and write it to Data/MapXXX.rxdata
  # ---------------------------------------------------------------------------

  def self.generate_map(defn)
    map           = RPG::Map.new(defn[:w], defn[:h])
    map.tileset_id = defn[:tileset]
    map.encounter_step = 30

    if defn[:bgm] && defn[:bgm] != ""
      map.autoplay_bgm = true
      map.bgm          = RPG::AudioFile.new(defn[:bgm], 100, 100)
    end

    # Fill layer 0 with a neutral floor tile (tile ID 384 = first real tile).
    # Adjust per tileset after opening in the Map Editor.
    (0...defn[:h]).each do |y|
      (0...defn[:w]).each do |x|
        map.data[x, y, 0] = 384
      end
    end

    event_id = 1

    # ── Warp events ──────────────────────────────────────────────────────────
    (defn[:connections] || []).each do |conn|
      wx, wy = warp_position(conn[:dir], defn[:w], defn[:h])
      ev = make_warp_event(event_id, wx, wy, conn[:target], conn[:tx], conn[:ty])
      map.events[event_id] = ev
      event_id += 1
    end

    # ── Healing spot ─────────────────────────────────────────────────────────
    if defn[:heal]
      hx, hy = defn[:heal]
      map.events[event_id] = make_heal_event(event_id, hx, hy)
      event_id += 1
    end

    # ── NPC stubs ────────────────────────────────────────────────────────────
    (defn[:npcs] || []).each do |npc|
      map.events[event_id] = make_npc_stub(event_id, npc[:x], npc[:y], npc[:name])
      event_id += 1
    end

    # ── Masque arena trigger ──────────────────────────────────────────────────
    if defn[:masque]
      mx, my, leader = defn[:masque][:x], defn[:masque][:y], defn[:masque][:leader]
      map.events[event_id] = make_masque_trigger(event_id, mx, my, leader)
      event_id += 1
    end

    filename = "Data/Map#{defn[:id].to_s.rjust(3, '0')}.rxdata"
    File.open(filename, "wb") { |f| Marshal.dump(map, f) }
  end

  # ---------------------------------------------------------------------------
  # Generate MapInfos.rxdata — the map tree shown in RMXP's left panel.
  # ---------------------------------------------------------------------------

  def self.generate_map_infos
    infos       = {}
    surface_ids = (1..17).to_a
    under_ids   = (18..30).to_a

    MAP_DEFS.each_with_index do |defn, i|
      info            = RPG::MapInfo.new
      info.name       = defn[:name]
      info.parent_id  = 0
      info.order      = i
      info.expanded   = false
      info.scroll_x   = 0
      info.scroll_y   = 0
      infos[defn[:id]] = info
    end

    File.open("Data/MapInfos.rxdata", "wb") { |f| Marshal.dump(infos, f) }
  end

  # ---------------------------------------------------------------------------
  # Event factory methods
  # ---------------------------------------------------------------------------

  def self.warp_position(dir, w, h)
    case dir
    when :n then [w / 2, 0]
    when :s then [w / 2, h - 1]
    when :e then [w - 1, h / 2]
    when :w then [0,     h / 2]
    when :d then [w / 2, h / 2]   # descent point — centre by default
    when :u then [w / 2, h - 2]   # ascent point — near south edge
    else         [w / 2, h / 2]
    end
  end

  def self.make_warp_event(id, x, y, target_map, tx, ty)
    ev       = RPG::Event.new(x, y)
    ev.id    = id
    ev.name  = "Warp→#{target_map}"
    page     = RPG::Event::Page.new
    page.trigger = 1  # Player Touch
    page.priority_type = 0
    page.list = [
      RPG::EventCommand.new(201, 0, [0, target_map, tx, ty, 2]),
      RPG::EventCommand.new(0)
    ]
    ev.pages = [page]
    ev
  end

  def self.make_heal_event(id, x, y)
    ev      = RPG::Event.new(x, y)
    ev.id   = id
    ev.name = "HealingSpot"
    page    = RPG::Event::Page.new
    page.trigger = 0  # Action Button
    page.list = [
      # Calls PE's built-in healing method
      RPG::EventCommand.new(355, 0, ["pbHealAll"]),
      RPG::EventCommand.new(101, 0, ["", 0, 0, 2]),
      RPG::EventCommand.new(401, 0, ["Your Pokemon were healed."]),
      RPG::EventCommand.new(0)
    ]
    ev.pages = [page]
    ev
  end

  def self.make_npc_stub(id, x, y, name)
    ev      = RPG::Event.new(x, y)
    ev.id   = id
    ev.name = name
    page    = RPG::Event::Page.new
    page.trigger = 0  # Action Button
    page.move_speed = 3
    page.list = [
      # Calls the NPC dialogue method defined in NPCDialogue.rb.
      # If not yet scripted, falls back to a TODO message.
      RPG::EventCommand.new(355, 0, [
        "pbNPCDialogue(\"#{name}\") rescue pbMessage(\"[TODO: #{name}]\")"
      ]),
      RPG::EventCommand.new(0)
    ]
    ev.pages = [page]
    ev
  end

  def self.make_masque_trigger(id, x, y, leader)
    ev      = RPG::Event.new(x, y)
    ev.id   = id
    ev.name = "Masque:#{leader}"
    page    = RPG::Event::Page.new
    page.trigger = 0  # Action Button
    page.list = [
      RPG::EventCommand.new(355, 0, ["pbMasqueBattle(\"#{leader}\")"]),
      RPG::EventCommand.new(0)
    ]
    ev.pages = [page]
    ev
  end

end
