# =============================================================================
# FieldEffects.rb — Pokemon Gilded
# =============================================================================
# Two layers of field effects:
#
#   Zone effects (automatic, based on current map):
#     :surface  — mild Fire/Normal boost
#     :shallow  — Ghost 1.1×, lower Veil activation threshold
#     :deep     — Ghost/Ground 1.2×, Masks +5% all moves
#     :root     — Veil abilities always active, Masks +15%, SE = 2.5×
#
#   Arena fields (activated per Masque arena, last the whole battle):
#     One per Masque Leader, two Unveiled additions.
#     Each has a unique per-turn or per-move effect.
#
# Both layers are read by MaskSystem.rb and VeilForms.rb.
# =============================================================================

module FieldEffects

  # ---------------------------------------------------------------------------
  # Map zone mapping — tells us which zone a given map ID belongs to.
  # Any map not listed defaults to :surface.
  # ---------------------------------------------------------------------------

  ZONE_MAP = {
    # Shallow Underveil
    18 => :shallow,  # The Shallow Veil
    19 => :shallow,  # Underveil Transit

    # Deep Underveil
    20 => :deep,     # The Fungal Gallery
    21 => :deep,     # Gildmere Grotto
    22 => :deep,     # Deepmere
    23 => :deep,     # Underveil Deep
    24 => :deep,     # The Resonance Chamber
    25 => :deep,     # The Flooded Passages
    28 => :deep,     # Ancient Threshold

    # Root Veil zone
    26 => :root,     # The Ascent (lower floors)
    27 => :root,     # The Root Veil
    29 => :root,     # The Hollow Warren
    30 => :root,     # True Underveil Extension
  }.freeze

  def self.map_zone(map_id)
    ZONE_MAP[map_id] || :surface
  end

  # Convenience: zone for the currently active battle map.
  def self.current_zone(battle)
    map_zone(battle.map_id rescue $game_map.map_id)
  end

  # ---------------------------------------------------------------------------
  # Zone multipliers — applied in damage calculation.
  # ---------------------------------------------------------------------------

  # Returns the zone damage multiplier for a given move type.
  def self.zone_damage_mult(move_type, battle)
    case current_zone(battle)
    when :surface
      return 1.1 if [:FIRE, :NORMAL].include?(move_type)
    when :shallow
      return 1.1 if move_type == :GHOST
    when :deep
      return 1.2 if [:GHOST, :GROUND].include?(move_type)
    when :root
      return 1.2 if [:GHOST, :GROUND].include?(move_type)
    end
    1.0
  end

  # Returns the Mask power boost for the current zone.
  # Applied on top of individual Mask passives in MaskSystem.
  def self.zone_mask_boost(battle)
    case current_zone(battle)
    when :deep then 1.05
    when :root then 1.15
    else 1.0
    end
  end

  # In Root Veil zone, super-effective moves deal 2.5× instead of 2×.
  def self.root_se_multiplier(battle)
    current_zone(battle) == :root ? 1.25 : 1.0  # stacks with the base 2.0×
  end

  # ---------------------------------------------------------------------------
  # Terrain setters — used by Mask passives and move functions.
  # ---------------------------------------------------------------------------

  # Terrains stored on battle.field.effects[].
  # :GildedGround and :DeepVeil are custom terrains; others are standard PE.

  def self.set_terrain(terrain, battle)
    return if battle.field.effects[:CustomTerrain] == terrain
    battle.field.effects[:CustomTerrain]       = terrain
    battle.field.effects[:CustomTerrainTurns]  = 5
    msg = case terrain
          when :GildedGround then "Golden energy spread across the field!"
          when :DeepVeil      then "Deep Veil energy rose from below!"
          else "A strange energy settled on the field."
          end
    battle.pbDisplay(msg)
  end

  def self.active_terrain(battle)
    battle.field.effects[:CustomTerrain]
  end

  # ---------------------------------------------------------------------------
  # Arena fields — activated by Masque arena event scripts.
  # Call `FieldEffects.activate_arena(arena_name, battle)` from event.
  # ---------------------------------------------------------------------------

  ARENA_FIELDS = {
    # ── Masque arenas ───────────────────────────────────────────────────
    :StageLantern => {
      name:   "Stage Lantern",
      desc:   "The Stage Lantern illuminates the arena. Fairy moves gain +15% power.",
      effect: ->(battle) {
        battle.allBattlers.each do |b|
          b.effects[:StageLanternActive] = true
        end
      }
    },
    :CavernEcho => {
      name:   "Cavern Echo",
      desc:   "The cave walls amplify every sound. Sound-based moves gain +20% power.",
      effect: ->(battle) {
        battle.field.effects[:CavernEcho] = true
      }
    },
    :BlankStage => {
      name:   "Blank Stage",
      desc:   "An empty stage. All held items deactivate for 3 turns on entry.",
      effect: ->(battle) {
        battle.allBattlers.each do |b|
          b.effects[:BlankStageTurns] = 3
        end
      }
    },
    :PollenVeil => {
      name:   "Pollen Veil",
      desc:   "Spores drift through the air. Grass moves restore 10% HP to the user.",
      effect: ->(battle) {
        battle.field.effects[:PollenVeil] = true
      }
    },
    :BoilingSprings => {
      name:   "Boiling Springs",
      desc:   "Scalding water bubbles underfoot. Water moves deal residual burn damage.",
      effect: ->(battle) {
        battle.field.effects[:BoilingSprings] = true
      }
    },
    :ForgeVent => {
      name:   "Forge Vent",
      desc:   "Heat vents raise Fire power by 1.2× and halve Ice move power.",
      effect: ->(battle) {
        battle.field.effects[:ForgeVent] = true
      }
    },
    :DeepSeam => {
      name:   "Deep Seam",
      desc:   "A mine vein runs through the floor. Ground moves ignore Flying immunity for 5 turns.",
      effect: ->(battle) {
        battle.field.effects[:DeepSeam]      = true
        battle.field.effects[:DeepSeamTurns] = 5
      }
    },
    :StaticField => {
      name:   "Static Field",
      desc:   "Electrical charge crackles. Speed is halved for all Pokemon on entry.",
      effect: ->(battle) {
        battle.allBattlers.each do |b|
          b.pbLowerStatStage(:SPEED, 1, b, false)
        end
      }
    },
    :SporeBloom => {
      name:   "Spore Bloom",
      desc:   "Fungal spores blanket the arena. Bug and Grass moves have 10% chance to Sleep.",
      effect: ->(battle) {
        battle.field.effects[:SporeBloom] = true
      }
    },
    :ArenaStone => {
      name:   "Arena Stone",
      desc:   "Ancient stone absorbs hits. All Pokemon gain +1 Defense on entry.",
      effect: ->(battle) {
        battle.allBattlers.each do |b|
          b.pbRaiseStatStage(:DEFENSE, 1, b, false)
        end
      }
    },
    :ShrineLight => {
      name:   "Shrine Light",
      desc:   "Shrine resonance fills the room. Psychic moves deal +20% and Psychic immunity is removed.",
      effect: ->(battle) {
        battle.field.effects[:ShrineLight] = true
      }
    },

    # ── Unveiled arenas ─────────────────────────────────────────────────
    :SoulHollow => {
      name:   "Soul Hollow",
      desc:   "The deepest cave silence. Ghost moves always crit. Sound moves fail.",
      effect: ->(battle) {
        battle.field.effects[:SoulHollow] = true
      }
    },
    :AbyssalDark => {
      name:   "Abyssal Dark",
      desc:   "Total darkness. Accuracy is halved for all moves unless Dark-type.",
      effect: ->(battle) {
        battle.field.effects[:AbyssalDark] = true
      }
    },
  }.freeze

  def self.activate_arena(arena_sym, battle)
    data = ARENA_FIELDS[arena_sym]
    return unless data
    battle.field.effects[:ActiveArena] = arena_sym
    battle.pbDisplay(_INTL("The arena field changed: {1}!", data[:name]))
    battle.pbDisplay(data[:desc])
    data[:effect].call(battle)
  end

  def self.active_arena(battle)
    battle.field.effects[:ActiveArena]
  end

  # ---------------------------------------------------------------------------
  # Per-move arena interactions — called from the damage hook.
  # Returns a multiplier to apply on top of the base damage.
  # ---------------------------------------------------------------------------

  def self.arena_damage_mult(move_type, user, target, battle)
    mult = 1.0
    arena = active_arena(battle)

    case arena
    when :StageLantern
      mult *= 1.15 if move_type == :FAIRY
    when :ForgeVent
      mult *= 1.2 if move_type == :FIRE
      mult *= 0.5 if move_type == :ICE
    when :ShrineLight
      mult *= 1.2 if move_type == :PSYCHIC
    when :SoulHollow
      # Always-crit for Ghost handled in the crit hook, not here.
      nil
    when :AbyssalDark
      mult *= 1.0  # accuracy halving handled in accuracy hook
    end

    # GildedGround terrain bonuses
    if active_terrain(battle) == :GildedGround
      mult *= 1.3 if move_type == :PSYCHIC
      mult *= 1.3 if move_type == :FAIRY
      mult *= 2.0 if move_type == :GROUND && user.grounded?
    end

    # DeepVeil terrain bonuses
    if active_terrain(battle) == :DeepVeil
      mult *= 1.3 if move_type == :GHOST
      mult *= 1.3 if move_type == :GROUND
    end

    mult
  end

