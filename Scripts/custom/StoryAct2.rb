# =============================================================================
# StoryAct2.rb — Pokemon Gilded
# =============================================================================
# Act 2 story scenes: Masques 4–7, locations 11–22
# Contamination spreads, Linas fractures, Maren re-opens the deep route,
# Deepmere is found.
# =============================================================================

# -----------------------------------------------------------------------------
# Scene: Lake Gildmere arrival — Ashe notices contamination first
# Trigger: entering map 013 (Lake Gildmere) after ACT1_COMPLETE
# -----------------------------------------------------------------------------
def pbScene_GildmereArrival
  return if $game_switches[GS::DEEPMERE_FOUND]  # don't replay
  pbFadeOutIn do
    pbMessage("\\w[14]The lake should be silver-blue. This colour is wrong.")
    pbMessage("\\w[14][A young woman is crouching at the water's edge, running her fingers through the gold-tinted shallows.]")
    pbMessage("\\w[14]ASHE: Three weeks ago the margins started gilding. Now it's past the ferry dock.")
    pbMessage("\\w[14]ASHE: You're from outside the region? Then you've seen what it looks like when things go wrong slowly.")
    pbMessage("\\w[14]ASHE: My name's Ashe. I tend the botanical margins here. Or I used to — half of them are gone.")
    pbMessage("\\w[14]ASHE: The contamination flows from upstream. Something in the Allervast watershed.")
    pbMessage("\\w[14]ASHE: If you're heading further in, I'll walk with you a while. I know every inlet this lake has.")
    $game_switches[GS::MET_SOLENNE] = true  # Ashe becomes ally — reuse proximity flag
  end
end

# -----------------------------------------------------------------------------
# Scene: Ashe traces contamination source
# Trigger: after defeating Ashe (Masque 4, handled in MasqueArenas.rb)
# -----------------------------------------------------------------------------
def pbScene_AshePostBattle
  pbFadeOutIn do
    pbMessage("\\w[14]ASHE: You're stronger than I expected. Good — I needed to know you could handle what's down there.")
    pbMessage("\\w[14]ASHE: I've been mapping the contamination gradient. It peaks directly below the Allervast Outskirts facility.")
    pbMessage("\\w[14]ASHE: Something they removed from underground. The lake started dying three months after the Carnival arrived.")
    pbMessage("\\w[14]ASHE: The plants are still trying to grow through it. That's either hope or stubbornness. I haven't decided which.")
    pbMessage("\\w[14]ASHE: Take this. It's a water-quality reader. When you're underground, it'll show you how close you are to a node site.")
    $bag.pbStoreItem(:VEILMETERDEVICE, 1)
    pbMessage("\\w[14]ASHE: Come back when the lake is clean. I'll make tea.")
    pbSeal_Ashe_Complete if !$game_switches[GS::SEAL_ASHE]
  end
end

def pbSeal_Ashe_Complete
  $game_switches[GS::SEAL_ASHE] = true
  $game_variables[GV::MASQUES_EARNED] += 1
  pbMessage("\\w[14]You received the Pollen Seal!")
  $PokemonBag.pbStoreItem(:MASQUERIBBON4)
end

# -----------------------------------------------------------------------------
# Scene: Linas fracture at Ferrenveil
# Trigger: entering Ferrenveil (map 014) with ACT1_COMPLETE and SEAL_ASHE
# -----------------------------------------------------------------------------
def pbScene_LinasFracture
  return if $game_switches[GS::LINAS_FRACTURE]
  return unless $game_switches[GS::SEAL_ASHE]
  pbFadeOutIn do
    pbMessage("\\w[14][Linas is standing outside the hot spring entrance, arms folded, watching the steam rise from a Veil Rift in the road.]")
    pbMessage("\\w[14]LINAS: She told us the mineral extraction was controlled. Measured. That it healed the caves.")
    pbMessage("\\w[14]LINAS: I watched them remove the seventh one. It came loose and the whole gallery shook for ten seconds.")
    pbMessage("\\w[14]LINAS: She said that was just settling. The earth adjusting.")
    pbMessage("\\w[14]LINAS: Lake Gildmere is golden. The springs here have pressure drops. The Veil Rifts are spreading.")
    choice = pbMessage("\\w[14]LINAS: Maybe I just didn't want to see it. Was I stupid to believe her?\n1) You trusted someone you loved.\n2) You should have asked harder questions.", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_LINAS] = [$game_variables[GV::REL_LINAS] + 1, 10].min
      pbMessage("\\w[14]LINAS: ...That's probably the most honest answer I was going to get.")
    else
      $game_variables[GV::REL_LINAS] = [$game_variables[GV::REL_LINAS] - 1, 0].max
      pbMessage("\\w[14]LINAS: Yeah. I know.")
    end
    pbMessage("\\w[14]LINAS: I'm going back in with her to talk. Not to fix everything. Just to talk.")
    pbMessage("\\w[14]LINAS: If something happens — if she won't stop — I need you to know I'm not going to pretend it's fine.")
    $game_switches[GS::LINAS_FRACTURE] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: The Veiled Road ambush
