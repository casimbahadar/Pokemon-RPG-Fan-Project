# =============================================================================
# MasqueArenas.rb — Pokemon Gilded
# =============================================================================
# Central dispatcher for all Masque and Unveiled battles.
# Map events call pbMasqueBattle("LeaderName") — this file handles the rest:
#   - Pre-battle dialogue (character-specific)
#   - Arena field effect activation
#   - Trainer battle
#   - Post-battle dialogue and seal award
#   - Sequel dialogue on rematch
# =============================================================================

# ---------------------------------------------------------------------------
# Main dispatcher — called by every Masque arena event.
# ---------------------------------------------------------------------------
def pbMasqueBattle(leader_name)
  if pbMasqueAlreadyWon?(leader_name)
    pbMasqueRematch(leader_name)
  else
    pbMasqueFirstBattle(leader_name)
  end
end

def pbMasqueAlreadyWon?(leader_name)
  switch = masque_switch(leader_name)
  return false unless switch
  $game_switches[switch]
end

# ---------------------------------------------------------------------------
# First-battle flow
# ---------------------------------------------------------------------------
def pbMasqueFirstBattle(leader_name)
  pbMasquePreBattle(leader_name)
  field = masque_field(leader_name)
  pbActivateArena(field) if field

  trainer_type, party_id = masque_trainer_data(leader_name, 1)
  result = pbTrainerBattle(trainer_type, leader_name, party_id)

  if result == 1  # player won
    pbMasquePostBattle(leader_name)
    award_masque_seal(leader_name)
  else
    pbMasqueLoss(leader_name)
  end
end

# ---------------------------------------------------------------------------
# Rematch flow (post-game)
# ---------------------------------------------------------------------------
def pbMasqueRematch(leader_name)
  pbMasqueRematchDialogue(leader_name)
  field = masque_field(leader_name)
  pbActivateArena(field) if field

  trainer_type, party_id = masque_trainer_data(leader_name, 2)
  result = pbTrainerBattle(trainer_type, leader_name, party_id)

  if result == 1
    pbMasqueRematchWin(leader_name)
  end
end

