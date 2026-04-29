# =============================================================================
# 00_GameSwitches.rb — Pokemon Gilded
# =============================================================================
# Named constants for every game switch and variable used across all scripts.
# Loaded first (00_ prefix) so all other scripts can reference these freely.
#
# Switches: true/false story flags.
# Variables: integer values (relationship scores, counters, etc.).
# =============================================================================

module GS  # Game Switches — use as GS::ACT1_COMPLETE etc.

  # ── Story progression ───────────────────────────────────────────────────────
  GAME_STARTED          = 1   # Set after starter selection
  ACT1_COMPLETE         = 2   # Set after Outskirts revelation
  ACT2_COMPLETE         = 3   # Set after Deepmere / Dorlan scene
  ACT3_COMPLETE         = 4   # Set after Resonance Chamber vision
  ACT4_COMPLETE         = 5   # Set after Root Vein stabilised
  POSTGAME_UNLOCKED     = 6   # Set after credits roll

  # ── Masque seals earned ─────────────────────────────────────────────────────
  SEAL_BRISCA           = 10  # Masque 1 — Fairy
  SEAL_HALVRIS          = 11  # Masque 2 — Rock
  SEAL_TOVI             = 12  # Masque 3 — Normal
  SEAL_ASHE             = 13  # Masque 4 — Grass
  SEAL_SELA             = 14  # Masque 5 — Water
  SEAL_BRENNU           = 15  # Masque 6 — Fire
  SEAL_MAREN            = 16  # Masque 7 — Ground
  SEAL_CALLUM           = 17  # Masque 8 — Electric
  SEAL_VERIK            = 18  # Masque 9 — Bug
  SEAL_DORLAN           = 19  # Masque 10 — Fighting
  SEAL_ORRET            = 20  # Masque 11 — Poison (optional)
  SEAL_CORD             = 21  # Masque 12 — Psychic

  # ── Unveiled Circuit completed ──────────────────────────────────────────────
  UNVEILED_SERAVOSS     = 30  # U1 — Ghost
  UNVEILED_PELL         = 31  # U2 — Dark
  UNVEILED_ARMONT       = 32  # U3 — Steel
  UNVEILED_WREN         = 33  # U4 — Ice
  UNVEILED_LINAS        = 34  # U5 — Flying
  UNVEILED_HOLLOWWARDEN = 35  # U6 — Dragon
  UNVEILED_ALL_DONE     = 36  # All 6 complete — True Unveiling cutscene trigger

  # ── Key story flags ─────────────────────────────────────────────────────────
  MET_CORD              = 40
  MET_LINAS             = 41
  MET_VELLAN            = 42
  MET_SOLENNE           = 43
  MET_ORRET             = 44
  MET_OST               = 45

  CORD_BATTLE_1         = 50  # Calder Hollow first battle done
  CORD_BATTLE_2         = 51  # Fernway battle done
  CORD_BATTLE_3         = 52  # Ashveil Plateau battle done (optional)
  CORD_BATTLE_4         = 53  # Allervast Outskirts battle done

  LINAS_MEET_FERNWAY    = 60  # First Linas meeting
  LINAS_VEILED_ROAD     = 61  # Linas on The Veiled Road
  LINAS_FRACTURE        = 62  # Linas belief fractures at Ferrenveil
  LINAS_GOES_UNDER      = 63  # Linas follows Solenne underground

  SOLENNE_MET_ALLERVAST = 70  # First Solenne meeting
  SOLENNE_DESCENDS      = 71  # Solenne goes underground alone
  SOLENNE_FOUND         = 72  # Found at Root Vein

  OUTSKIRTS_REVEALED    = 80  # Outskirts mining facility discovered
  DEEPMERE_FOUND        = 81  # Deepmere community discovered
  FUNGAL_MURAL_READ     = 82  # Verik's mural translation heard
  RESONANCE_VISION      = 83  # Cord's shrine vision in Resonance Chamber
  GRID_TRUTH_KNOWN      = 84  # Player understands the 18-node system
  ROOT_VEIN_STABLE      = 85  # After final battle — grid holds

  ELDER_ASHVEIL_ALIVE   = 90  # False after Act 3→post-game transition
  MASK_EXCHANGE_OPEN    = 91  # Unlocked post-Masque 3
  DEEPSEAM_ROUTE_OPEN   = 92  # Maren opens the deep mine route
  ANCIENT_THRESHOLD_OPEN= 93  # Ancient Threshold wing accessible
  TRUE_UNDERVEIL_OPEN   = 94  # Post-game deepest floors open

  # ── QoL / system ────────────────────────────────────────────────────────────
  AUTOSAVE_ON           = 100
  RUNNING_SHOES_ON      = 101
  VEIL_TUTORIAL_SHOWN   = 102
  MASK_TUTORIAL_SHOWN   = 103
  POKETCH_ACTIVE        = 104

  # ── Sidequest flags ─────────────────────────────────────────────────────────
  CAUL_GHOST_RESOLVED   = 110  # The Caul ghost-line sidequest done
  ASHVEIL_SIDEQUEST     = 111  # Cord family shrine sidequest done
  ORRET_ARENA_BUILT     = 112  # Orret's post-game Masque Arena complete
  MIRROR_COLLECTION_DONE= 113  # Mirror Collection trading quest done
  EXPEDITION_PACK_GIVEN = 114

  # ── Relationship log — tracked per character ────────────────────────────────
  # Higher = more trust/closeness built through choices.
  # Read as $game_variables[GV::REL_CORD] etc.