end

# =============================================================================
# Hooks — wire FieldEffects into the battle engine
# =============================================================================

# ── Zone damage multiplier ────────────────────────────────────────────────────
module Battle::DamageCalc
  class << self
    alias_method :_gilded_zone_dmg, :calcDamageMultipliers

    def calcDamageMultipliers(move, user, target, type, baseDmg, mults)
      ret = _gilded_zone_dmg(move, user, target, type, baseDmg, mults)
      zone_mult  = FieldEffects.zone_damage_mult(type, @battle)
      arena_mult = FieldEffects.arena_damage_mult(type, user, target, @battle)
      mask_boost = user.pbHasItem? ? FieldEffects.zone_mask_boost(@battle) : 1.0
      # Mask zone boost applies only if the user holds any Mask.
      has_mask   = MaskSystem::MASK_DATA.key?(user.item)
      mask_boost = 1.0 unless has_mask
      ret * zone_mult * arena_mult * mask_boost
    end
  end
end

# ── Root Veil: super-effective multiplier ────────────────────────────────────
module Battle::DamageCalc
  class << self
    alias_method :_gilded_se_mult, :typeModifier

    def typeModifier(move, user, target, type)
      base = _gilded_se_mult(move, user, target, type)
      if base >= 2.0
        base * FieldEffects.root_se_multiplier(@battle)
      else
        base
      end
    end
  end
