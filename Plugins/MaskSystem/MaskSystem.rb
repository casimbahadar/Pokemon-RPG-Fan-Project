# =============================================================================
# MaskSystem.rb — Pokemon Gilded
# =============================================================================
# Masks are held items that apply a type overlay in battle.
# They do three things:
#   1. STAB bonus — overlay type counts as a natural type for STAB.
#   2. Defensive overlay — incoming damage calculated against blended typing.
#   3. Passive — a unique per-Mask effect that fires on specific events.
#
# Each Mask's type and tier come from the Tags field in PBS/items.txt.
# The plugin reads those tags once on game start and caches them.
# =============================================================================

module MaskSystem

  # ---------------------------------------------------------------------------
  # Tag parsing — runs once on startup, caches results for the session.
  # ---------------------------------------------------------------------------

  # Parsed cache: { :WARMASK => { type: :FIRE, tier: 1 }, ... }
  MASK_DATA = {}

  # Dual-overlay Masks (Tier 3) store an array of two types.
  # All others store a single symbol.

  def self.load_mask_data
    return unless MASK_DATA.empty?
    GameData::Item.each do |item|
      tags = item.tags rescue nil
      next if tags.nil?
      tag_list = tags.split(",")
      type_tags  = tag_list.select { |t| t.start_with?("MASKTYPE_") }
      tier_tag   = tag_list.find  { |t| t.start_with?("MASKTIER_") }
      next if type_tags.empty? || tier_tag.nil?

      types = type_tags.map { |t| t.sub("MASKTYPE_", "").to_sym }
      tier  = tier_tag.sub("MASKTIER_", "").to_i
      flags = tag_list - type_tags - [tier_tag]

      MASK_DATA[item.id] = {
        types:      types.length == 1 ? types.first : types,
        tier:       tier,
        unremovable: flags.include?("UNREMOVABLE"),
        player_only: flags.include?("PLAYERONLY"),
        all_types:   flags.include?("MASKTYPE_ALL")
      }
    end
  end

  # ---------------------------------------------------------------------------
  # Public helpers — called by hooks below and by other plugins.
  # ---------------------------------------------------------------------------

  # Returns the overlay type(s) for a battler's held Mask.
  # Returns nil if the battler isn't holding a Mask.
  def self.overlay_type(battler)
    return nil if battler.nil?
    item = battler.item
    return nil unless MASK_DATA.key?(item)
    MASK_DATA[item][:types]
  end

  # Returns the Mask tier (1/2/3) or 0 if no Mask held.
  def self.tier(battler)
    return 0 if battler.nil?
    item = battler.item
    return 0 unless MASK_DATA.key?(item)
    MASK_DATA[item][:tier]
  end

  # True if the Mask cannot be removed (Knock Off, Trick, Thief, etc.).
  def self.unremovable?(battler)
    return false if battler.nil?
    item = battler.item
    return false unless MASK_DATA.key?(item)
    MASK_DATA[item][:unremovable]
  end

  # ---------------------------------------------------------------------------
  # STAB calculation hook
  # Adds overlay STAB. Called from the damage calculation override below.
  # ---------------------------------------------------------------------------

  # Returns the STAB multiplier for a given move on a given user.
  # PE normally returns 1.5 for STAB or 2.25 with Adaptability.
  # We check overlay types here and return 1.5 if the move type matches.
  def self.stab_multiplier(move_type, battler)
    overlay = overlay_type(battler)
    return 1.0 if overlay.nil?
    overlays = overlay.is_a?(Array) ? overlay : [overlay]
    return 1.0 unless overlays.include?(move_type)
    # Adaptability: double the overlay bonus too
    return battler.ability == :ADAPTABILITY ? 2.25 : 1.5
  end

  # ---------------------------------------------------------------------------
  # Type effectiveness hook
  # Blends the overlay type into the defender's effective typing.
  # This is multiplicative with the existing effectiveness.
  # ---------------------------------------------------------------------------

  def self.overlay_defense_multiplier(move_type, defender)
    overlay = overlay_type(defender)
    return 1.0 if overlay.nil?
    overlays = overlay.is_a?(Array) ? overlay : [overlay]
    mult = 1.0
    overlays.each do |ov_type|
      mult *= Effectiveness.calculate(move_type, ov_type, nil) / 2.0
    end
    mult
  end

  # ---------------------------------------------------------------------------
  # Passive dispatch — called from battle event hooks.
  # Each passive is identified by the Mask's item ID.
  # ---------------------------------------------------------------------------

  # event: :on_entry, :on_hit, :end_of_turn, :on_move_used, :on_battle_end
  def self.passive_trigger(event, battler, battle, **kwargs)
    return if battler.nil?
    item = battler.item
    return unless MASK_DATA.key?(item)

    case item
    # ── Tier 1 passives ───────────────────────────────────────────────────
    when :WARMASK
      if event == :on_move_used && kwargs[:move_type] == :FIRE
        kwargs[:damage_mult] ||= 1.0
        kwargs[:damage_mult] *= 1.1
      end

    when :WAVEMASK
      if event == :on_move_used && kwargs[:move_type] == :WATER
        kwargs[:ignore_rain_penalty] = true
      end

    when :ROOTMASK
      if event == :on_hit && kwargs[:move_type] == :GRASS
        heal = (battler.totalhp / 4.0).round
        battler.pbRecoverHP(heal)
        battle.pbDisplay(_INTL("{1}'s Rootmask absorbed the Grass energy!", battler.pbThis))
      end

    when :BOLTMASK
      if event == :on_hit && kwargs[:move_type] == :ELECTRIC
        battler.pbRaiseStatStage(:SPEED, 1, battler)
      end

    when :ICEMASK
      if event == :on_status_inflict && kwargs[:status] == :FROZEN
        battle.pbDisplay(_INTL("{1}'s Icemask prevents freezing!", battler.pbThis))
        kwargs[:cancel] = true
      end

    when :FISTMASK
      if event == :on_move_used && kwargs[:contact]
        kwargs[:damage_mult] ||= 1.0
        kwargs[:damage_mult] *= 1.05
      end

    when :VENOMMASK
      if event == :on_move_used && kwargs[:move_type] == :POISON
        kwargs[:ignore_immunity] = true
      end

    when :EARTHMASK
      if event == :on_entry
        battler.pbOwnSide.effects[:Spikes]    = 0
        battler.pbOwnSide.effects[:StealthRock] = false
        battler.pbOwnSide.effects[:StickyWeb] = false
      end

    when :WINGMASK
      # Arena Trap / Shadow Tag immunity handled in the flee/switch hooks.
      nil

    when :MINDMASK
      if event == :on_status_inflict && kwargs[:status] == :TAUNTED
        battle.pbDisplay(_INTL("{1}'s Mindmask blocks Taunt!", battler.pbThis))
        kwargs[:cancel] = true
      end

    when :BUGMASK
      if event == :on_move_used && kwargs[:move_type] == :BUG
        target = kwargs[:target]
        if target && (target.pbHasType?(:PSYCHIC) || target.pbHasType?(:DARK))
          kwargs[:damage_mult] ||= 1.0
          kwargs[:damage_mult] *= 1.1
        end
      end

    when :STONEMASK
      if event == :end_of_turn && battle.field.weather == :Sandstorm
        battler.pbRaiseStatStage(:SPECIAL_DEFENSE, 1, battler)
      end

    when :HAUNTMASK
      if event == :on_move_used && kwargs[:move_type] == :GHOST
        kwargs[:ignore_normal_immunity] = true
      end

    when :SCALEMASK
      if event == :on_move_used && kwargs[:move_type] == :DRAGON
        kwargs[:damage_mult] ||= 1.0
        kwargs[:damage_mult] *= 1.1
      end

    when :SHADOWMASK
      # Prankster immunity handled in the priority/move-order hook below.
      nil

    when :IRONMASK
      if event == :on_status_inflict && [:POISONED, :BADLY_POISONED, :BURNED].include?(kwargs[:status])
        battle.pbDisplay(_INTL("{1}'s Ironmask resists the status!", battler.pbThis))
        kwargs[:cancel] = true
      end

    when :LIGHTMASK
      if event == :on_entry
        battle.field.effects[:FairyWeakenDark]  = true
        battle.field.effects[:FairyWeakenDragon] = true
      end

    when :PLAINMASK
      # EXP bonus handled in the EXP calculation hook below.
      nil

    # ── Tier 2 passives ───────────────────────────────────────────────────
    when :ANCHORMASK
      if event == :on_status_inflict && kwargs[:status] == :FLINCHED
        kwargs[:cancel] = true
      end

    when :STAGEFRONT
      if event == :on_entry
        battle.allOtherSideBattlers(battler.index).each do |opp|
          opp.pbLowerStatStage(:ATTACK, 1, battler)
          battle.pbDisplay(_INTL("Stagefront's charm unsettles {1}!", opp.pbThis))
        end
      end

    when :HOLLOWCORE
      # Escape-from-trapping handled in the escape/switch hooks.
      nil

    when :VEINMASK
      if event == :on_move_used && [:ROOTPULSE, :VEILSTRIKE].include?(kwargs[:move])
        kwargs[:damage_mult] ||= 1.0
        kwargs[:damage_mult] *= (15.0 / (kwargs[:base_power] || 80.0)) + 1.0
      end

    when :DEEPSCALE
      if event == :on_move_used && kwargs[:move_type] == :DRAGON
        kwargs[:ignore_resistance] = true
      end

    when :PYREFACE
      if event == :on_hit && kwargs[:contact] && rand(100) < 20
        kwargs[:attacker]&.pbInflictStatus(:BURNED, battler)
      end

    when :TIDECROWN
      if event == :on_entry && !battler.effects[:TideCrownUsed]
        battle.pbStartWeather(battler, :Rain, 4)
        battler.effects[:TideCrownUsed] = true
      end

    when :ASHENVEIL
      if event == :end_of_turn && battler.pbHasType?(:GRASS)
        battler.pbRecoverHP((battler.totalhp / 8.0).round)
      end

    # ── Tier 3 passives ───────────────────────────────────────────────────
    when :SELENNEMASK
      if event == :on_entry && !battler.effects[:SolenneMaskUsed]
        [:ATTACK, :DEFENSE, :SPECIAL_ATTACK, :SPECIAL_DEFENSE, :SPEED].each do |stat|
          battler.pbRaiseStatStage(stat, 1, battler)
        end
        battler.effects[:SolenneMaskUsed] = true
        battle.pbDisplay(_INTL("{1} feels the Carnival's full force!", battler.pbThis))
      end

    when :AUREVEILMASK
      if event == :on_entry
        FieldEffects.set_terrain(:GildedGround, battle)
      end

    when :VAUNDRALMASIK
      if event == :on_entry
        FieldEffects.set_terrain(:DeepVeil, battle)
      end

    when :ROOTMASK_T3
      if event == :on_move_used
        kwargs[:always_hit]   = true
        kwargs[:damage_mult] ||= 1.0
        kwargs[:damage_mult] *= 1.1
      end
    end
  end

  # ---------------------------------------------------------------------------
  # Fusion system
  # Takes two Tier 1 Mask item IDs. Returns a Tier 2 Mask ID or nil.
  # ---------------------------------------------------------------------------

  FUSION_RECIPES = {
    [:WARMASK,    :MINDMASK]   => :ANCHORMASK,
    [:LIGHTMASK,  :PLAINMASK]  => :STAGEFRONT,
    [:HAUNTMASK,  :WINGMASK]   => :HOLLOWCORE,
    [:WAVEMASK,   :EARTHMASK]  => :VEINMASK,
    [:SCALEMASK,  :STONEMASK]  => :DEEPSCALE,
    [:WARMASK,    :STONEMASK]  => :PYREFACE,
    [:BOLTMASK,   :WAVEMASK]   => :TIDECROWN,
    [:ROOTMASK,   :LIGHTMASK]  => :ASHENVEIL,
  }.freeze

  def self.fuse(mask_a, mask_b)
    # Order-insensitive lookup
    key = [mask_a, mask_b].sort
    FUSION_RECIPES.find { |k, _| k.sort == key }&.last
  end

