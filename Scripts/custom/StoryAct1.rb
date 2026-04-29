# =============================================================================
# StoryAct1.rb — Pokemon Gilded
# Act 1: Veilmarch (Masques 1–3, Locations 1–10)
# =============================================================================
# Each scene is a method. Map events call the relevant method by name.
# All dialogue is written for the character voice established in the GDD.
#
# Call order (triggered by map events):
#   pbScene_CalderArrival        — Map 1, game start
#   pbScene_VellanStarters       — Map 1, Vellan's lab event
#   pbScene_CordFirstMeeting     — Map 1, Cord intro
#   pbScene_CordFirstBattle      — Map 1, Cord battle trigger
#   pbScene_HollowPassCarnival   — Map 2, first Carnival chalk marker
#   pbScene_TessaveilDescent     — Map 3, first Underveil entry
#   pbScene_LinasFernway         — Map 4, first Linas meeting
#   pbScene_MercavellArrival     — Map 5, first Carnival town
#   pbScene_BriscaPreBattle      — Map 5, Brisca intro dialogue
#   pbScene_TheCaulGhost         — Map 6, ghost sidequest trigger
#   pbScene_AllervastArrival     — Map 10, Carnival city entry
#   pbScene_SolenneMeeting       — Map 10, first Solenne encounter
#   pbScene_OutskirtsTruth       — Map 11, facility revelation (Act 1 climax)
# =============================================================================

# ---------------------------------------------------------------------------
# Scene: Calder Hollow arrival
# Runs once on first game load, before Vellan's lab is accessible.
# ---------------------------------------------------------------------------
def pbScene_CalderArrival
  return if $game_switches[GS::GAME_STARTED]

  pbFadeOutIn(99999) do
    pbMessage("\\PN...")
    pbMessage("You've been on the road for three days.")
    pbMessage("Sornfall was supposed to be a short detour.")
    pbMessage("But the Veilmarch only happens once a year, and your grandmother always said—")
    pbMessage("Well. Here you are.")
    pbMessage("The mountain air smells like pine and something sweeter. Like candle wax.\nLike a performance about to begin.")
    pbMessage("A woman in a long coat is watching you from across the square.")
    pbMessage("She has the look of someone who has been expecting you\nspecifically.")
  end
  $game_switches[GS::GAME_STARTED] = true
end

# ---------------------------------------------------------------------------
# Scene: Vellan gives starters
# ---------------------------------------------------------------------------
def pbScene_VellanStarters
  return if $game_switches[GS::MET_VELLAN]

  pbMessage("\\[Prof. Vellan\\]\\nOh, good. You're not lost.")
  pbMessage("\\[Prof. Vellan\\]\\nI'm Vellan. I study the Underveil — the cave network\nbeneath Sornfall. And I have a hypothesis.")
  pbMessage("\\[Prof. Vellan\\]\\nSomething is changing down there. The Pokemon are behaving strangely.\nThe mineral composition is shifting.")
  pbMessage("\\[Prof. Vellan\\]\\nI need someone who can move freely between the surface and the caves.\nSomeone the locals haven't already decided to ignore.")
  pbMessage("\\[Prof. Vellan\\]\\nThat's you, in case you were wondering.")

  pbMessage("\\[Prof. Vellan\\]\\nThree Pokemon. Each one has a different relationship\nwith the surface-underground boundary.")
  pbMessage("\\[Prof. Vellan\\]\\nChoose carefully. You'll be spending a lot of time together.")

  # Starter selection
  chosen = pbChooseStarter(
    [:LAVELL,   "Lavell — Fire type. Theatrical. Wears its mask like armour."],
    [:GROTTKIN, "Grottkin — Ground type. Practical. Knows every cave by echo."],
    [:MIREWEFT, "Mireweft — Water type. Quiet. Moves like it's always underwater."]
  )

  case chosen
  when 0
    $game_variables[GV::STARTER_CHOSEN] = 1
    pbMessage("\\[Prof. Vellan\\]\\nLavell. Yes. Something about you both.")
  when 1
    $game_variables[GV::STARTER_CHOSEN] = 2
    pbMessage("\\[Prof. Vellan\\]\\nGrottkin. Solid choice for what lies ahead.")
  when 2
    $game_variables[GV::STARTER_CHOSEN] = 3
    pbMessage("\\[Prof. Vellan\\]\\nMireweft. It hasn't left the cave entrance\nin three days. It was waiting for someone.")
  end

  pbMessage("\\[Prof. Vellan\\]\\nOne more thing.")
  pbMessage("\\[Prof. Vellan\\]\\nThis device measures something I'm calling the Veil Meter.\nFor Pokemon who spend time underground.")
  pbMessage("\\[Prof. Vellan\\]\\nI don't fully understand what it's tracking yet.\nBut I want you to watch it carefully.")
  pbMessage("\\[Prof. Vellan\\]\\nDon't let it reach the top.")

  $game_switches[GS::MET_VELLAN] = true
  $game_switches[GS::VEIL_TUTORIAL_SHOWN] = true
  pbGiveItem(:VEILMETERDEVICE)