end

# ── Arena activation — called by Masque arena event scripts ──────────────────
# Each Masque's arena map has an event that calls:
#   pbCallScript("FieldEffects.activate_arena(:StageLantern, $game_temp.battle)")
# This module adds a cleaner helper for the event scripts to call.
def pbActivateArena(arena_name)
  FieldEffects.activate_arena(arena_name.to_sym, $game_temp.battle) if $game_temp.battle
end

# ── Sound move boost in Cavern Echo ──────────────────────────────────────────
EventHandlers.add(:on_move_base_power, :cavern_echo_sound) do |move, user, target, power|
  next power unless $game_temp.battle&.field&.effects&.dig(:CavernEcho)
  next power unless move.soundMove?
  next (power * 1.2).round
end

# ── SporeBloom sleep chance ───────────────────────────────────────────────────
EventHandlers.add(:on_after_move_used, :spore_bloom_sleep) do |move, user, target, battle|
  next unless battle.field.effects[:SporeBloom]
  next unless [:BUG, :GRASS].include?(move.type)
  next unless target.status == :NONE
  if rand(100) < 10
    target.pbInflictStatus(:SLEEP, user)
    battle.pbDisplay(_INTL("The Spore Bloom's spores made {1} drowsy!", target.pbThis))
  end
end

# ── Soul Hollow always-crit ────────────────────────────────────────────────────
EventHandlers.add(:on_crit_check, :soul_hollow_crit) do |move, user, target, battle|
  next unless battle.field.effects[:SoulHollow]
  next unless move.type == :GHOST
  next :always_crit
end

# ── Abyssal Dark accuracy ──────────────────────────────────────────────────────
EventHandlers.add(:on_accuracy_check, :abyssal_dark_acc) do |move, user, target, battle|
  next unless battle.field.effects[:AbyssalDark]
  next if move.type == :DARK
  # Treat accuracy as halved by returning a 0.5× modifier
  next 0.5
end

# ── Blank Stage item suppression ─────────────────────────────────────────────
EventHandlers.add(:on_item_effect_check, :blank_stage_suppress) do |battler, item|
  next false if (battler.effects[:BlankStageTurns] || 0) > 0
end

EventHandlers.add(:on_end_of_round, :blank_stage_countdown) do |battle|
  battle.allBattlers.each do |b|
    if (b.effects[:BlankStageTurns] || 0) > 0
      b.effects[:BlankStageTurns] -= 1
    end
  end
end

# ── DeepSeam — Ground moves ignore Flying immunity ────────────────────────────
EventHandlers.add(:on_immunity_check, :deep_seam_ground) do |move, user, target, battle|
  next unless battle.field.effects[:DeepSeam]
  next unless move.type == :GROUND
  next :not_immune if target.pbHasType?(:FLYING)
end

# ── Pollen Veil — Grass move HP drain ────────────────────────────────────────
EventHandlers.add(:on_after_move_used, :pollen_veil_regen) do |move, user, target, battle|
  next unless battle.field.effects[:PollenVeil]
  next unless move.type == :GRASS
  heal = (user.totalhp * 0.1).round
  user.pbRecoverHP(heal)
end

# ── Boiling Springs — Water moves leave burn residual ─────────────────────────
EventHandlers.add(:on_after_move_used, :boiling_springs_burn) do |move, user, target, battle|
  next unless battle.field.effects[:BoilingSprings]
  next unless move.type == :WATER
  next unless target.status == :NONE
  target.effects[:BoilingBurn] = 3
end

EventHandlers.add(:on_end_of_round, :boiling_burn_tick) do |battle|
  battle.allBattlers.each do |b|
    if (b.effects[:BoilingBurn] || 0) > 0
      b.pbReduceHP((b.totalhp / 16.0).round, false)
      b.effects[:BoilingBurn] -= 1
    end
  end
end
