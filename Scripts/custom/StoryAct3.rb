# =============================================================================
# StoryAct3.rb — Pokemon Gilded
# =============================================================================
# Act 3 story scenes: Masques 8–11, locations 19–26
# Fungal Gallery mural revelation, Resonance Chamber vision,
# Solenne descends, Linas follows.
# =============================================================================

# -----------------------------------------------------------------------------
# Scene: Fungal Gallery mural reveal
# Called from MasqueArenas.rb pbMasquePostBattle("Verik")
# -----------------------------------------------------------------------------
def pbScene_FungalMuralReveal
  return if $game_switches[GS::FUNGAL_MURAL_READ]
  pbFadeOutIn do
    pbMessage("\\w[14][The gallery walls pulse with bioluminescent murals — thousands of years old, perfectly preserved in the airless deep.]")
    pbMessage("\\w[14]VERIK: I've been reading these for eleven years. The language is pictographic but consistent.")
    pbMessage("\\w[14]VERIK: This panel. [She gestures to a wide section near the floor.] This is the regulation system.")
    pbMessage("\\w[14][Eighteen circles arranged in a precise grid. Lines connecting them — not artistic flourish, but technical diagrams.]")
    pbMessage("\\w[14]VERIK: The people who built this didn't consider the Masks decorative. They called them 'anchors'.")
    pbMessage("\\w[14]VERIK: Anchors for what, the murals don't say directly. But look at what surrounds the grid diagram.")
    pbMessage("\\w[14][Animals. Plants. Cave formations. All drawn in the same careful hand — and all connected by thin lines to the grid.]")
    pbMessage("\\w[14]VERIK: The grid maintained something. An equilibrium. Surface and underground — both dependent on all eighteen nodes being active.")
    pbMessage("\\w[14]VERIK: This panel shows what happened when three were removed for a season. [She doesn't point at it for a moment.]")
    pbMessage("\\w[14][The third panel. Cracked earth. A lake, golden. Cave formations collapsed. Migration routes drawn as broken lines.]")
    pbMessage("\\w[14]VERIK: They restored them. Took sixteen years to fully recover.")
    pbMessage("\\w[14]VERIK: Nine are gone now. Some for weeks. Some for months.")
    pbMessage("\\w[14][A long silence in the gallery.]")
    $game_switches[GS::FUNGAL_MURAL_READ] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Resonance Chamber vision
# Called from MasqueArenas.rb pbMasquePostBattle("Cord") — actually triggered
# in Act 3 after entering the Resonance Chamber (map 024)
# Also called from map event on first Chamber entry
# -----------------------------------------------------------------------------
def pbScene_ResonanceChamberVision
  return if $game_switches[GS::RESONANCE_VISION]
  return unless $game_switches[GS::FUNGAL_MURAL_READ]
  pbFadeOutIn do
    pbMessage("\\w[14][The Resonance Chamber. Eighteen stone niches in the walls — each the exact size and shape of a Mask.]")
    pbMessage("\\w[14][Seven niches glow faintly. The other eleven are dark, and the darkness has a quality to it — like something missing rather than absent.]")
    pbMessage("\\w[14][Cord moves to the centre of the room. He stands very still.]")
    pbMessage("\\w[14]CORD: I can feel the ones that are here. They're... holding on. Just.]")
    pbMessage("\\w[14][He places his hand on the central column. Something happens to the light.]")
    pbMessage("\\w[14][A vision — not aggressive, not violent. A memory the room has kept:]")
    pbMessage("\\w[14][— People moving through this space. Eighteen people, each carrying a Mask, each going to a specific niche.]")
    pbMessage("\\w[14][— The grid completing. A sound like the whole cave network exhaling.]")
    pbMessage("\\w[14][— Then years passing, shown in the movement of spores and water. The system running. Everything held.]")
    pbMessage("\\w[14][— Then: one niche going dark. Then two. Then five. Fast, now — the modern era, the Carnival arriving —]")
    pbMessage("\\w[14][— Eleven niches dark. The lines between remaining nodes straining. One flickers.]")
    pbMessage("\\w[14][The vision ends. Cord is on one knee.]")
    pbMessage("\\w[14]CORD: My grandmother knew about this room. She never told me why the shrine at home mattered. Just that it did.")
    pbMessage("\\w[14]CORD: I think she was trying to protect me from it.")
    choice = pbMessage("\\w[14]Respond:\n1) She was trying to protect you.\n2) She should have told you the truth.", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_CORD] = [$game_variables[GV::REL_CORD] + 1, 10].min
      pbMessage("\\w[14]CORD: Maybe. I don't know if that makes it easier or harder.")
    else
      $game_variables[GV::REL_CORD] = [$game_variables[GV::REL_CORD] - 1, 0].max
      pbMessage("\\w[14]CORD: You're right. It would have. I'm not angry at her. I just — wish I'd had more time with her before the end.")
    end
    pbMessage("\\w[14]CORD: We need to find Solenne. If she's been trying to reinstall the nodes without the Chamber being ready —")
    pbMessage("\\w[14]CORD: The Chamber needs all remaining active nodes physically present to accept new ones. She'd need help.")
    pbMessage("\\w[14]CORD: She's been down here for weeks alone. She didn't ask.")
    $game_switches[GS::RESONANCE_VISION] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Finding Solenne's old camp in Underveil Deep
