# =============================================================================
# CommonEvents.rb — Pokemon Gilded
# =============================================================================
# Shared helper methods used across all story and content scripts.
# Starter selection, NPC dispatch, warp helpers, Poketch update hooks,
# and any recurring event utilities.
# =============================================================================

# -----------------------------------------------------------------------------
# Starter selection scene
# Called from the intro event at Vellan's lab in Calder Hollow (map 001)
# -----------------------------------------------------------------------------
def pbChooseStarter
  return if $game_switches[GS::GAME_STARTED]
  pbFadeOutIn do
    pbMessage("\\w[14]VELLAN: Three researchers from Sornfall's different habitats each sent me a companion for you.")
    pbMessage("\\w[14]VELLAN: They're all young. None of them have decided who they are yet. Feels appropriate.]")
    pbMessage("\\w[14]VELLAN: Take your time.")
  end

  starter_names = ["Lavell (Fire/Fairy)", "Grottkin (Ground/Dark)", "Mireweft (Water/Ghost)"]
  choice = pbShowCommands(nil, starter_names + ["Look at them first"], 3)

  if choice == 3
    pbMessage("\\w[14][You look at each one in turn.]")
    pbMessage("\\w[14][Lavell: a theatre-fox kit, porcelain mask fused to one side of its face. It meets your eye steadily.]")
    pbMessage("\\w[14][Grottkin: a cave mole with a hollow in its chest — you can see through it. It doesn't seem bothered by this.]")
    pbMessage("\\w[14][Mireweft: a cloak-ghost made of underground river water. It is both opaque and entirely transparent, somehow.]")
    choice = pbShowCommands(nil, starter_names, 0)
  end

  starters = [:LAVELL, :GROTTKIN, :MIREWEFT]
  chosen = starters[choice]
  $game_variables[GV::STARTER_CHOSEN] = choice + 1

  pkmn = Pokemon.new(chosen, 5)
  pkmn.name = pkmn.speciesName
  $player.party.push(pkmn)

  starter_lines = {
    lavell:    "\\w[14][Lavell tilts its masked face toward you, assessing.]",
    grottkin:  "\\w[14][Grottkin makes a low resonant sound, like something settling deep underground.]",
    mireweft:  "\\w[14][Mireweft drifts around you once — a slow orbit — then stops at your left shoulder.]"
  }
  pbMessage(starter_lines[chosen.downcase] || "\\w[14][Your new partner regards you.]")

  pbMessage("\\w[14]VELLAN: [Watching.] Good. That felt right.]")
  pbMessage("\\w[14]VELLAN: There's a festival on in Mercavell — first of the Veilmarch season. The Carnival has been setting up for weeks.]")
  pbMessage("\\w[14]VELLAN: There's also a young man from the Ashveil family who's been hovering near my door for two days waiting to challenge you. Cord. You'll meet him on the way out.]")
  $game_switches[GS::GAME_STARTED] = true
end

# -----------------------------------------------------------------------------
# NPC Dialogue dispatcher
# All NPC stub events call pbNPCDialogue("NPC Name")
# Full NPC text is in NPCDialogue.rb; this is the routing method
# -----------------------------------------------------------------------------
def pbNPCDialogue(npc_name)
  method_name = "pbNPC_#{npc_name.gsub(/\s+/, '_').gsub(/[^a-zA-Z0-9_]/, '')}"
  if respond_to?(method_name, true)
    send(method_name)
  else
    pbMessage("\\w[14][#{npc_name} doesn't seem to notice you right now.]")
  end
end

# -----------------------------------------------------------------------------
# Difficulty selection
# Called from main menu / options after GAME_STARTED = false (intro only)
# -----------------------------------------------------------------------------
def pbChooseDifficulty
  pbMessage("\\w[14]VELLAN: One more thing. You've done this before, haven't you? You have that look.]")
  modes = ["Casual — relax and enjoy the story",
           "Standard — default challenge, AI uses type coverage",
           "Challenge — Set Mode, full AI teams, harder Veil Lock",
           "Nuzlocke-Assist — fainted Pokemon rest, not released"]
  choice = pbShowCommands(nil, modes, 1)
  $game_variables[GV::DIFFICULTY] = choice
  mode_name = ["Casual", "Standard", "Challenge", "Nuzlocke-Assist"][choice]
  pbMessage("\\w[14]VELLAN: #{mode_name}. Good choice. You can adjust Nuzlocke-Assist in the options menu at any time.]")
end