# ---------------------------------------------------------------------------
# Pre-battle dialogue — every leader has unique lines
# ---------------------------------------------------------------------------
def pbMasquePreBattle(leader_name)
  case leader_name

  when "Brisca"
    pbScene_BriscaPreBattle if defined?(pbScene_BriscaPreBattle)
    pbMessage("\\[Brisca\\]\\nReady when you are.")

  when "Halvris"
    pbMessage("\\[Halvris\\]\\nI've been in this town for thirty years.")
    pbMessage("\\[Halvris\\]\\nI watched the first Carnival surveyors come through.\nI knew then something was wrong.")
    pbMessage("\\[Halvris\\]\\nI said nothing. I have to live with that.")
    pbMessage("\\[Halvris\\]\\nBut I can do something now. Starting with\nmaking sure you're capable.")

  when "Tovi"
    pbMessage("\\[Tovi\\]\\nI left the Carnival eight years ago.")
    pbMessage("\\[Tovi\\]\\nI told three different officials what I'd seen underground.\nI submitted a formal report.")
    pbMessage("\\[Tovi\\]\\nDo you know what happened?")
    pbMessage("\\[Tovi\\]\\nAbsolutely nothing.")
    pbMessage("\\[Tovi\\]\\nSo I built this Masque arena and started training people myself.\nNot sure why it took me so long to think of that.")
    pbMessage("\\[Tovi\\]\\nShow me you're worth the Seal.")

  when "Ashe"
    pbMessage("\\[Ashe\\]\\nThe lake is gold.")
    pbMessage("\\[Ashe\\]\\nNot metaphorically. Not a pretty sunset.\nActually gold. The mineral content is changing the colour of the water.")
    pbMessage("\\[Ashe\\]\\nMy research station has been monitoring it for forty-three days.\nThe rate is accelerating.")
    pbMessage("\\[Ashe\\]\\nI don't give my Seal to people who aren't going to use it.")
    pbMessage("\\[Ashe\\]\\nProve you're going to use it.")

  when "Sela"
    pbMessage("\\[Sela\\]\\nThe springs used to be clear.")
    pbMessage("\\[Sela\\]\\nYou can still see the bottom in some places.\nIf the light is right.")
    pbMessage("\\[Sela\\]\\nI converted everything I felt about that\ninto getting better at this.")
    pbMessage("\\[Sela\\]\\nSo fair warning.")

  when "Brennu"
    pbMessage("\\[Brennu\\]\\nI made this Mask myself, you know.")
    pbMessage("\\[Brennu\\]\\n\\[holds it up\\] Pyreface. Carved it from\nthe mineral I found in the vent shafts.")
    pbMessage("\\[Brennu\\]\\nBefore I knew what the mineral was, obviously.")
    pbMessage("\\[Brennu\\]\\nNow I know. And I still use it.\nBecause — what else do you do with something\nyou made when you didn't know better?")
    pbMessage("\\[Brennu\\]\\nAnyway. Let's go.")

  when "Maren"
    pbMessage("\\[Maren\\]\\nI built that route for the Carnival.")
    pbMessage("\\[Maren\\]\\nSpent six months on the engineering alone.\nI was proud of it.")
    pbMessage("\\[Maren\\]\\nWhen I found out what they were using it for,\nI sealed it.")
    pbMessage("\\[Maren\\]\\nTonight I'm going to unseal it.\nFor you. Because something has to end.")
    pbMessage("\\[Maren\\]\\nFirst — let me see if you're worth\nthe risk I'm about to take.")

  when "Callum"
    pbMessage("\\[Callum\\]\\nThornspire has been off the grid for twelve years.")
    pbMessage("\\[Callum\\]\\nI left the Carnival and brought their equipment with me.\nThey didn't notice for three months.")
    pbMessage("\\[Callum\\]\\nThese people needed power more than the Carnival needed\none spare generator and a man who was\ntired of looking the other way.")
    pbMessage("\\[Callum\\]\\nThe documents I have from the village elder —\nyou'll want to see them after.")
    pbMessage("\\[Callum\\]\\nBut first.")

  when "Verik"
    pbMessage("\\[Verik\\]\\nI've spent four years in this gallery.")
    pbMessage("\\[Verik\\]\\nI can read most of the pictographs now.\nThe ones that aren't obscured by fungal growth.")
    pbMessage("\\[Verik\\]\\nWhat I've read is — significant.")
    pbMessage("\\[Verik\\]\\nI wasn't going to tell anyone until I was certain.")
    pbMessage("\\[Verik\\]\\nI'm certain enough. But I need to know\nyou can handle what it means.")

  when "Dorlan"
    pbMessage("\\[Dorlan\\]\\nI don't know you.")
    pbMessage("\\[Dorlan\\]\\nYou arrived from the surface. You're carrying equipment\nthat matches Carnival supply manifests.")
    pbMessage("\\[Dorlan\\]\\nDeermere has one rule: we protect each other.")
    pbMessage("\\[Dorlan\\]\\nSo before you go any further,\nyou're going to prove you're not one of theirs.")

  when "Orret"
    pbMessage("\\[Orret\\]\\nI'm not sure I should have a Masque arena.")
    pbMessage("\\[Orret\\]\\nI'm not sure I've done enough to deserve one.")
    pbMessage("\\[Orret\\]\\nBut Tovi said it wasn't about deserving.\nIt was about deciding to do the next right thing\nrather than the thing that makes you feel better about the last one.")
    pbMessage("\\[Orret\\]\\nI'm trying.")
    pbMessage("\\[Orret\\]\\nCome on then.")

  when "Cord"
    pbMessage("\\[Cord\\]\\nWe're here.")
    pbMessage("\\[Cord\\]\\nI thought about this moment a lot.\nOn the way down. During the crossing.")
    pbMessage("\\[Cord\\]\\nI thought I'd have something meaningful to say.")
    pbMessage("\\[Cord\\]\\nInstead I just want to get through it.")
    pbMessage("\\[Cord\\]\\nSolenne is down there. She went alone.\nThat's going to be a problem.")
    pbMessage("\\[Cord\\]\\nBut so am I. Right now.\nLet's finish this.")

  end
end