# Trigger: entering map 023 with SOLENNE_DESCENDS flag
# -----------------------------------------------------------------------------
def pbScene_SolenneCampFound
  return if $game_switches[GS::SOLENNE_FOUND]
  return unless $game_switches[GS::SOLENNE_DESCENDS]
  pbFadeOutIn do
    pbMessage("\\w[14][A camp, or what remains of one. A bedroll, a portable burner, a stack of copper-bound cases.]")
    pbMessage("\\w[14][Open cases. Empty. The Masks that were taken — gone from the cases.]")
    pbMessage("\\w[14]LINAS: [From the tent entrance] She left two days ago. The cases were full when she left.")
    pbMessage("\\w[14]LINAS: She took them toward the Root Veil. Alone.")
    pbMessage("\\w[14]LINAS: I couldn't stop her. She said 'I'm the one who took them out. I'm the one who puts them back.'")
    pbMessage("\\w[14]LINAS: I think she's been planning this since Allervast. Since you found the Outskirts.")
    pbMessage("\\w[14]LINAS: She didn't tell the ensemble. She didn't tell Brisca. She just — went.")
    pbMessage("\\w[14]LINAS: I'm going after her.")
    choice = pbMessage("\\w[14]Respond:\n1) I'm coming with you.\n2) You shouldn't go alone.", [1, 2], 1)
    pbMessage("\\w[14]LINAS: [Either way] I wasn't asking permission. Come if you want.")
    pbMessage("\\w[14]LINAS: She's not a villain. She's someone who made a catastrophic mistake and is trying to fix it in the only way that feels honest.")
    pbMessage("\\w[14]LINAS: That doesn't mean her plan works. It doesn't mean she thought it through.")
    pbMessage("\\w[14]LINAS: But I'm not going to let her do it alone.")
    $game_switches[GS::LINAS_GOES_UNDER] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Cord gives the Anchormask before descent