end

# ---------------------------------------------------------------------------
# Scene: Cord first meeting — he's by the shrine, unimpressed
# ---------------------------------------------------------------------------
def pbScene_CordFirstMeeting
  return if $game_switches[GS::MET_CORD]

  pbMessage("\\[Cord\\]\\nYou're the one Vellan found.")
  pbMessage("\\[Cord\\]\\nI could tell from across the square. You have that look.\nLike you've decided this is going to be interesting.")
  pbMessage("\\[Cord\\]\\nIt won't be. Sornfall is beautiful and boring and has been\nboth of those things for my entire life.")
  pbMessage("\\[Cord\\]\\n...")
  pbMessage("\\[Cord\\]\\nBut the Underveil is louder than it was last year.\nI noticed that.")
  pbMessage("\\[Cord\\]\\nMy family has tended the shrines for four generations.\nI know what normal sounds like.")

  $game_switches[GS::MET_CORD] = true
  $game_variables[GV::REL_CORD] = 1
end

# ---------------------------------------------------------------------------
# Scene: Cord first battle — he challenges to test the player
# ---------------------------------------------------------------------------
def pbScene_CordFirstBattle
  return if $game_switches[GS::CORD_BATTLE_1]

  pbMessage("\\[Cord\\]\\nActually — before you go.")
  pbMessage("\\[Cord\\]\\nI want to see how you handle yourself.\nVellan is trusting you with something. I'd like to know why.")

  result = pbTrainerBattle(:RIVAL, "Cord", 1)

  if result == 1  # player won
    pbMessage("\\[Cord\\]\\nHm.")
    pbMessage("\\[Cord\\]\\nAlright. You can handle yourself.")
    pbMessage("\\[Cord\\]\\nI'll be watching.")
    $game_variables[GV::REL_CORD] += 1
  else
    pbMessage("\\[Cord\\]\\nThat was... a start.")
    pbMessage("\\[Cord\\]\\nVellan's faith in you is either very informed\nor very optimistic. Time will tell.")
  end

  $game_switches[GS::CORD_BATTLE_1] = true
end

# ---------------------------------------------------------------------------
# Scene: Hollow Pass — first Carnival chalk marker
# Runs once when the player reaches the mid-point of Map 2.
# ---------------------------------------------------------------------------
def pbScene_HollowPassCarnival
  return if $game_switches[GS::MET_LINAS]  # Linas encounter is later

  pbMessage("There's chalk on the signpost.")
  pbMessage("Not vandalism — too careful for that. An arrow, pointing north.\nA small mask symbol underneath.")
  pbMessage("Then another on the rock face. And another on a tree.\nThe whole pass is marked.")
  pbMessage("Whatever is at the end of this trail,\nit wants to be found.")
end