# ---------------------------------------------------------------------------
# Post-battle (win) dialogue — seal award
# ---------------------------------------------------------------------------
def pbMasquePostBattle(leader_name)
  case leader_name

  when "Brisca"
    pbMessage("\\[Brisca\\]\\nGood. You're not just capable — you're careful.")
    pbMessage("\\[Brisca\\]\\nSolenne is one of the best people I've ever known.")
    pbMessage("\\[Brisca\\]\\nThat's a true statement and a complicated one.")
    pbMessage("\\[Brisca\\]\\nWhatever you find down there — remember that.")

  when "Halvris"
    pbMessage("\\[Halvris\\]\\nYou've got it.")
    pbMessage("\\[Halvris\\]\\nThe Seal. And some advice.")
    pbMessage("\\[Halvris\\]\\nDon't wait until you're certain before you speak.\nBy the time you're certain, you've already waited too long.")

  when "Tovi"
    pbMessage("\\[Tovi\\]\\nAlright. You've got the Seal.")
    pbMessage("\\[Tovi\\]\\nAnd you can use the Mask Exchange, back there in the corner.")
    pbMessage("\\[Tovi\\]\\nCombining Masks is — complicated. I'll explain\nif you want. Or you can figure it out. Either works.")

  when "Ashe"
    pbMessage("\\[Ashe\\]\\nHere.")
    pbMessage("\\[Ashe\\]\\nAnd here — a document from my research station.\nThe contamination origin maps directly to the Outskirts facility.")
    pbMessage("\\[Ashe\\]\\nYou'll need evidence when you talk to people.\nPeople want evidence.")

  when "Sela"
    pbMessage("\\[Sela\\]\\nSeal's yours.")
    pbMessage("\\[Sela\\]\\nThe springs are recovering, slowly.\nI check every morning.")
    pbMessage("\\[Sela\\]\\nI have to believe it'll complete, eventually.\nOtherwise I don't know what I've been doing with my time.")

  when "Brennu"
    pbMessage("\\[Brennu\\]\\nHah! Good fight.")
    pbMessage("\\[Brennu\\]\\nSeal. And — here.")
    pbMessage("\\[Brennu\\]\\nTake the Pyreface. I've got the Forge Vent arena to keep me company.\nYou need it more than I do right now.")
    pbGiveItem(:PYREFACE)

  when "Maren"
    pbMessage("\\[Maren\\]\\nAlright.")
    pbMessage("\\[Maren\\]\\nSeal. And a map of the deep mine route —\nthe real one. Not the Carnival's version.")
    pbMessage("\\[Maren\\]\\nI'll go ahead and unseal the entrance.")
    pbMessage("\\[Maren\\]\\nDon't make me regret this.")
    $game_switches[GS::DEEPSEAM_ROUTE_OPEN] = true

  when "Callum"
    pbMessage("\\[Callum\\]\\nSeal.")
    pbMessage("\\[Callum\\]\\nAnd the documents. The village elder translated\nthe oldest ones herself — she's been working on them for years.")
    pbMessage("\\[Callum\\]\\nThe Masks aren't decorative. That's the short version.\nRead the long version carefully.")

  when "Verik"
    pbMessage("\\[Verik\\]\\nSeal.")
    pbMessage("\\[Verik\\]\\nAnd — come with me. I'll show you the murals.\nThe relevant ones.")
    pbMessage("\\[Verik\\]\\nThis is going to change how you understand\neverything you've encountered so far.")
    # Trigger Fungal Gallery mural revelation scene
    pbScene_FungalMuralReveal if defined?(pbScene_FungalMuralReveal)

  when "Dorlan"
    pbMessage("\\[Dorlan\\]\\nOkay.")
    pbMessage("\\[Dorlan\\]\\nYou're not Carnival. I can tell now.")
    pbMessage("\\[Dorlan\\]\\nSorry for the greeting. We've had problems.")
    pbMessage("\\[Dorlan\\]\\nSeal. And — if Vellan sent you, you should talk\nto our Elder. She knows things about the underground\nthat Vellan doesn't.")
    $game_switches[GS::DEEPMERE_FOUND] = true

  when "Orret"
    pbMessage("\\[Orret\\]\\nThere we go.")
    pbMessage("\\[Orret\\]\\nSeal. And — the Mask Archive interface.\nYou can track every Mask you've found from the bag now.")
    pbMessage("\\[Orret\\]\\nI spent two months building that.\nIt's the most useful thing I've done since I left the Carnival.")
    pbGiveItem(:MASKARCHIVELOG)

  when "Cord"
    pbMessage("\\[Cord\\]\\nGood.")
    pbMessage("\\[Cord\\]\\nYou're ready. I'm ready.")
    pbMessage("\\[Cord\\]\\n...")
    pbMessage("\\[Cord\\]\\nHere.")
    pbMessage("The Anchormask.")
    pbMessage("\\[Cord\\]\\nMy family kept this. For the person who\nwent down when no one else could.")
    pbMessage("\\[Cord\\]\\nI'll activate the shrine relays from here.\nSeven of nine. It'll hold.")
    pbMessage("\\[Cord\\]\\nGo find her.")
    pbGiveItem(:ANCHORMASK)
    $game_switches[GS::SEAL_CORD] = true

  end