# Trigger: talking to Cord at The Ascent entrance (map 026) after ACT3_COMPLETE
# -----------------------------------------------------------------------------
def pbScene_CordGivesAnchormask
  return if $game_switches[GS::SEAL_CORD]  # already given
  return unless $game_switches[GS::ACT3_COMPLETE]
  pbFadeOutIn do
    pbMessage("\\w[14][Cord is waiting at The Ascent entrance. He's wearing the Calder Hollow shrine key around his neck.]")
    pbMessage("\\w[14]CORD: I've been running the numbers. With the seven active nodes and whatever Solenne brought —")
    pbMessage("\\w[14]CORD: If I can activate the shrine relay at home, and the Chamber accepts reinstallation correctly — nine.")
    pbMessage("\\w[14]CORD: Ost thinks nine is the minimum for a stable hold. 'Probably stable' was the exact phrase. Very reassuring.")
    pbMessage("\\w[14]CORD: I'll take seven of the nine relay points. Your job is to get to Solenne and make sure she's still standing.")
    pbMessage("\\w[14][He takes a Mask from his coat. Iridescent — shifts colour as you look at it.]")
    pbMessage("\\w[14]CORD: This is the Anchormask. It was in the Calder Hollow shrine. My grandmother kept it there for forty years.")
    pbMessage("\\w[14]CORD: She told me once: 'When you meet someone worth trusting with something irreplaceable, you'll know.'")
    pbMessage("\\w[14]CORD: Take it. You'll need the Psychic overlay where you're going.)
    $bag.pbStoreItem(:ANCHORMASK, 1)
    pbMessage("\\w[14]You received the Anchormask!")
    pbMessage("\\w[14]CORD: We're going to be okay. Or we're going to make it okay. Those might be the same thing.")
    $game_switches[GS::SEAL_CORD] = true
    $game_variables[GV::MASQUES_EARNED] += 1
    $bag.pbStoreItem(:MASQUERIBBON12)
  end
end

# -----------------------------------------------------------------------------
# Scene: Act 3 complete — the three-way plan established
# Trigger: after RESONANCE_VISION + LINAS_GOES_UNDER + SEAL_VERIK
# -----------------------------------------------------------------------------
def pbScene_Act3Complete
  return if $game_switches[GS::ACT3_COMPLETE]
  return unless $game_switches[GS::RESONANCE_VISION] &&
                $game_switches[GS::LINAS_GOES_UNDER] &&
                $game_switches[GS::SEAL_VERIK]
  pbFadeOutIn do
    pbMessage("\\w[14][Outside the Resonance Chamber. The remaining glow from the seven active niches reaches through the passage.]")
    pbMessage("\\w[14]CORD: Three of us. Three jobs. Solenne reinstalls the nodes — she's the one who knows where each was taken from.")
    pbMessage("\\w[14]CORD: Linas gets to her first. Keeps her moving, keeps her focused.")
    pbMessage("\\w[14]CORD: I'll activate the relay network from inside the Chamber as nodes are reinstalled. It requires someone here to anchor each connection.")
    pbMessage("\\w[14]CORD: And you —")
    pbMessage("\\w[14][He looks at the passage downward.]")
    pbMessage("\\w[14]CORD: You go ahead of both of them. The Root Veil is destabilised. Something is forming there — not hostile, not yet, but building.")
    pbMessage("\\w[14]CORD: If it destabilises fully before the nodes go back in, the reinstallation won't hold.")
    pbMessage("\\w[14]CORD: You need to buy us time.")
    $game_switches[GS::ACT3_COMPLETE] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Orret — optional Masque 11 meeting at Tessaveil Crossing
# Trigger: talking to Orret in Tessaveil Crossing (map 003) after SEAL_HALVRIS
# -----------------------------------------------------------------------------
def pbScene_OrretMeeting
  return if $game_switches[GS::MET_ORRET]
  pbFadeOutIn do
    pbMessage("\\w[14][A person is sitting on the Tessaveil bridge, legs dangling over the edge, watching the water below.]")
    pbMessage("\\w[14]ORRET: You're the one asking about the Carnival.")
    pbMessage("\\w[14]ORRET: I was in it for four years. Kept the inventory for the mineral collection department. I counted every node they pulled.")
    pbMessage("\\w[14]ORRET: I didn't know what they were. I just counted them. Logged them. Filed the paperwork.")
    pbMessage("\\w[14]ORRET: I left when I realised the paperwork was evidence.")
    choice = pbMessage("\\w[14]Respond:\n1) You were doing a job. That doesn't make you responsible.\n2) You still had a responsibility to say something sooner.", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_ORRET] = [$game_variables[GV::REL_ORRET] + 1, 10].min
      pbMessage("\\w[14]ORRET: Maybe. But knowing I could have said something and didn't — that's mine to carry.")
    else
      $game_variables[GV::REL_ORRET] = [$game_variables[GV::REL_ORRET] - 1, 0].max
      pbMessage("\\w[14]ORRET: I know. I'm not asking to be let off the hook. I'm just... working out what the hook weighs.")
    end
    pbMessage("\\w[14]ORRET: I want to fight you. Not to prove anything. Just — I've been sitting on this bridge for two weeks.")
    pbMessage("\\w[14]ORRET: I need to do something.")
    $game_switches[GS::MET_ORRET] = true
  end
end