# ---------------------------------------------------------------------------
# Scene: Tessaveil Crossing — first Underveil descent
# Triggered when the player approaches the cave entrance at Map 3.
# ---------------------------------------------------------------------------
def pbScene_TessaveilDescent
  return if $game_switches[GS::MET_ORRET]

  pbMessage("The cave mouth is wider than you expected.")
  pbMessage("Not a crack in the rock — a deliberate opening.\nWorn smooth at the edges. Used for centuries.")
  pbMessage("Bioluminescent light drifts up from below.\nBlue-white. Very faint. Like breathing.")

  pbMessage("\\[Orret\\]\\nFirst time?")
  pbMessage("\\[Orret\\]\\nYou'll get used to the light. Or you won't.\nEither way, your eyes adjust.")
  pbMessage("\\[Orret\\]\\nMy name's Orret. I'm — I was with the Carnival.\nI'm taking some time.")
  pbMessage("\\[Orret\\]\\nThe Carnival's been working down here for two seasons now.\nI thought that was normal. I'm less sure now.")
  pbMessage("\\[Orret\\]\\nAnyway. Watch your Veil Meter down there.\nThe further you go, the more it fills.")

  $game_switches[GS::MET_ORRET] = true
  $game_variables[GV::REL_ORRET] = 1
end

# ---------------------------------------------------------------------------
# Scene: Fernway — Linas first meeting
# She's performing for travellers mid-route. Her Pokemon battles for fun.
# ---------------------------------------------------------------------------
def pbScene_LinasFernway
  return if $game_switches[GS::LINAS_MEET_FERNWAY]

  pbMessage("A woman is performing in the middle of the path.")
  pbMessage("Not blocking it — just making the most of it.\nShe has three rings spinning on one hand.")
  pbMessage("Her Pokemon is watching the rings too.")

  pbMessage("\\[Linas\\]\\nOh! A challenger!")
  pbMessage("\\[Linas\\]\\nThat's what I'm calling you. I'm optimistic by nature.")
  pbMessage("\\[Linas\\]\\nI'm Linas. I travel with the Carnival — performing,\nmostly. Sometimes logistics. Sometimes both at once.")
  pbMessage("\\[Linas\\]\\nSolenne says the best performers can do three things\nat once and make it look like one.")
  pbMessage("\\[Linas\\]\\nI'm not there yet. But I'm close.")

  pbMessage("\\[Linas\\]\\nBefore you go — want to try?")
  pbMessage("\\[Linas\\]\\nI'm practicing my battle form. The Carnival style.\nIt's theatrical. Everything is theatrical.")

  pbTrainerBattle(:PERFORMER, "Linas", 1)

  pbMessage("\\[Linas\\]\\nWell done! Or — near enough.")
  pbMessage("\\[Linas\\]\\nYou should come to Allervast. The full Carnival is there\nright now. It's worth seeing.")
  pbMessage("\\[Linas\\]\\nSolenne puts on something extraordinary.\nEvery single night.")
  pbMessage("\\[Linas\\]\\nI'll see you there!")

  $game_switches[GS::MET_LINAS] = true
  $game_switches[GS::LINAS_MEET_FERNWAY] = true
  $game_variables[GV::REL_LINAS] = 1
end

# ---------------------------------------------------------------------------
# Scene: Mercavell arrival — first Carnival town
# Triggered on entering the town boundary for the first time.
# ---------------------------------------------------------------------------
def pbScene_MercavellArrival
  return if $game_switches[GS::SEAL_BRISCA]

  pbMessage("Mercavell smells like woodsmoke and spun sugar.")
  pbMessage("Every building has a Carnival poster in the window.\nSome have three. One has seven.")
  pbMessage("The colours are warm — amber and red and deep green.\nEverything is lit by lanterns that shouldn't be bright enough\nto light everything.")
  pbMessage("There are people laughing.")
  pbMessage("Not performatively. Just — laughing.")
  pbMessage("You stand there for a moment and let it be nice.")
end