end

# =============================================================================
# Battle hooks — wired into PE's plugin event system
# =============================================================================

# Load mask data at game start so we don't parse tags in the middle of battle.
EventHandlers.add(:on_game_start, :mask_data_load) { MaskSystem.load_mask_data }

# ── STAB hook ─────────────────────────────────────────────────────────────────
# PE calls this when calculating STAB. We inject the overlay bonus here.
module Battle::DamageCalc
  class << self
    alias_method :_gilded_stab_multiplier, :calcTypeBasedModifiers

    def calcTypeBasedModifiers(move, user, target, type, powerMultiplier)
      ret = _gilded_stab_multiplier(move, user, target, type, powerMultiplier)
      overlay_mult = MaskSystem.stab_multiplier(type, user)
      # Only apply if overlay gives a bonus (1.5 or 2.25) and base STAB wasn't
      # already that same multiplier — we cap at the highest rather than stack.
      if overlay_mult > 1.0
        base_stab = user.pbHasType?(type) ? (user.ability == :ADAPTABILITY ? 2.25 : 1.5) : 1.0
        ret *= [overlay_mult, base_stab].max / base_stab if base_stab > 0
      end
      ret
    end
  end
end

# ── Defense overlay hook ───────────────────────────────────────────────────────
module Battle::DamageCalc
  class << self
    alias_method :_gilded_type_mod, :calcTypeModifier

    def calcTypeModifier(move, user, target, type)
      base = _gilded_type_mod(move, user, target, type)
      base * MaskSystem.overlay_defense_multiplier(type, target)
    end
  end