# Trigger: mid-route event on map 009 after SEAL_HALVRIS and SEAL_BRISCA
# -----------------------------------------------------------------------------
def pbScene_VeiledRoadAmbush
  return if $game_switches[GS::LINAS_VEILED_ROAD]
  pbFadeOutIn do
    pbMessage("\\w[14][The Carnival chalk on the posts here is fresh. The road smells of torch oil and sawdust.]")
    pbMessage("\\w[14][A performer in a half-mask steps out from behind a wagon wheel.]")
    pbMessage("\\w[14]VIRON: You've been asking about the Outskirts. Solenne prefers quiet visitors.")
    pbMessage("\\w[14]VIRON: This is a friendly suggestion to take the long road.")
    pbBattle_CarnivalEnforcer_Viron
    pbMessage("\\w[14]VIRON: [After losing] Alright. You've made your point.")
    pbMessage("\\w[14]VIRON: You should know — she genuinely believes the extraction is harmless. That matters, when you talk to her.")
    pbMessage("\\w[14]VIRON: The rest of us... I don't know anymore.")
    $game_switches[GS::LINAS_VEILED_ROAD] = true
  end
end

def pbBattle_CarnivalEnforcer_Viron
  trainer = PokeBattle_Trainer.new("Viron", :CARNIVALENFORCER)
  party = [
    pbLoadFakemon(:VEILHOUND, 30),
    pbLoadFakemon(:GRIMTINSEL, 32),
    pbLoadFakemon(:ASHENKIN, 33)
  ]
  pbTrainerBattle(trainer, party,
    "\\w[14]VIRON: I'm not angry. I just need you to stop.",
    "\\w[14]VIRON: You're better at this than I expected.",
    noExpOnLoss: false)
end

# -----------------------------------------------------------------------------
# Scene: Maren opens the deep mine route
# Trigger: after defeating Maren (Masque 7, handled in MasqueArenas.rb)
# -----------------------------------------------------------------------------
def pbScene_MarenOpensRoute
  return if $game_switches[GS::DEEPSEAM_ROUTE_OPEN]
  pbFadeOutIn do
    pbMessage("\\w[14]MAREN: When I left the Carnival I sealed this route myself. Packed the entrance with six tons of gravel.")
    pbMessage("\\w[14]MAREN: I thought sealing it would stop them. It just meant they dug a different hole.")
    pbMessage("\\w[14]MAREN: I should have stayed and fought it from the inside. I made the comfortable choice.")
    pbMessage("\\w[14]MAREN: [She turns to the sealed rockface. Her Steelix moves into position.]")
    pbMessage("\\w[14]MAREN: I'm opening it now. That's not comfortable. But it's right.")
    pbMessage("\\w[14][The rockface grinds inward. Cold air rushes out — and with it, a low resonant hum, like a string being plucked far below.]")
    pbMessage("\\w[14]MAREN: The Deepmere community is down there. They know things about this system that nobody on the surface does.")
    pbMessage("\\w[14]MAREN: Tell them Maren sent you. And tell them I'm sorry it took this long.")
    $game_switches[GS::DEEPSEAM_ROUTE_OPEN] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Thornspire Village records revelation
# Trigger: talking to Callum's archive contact after SEAL_CALLUM
# -----------------------------------------------------------------------------
def pbScene_ThornspireRecords
  return if $game_switches[GS::GRID_TRUTH_KNOWN]
  return unless $game_switches[GS::SEAL_CALLUM]
  pbFadeOutIn do
    pbMessage("\\w[14]OST: I've had this collection for forty years. Inherited from my predecessor, who got it from hers.")
    pbMessage("\\w[14]OST: Callum's translation is good — better than mine was. Here.")
    pbMessage("\\w[14][He spreads a long paper across the archive table. Diagrams: eighteen circles arranged in a precise grid.]")
    pbMessage("\\w[14]OST: Not a ceremonial display. A regulation grid. Eighteen nodes distributed across the Sornfall cave system.")
    pbMessage("\\w[14]OST: Each node — what we've been calling Masks — was physically anchored in a niche in the Resonance Chamber.")
    pbMessage("\\w[14]OST: Together they regulated energy flow between the surface and the Underveil. The ecosystem balance depended on them.")
    pbMessage("\\w[14]OST: The Carnival didn't steal relics. They removed load-bearing components from a machine that's still running.")
    pbMessage("\\w[14][A long silence.]")
    pbMessage("\\w[14]OST: Twelve have been removed. The system is failing. The question is how many you can put back — and whether it's enough.")
    $game_switches[GS::GRID_TRUTH_KNOWN] = true
    pbMessage("\\w[14]Ost added his notes to your archive.")
    $bag.pbStoreItem(:MASKARCHIVELOG, 1)
  end
end