end

# ---------------------------------------------------------------------------
# Post-battle loss dialogue
# ---------------------------------------------------------------------------
def pbMasqueLoss(leader_name)
  case leader_name
  when "Cord"
    pbMessage("\\[Cord\\]\\nNot yet.")
    pbMessage("\\[Cord\\]\\nCome back when you're ready.\nSolenne's been down there for days.\nA few more hours won't change things.")
  else
    pbMessage("You weren't ready this time.")
    pbMessage("Come back when you've prepared.")
  end
end

# ---------------------------------------------------------------------------
# Rematch dialogue
# ---------------------------------------------------------------------------
def pbMasqueRematchDialogue(leader_name)
  case leader_name
  when "Brisca"
    pbMessage("\\[Brisca\\]\\nBack again. Good.\nLet's see what you've learned.")
  when "Halvris"
    pbMessage("\\[Halvris\\]\\nI've been waiting for this rematch.\nI've had time to think.")
  when "Tovi"
    pbMessage("\\[Tovi\\]\\nThe full team this time. No holding back.")
  when "Ashe"
    pbMessage("\\[Ashe\\]\\nThe lake is mostly clear now.\nI have more energy for this.")
  when "Sela"
    pbMessage("\\[Sela\\]\\nI've been training since the springs recovered.\nReady when you are.")
  when "Brennu"
    pbMessage("\\[Brennu\\]\\nI've got a new Mask. Want to see it?")
  when "Maren"
    pbMessage("\\[Maren\\]\\nI rebuilt the arena. Bigger.\nCome in.")
  when "Callum"
    pbMessage("\\[Callum\\]\\nThornspire has its own power grid now.\nI have more time for this.")
  when "Verik"
    pbMessage("\\[Verik\\]\\nI've deciphered three more mural sections.\nI'll tell you after.")
  when "Dorlan"
    pbMessage("\\[Dorlan\\]\\nDeermere's Arena is open.\nFull roster this time.")
  when "Orret"
    pbMessage("\\[Orret\\]\\nI've gotten better. Hopefully you have too.")
  when "Cord"
    pbMessage("\\[Cord\\]\\nThe Unveiled Circuit. I didn't expect you\nto come back here for this.")
    pbMessage("\\[Cord\\]\\nBut I'm here. So.")
  end
end

def pbMasqueRematchWin(leader_name)
  pbMessage("\\[#{leader_name}\\]\\nYou've grown.")
  pbMessage("The rematch is complete.")
end

# ---------------------------------------------------------------------------
# Seal award — grants the badge, ribbon, and updates counters
# ---------------------------------------------------------------------------
def award_masque_seal(leader_name)
  switch = masque_switch(leader_name)
  return unless switch

  $game_switches[switch] = true
  $game_variables[GV::MASQUES_EARNED] = pbMasquesEarned

  # Award the corresponding ribbon to all party Pokemon
  ribbon = masque_ribbon(leader_name)
  if ribbon
    $player.party.each do |pkmn|
      pkmn.giveRibbon(ribbon) if pkmn.respond_to?(:giveRibbon)
    end
  end

  pbMessage("You received the #{leader_name} Seal!")
  pbSEPlay("Fanfare")
  pbAutosaveIfEnabled
end