# ---------------------------------------------------------------------------
# Scene: Brisca pre-battle — her intro dialogue at the Masque arena
# ---------------------------------------------------------------------------
def pbScene_BriscaPreBattle
  return if $game_switches[GS::SEAL_BRISCA]

  pbMessage("\\[Brisca\\]\\nYou're the one Vellan sent up the mountain.")
  pbMessage("\\[Brisca\\]\\nI heard. Word travels in Sornfall faster than\npeople think. The hills carry sound.")
  pbMessage("\\[Brisca\\]\\nI run the Masque here. It's a kind of test —\nnot of strength, exactly. More of... commitment.")
  pbMessage("\\[Brisca\\]\\nThe Carnival taught me that. Solenne always said\nthe stage reveals what you actually are.")
  pbMessage("\\[Brisca\\]\\n...")
  pbMessage("\\[Brisca\\]\\nSolenne taught me a lot of things.\nSome of them turned out to be true.")
  pbMessage("\\[Brisca\\]\\nShow me what you've got.")
end

# ---------------------------------------------------------------------------
# Scene: The Caul ghost sidequest trigger
# Optional — player examines the old performance stage ruins.
# ---------------------------------------------------------------------------
def pbScene_TheCaulGhost
  return if $game_switches[GS::CAUL_GHOST_RESOLVED]

  pbMessage("The old performance stage is still standing.")
  pbMessage("Barely. Three of the four corner posts are\nholding up a roof that forgot it was supposed to fall.")
  pbMessage("There are mask fragments in the grass.")
  pbMessage("Not the current Carnival's style — older. Simpler.\nRound. No expressions at all.")

  pbMessage("\\[Mourning Performer\\]\\n...")
  pbMessage("\\[Mourning Performer\\]\\nOh. You can see me.")
  pbMessage("\\[Mourning Performer\\]\\nMost people can't anymore.")
  pbMessage("\\[Mourning Performer\\]\\nI performed here for thirty years.\nThen the Carnival arrived and everyone went to see that instead.")
  pbMessage("\\[Mourning Performer\\]\\nI don't blame them. The Carnival is extraordinary.")
  pbMessage("\\[Mourning Performer\\]\\nI just wish someone had told me the last show was the last show.\nI would have done something different with the ending.")

  # Sidequest branch — player can help find the mask fragment
  choice = pbMessage("\\[Mourning Performer\\]\\nThere was a mask I wore for the final act.\nI can't find it. Everything feels unfinished.",
                     ["Help look for it", "I don't have time right now"], 1)

  if choice == 0
    pbMessage("You search the ruins.")
    pbMessage("Under the third post, half-buried, is a plain ceramic mask.\nRound. No expression. Small enough to hold in one hand.")
    pbMessage("\\[Mourning Performer\\]\\nThat's it.")
    pbMessage("\\[Mourning Performer\\]\\nThank you.")
    pbMessage("\\[Mourning Performer\\]\\nI'd like to do the ending properly this time,\nif you don't mind watching.")
    pbMessage("The performer takes the mask.")
    pbMessage("Puts it on.")
    pbMessage("Takes a bow.")
    pbMessage("The ruins are quiet.")
    $game_switches[GS::CAUL_GHOST_RESOLVED] = true
  end
end

# ---------------------------------------------------------------------------
# Scene: Allervast arrival — Carnival at full force
# This scene is deliberately warm and beautiful. No darkness yet.
# ---------------------------------------------------------------------------
def pbScene_AllervastArrival
  return if $game_switches[GS::SOLENNE_MET_ALLERVAST]

  pbFadeOutIn(99999) do
    pbMessage("Oh.")
    pbMessage("You've seen festivals before. Harvest markets.\nNew Year celebrations. A wedding once that got slightly out of hand.")
    pbMessage("You've never seen anything like this.")
    pbMessage("Allervast has been transformed. Every surface is lit.\nNot just lit — designed. The light has intent.")
    pbMessage("There are five performances happening simultaneously\nand none of them are competing.")
    pbMessage("A Pokemon the size of a small building is moving\nthrough the crowd, and people are handing it flowers,\nand it is carefully holding each one.")
    pbMessage("Someone is playing music from a rooftop.")
    pbMessage("Someone else is answering from the square below.")
    pbMessage("You don't know this piece. You feel like you do.")
  end