# -----------------------------------------------------------------------------
# Scene: Deepmere discovery
# Trigger: entering Deepmere (map 022) for the first time
# -----------------------------------------------------------------------------
def pbScene_DeepmerDiscovery
  return if $game_switches[GS::DEEPMERE_FOUND]
  return unless $game_switches[GS::DEEPSEAM_ROUTE_OPEN]
  pbFadeOutIn do
    pbMessage("\\w[14][The passage opens into a vast chamber. Lights below — warm ones, hand-made, strung across rock spires.]")
    pbMessage("\\w[14][People. A whole settlement. Underground, unseen.]")
    pbMessage("\\w[14][A figure blocks the path — tall, arms folded, expression absolutely unreadable.]")
    pbMessage("\\w[14]DORLAN: Stop there. Who sent you?")
    choice = pbMessage("\\w[14]You need to answer: who sent you?\n1) Maren sent me.\n2) No one. I followed the humming.", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_LINAS] = [$game_variables[GV::MASQUES_EARNED], GV::REL_LINAS]
      pbMessage("\\w[14]DORLAN: Maren. [Pause.] She said she'd send someone eventually.")
      pbMessage("\\w[14]DORLAN: Doesn't mean I trust you. But I'll listen.")
    else
      pbMessage("\\w[14]DORLAN: The humming. [A different expression — harder to read.] That's either honest or very well rehearsed.")
      pbMessage("\\w[14]DORLAN: We'll see which.")
    end
    pbMessage("\\w[14]DORLAN: We've been here for twelve years. Surface people either don't know we exist or don't want to.")
    pbMessage("\\w[14]DORLAN: The Carnival knows. They avoid us. Which tells you everything.")
    pbMessage("\\w[14]DORLAN: We can talk. After you prove you're worth talking to.")
    $game_switches[GS::DEEPMERE_FOUND] = true
    pbMessage("\\w[14]You discovered Deepmere.")
  end
end

# -----------------------------------------------------------------------------
# Scene: Dorlan post-battle reconciliation
# Trigger: after defeating Dorlan (Masque 10, handled in MasqueArenas.rb)
# -----------------------------------------------------------------------------
def pbScene_DorlanReconciliation
  pbFadeOutIn do
    pbMessage("\\w[14]DORLAN: [Breathing hard.] I thought you were Carnival. The way you came down — confident, with intent.")
    pbMessage("\\w[14]DORLAN: People who come here confident are usually here to take something.")
    choice = pbMessage("\\w[14]Respond:\n1) I came to help.\n2) I'm not confident. I just didn't have a choice.", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_CORD] = [$game_variables[GV::REL_CORD] + 1, 10].min
      pbMessage("\\w[14]DORLAN: People who come to help usually mean it for five minutes. Then they leave.")
    else
      $game_variables[GV::REL_ORRET] = [$game_variables[GV::REL_ORRET] + 1, 10].min
      pbMessage("\\w[14]DORLAN: ...That I believe more than the first answer.")
    end
    pbMessage("\\w[14]DORLAN: There's a camp in the Underveil Deep we've been watching. Solenne set it up a month ago.")
    pbMessage("\\w[14]DORLAN: She's been down there alone. The rest of the Carnival doesn't know.")
    pbMessage("\\w[14]DORLAN: That either means she's trying to fix what she broke, or she's trying to finish the job without witnesses.")
    pbMessage("\\w[14]DORLAN: I don't know which. But you should find out.")
    $game_switches[GS::SOLENNE_DESCENDS] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Act 2 complete — the system's true purpose understood
# Trigger: after GRID_TRUTH_KNOWN + SEAL_DORLAN + DEEPMERE_FOUND
# -----------------------------------------------------------------------------
def pbScene_Act2Complete
  return if $game_switches[GS::ACT2_COMPLETE]
  return unless $game_switches[GS::GRID_TRUTH_KNOWN] &&
                $game_switches[GS::DEEPMERE_FOUND] &&
                $game_switches[GS::SEAL_DORLAN]
  pbFadeOutIn do
    pbMessage("\\w[14][Cord finds you at the Deepmere entrance. He looks like he hasn't slept.]")
    pbMessage("\\w[14]CORD: Ost sent me his notes. I've been reading the Thornspire records for six hours.")
    pbMessage("\\w[14]CORD: The shrine at Calder Hollow — it's a node site. The one we couldn't open. My grandmother had the wrong key.")
    pbMessage("\\w[14]CORD: There are seven still active. Nine have been removed by the Carnival. Two more were lost long before them.")
    pbMessage("\\w[14]CORD: Seven active, eleven gone. Ost says the threshold for stability is nine.")
    pbMessage("\\w[14]CORD: We're two short of stable and falling.")
    pbMessage("\\w[14]CORD: Solenne is underground trying to put them back. She took the ones from Allervast. She's been at it for weeks.")
    pbMessage("\\w[14]CORD: She can't do it alone — the Resonance Chamber requires all remaining nodes present simultaneously.")
    pbMessage("\\w[14]CORD: We need to get to her before the system fails completely.")
    $game_switches[GS::ACT2_COMPLETE] = true
  end
end