# -----------------------------------------------------------------------------
# Fade and warp helper — cleaner than repeating pbFadeOutIn + transfer everywhere
# -----------------------------------------------------------------------------
def pbGildedWarp(map_id, x, y, dir = 2)
  pbFadeOutIn do
    $game_temp.player_new_map_id    = map_id
    $game_temp.player_new_x         = x
    $game_temp.player_new_y         = y
    $game_temp.player_new_direction = dir
    $scene.transfer_player
  end
end

# -----------------------------------------------------------------------------
# Poketch update hook — called whenever a key flag changes
# Ensures the overlay UI refreshes to reflect new Masks, Veil Meter, map data
# -----------------------------------------------------------------------------
EventHandlers.add(:on_game_switch_change, :gilded_poketch_refresh) do |switch_id|
  next unless defined?(PoketchSystem) && PoketchSystem.active?
  PoketchSystem.refresh_all
end

EventHandlers.add(:on_map_change, :gilded_veil_zone_update) do
  next unless defined?(VeilForms)
  current_map = $game_map.map_id
  zone = FieldEffects::ZONE_MAP[current_map]
  if zone
    VeilForms.on_step(zone)
  elsif zone.nil? && FieldEffects::ZONE_MAP.values.any? { |z| z == :shallow || z == :deep || z == :root }
    VeilForms.on_surface_transition
  end
end

# -----------------------------------------------------------------------------
# Helper: load a Fakemon or existing Pokemon for a trainer party
# Falls back gracefully if species symbol not defined
# -----------------------------------------------------------------------------
def pbLoadFakemon(species, level, moves: nil, item: nil, nature: nil)
  sym = species.is_a?(Symbol) ? species : species.to_sym
  unless GameData::Species.exists?(sym)
    # Fallback to Pikachu so the trainer battle doesn't crash during development
    sym = :PIKACHU
  end
  pkmn = Pokemon.new(sym, level)
  pkmn.moves.clear
  if moves
    moves.each { |m| pkmn.learn_move(m) if GameData::Move.exists?(m) }
  else
    pkmn.reset_moves
  end
  pkmn.item = item if item && GameData::Item.exists?(item)
  pkmn.nature = nature if nature && GameData::Nature.exists?(nature)
  pkmn
end

# -----------------------------------------------------------------------------
# Helper: award a seal (called by MasqueArenas.rb for edge cases)
# -----------------------------------------------------------------------------
def pbAwardSeal(switch_id, ribbon_id, message = "You received a Masque Seal!")
  $game_switches[switch_id] = true
  $game_variables[GV::MASQUES_EARNED] += 1 unless $game_variables[GV::MASQUES_EARNED].nil?
  pbMessage("\\w[14]#{message}")
  $bag.pbStoreItem(ribbon_id) if GameData::Item.exists?(ribbon_id)
end

# -----------------------------------------------------------------------------
# Common trainer battle wrapper — handles win/loss callbacks and messaging
# pbTrainerBattle is a PE built-in; this wraps it with standard Gilded messaging
# -----------------------------------------------------------------------------
def pbGildedTrainerBattle(trainer, party, pre_msg, post_win_msg, post_loss_msg: nil, canLose: true)
  pbMessage(pre_msg) unless pre_msg.nil? || pre_msg.empty?
  result = pbTrainerBattle(trainer, party, nil, nil, canLose: canLose)
  if result
    pbMessage(post_win_msg) unless post_win_msg.nil? || post_win_msg.empty?
  elsif post_loss_msg
    pbMessage(post_loss_msg)
  end
  result
end

# -----------------------------------------------------------------------------
# Postgame unlock check — run on every map load after ACT4_COMPLETE
# Checks per-zone unlock conditions and sets relevant switches
# -----------------------------------------------------------------------------
def pbCheckPostgameUnlocks
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  # Ancient Threshold unlocks when Armont (Steel Unveiled) is beaten
  if $game_switches[GS::UNVEILED_ARMONT] && !$game_switches[GS::ANCIENT_THRESHOLD_OPEN]
    $game_switches[GS::ANCIENT_THRESHOLD_OPEN] = true
  end
  # True Underveil unlocks when all 6 Unveiled done
  if pbAllUnveiledDone? && !$game_switches[GS::TRUE_UNDERVEIL_OPEN]
    $game_switches[GS::TRUE_UNDERVEIL_OPEN] = true
    pbScene_TrueUnveiling
  end
end

EventHandlers.add(:on_map_change, :gilded_postgame_unlocks) do
  pbCheckPostgameUnlocks if $game_switches[GS::POSTGAME_UNLOCKED]
end
