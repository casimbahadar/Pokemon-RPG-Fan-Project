# =============================================================================
# PostGame.rb — Pokemon Gilded
# =============================================================================
# All post-game content: Orret's Certification, Linas's Tour, Cord's Silence,
# Mirror Collection, Expedition System, Photo Dex, Relationship Log,
# Seasonal Carnival Events.
# Solenne's Arc is in StoryAct4.rb — referenced here for the unlock chain.
# =============================================================================

# =============================================================================
# ORRET'S CERTIFICATION QUEST
# Builds a proper Masque Arena at Tessaveil Crossing
# Unlocked when: POSTGAME_UNLOCKED + SEAL_ORRET both true
# =============================================================================

ORRET_QUEST_STEPS = 5

def pbOrretCertification_Start
  return if $game_switches[GS::ORRET_ARENA_BUILT]
  return unless $game_switches[GS::POSTGAME_UNLOCKED] && $game_switches[GS::SEAL_ORRET]
  pbFadeOutIn do
    pbMessage("\\w[14]ORRET: I've got the permit. I've got the site. I've got a complete lack of experience in construction.")
    pbMessage("\\w[14]ORRET: Here's what I need: five people willing to test a work-in-progress arena against me before it opens.")
    pbMessage("\\w[14]ORRET: Think of it as accountability with an audience. Are you one of the five?")
    choice = pbMessage("\\w[14]Join Orret's Certification battles?\n1) Yes, let's do it.\n2) Not right now.", [1, 2], 1)
    if choice == 0
      $game_variables[:ORRET_CERT_PROGRESS] ||= 0
      pbOrretCertification_Battle(1)
    end
  end
end

def pbOrretCertification_Battle(stage)
  levels = [45, 50, 55, 60, 65]
  level = levels[[stage - 1, levels.length - 1].min]
  pbFadeOutIn do
    arena_notes = [
      "The floor's still a bit uneven here.",
      "The chalk lines are regulation width now. I measured three times.",
      "The viewing platform is structurally sound. I think.",
      "The arena has a name now: The Crossing Stage. I agonised over it.",
      "Full capacity. This is what I wanted to build."
    ]
    pbMessage("\\w[14]ORRET: Stage #{stage}. #{arena_notes[[stage - 1, arena_notes.length - 1].min]}")
  end
  trainer = PokeBattle_Trainer.new("Orret", :MASQUELEADER)
  party = Array.new([stage, 4].min) do |i|
    pbLoadFakemon([:VEILHOUND, :GRIMTINSEL, :TOXIVEIL, :POISONKIN][i] || :TOXIVEIL, level + i * 2)
  end
  result = pbGildedTrainerBattle(trainer, party,
    "\\w[14]ORRET: Alright. Let's see if this place is worth the permit fee.",
    "\\w[14]ORRET: [After the battle] Good. That told me something.")
  if result
    $game_variables[:ORRET_CERT_PROGRESS] = ($game_variables[:ORRET_CERT_PROGRESS] || 0) + 1
    if $game_variables[:ORRET_CERT_PROGRESS] >= ORRET_QUEST_STEPS
      pbOrretCertification_Complete
    else
      pbMessage("\\w[14]ORRET: Stage #{stage} done. Come back when you're ready for the next one.")
    end
  end
end

def pbOrretCertification_Complete
  pbFadeOutIn do
    pbMessage("\\w[14]ORRET: Five stages. The arena held up. I held up. [A rare quiet.]]")
    pbMessage("\\w[14]ORRET: The Mask Archive UI is ready — it's installed in the archive terminal at the back of the arena.")
    pbMessage("\\w[14]ORRET: Full record of every Mask in Sornfall, their locations, their tier, their passive effects.")
    pbMessage("\\w[14]ORRET: It's useful. More importantly — it's something I built from scratch that didn't break anyone.]")
    $game_switches[GS::ORRET_ARENA_BUILT] = true
    pbMessage("\\w[14]The Mask Archive UI is now accessible at Tessaveil Crossing!")
    $bag.pbStoreItem(:MASKARCHIVELOG, 1) unless $bag.pbHasItem?(:MASKARCHIVELOG)
  end
