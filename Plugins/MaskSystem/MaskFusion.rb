# =============================================================================
# MaskFusion.rb — Pokemon Gilded
# =============================================================================
# The Mask Exchange UI. Opens when the player interacts with the fusion counter
# in Allervast (NPC event calls `MaskFusion.open_exchange`).
#
# Flow:
#   1. Show all Tier 1 Masks in the player's bag.
#   2. Player selects first Mask.
#   3. Show compatible second Masks (those that form a valid recipe).
#   4. Confirm, consume both, grant the Tier 2 result.
# =============================================================================

module MaskFusion

  def self.open_exchange
    unless $game_switches[:MASK_EXCHANGE_UNLOCKED]
      pbMessage(_INTL("The exchange isn't ready yet. Earn the Blank Stage Seal first."))
      return
    end

    tier1_masks = bag_tier1_masks
    if tier1_masks.length < 2
      pbMessage(_INTL("You need at least two Tier 1 Masks to fuse."))
      return
    end

    # Step 1: pick the first Mask
    first = pick_mask(tier1_masks, "Choose the first Mask:")
    return if first.nil?

    # Step 2: pick a compatible second Mask
    compatible = tier1_masks.reject { |m| m == first }.select do |m|
      !MaskSystem.fuse(first, m).nil?
    end

    if compatible.empty?
      pbMessage(_INTL("No fusion exists for that Mask right now."))
      return
    end

    second = pick_mask(compatible, "Choose the second Mask:")
    return if second.nil?

    result = MaskSystem.fuse(first, second)
    result_item = GameData::Item.get(result)

    if pbConfirmMessage("Fuse the #{GameData::Item.get(first).name} and #{GameData::Item.get(second).name} into a #{result_item.name}?")
      $bag.pbDeleteItem(first, 1)
      $bag.pbDeleteItem(second, 1)
      $bag.pbStoreItem(result, 1)
      pbMessage(_INTL("The two Masks resonated and became a {1}!", result_item.name))
    end
  end

  # ---------------------------------------------------------------------------
  private

  def self.bag_tier1_masks
    owned = []
    GameData::Item.each do |item|
      next unless MaskSystem::MASK_DATA.key?(item.id)
      next unless MaskSystem::MASK_DATA[item.id][:tier] == 1
      next unless $bag.pbHasItem?(item.id)
      owned << item.id
    end
    owned
  end

  def self.pick_mask(mask_ids, prompt)
    choices = mask_ids.map { |id| GameData::Item.get(id).name } + ["Cancel"]
    choice  = pbMessage(prompt, choices)
    return nil if choice == choices.length - 1
    mask_ids[choice]
  end

end
