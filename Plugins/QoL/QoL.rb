# =============================================================================
# QoL.rb — Pokemon Gilded
# =============================================================================
# Quality-of-Life improvements for Pokemon Gilded.
#
# Features:
#   1.  Running shoes on by default (no toggle required)
#   2.  Autosave toggle (saved in $game_switches)
#   3.  Poketch overlay: map, Veil Meter, Mask inventory, active field effect
#   4.  Dedicated Mask tab in the bag (Pocket 8)
#   5.  IV/Nature display from game start
#   6.  Repel auto-reuse prompt
#   7.  Move deletion and relearning from Masque 1 onward
#   8.  Held Item Quick-Swap from the party screen
#   9.  EXP Candy from prize exchanges
#   10. Scrollable battle text log
# =============================================================================

# =============================================================================
# 1. Running shoes default on
# =============================================================================
# Override the game's default running state so the player always runs
# without needing to press the run button first.

module PokemonSystem
  RUNNING_SHOES_DEFAULT = true
end

EventHandlers.add(:on_game_start, :qol_running_default) do
  $PokemonSystem.runningShoes = true if defined?($PokemonSystem)
end

# =============================================================================
# 2. Autosave
# =============================================================================
# $game_switches[:AUTOSAVE_ON] — toggled from the Options menu.
# Saves after each Masque Leader defeat and on map transition.

AUTOSAVE_SWITCH = :AUTOSAVE_ON

def pbAutosaveIfEnabled
  return unless $game_switches[AUTOSAVE_SWITCH]
  pbMessage(_INTL("Autosaving...")) # brief, no blocking message in real impl
  pbSave
end

EventHandlers.add(:on_trainer_battle_end, :qol_autosave_trainer) do |trainer, outcome|
  pbAutosaveIfEnabled if trainer.trainer_type == :MASQUELEADER
end

EventHandlers.add(:on_map_change, :qol_autosave_map) do |_from, _to|
  pbAutosaveIfEnabled
end

# =============================================================================
# 3. Poketch overlay
# =============================================================================
# Draws a small HUD in the bottom-right of the screen during overworld.
# Shows: current map zone, active arena, Veil Meters for party, Mask slots.
#
# In a full implementation this would use Sprite/Bitmap. Here we define
# the data-gathering methods so a Graphics programmer can hook in the visuals.

module Poketch

  def self.veil_data
    $player.party.map do |pkmn|
      {
        name:   pkmn.name,
        meter:  VeilForms.meter(pkmn),
        locked: VeilForms.locked?(pkmn),
        form:   VeilForms.in_veil_form?(pkmn),
      }
    end
  end

  def self.mask_data
    masks = []
    GameData::Item.each do |item|
      next unless MaskSystem::MASK_DATA.key?(item.id)
      count = $bag.pbQuantity(item.id)
      next if count == 0
      masks << { id: item.id, name: item.name, count: count, tier: MaskSystem::MASK_DATA[item.id][:tier] }
    end
    masks.sort_by { |m| m[:tier] }
  end

  def self.field_data
    zone  = FieldEffects.map_zone($game_map.map_id)
    arena = $game_temp.battle ? FieldEffects.active_arena($game_temp.battle) : nil
    { zone: zone, arena: arena }
  end

  # Called each frame update — populate your Sprite objects with these values.
  def self.refresh_overlay
    {
      veil:  veil_data,
      masks: mask_data,
      field: field_data,
    }
  end

end

# =============================================================================
# 4. Bag: dedicated Mask tab (Pocket 8)
# =============================================================================
# PE uses a Pocket number to sort items into bag tabs. Pocket 8 is unused
# in the base game. The items.txt file assigns Masks to Pocket 8.
# Here we register the pocket name so the bag UI shows the correct tab label.

BAG_POCKET_NAMES = PokemonBag::POCKETS rescue {}
if defined?(PokemonBag)
  PokemonBag::POCKETS[8] ||= "Masks"
end

# =============================================================================
# 5. IV/Nature display from game start
# =============================================================================
# PE normally locks IV display behind the IV Judge NPC.
# We unlock it immediately.

EventHandlers.add(:on_game_start, :qol_iv_display) do
  $PokemonSystem.ivJudge = true if defined?($PokemonSystem)
end

# =============================================================================
# 6. Repel auto-reuse
# =============================================================================
# After a Repel wears off, ask the player if they want to use another.