end

# =============================================================================
# LINAS'S TOUR — 5 post-game aerial locations
# =============================================================================

LINAS_TOUR_LOCATIONS = [
  { map: 12, desc: "Ashveil Plateau — 'The thermals here are extraordinary.'" },
  { map: 17, desc: "The Summit Reaches — 'This is where I used to train alone.'" },
  { map: 5,  desc: "Mercavell Stage Lantern Arena — 'I performed here once. Brisca gave me the slot.'" },
  { map: 14, desc: "Ferrenveil Hot Springs — 'The updrafts from the Veil Rift are incredible.'" },
  { map: 10, desc: "Allervast skyline — 'I spent a year here and I'm only seeing it properly now.'" }
].freeze

def pbLinasTour_Check(map_id)
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  return unless $game_switches[GS::LINAS_FRACTURE]
  step = $game_variables[:LINAS_TOUR_STEP] || 0
  return if step >= LINAS_TOUR_LOCATIONS.length
  location = LINAS_TOUR_LOCATIONS[step]
  return unless location[:map] == map_id
  pbLinasTour_Scene(step + 1, location[:desc])
end

def pbLinasTour_Scene(stop_num, location_desc)
  pbFadeOutIn do
    pbMessage("\\w[14][Linas is here. She's sitting somewhere elevated, watching the wind move.]")
    pbMessage("\\w[14][Stop #{stop_num}/5: #{location_desc}]")
    linas_lines = [
      "\\w[14]LINAS: I thought I needed to go somewhere completely new. But I keep finding the old places differently.",
      "\\w[14]LINAS: I was so certain about what the Carnival meant. About what it stood for. About Solenne.]\\n[w[14]LINAS: The certainty wasn't the problem. Not having a plan for when it broke — that was the problem.",
      "\\w[14]LINAS: I'm building a touring company. Small. Aerial performance. Nothing that requires an extractive supply chain.]\\n[w[14]LINAS: Funny how that becomes a criteria.",
      "\\w[14]LINAS: The Unveiled Circuit badge — you beat me fair. I want you to know that the fight meant something to me.]\\n[w[14]LINAS: It was the first time I'd competed in two years. I didn't know how much I'd missed it.",
      "\\w[14]LINAS: I thought about going underground permanently. Staying with Cord's relay network.]\\n[w[14]LINAS: But I'm a surface person. I need the sky.]\\n[w[14]LINAS: The caves will be fine. The grid is holding. It's enough."
    ]
    pbMessage(linas_lines[[stop_num - 1, linas_lines.length - 1].min])
    $game_variables[:LINAS_TOUR_STEP] = ($game_variables[:LINAS_TOUR_STEP] || 0) + 1
    if $game_variables[:LINAS_TOUR_STEP] >= LINAS_TOUR_LOCATIONS.length
      pbLinasTour_Complete
    end
  end
end

def pbLinasTour_Complete
  pbMessage("\\w[14]LINAS: [Last stop] That's everywhere I needed to see. Thank you for finding me each time.")
  pbMessage("\\w[14]LINAS: The company's first show is at Mercavell in the spring. No extraction. No gilded minerals. Just performance.")
  pbMessage("\\w[14]LINAS: Come if you want.]")
  pbMessage("\\w[14]Linas's Tour is complete!")
  $game_switches[GS::UNVEILED_LINAS] = true
end

# =============================================================================
# CORD'S SILENCE — optional shrine conversations, no quest structure
# =============================================================================