# ---------------------------------------------------------------------------
# Data tables — map leader names to their IDs/fields/ribbons
# ---------------------------------------------------------------------------

def masque_switch(name)
  {
    "Brisca"  => GS::SEAL_BRISCA,
    "Halvris" => GS::SEAL_HALVRIS,
    "Tovi"    => GS::SEAL_TOVI,
    "Ashe"    => GS::SEAL_ASHE,
    "Sela"    => GS::SEAL_SELA,
    "Brennu"  => GS::SEAL_BRENNU,
    "Maren"   => GS::SEAL_MAREN,
    "Callum"  => GS::SEAL_CALLUM,
    "Verik"   => GS::SEAL_VERIK,
    "Dorlan"  => GS::SEAL_DORLAN,
    "Orret"   => GS::SEAL_ORRET,
    "Cord"    => GS::SEAL_CORD,
  }[name]
end

def masque_field(name)
  {
    "Brisca"  => :StageLantern,
    "Halvris" => :CavernEcho,
    "Tovi"    => :BlankStage,
    "Ashe"    => :PollenVeil,
    "Sela"    => :BoilingSprings,
    "Brennu"  => :ForgeVent,
    "Maren"   => :DeepSeam,
    "Callum"  => :StaticField,
    "Verik"   => :SporeBloom,
    "Dorlan"  => :ArenaStone,
    "Cord"    => :ShrineLight,
  }[name]
end

def masque_trainer_data(name, party_id)
  [:MASQUELEADER, party_id]
end

def masque_ribbon(name)
  {
    "Brisca"  => :MASQUERIBBON1,
    "Halvris" => :MASQUERIBBON2,
    "Tovi"    => :MASQUERIBBON3,
    "Ashe"    => :MASQUERIBBON4,
    "Sela"    => :MASQUERIBBON5,
    "Brennu"  => :MASQUERIBBON6,
    "Maren"   => :MASQUERIBBON7,
    "Callum"  => :MASQUERIBBON8,
    "Verik"   => :MASQUERIBBON9,
    "Dorlan"  => :MASQUERIBBON10,
    "Orret"   => :MASQUERIBBON11,
    "Cord"    => :MASQUERIBBON12,
  }[name]
end

# =============================================================================
# The Unveiled Circuit — post-game battles
# =============================================================================

def pbUnveiledBattle(trainer_name)
  return unless $game_switches[GS::POSTGAME_UNLOCKED]

  if pbUnveiledAlreadyWon?(trainer_name)
    pbMessage("#{trainer_name} nods as you approach.\nYou've already proven yourself here.")
    return
  end

  pbUnveiledPreBattle(trainer_name)
  pbUnveiledActivateField(trainer_name)
  result = pbTrainerBattle(:UNVEILEDTRAINER, trainer_name, 1)

  if result == 1
    pbUnveiledPostBattle(trainer_name)
    award_unveiled_seal(trainer_name)
    check_unveiled_completion
  end
end

def pbUnveiledAlreadyWon?(name)
  switch = unveiled_switch(name)
  return false unless switch
  $game_switches[switch]
end

def pbUnveiledActivateField(name)
  field = {
    "SeraVoss" => :SoulHollow,
    "Pell"     => :AbyssalDark,
  }[name]
  pbActivateArena(field) if field
end