end

module GV  # Game Variables

  # ── Relationship scores (0–10) ──────────────────────────────────────────────
  REL_CORD     = 1
  REL_LINAS    = 2
  REL_ORRET    = 3
  REL_VELLAN   = 4
  REL_SOLENNE  = 5

  # ── Counters ────────────────────────────────────────────────────────────────
  VEIL_LOCK_COUNT      = 10  # How many Pokemon are Veil Locked this run
  MASQUES_EARNED       = 11  # Running count 0–12
  UNVEILED_EARNED      = 12  # Running count 0–6
  MIRROR_PIECES        = 13  # Mirror Collection progress (0–12)
  EXPEDITION_RETURNS   = 14  # Pending expedition results
  RESONANCE_HALL_WINS  = 15  # Resonance Hall consecutive wins

  # ── Starter choice ──────────────────────────────────────────────────────────
  STARTER_CHOSEN       = 20  # 1=Lavell, 2=Grottkin, 3=Mireweft

  # ── Difficulty ──────────────────────────────────────────────────────────────
  DIFFICULTY           = 30  # 0=Casual, 1=Standard, 2=Challenge, 3=Nuzlocke

end

# ---------------------------------------------------------------------------
# Helper: check how many Masque seals the player has earned.
# Used by various unlock checks across multiple scripts.
# ---------------------------------------------------------------------------
def pbMasquesEarned
  count = 0
  [GS::SEAL_BRISCA, GS::SEAL_HALVRIS, GS::SEAL_TOVI, GS::SEAL_ASHE,
   GS::SEAL_SELA, GS::SEAL_BRENNU, GS::SEAL_MAREN, GS::SEAL_CALLUM,
   GS::SEAL_VERIK, GS::SEAL_DORLAN, GS::SEAL_CORD].each do |sw|
    count += 1 if $game_switches[sw]
  end
  count
end

def pbUnveiledEarned
  count = 0
  [GS::UNVEILED_SERAVOSS, GS::UNVEILED_PELL, GS::UNVEILED_ARMONT,
   GS::UNVEILED_WREN, GS::UNVEILED_LINAS, GS::UNVEILED_HOLLOWWARDEN].each do |sw|
    count += 1 if $game_switches[sw]
  end
  count
end

def pbAllUnveiledDone?
  pbUnveiledEarned == 6
end