CORD_SILENCE_LINES = [
  "\\w[14]CORD: I've been coming to the shrine every morning. Not to check on the grid — just to sit with it.]\\n[w[14]CORD: My grandmother used to do the same thing. I didn't understand it then.",
  "\\w[14]CORD: The relay network needs calibration every six weeks. I've built in a checklist.]\\n[w[14]CORD: Ost says I shouldn't need to do it manually in five years. I think I'll keep doing it manually.",
  "\\w[14]CORD: I found her notes. My grandmother's. She knew the shrine was a node site. She just didn't know what that meant.]\\n[w[14]CORD: She wrote: 'The important things don't explain themselves. They just wait.'",
  "\\w[14]CORD: The Elder's memorial is at the shrine entrance now. Vellan organised it.]\\n[w[14]CORD: I asked her what my grandmother would have thought of all of this.]\\n[w[14]CORD: Vellan said: 'Vindicated and exhausted, in that order.'",
  "\\w[14]CORD: [Quietly] It'll hold.]\\n[w[14]CORD: For a while I kept adding 'I think' to that. I've stopped.]\\n[w[14]CORD: It'll hold."
].freeze

def pbCordSilence_Check
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  step = $game_variables[:CORD_SILENCE_STEP] || 0
  return if step >= CORD_SILENCE_LINES.length
  pbFadeOutIn do
    pbMessage("\\w[14][Cord is at the Calder Hollow shrine. He's not doing anything in particular.]")
    pbMessage(CORD_SILENCE_LINES[step])
    $game_variables[:CORD_SILENCE_STEP] = step + 1
  end
end

# =============================================================================
# MIRROR COLLECTION — 12 specific Pokemon trading quest
# Reward: Gildveil mythical encounter + Ancient Civilization POV cutscene
# =============================================================================

MIRROR_POKEMON = [
  :LAVELL, :GROTTKIN, :MIREWEFT, :STAGELIGHT, :VEILHOUND, :GLIMMERKIN,
  :CAVLURK, :SPOREWING, :DEEPMAW, :THORNWISP, :GOLDENLING, :MASKVEIL
].freeze

def pbMirrorCollection_Check
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  pieces = $game_variables[GV::MIRROR_PIECES] || 0
  if pieces >= 12 && !$game_switches[GS::MIRROR_COLLECTION_DONE]
    pbMirrorCollection_Complete
  end
end

def pbMirrorCollection_TradePokemon(species_sym)
  idx = MIRROR_POKEMON.index(species_sym)
  return unless idx
  current = $game_variables[GV::MIRROR_PIECES] || 0
  return if current > idx  # already contributed this slot
  $game_variables[GV::MIRROR_PIECES] = current + 1
  pbMessage("\\w[14]Mirror piece #{current + 1}/12 placed. #{12 - current - 1} remaining.]")
  pbMirrorCollection_Check
end

def pbMirrorCollection_Complete
  pbFadeOutIn do
    pbMessage("\\w[14][The Mirror Gallery. Twelve mirrors, each reflecting a different Pokemon. Together they form a single continuous image:]")
    pbMessage("\\w[14][The ancient civilization of Sornfall. Eighteen figures, each carrying a Mask. A cave network alive with light.]")
    pbMessage("\\w[14][A life of careful tending. Then: removal. The first taken by accident. The second by curiosity. The third by need.]")
    pbMessage("\\w[14][A civilization that understood the machine and dismantled it anyway, one decision at a time.]")
    pbMessage("\\w[14][The mirrors go dark. Then — a single light at the centre.]")
    pbMessage("\\w[14][GILDVEIL approaches from the back of the Gallery. It regards you.]")
    pbMessage("\\w[14][It is the memory of the grid itself, given form. It has been waiting for someone to complete the collection.]")
    pbMessage("\\w[14][A wild GILDVEIL appeared!]")
    # Trigger encounter — Gildveil (Mythical)
    pbWildBattle(:GILDVEIL, 60) rescue pbMessage("\\w[14][The encounter triggered — check PBS for GILDVEIL species data.]")
    $game_switches[GS::MIRROR_COLLECTION_DONE] = true
    pbMessage("\\w[14]The Mirror Collection is complete.")
  end
end

