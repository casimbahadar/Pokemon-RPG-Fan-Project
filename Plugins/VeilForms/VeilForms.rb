# =============================================================================
# VeilForms.rb — Pokemon Gilded
# =============================================================================
# Veil Forms are underground alternate forms that Pokemon gain through
# prolonged Underveil exposure.
#
# How it works:
#   - Each Pokemon in the party has a "Veil Meter" (0–100%).
#   - The meter fills when the party is in Shallow or Deep Underveil zones.
#   - At 100%: the Pokemon's form changes to its Veil Form.
#   - This is permanent in the save file ("Veil Lock") unless a Veil Reset
#     item is used BEFORE the meter hits 100%.
#   - Holding a Sealedmask suppresses form change (meter still fills, but
#     the transformation is held back until the item is removed).
#
# Zone definitions are provided by FieldEffects.rb.
# The QoL plugin reads VeilMeter values to display the overlay UI.
# =============================================================================

module VeilForms

  # ---------------------------------------------------------------------------
  # Configuration
  # ---------------------------------------------------------------------------

  # How much the Veil Meter fills per step taken underground.
  # Casual difficulty multiplies this by 0.5 (set in difficulty hook below).
  BASE_FILL_PER_STEP = {
    shallow: 0.4,   # Shallow Underveil zone
    deep:    0.8,   # Deep Underveil zone
    root:    1.5,   # Root Veil zone (endgame)
  }

  # Challenge difficulty: lock triggers after this many encounters,
  # not at 100% (overrides the meter entirely if active).
  CHALLENGE_LOCK_ENCOUNTERS = 2

  # ---------------------------------------------------------------------------
  # Veil Meter data is stored on the Pokemon object itself.
  # PE stores custom data in a Pokemon's @extra_data hash.
  # These helpers keep the access readable.
  # ---------------------------------------------------------------------------

  def self.meter(pkmn)
    pkmn.extra_data[:veil_meter] || 0.0
  end

  def self.set_meter(pkmn, value)
    pkmn.extra_data[:veil_meter] = value.clamp(0.0, 100.0)
  end

  def self.locked?(pkmn)
    pkmn.extra_data[:veil_locked] || false
  end

  def self.lock!(pkmn)
    pkmn.extra_data[:veil_locked] = true
  end

  def self.suppressed?(pkmn)
    pkmn.item == :SEALEDMASK
  end

  # ---------------------------------------------------------------------------
  # Veil Form lookup — maps base form to its Veil Form name.
  # The Veil Form internal name is always BASE_VEIL.
  # ---------------------------------------------------------------------------

  def self.veil_form_name(pkmn)
    "#{pkmn.species}_VEIL".to_sym
  end

  def self.has_veil_form?(pkmn)
    GameData::Species.exists?(veil_form_name(pkmn))
  end

  # True if the Pokemon is currently in its Veil Form.
  def self.in_veil_form?(pkmn)
    pkmn.form_name&.downcase == "veil form"
  end

  # ---------------------------------------------------------------------------
  # Core: apply or remove Veil Form transformation.
  # ---------------------------------------------------------------------------

  def self.apply_veil_form(pkmn)
    return unless has_veil_form?(pkmn)
    return if in_veil_form?(pkmn)
    pkmn.pbChangeForm(1, _INTL("{1} changed into its Veil Form!", pkmn.name))
  end

  def self.revert_veil_form(pkmn)
    return unless in_veil_form?(pkmn)
    return if locked?(pkmn)
    pkmn.pbChangeForm(0, _INTL("{1} reverted to its original form.", pkmn.name))
  end

  # ---------------------------------------------------------------------------
  # Step handler — called every N steps while in an underground map.
  # FieldEffects exposes the current zone symbol for the active map.
  # ---------------------------------------------------------------------------

  # Fill the Veil Meter for all party Pokemon when the player takes a step.
  def self.on_step(zone)
    fill = BASE_FILL_PER_STEP[zone] || 0.0
    return if fill == 0.0

    # Adjust fill for difficulty
    case $game_variables[:DIFFICULTY]
    when :Casual    then fill *= 0.5
    when :Challenge then fill *= 1.0  # Challenge uses encounter-based lock instead
    end

    $player.party.each do |pkmn|
      next if suppressed?(pkmn)
      current = meter(pkmn)
      new_val  = current + fill
      set_meter(pkmn, new_val)

      # Check for Veil Lock threshold
      if new_val >= 100.0 && !locked?(pkmn) && has_veil_form?(pkmn)
        trigger_veil_lock(pkmn)
      end
    end
  end

  # ---------------------------------------------------------------------------
  # Veil Lock trigger — permanent form change, shown with a message.
  # ---------------------------------------------------------------------------

  def self.trigger_veil_lock(pkmn)
    return if locked?(pkmn)
    lock!(pkmn)
    apply_veil_form(pkmn)
    pbMessage(_INTL("{1}'s Veil Meter is full! It is now Veil Locked!", pkmn.name))
    pbMessage(_INTL("{1} has permanently changed into its Veil Form.", pkmn.name))
    pbSEPlay("Battle Ball Drop")
  end

  # ---------------------------------------------------------------------------
  # On surface: revert non-locked Pokemon to their base form.
  # Called when the player transitions from underground to a surface map.
  # ---------------------------------------------------------------------------

  def self.on_surface_transition
    $player.party.each do |pkmn|
      next if locked?(pkmn)
      next unless in_veil_form?(pkmn)
      revert_veil_form(pkmn)
    end
  end

  # ---------------------------------------------------------------------------
  # Veil Reset item use — clears meter and reverts form (pre-lock only).
  # ---------------------------------------------------------------------------

  def self.use_veil_reset(pkmn)
    if locked?(pkmn)
      pbMessage(_INTL("{1} is already Veil Locked. The Reset has no effect.", pkmn.name))
      return false
    end
    set_meter(pkmn, 0.0)
    revert_veil_form(pkmn)
    pbMessage(_INTL("{1}'s Veil Meter was cleared!", pkmn.name))
    true
  end

  # ---------------------------------------------------------------------------
  # Veil Accelerator item use — fills meter by 25%.
  # ---------------------------------------------------------------------------

  def self.use_veil_accelerator(pkmn)
    if locked?(pkmn)
      pbMessage(_INTL("{1} is already Veil Locked.", pkmn.name))
      return false
    end
    set_meter(pkmn, meter(pkmn) + 25.0)
    pbMessage(_INTL("{1}'s Veil Meter rose!", pkmn.name))
    if meter(pkmn) >= 100.0 && has_veil_form?(pkmn)
      trigger_veil_lock(pkmn)
    end
    true
  end

  # ---------------------------------------------------------------------------
  # Veil Pulse ability: +1 Sp.Atk and Sp.Def on entry in Underveil zones.
  # Called from the battle entry hook below.
  # ---------------------------------------------------------------------------

  def self.veil_pulse_entry(battler, battle)
    return unless battler.ability == :VEILPULSE
    zone = FieldEffects.current_zone(battle)
    return unless [:shallow, :deep, :root].include?(zone)
    battler.pbRaiseStatStage(:SPECIAL_ATTACK,  1, battler)
    battler.pbRaiseStatStage(:SPECIAL_DEFENSE, 1, battler)
    battle.pbDisplay(_INTL("{1}'s Veil Pulse surges!", battler.pbThis))
  end

  # ---------------------------------------------------------------------------
  # Challenge mode: encounter-based Veil Lock
  # ---------------------------------------------------------------------------

  def self.on_wild_encounter_end(pkmn)
    return unless $game_variables[:DIFFICULTY] == :Challenge
    count = (pkmn.extra_data[:veil_encounters] || 0) + 1
    pkmn.extra_data[:veil_encounters] = count
    if count >= CHALLENGE_LOCK_ENCOUNTERS && !locked?(pkmn) && has_veil_form?(pkmn)
      trigger_veil_lock(pkmn)
    end
  end