end

# ── Passive: on_entry ─────────────────────────────────────────────────────────
EventHandlers.add(:on_switch_in, :mask_passive_entry) do |battler, battle|
  MaskSystem.passive_trigger(:on_entry, battler, battle)
end

# ── Passive: end_of_turn ──────────────────────────────────────────────────────
EventHandlers.add(:on_end_of_round, :mask_passive_eot) do |battle|
  battle.allBattlers.each do |b|
    MaskSystem.passive_trigger(:end_of_turn, b, battle)
  end
end

# ── EXP bonus for Plainmask ───────────────────────────────────────────────────
EventHandlers.add(:on_exp_gain, :mask_exp_bonus) do |pkmn, exp|
  next exp unless pkmn.item == :PLAINMASK
  (exp * 1.1).to_i
end

# ── Knock Off / Trick / Thief — cannot remove unremovable Masks ───────────────
EventHandlers.add(:before_item_removed, :mask_unremovable) do |battler, item, cancel|
  next unless MaskSystem::MASK_DATA.key?(item)
  if MaskSystem.unremovable?(battler)
    cancel.call
  end
end

# ── Prankster immunity for Shadowmask ─────────────────────────────────────────
EventHandlers.add(:on_priority_calculated, :mask_prankster_block) do |move, user, target, priority|
  next priority unless target&.item == :SHADOWMASK
  next priority unless user.ability == :PRANKSTER && move.statusMove?
  next 0  # Flatten to 0 — effectively blocks the Prankster boost
end

# ── Arena Trap / Shadow Tag immunity for Wingmask ────────────────────────────
EventHandlers.add(:can_battler_escape, :mask_wing_escape) do |battler, allow|
  allow.call if battler.item == :WINGMASK
end

# ── Hollow Core — escape trapping ────────────────────────────────────────────
EventHandlers.add(:can_battler_switch, :mask_hollow_core) do |battler, allow|
  allow.call if battler.item == :HOLLOWCORE
end