# =============================================================================
# EXPEDITION SYSTEM — send Pokemon on timed underground trips
# =============================================================================

EXPEDITION_DURATIONS = {
  shallow: 2 * 3600,   # 2 hours real time
  deep:    6 * 3600,   # 6 hours
  root:    12 * 3600   # 12 hours
}.freeze

EXPEDITION_REWARDS = {
  shallow: [[:VEILACCELERATOR, 1], [:DEEPSEAMSCALE, 1], [:STRANGESOIL, 1]],
  deep:    [[:VEILRESET, 1], [:HARDSTONE, 2], [:ANCHORFOSSIL, 1]],
  root:    [[:ROOTSTONE, 1], [:SOLENNEMASK_FRAG, 1], [:ANCIENTGEM, 1]]
}.freeze

def pbExpeditionSystem_Launch
  return unless $game_switches[GS::EXPEDITION_PACK_GIVEN]
  return if ($game_variables[:EXPEDITION_ACTIVE] || 0) == 1
  pbMessage("\\w[14]EXPEDITION OUTFITTER: Choose a Pokemon for the expedition and a depth level.")
  zones = ["Shallow Veil (2 hrs)", "Deep Underveil (6 hrs)", "Root Veil (12 hrs)", "Cancel"]
  choice = pbShowCommands(nil, zones, 3)
  return if choice == 3
  zone = [:shallow, :deep, :root][choice]
  # Select Pokemon
  chosen_index = pbChoosePartyMember("Choose a Pokemon to send")
  return if chosen_index < 0
  pkmn = $player.party[chosen_index]
  duration = EXPEDITION_DURATIONS[zone]
  $game_variables[:EXPEDITION_ACTIVE] = 1
  $game_variables[:EXPEDITION_ZONE] = zone.to_s
  $game_variables[:EXPEDITION_END_TIME] = Time.now.to_i + duration
  $game_variables[:EXPEDITION_POKEMON_NAME] = pkmn.name
  pbMessage("\\w[14]#{pkmn.name} has departed for the #{zone.to_s.capitalize} Veil!")
  pbMessage("\\w[14]Return in #{duration / 3600} hour(s).")
end

def pbExpeditionSystem_CheckReturn
  return unless ($game_variables[:EXPEDITION_ACTIVE] || 0) == 1
  return unless Time.now.to_i >= ($game_variables[:EXPEDITION_END_TIME] || 0)
  zone = ($game_variables[:EXPEDITION_ZONE] || "shallow").to_sym
  name = $game_variables[:EXPEDITION_POKEMON_NAME] || "Your Pokemon"
  rewards = EXPEDITION_REWARDS[zone] || []
  pbMessage("\\w[14]#{name} has returned from the #{zone.to_s.capitalize} Veil!")
  rewards.each do |item, qty|
    if GameData::Item.exists?(item)
      $bag.pbStoreItem(item, qty)
      pbMessage("\\w[14]#{name} brought back #{qty} #{GameData::Item.get(item).name}!")
    end
  end
  $game_variables[:EXPEDITION_ACTIVE] = 0
  $game_variables[GV::EXPEDITION_RETURNS] = ($game_variables[GV::EXPEDITION_RETURNS] || 0) + 1
end

EventHandlers.add(:on_map_change, :gilded_expedition_return_check) do
  pbExpeditionSystem_CheckReturn if ($game_variables[:EXPEDITION_ACTIVE] || 0) == 1
end

# =============================================================================
# PHOTO DEX — photograph Fakemon in the wild
# =============================================================================

def pbPhotoDex_TakePhoto(species)
  return unless $bag.pbHasItem?(:PHOTODEXCAMERA)
  sym = species.is_a?(Symbol) ? species : species.to_sym
  $game_variables[:PHOTODEX] ||= []
  return if $game_variables[:PHOTODEX].include?(sym.to_s)
  $game_variables[:PHOTODEX] << sym.to_s
  count = $game_variables[:PHOTODEX].length
  pbMessage("\\w[14]Photo taken! Dex: #{count} photo(s).")
  if count == 30
    pbMessage("\\w[14]30 legendary shots collected! The full Dex entry is now complete.")
  end