end

# =============================================================================
# Hooks
# =============================================================================

# Step counter — fire VeilForms.on_step when walking underground.
EventHandlers.add(:on_player_step_taken, :veil_step) do
  zone = FieldEffects.map_zone($game_map.map_id)
  VeilForms.on_step(zone) if zone != :surface
end

# Map transition — revert non-locked forms on surface maps.
EventHandlers.add(:on_map_change, :veil_surface_check) do |_from_map, to_map|
  if FieldEffects.map_zone(to_map) == :surface
    VeilForms.on_surface_transition
  end
end

# Battle entry — Veil Pulse ability.
EventHandlers.add(:on_switch_in, :veil_pulse_entry) do |battler, battle|
  VeilForms.veil_pulse_entry(battler, battle)
end

# Wild battle end — Challenge mode encounter counter.
EventHandlers.add(:on_wild_battle_end, :veil_challenge_counter) do |pkmn, _outcome|
  $player.party.each { |p| VeilForms.on_wild_encounter_end(p) }
end

# Item use hooks
ItemHandlers::UseOnPokemon.add(:VEILRESET) do |item, qty, pkmn, scene|
  next VeilForms.use_veil_reset(pkmn) ? 1 : 0
end

ItemHandlers::UseOnPokemon.add(:VEILACCELERATOR) do |item, qty, pkmn, scene|
  next VeilForms.use_veil_accelerator(pkmn) ? 1 : 0
end