EventHandlers.add(:on_repel_worn_off, :qol_repel_reuse) do
  repels = [[:MAXREPEL, "Max Repel"], [:SUPERREPEL, "Super Repel"], [:REPEL, "Repel"]]
  best   = repels.find { |id, _name| $bag.pbHasItem?(id) }
  if best
    if pbConfirmMessage("Your Repel wore off. Use a #{best[1]}?")
      $bag.pbDeleteItem(best[0], 1)
      $game_temp.repel_steps = GameData::Item.get(best[0]).field_use_effect rescue 100
      pbMessage(_INTL("You used the #{best[1]}!"))
    end
  end
end

# =============================================================================
# 7. Move deletion and relearning from Masque 1 onward
# =============================================================================
# Normally locked behind the Move Reminder NPC. We unlock these services
# on any Pokemon Center-equivalent (Masque Hall heal points) once the player
# has earned at least one Masque Seal.

def pbHasMasqueSeal?
  (1..12).any? { |n| $player.badges[n - 1] }
end

# Override pbMoveRelearner and pbMoveDeleter availability checks
alias_method :_qol_move_relearn_available?, :pbMoveRelearnerAvailable? rescue nil
def pbMoveRelearnerAvailable?
  pbHasMasqueSeal? || (_qol_move_relearn_available?() rescue false)
end

alias_method :_qol_move_delete_available?, :pbMoveDeleterAvailable? rescue nil
def pbMoveDeleterAvailable?
  pbHasMasqueSeal? || (_qol_move_delete_available?() rescue false)
end

# =============================================================================
# 8. Held Item Quick-Swap from party screen
# =============================================================================
# Adds a "Swap Item" option to the party Pokemon context menu.
# When selected, opens a filtered bag view showing only held items and Masks.

module ItemSwapMenu
  def self.open_for(pkmn, scene)
    # Collect all held items + all Masks in bag
    items = []
    $bag.pbAllItems.each do |item_id, _qty|
      items << item_id if GameData::Item.get(item_id).is_a_held_item? rescue true
    end
    items.uniq!

    choices = items.map { |id| GameData::Item.get(id).name } + ["Cancel"]
    choice  = pbMessage("Swap #{pkmn.name}'s held item?", choices)
    return if choice == choices.length - 1

    new_item = items[choice]
    old_item = pkmn.item

    # Return old item to bag if held
    $bag.pbStoreItem(old_item, 1) if old_item && old_item != :NONE
    $bag.pbDeleteItem(new_item, 1)
    pkmn.item = new_item
    scene.pbRefresh
  end
end

# This hook fires when the player is in the party screen and selects a Pokemon.
# A full implementation adds "Swap Item" as a menu option in pbPartyScreen.
# The method above is called from that menu.

# =============================================================================
# 9. EXP Candy
# =============================================================================
# PE includes EXP Candy items in later versions. If they aren't present,
# we add them to the prize exchange as a fallback here.
# In-game: the Resonance Hall prize exchange in Allervast sells EXP Candies.

# This is handled in the map event scripts for Allervast's prize exchange NPC.
# Nothing extra needed at the Ruby level — PE's ItemHandlers already covers use.

# =============================================================================
# 10. Scrollable battle text log
# =============================================================================
# Adds a key-press to scroll back through the last 20 battle messages.

module BattleLog
  MAX_LINES = 20
  @log = []

  def self.add(text)
    @log.push(text)
    @log.shift if @log.length > MAX_LINES
  end

  def self.entries
    @log.dup
  end

  def self.clear
    @log.clear
  end
end

# Hook: capture every battle display message
module Battle
  alias_method :_gilded_display, :pbDisplay

  def pbDisplay(msg, brief: false)
    BattleLog.add(msg)
    _gilded_display(msg, brief: brief)
  end
end

# Input hook: when the player presses the log key (default: Select / Tab),
# display a scrollable window with BattleLog.entries.
# Implementation uses pbShowScrollableText, defined here as a stub;
# wire it to an actual scrollable window in your UI code.
def pbShowScrollableText(lines, title = "Battle Log")
  # Placeholder — replace with your Bitmap/Window implementation
  text = lines.last(20).join("\n")
  pbMessage(text)
end

EventHandlers.add(:on_battle_input, :battle_log_key) do |battle, input|
  if input == Input::SELECT
    pbShowScrollableText(BattleLog.entries, "Battle Log")
  end
end