end

# Hook into wild battle start to trigger photo opportunity
EventHandlers.add(:on_wild_battle_start, :gilded_photo_dex) do |pkmn|
  pbPhotoDex_TakePhoto(pkmn.species) if pkmn && $bag.pbHasItem?(:PHOTODEXCAMERA)
end

# =============================================================================
# RELATIONSHIP LOG — tracks choices, unlocks unique post-game scenes
# =============================================================================

def pbRelationshipLog_Check
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  rel = {
    cord:    $game_variables[GV::REL_CORD]    || 0,
    linas:   $game_variables[GV::REL_LINAS]   || 0,
    orret:   $game_variables[GV::REL_ORRET]   || 0,
    vellan:  $game_variables[GV::REL_VELLAN]  || 0,
    solenne: $game_variables[GV::REL_SOLENNE] || 0
  }
  # Unlock Solenne arc scenes based on REL_SOLENNE score
  # (scenes themselves gated in StoryAct4.rb)
  # Unlock Cord's Silence based on REL_CORD score (allows more lines)
  rel
end

def pbRelationshipLog_Display
  rel = pbRelationshipLog_Check
  return unless rel
  pbMessage("\\w[14]RELATIONSHIP LOG")
  pbMessage("\\w[14]Cord:    #{rel[:cord]}/10  — #{pbRelationshipTier(rel[:cord])}")
  pbMessage("\\w[14]Linas:   #{rel[:linas]}/10  — #{pbRelationshipTier(rel[:linas])}")
  pbMessage("\\w[14]Orret:   #{rel[:orret]}/10  — #{pbRelationshipTier(rel[:orret])}")
  pbMessage("\\w[14]Vellan:  #{rel[:vellan]}/10  — #{pbRelationshipTier(rel[:vellan])}")
  pbMessage("\\w[14]Solenne: #{rel[:solenne]}/10 — #{pbRelationshipTier(rel[:solenne])}")
end

def pbRelationshipTier(score)
  case score
  when 0..2 then "Distant"
  when 3..5 then "Acknowledged"
  when 6..8 then "Trusted"
  else "Close"
  end
end

# =============================================================================
# SEASONAL CARNIVAL EVENTS — rotating festival content in Allervast
# Triggers different performances and Carnival Form items per season
# =============================================================================

def pbCurrentSeason
  month = Time.now.month
  case month
  when 3..5  then :spring
  when 6..8  then :summer
  when 9..11 then :autumn
  else            :winter
  end
end

CARNIVAL_EVENT_CONTENT = {
  spring: {
    performance: "The Blossom Act — Linas's aerial company makes its debut appearance.",
    form_item: :CARNIVALSHARD,
    exclusive_mon: :BLOOMVEIL
  },
  summer: {
    performance: "The Golden Show — a revival by the former ensemble, now independent.",
    form_item: :CARNIVALSHARD,
    exclusive_mon: :GILDANCING
  },
  autumn: {
    performance: "The Veilmarch Night — the original three-hundred-year ceremony, unmodified.",
    form_item: :CARNIVALSHARD,
    exclusive_mon: :AUTUMNKIN
  },
  winter: {
    performance: "The Silent Act — no performers, just the arena and the audience and the field effect.",
    form_item: :CARNIVALSHARD,
    exclusive_mon: :FROSTMASK
  }
}.freeze

def pbCarnivalEvent_Check
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  season = pbCurrentSeason
  content = CARNIVAL_EVENT_CONTENT[season]
  pbMessage("\\w[14]CARNIVAL NOTICE: #{content[:performance]}")
  pbMessage("\\w[14]Seasonal Carnival Form encounter active this season. Find #{content[:exclusive_mon]} near the Allervast plaza.")
end