end

# ---------------------------------------------------------------------------
# Scene: First meeting with Solenne — she approaches the player
# ---------------------------------------------------------------------------
def pbScene_SolenneMeeting
  return if $game_switches[GS::SOLENNE_MET_ALLERVAST]

  pbMessage("\\[Solenne\\]\\nYou've been standing in the same spot for ten minutes.")
  pbMessage("\\[Solenne\\]\\nI've been watching. That's usually what it looks like\nwhen someone is trying to decide if something is real.")
  pbMessage("\\[Solenne\\]\\nIt is. Every night.")
  pbMessage("\\[Solenne\\]\\nI'm Solenne. This is mine.")
  pbMessage("\\[Solenne\\]\\nNot the city — the city was here long before I arrived.\nBut the light and the sound and the feeling that anything\ncould happen — yes. That part is mine.")
  pbMessage("\\[Solenne\\]\\nVellan sent you. I know Vellan.")
  pbMessage("\\[Solenne\\]\\nShe's a good scientist. She sees things other people miss.\nI respect that enormously.")
  pbMessage("\\[Solenne\\]\\nWhatever she's told you about the caves —\nshe's probably not wrong.")
  pbMessage("\\[Solenne\\]\\nBut I'd encourage you to also just... look at this.\nAnd ask what it would cost to take it away.")

  $game_switches[GS::SOLENNE_MET_ALLERVAST] = true
  $game_variables[GV::REL_SOLENNE] = 1
end

# ---------------------------------------------------------------------------
# Scene: Outskirts revelation — Act 1 climax
# Player and Cord discover the mining facility together.
# This is the end of Act 1.
# ---------------------------------------------------------------------------
def pbScene_OutskirtsTruth
  return if $game_switches[GS::OUTSKIRTS_REVEALED]

  pbMessage("The facility door is unlocked.")
  pbMessage("That's either careless or deliberate.\nYou're not sure which is worse.")

  pbMessage("\\[Cord\\]\\nThis is a mining operation.")
  pbMessage("\\[Cord\\]\\nLook at the scale of it.")
  pbMessage("\\[Cord\\]\\nThey've been at this for — at least two seasons.\nMaybe longer.")
  pbMessage("\\[Cord\\]\\nThe gilded mineral. That's what's in the fountain.\nThat's why the water tastes wrong.")

  pbMessage("You find a manifest log on the foreman's desk.")
  pbMessage("Extraction volume. Dates. Shipment destinations.")
  pbMessage("The earliest entry is from the same week the Carnival\nfirst arrived in Sornfall.")

  pbMessage("\\[Cord\\]\\n...")
  pbMessage("\\[Cord\\]\\nI need to sit down for a moment.")
  pbMessage("\\[Cord\\]\\nNot because I'm surprised.")
  pbMessage("\\[Cord\\]\\nBecause I'm not.")

  pbMessage("Before you can leave — the facility's overseer arrives.")
  pbMessage("\\[Carnival Admin Dorantha\\]\\nI was wondering when someone would wander back here.")
  pbMessage("\\[Carnival Admin Dorantha\\]\\nSolenne said to handle it quietly.\nI'm going to handle it quietly.")

  pbTrainerBattle(:CARNIVALADMIN, "Dorantha", 1)

  pbMessage("\\[Dorantha\\]\\nFine. You're stronger than you look.")
  pbMessage("\\[Dorantha\\]\\nThis doesn't change anything. The extraction continues.")
  pbMessage("\\[Dorantha\\]\\nYou should go talk to Solenne if you have questions.\nShe's very good at explaining.")
  pbMessage("Dorantha leaves.")
  pbMessage("\\[Cord\\]\\nWe're going to need more Masque Seals\nbefore the rest of Sornfall will listen to us.")
  pbMessage("\\[Cord\\]\\nSouth. Halvris might already know something.")

  $game_switches[GS::OUTSKIRTS_REVEALED] = true
  $game_switches[GS::ACT1_COMPLETE]       = true
end