def pbUnveiledPreBattle(name)
  case name
  when "SeraVoss"
    pbMessage("The deepest chamber.")
    pbMessage("She has been here, in the dark, since before\nthe Carnival arrived in Sornfall.")
    pbMessage("She doesn't speak. She turns to face you.")
    pbMessage("That's invitation enough.")

  when "Pell"
    pbMessage("\\[Pell\\]\\nI was the first one who suspected her, you know.")
    pbMessage("\\[Pell\\]\\nSolenne. Three years before anyone else.\nI never said anything.")
    pbMessage("\\[Pell\\]\\nI keep thinking about why.")
    pbMessage("\\[Pell\\]\\nNight battles only. My best work is in the dark.\nLet's go.")

  when "Armont"
    pbMessage("\\[Armont\\]\\nYou found the Threshold.")
    pbMessage("\\[Armont\\]\\nI've been collecting down here for twenty years.\nEvery piece has a story.")
    pbMessage("\\[Armont\\]\\nThis one —")
    pbMessage("\\[Armont\\]\\n\\[holds up ancient armour\\]\\n— predates the Carnival by six centuries.")
    pbMessage("\\[Armont\\]\\nProve you understand what that means.")

  when "Wren"
    pbMessage("\\[Wren\\]\\nYou climbed.")
    pbMessage("\\[Wren\\]\\nGood.")
    pbMessage("\\[Wren\\]\\nI've been up here long enough that coming down\nfeels strange. Like reversing a decision.")
    pbMessage("\\[Wren\\]\\nLet's see if yours were right.")

  when "Linas"
    pbMessage("\\[Linas\\]\\nOh. You.")
    pbMessage("\\[Linas\\]\\nI'm not — performing anymore. Not like before.")
    pbMessage("\\[Linas\\]\\nI'm doing something smaller. More real, maybe.")
    pbMessage("\\[Linas\\]\\nBut I still know how to battle.\nAnd I'd like to know how you've grown.")

  when "HollowWarden"
    pbMessage("The lowest floor.")
    pbMessage("The creature is enormous and ancient and\nabsolutely still.")
    pbMessage("It has been here longer than the city above it.")
    pbMessage("Longer than the civilization that built the city.")
    pbMessage("It moves.")
  end
end

def pbUnveiledPostBattle(name)
  case name
  when "SeraVoss"
    pbMessage("Silence.")
    pbMessage("Then she bows. Once. Very slightly.")
    pbMessage("It feels like more than it looks like.")
  when "Pell"
    pbMessage("\\[Pell\\]\\nHah.")
    pbMessage("\\[Pell\\]\\nAlright. You got me.")
    pbMessage("\\[Pell\\]\\nFor what it's worth — I think I understand\nwhy I didn't say anything, back then.")
    pbMessage("\\[Pell\\]\\nI don't think it excuses it.\nBut understanding is the start of something.")
  when "Armont"
    pbMessage("\\[Armont\\]\\nExcellent.")
    pbMessage("\\[Armont\\]\\nHere — I've been saving this.\nAn Ancient Shard. Use it in this chamber.")
    pbGiveItem(:ANCIENTSHARD)
  when "Wren"
    pbMessage("\\[Wren\\]\\nThat was exceptional.")
    pbMessage("\\[Wren\\]\\nThe Observatory is open. Above the summit.\nThe sky guardian is there.")
    pbMessage("\\[Wren\\]\\nWhenever you're ready for it.")
  when "Linas"
    pbMessage("\\[Linas\\]\\nYou're better than you were.")
    pbMessage("\\[Linas\\]\\nSo am I.")
    pbMessage("\\[Linas\\]\\nI think that's the point of all of it, maybe.\nJust — getting better. Slowly. Messily.")
    pbMessage("\\[Linas\\]\\nI'm glad you came back.")
    $game_variables[GV::REL_LINAS] += 2
  when "HollowWarden"
    pbMessage("The Warden settles.")
    pbMessage("Something shifts in the chamber — a pressure\nyou didn't notice until it stopped.")
    pbMessage("The True Unveiling is complete.")
  end
end

def award_unveiled_seal(name)
  switch = unveiled_switch(name)
  return unless switch
  $game_switches[switch] = true
  $game_variables[GV::UNVEILED_EARNED] = pbUnveiledEarned
  pbMessage("The Unveiled Circuit: #{pbUnveiledEarned}/6 complete.")
  pbSEPlay("Fanfare")
end

def check_unveiled_completion
  return unless pbAllUnveiledDone?
  return if $game_switches[GS::UNVEILED_ALL_DONE]
  $game_switches[GS::UNVEILED_ALL_DONE] = true
  pbScene_TrueUnveiling if defined?(pbScene_TrueUnveiling)
end

def unveiled_switch(name)
  {
    "SeraVoss"     => GS::UNVEILED_SERAVOSS,
    "Pell"         => GS::UNVEILED_PELL,
    "Armont"       => GS::UNVEILED_ARMONT,
    "Wren"         => GS::UNVEILED_WREN,
    "Linas"        => GS::UNVEILED_LINAS,
    "HollowWarden" => GS::UNVEILED_HOLLOWWARDEN,
  }[name]
end
