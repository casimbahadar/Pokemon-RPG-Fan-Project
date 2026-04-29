# =============================================================================
# NPCDialogue.rb — Pokemon Gilded
# =============================================================================
# All NPC dialogue methods. Called via pbNPCDialogue("Name") from map stubs.
# Methods named pbNPC_<Name_with_underscores>.
# Dialogue shifts based on story progress flags.
# =============================================================================

# ── CALDER HOLLOW (Map 001) ──────────────────────────────────────────────────

def pbNPC_Prof_Vellan
  if !$game_switches[GS::GAME_STARTED]
    pbChooseStarter
  elsif !$game_switches[GS::ACT1_COMPLETE]
    pbMessage("\\w[14]VELLAN: The Veilmarch festival has been running for three hundred years. This is the first year the Carnival arrived before the festival did.")
    pbMessage("\\w[14]VELLAN: Make of that what you will.")
  elsif !$game_switches[GS::ACT2_COMPLETE]
    pbMessage("\\w[14]VELLAN: The lake reading you brought back from Ashe — I've had three colleagues look at it. None of them disagree.")
    pbMessage("\\w[14]VELLAN: Whatever's leaching into the watershed, it's mineral-based. The composition matches the gilded fragments from the Outskirts facility.")
  elsif !$game_switches[GS::ACT3_COMPLETE]
    pbMessage("\\w[14]VELLAN: Ost's archive notes. I've been cross-referencing them with what I know of the geological record.")
    pbMessage("\\w[14]VELLAN: The pre-civilisation survey lines match the 18-node positions exactly. They knew the whole region's subsurface structure.")
    pbMessage("\\w[14]VELLAN: We just forgot we were living on top of a machine.")
  elsif !$game_switches[GS::ACT4_COMPLETE]
    pbMessage("\\w[14]VELLAN: Go. The reading from the deep relay monitors is getting worse by the hour.")
    pbMessage("\\w[14]VELLAN: I'll be right here, very usefully worrying.")
  else
    pbMessage("\\w[14]VELLAN: The recovery curves are better than the worst-case projections. Not as good as best-case. Exactly as complicated as expected.")
    pbMessage("\\w[14]VELLAN: Come back in a season. We'll have more data.")
  end
end

def pbNPC_Elder_Ashveil
  return unless $game_switches[GS::ELDER_ASHVEIL_ALIVE]
  if !$game_switches[GS::ACT1_COMPLETE]
    pbMessage("\\w[14]ELDER ASHVEIL: The shrine has been in our family for seven generations. No one has ever been able to fully open it.")
    pbMessage("\\w[14]ELDER ASHVEIL: It's been trying to tell us something. I rather hope someone figures out what, before I stop being able to ask.")
  elsif !$game_switches[GS::ACT2_COMPLETE]
    pbMessage("\\w[14]ELDER ASHVEIL: Cord is working too hard. He always has. It's a family trait — we pick up responsibilities we didn't ask for.")
    pbMessage("\\w[14]ELDER ASHVEIL: Tell him his grandmother says to eat something.")
  else
    pbMessage("\\w[14]ELDER ASHVEIL: [She looks tired.] I know what the shrine holds now. Cord told me.")
    pbMessage("\\w[14]ELDER ASHVEIL: I should have known sooner. I should have asked more questions. The trouble with inheriting something sacred is you assume it means what it always meant.")
  end
end

def pbNPC_Calder_Shrine_Attendant
  if !$game_switches[GS::GRID_TRUTH_KNOWN]
    pbMessage("\\w[14]SHRINE ATTENDANT: The shrine has been here longer than Calder Hollow. Longer than the festival. Longer than most things people remember.")
    pbMessage("\\w[14]SHRINE ATTENDANT: The Ashveil family tends it. Always have.")
  else
    pbMessage("\\w[14]SHRINE ATTENDANT: The Elder told me what Ost found. I've been standing here differently ever since.")
    pbMessage("\\w[14]SHRINE ATTENDANT: There's a relay inside the shrine — I can feel it activating. Something down below is running again.")
  end
end

# ── HOLLOW PASS (Map 002) ────────────────────────────────────────────────────

def pbNPC_Carnival_Poster_Reader
  pbMessage("\\w[14]TRAVELLER: 'The Solenne Carnival — experience the wonders of Sornfall's ancient heritage. Three weeks of performance, spectacle, and discovery.'")
  pbMessage("\\w[14]TRAVELLER: I've been to it twice before. Different region both times. They follow the festival seasons.")
  pbMessage("\\w[14]TRAVELLER: Last year they did this bit with these coloured minerals that lit up in patterns. Everyone loved it.")
end

def pbNPC_Route_Hiker_Pass
  if !$game_switches[GS::ACT1_COMPLETE]
    pbMessage("\\w[14]HIKER: The chalk marks on the posts aren't from any local tradition I know. The Carnival sets them up the season before they arrive.")
    pbMessage("\\w[14]HIKER: They're pretty. I just wonder why they need to mark so many paths.")
  else
    pbMessage("\\w[14]HIKER: Someone's been going along the posts and painting over the chalk marks. I don't know who.")
    pbMessage("\\w[14]HIKER: I suppose it doesn't matter anymore.")
  end
end

# ── TESSAVEIL CROSSING (Map 003) ────────────────────────────────────────────

def pbNPC_Orret
  if !$game_switches[GS::MET_ORRET]
    pbScene_OrretMeeting
  elsif !$game_switches[GS::SEAL_ORRET]
    pbMessage("\\w[14]ORRET: I've been thinking about what a Masque battle here would look like. Tessaveil is the right location for it — it connects everything.")
    pbMessage("\\w[14]ORRET: Are you ready?")
    choice = pbMessage("\\w[14]Battle Orret now?\n1) Yes.\n2) Not yet.", [1, 2], 1)
    pbMasqueBattle("Orret") if choice == 0
  elsif $game_switches[GS::POSTGAME_UNLOCKED]
    pbMessage("\\w[14]ORRET: The Arena is starting to come together. Took longer to get permits than to build it.")
    pbMessage("\\w[14]ORRET: The Tessaveil crossing authority was very interested in what 'accountability without self-destruction' meant, coming from me specifically.")
    pbMessage("\\w[14]ORRET: I told them it meant I wanted to build something rather than just apologise into the void.")
    pbMessage("\\w[14]ORRET: They gave me the permit.")
  else
    pbMessage("\\w[14]ORRET: [After winning the Poison Seal] I feel like I need to do something with this. The fight. The acknowledgment.")
    pbMessage("\\w[14]ORRET: A proper arena, maybe. Give people a place to test themselves here. The Crossing has always been a transit point. I want it to be a destination.")
  end
end

def pbNPC_Bridge_Guard
  if $game_switches[GS::DEEPSEAM_ROUTE_OPEN]
    pbMessage("\\w[14]BRIDGE GUARD: The deep entrance is open — you can feel the air pressure change at the crossing.")
    pbMessage("\\w[14]BRIDGE GUARD: Used to be warm down there. Now it's something else. Not cold. Just — present.")
  else
    pbMessage("\\w[14]BRIDGE GUARD: The Shallow Veil entrance is just past the east post. Don't go in without Veil gear — the Meter will start counting the moment you cross the threshold.")
  end
end

# ── MERCAVELL (Map 005) ──────────────────────────────────────────────────────

def pbNPC_Brisca
  if $game_switches[GS::SEAL_BRISCA]
    if $game_switches[GS::ACT4_COMPLETE]
      pbMessage("\\w[14]BRISCA: She's gone. She left without saying goodbye and I knew she would and it still — [She stops.]]")
      pbMessage("\\w[14]BRISCA: Forty years, I've known her. Forty years of watching her build the most beautiful thing I've ever been part of.")
      pbMessage("\\w[14]BRISCA: And she couldn't — [She stops again.]]")
      pbMessage("\\w[14]BRISCA: I hope she finds the rest of them. I mean that. I'm furious at her and I hope she finds them.")
    elsif $game_switches[GS::OUTSKIRTS_REVEALED]
      pbMessage("\\w[14]BRISCA: I left with full information. I knew exactly what was being taken and where and why she believed it was safe.")
      pbMessage("\\w[14]BRISCA: I disagreed. I left. I should have done more than that.")
      pbMessage("\\w[14]BRISCA: I keep thinking about what the line is between disagreeing and refusing to be complicit. I didn't draw it clearly enough.")
    else
      pbMessage("\\w[14]BRISCA: Welcome to Mercavell. The Stage Lantern Arena is the centrepiece of the festival every season.")
      pbMessage("\\w[14]BRISCA: If you want a proper test — I'm here.]")
    end
  else
    pbMasqueBattle("Brisca") rescue pbMessage("\\w[14]BRISCA: The arena is this way. Follow me.]")
  end
end

def pbNPC_Mercavell_Shopkeeper
  pbMessage("\\w[14]SHOPKEEPER: We carry basic Masks and Potion stock. Festival prices, but the quality's there.]")
  pbMessage("\\w[14]SHOPKEEPER: The Mask Merchant sets up near the arena during Veilmarch — better selection than I carry.]")
end

def pbNPC_Mask_Merchant_Perel
  if !$game_switches[GS::GAME_STARTED]
    pbMessage("\\w[14]PEREL: Not open yet — come back when the festival's running properly.")
  else
    pbShopInventory_MaskMerchantPerel
  end
end

# ── DROVEN SHELF (Map 008) ───────────────────────────────────────────────────

def pbNPC_Halvris
  if $game_switches[GS::SEAL_HALVRIS]
    if $game_switches[GS::ACT2_COMPLETE]
      pbMessage("\\w[14]HALVRIS: The fast-travel relay below Droven is holding steady. You can use it any time.")
      pbMessage("\\w[14]HALVRIS: I've been doing the geological surveys myself. The Cavern Echo here is actually stabilising — the active nodes are making a difference.")
    else
      pbMessage("\\w[14]HALVRIS: I knew something was wrong with the Underveil structure before anyone else did. The resonance in the Cavern Echo changed eight months ago.")
      pbMessage("\\w[14]HALVRIS: I didn't say anything because I didn't have proof. I had a feeling.")
      pbMessage("\\w[14]HALVRIS: A geologist shouldn't let feelings substitute for evidence. But sometimes the feeling is right.]")
    end
  else
    pbMasqueBattle("Halvris") rescue pbMessage("\\w[14]HALVRIS: The Cavern Echo Arena is accessible through the cliff face. Shall we?]")
  end
end

def pbNPC_Ost
  if !$game_switches[GS::MET_OST]
    pbMessage("\\w[14]OST: You're asking about the cave system? Excellent. Pull up a chair. I have forty years of notes and very few visitors who want to hear about them.")
    pbMessage("\\w[14]OST: The geological archive here at Droven Shelf is the oldest surface collection in Sornfall.]")
    $game_switches[GS::MET_OST] = true
  elsif $game_switches[GS::POSTGAME_UNLOCKED]
    pbMessage("\\w[14]OST: The Veil Archive is open in Allervast. Come find me there — better lighting, more wall space for the timeline charts.]")
    pbMessage("\\w[14]OST: I'm professionally delighted by everything that happened. The data we have now is extraordinary.")
    pbMessage("\\w[14]OST: I'm also aware that 'professionally delighted' is not the right register for most of it. I'm working on that.]")
  elsif $game_switches[GS::GRID_TRUTH_KNOWN]
    pbScene_ThornspireRecords rescue pbMessage("\\w[14]OST: The records — you've already seen them. Tell me if you have questions.]")
  else
    pbMessage("\\w[14]OST: Come back when you have the Thornspire connection. Callum's got half of what I need to complete the translation.]")
  end
end

# ── ALLERVAST (Map 010) ──────────────────────────────────────────────────────

def pbNPC_Tovi
  if $game_switches[GS::SEAL_TOVI]
    if $game_switches[GS::ACT4_COMPLETE]
      pbMessage("\\w[14]TOVI: I gave testimony to four different institutions. No one acted on it.")
      pbMessage("\\w[14]TOVI: The system held anyway. Because of people, not institutions.")
      pbMessage("\\w[14]TOVI: I'm not sure what conclusion to draw from that. I'm still drawing it.]")
    else
      pbMessage("\\w[14]TOVI: I left the Carnival ten years ago. I gave testimony. No one acted.")
      pbMessage("\\w[14]TOVI: That's not a reason to stop giving testimony. It's a reason to find different places to give it.]")
    end
  else
    pbMasqueBattle("Tovi") rescue pbMessage("\\w[14]TOVI: The Blank Stage Arena is in the central plaza. No field effects — just you, me, and what we've got.]")
  end
end

def pbNPC_Carnival_Performer_Pell
  if $game_switches[GS::UNVEILED_PELL]
    pbMessage("\\w[14]PELL: The shadow-act company I'm building is still small. Three people and a complicated prop budget.")
    pbMessage("\\w[14]PELL: But it's mine. That's — different from what I had before.]")
  elsif $game_switches[GS::ACT4_COMPLETE]
    pbMessage("\\w[14]PELL: I was the first one to suspect something was wrong. Not because I'm clever — because I was in charge of the prop inventory.")
    pbMessage("\\w[14]PELL: The same cases that held the minerals held the performance equipment. I noticed when the cases started coming back lighter.]")
    pbMessage("\\w[14]PELL: I told Brisca. She told Solenne. And then — [He stops.]]")
    pbMessage("\\w[14]PELL: And then we kept moving. Because the show was on.]")
  else
    pbMessage("\\w[14]PELL: Shadow-act is an underrated performance form. The audience tracks movement, not colour. Very honest artistically.")
    pbMessage("\\w[14]PELL: The Carnival's performing at the south plaza tonight. Come if you want.]")
  end
end

def pbNPC_Resonance_Hall_Receptionist
  return unless $game_switches[GS::ACT4_COMPLETE]
  pbMessage("\\w[14]RECEPTIONIST: Welcome to Resonance Hall. The current field effect this week is #{pbCurrentResonanceField}.")
  pbMessage("\\w[14]RECEPTIONIST: Consecutive wins earn you Prize Tokens. Top prize: Solenne's Mask — Tier 3, Fire/Psychic overlay, unique passive.")
end

def pbCurrentResonanceField
  week = (Time.now.to_i / (7 * 24 * 3600)) % 13
  fields = ["Stage Lantern", "Cavern Echo", "Blank Stage", "Pollen Veil", "Boiling Springs",
            "Forge Vent", "Deep Seam", "Static Field", "Spore Bloom", "Arena Stone",
            "Shrine Light", "Soul Hollow", "Abyssal Dark"]
  fields[week]
end

# ── FERRENVEIL (Map 014) ─────────────────────────────────────────────────────

def pbNPC_Sela
  if $game_switches[GS::SEAL_SELA]
    pbMessage("\\w[14]SELA: The springs are recovering. The thermal gradient is back within two degrees of baseline.")
    pbMessage("\\w[14]SELA: I measure it every morning. I'll keep measuring it until I'm sure it's stable. That might take years. That's fine.]")
  else
    pbMasqueBattle("Sela") rescue pbMessage("\\w[14]SELA: The Boiling Springs Arena is through the bathhouse. Mind the steam vents.]")
  end
end

def pbNPC_Brennu
  if $game_switches[GS::SEAL_BRENNU]
    pbMessage("\\w[14]BRENNU: [He laughs.] The Forge Vent's not quite the same without a full Carnival crowd, is it?")
    pbMessage("\\w[14]BRENNU: I hand-made three of the Masks. The ones with the crescent detail on the edge. Can you guess which three?]")
  else
    pbMasqueBattle("Brennu") rescue pbMessage("\\w[14]BRENNU: The Forge Vent is just this way! Try not to look directly at the vents, ha!]")
  end
end

# ── FERRENVEIL HEIGHTS (Map 015) ────────────────────────────────────────────

def pbNPC_Maren
  if $game_switches[GS::SEAL_MAREN]
    if $game_switches[GS::DEEPSEAM_ROUTE_OPEN]
      pbMessage("\\w[14]MAREN: The deep route's been open for a while now. No sign of secondary excavation.")
      pbMessage("\\w[14]MAREN: I check it weekly. Old habits.]")
    else
      pbScene_MarenOpensRoute
    end
  else
    pbMasqueBattle("Maren") rescue pbMessage("\\w[14]MAREN: The Deep Seam arena is cut into the ridge. Follow the survey flags.]")
  end
end

# ── THORNSPIRE VILLAGE (Map 016) ────────────────────────────────────────────

def pbNPC_Callum
  if $game_switches[GS::SEAL_CALLUM]
    if $game_switches[GS::GRID_TRUTH_KNOWN]
      pbMessage("\\w[14]CALLUM: The documents are at Ost's archive now. Better preservation environment than I could offer.")
      pbMessage("\\w[14]CALLUM: I spent three months translating them. Worth it. I wish the context had been different.]")
    else
      pbScene_ThornspireRecords
    end
  else
    pbMasqueBattle("Callum") rescue pbMessage("\\w[14]CALLUM: The Static Field generator is at the village east wall. Careful — it affects held items.]")
  end
end

def pbNPC_Thornspire_Elder
  if $game_switches[GS::GRID_TRUTH_KNOWN]
    pbMessage("\\w[14]THORNSPIRE ELDER: We've kept those records because our predecessors kept them. We never knew why.")
    pbMessage("\\w[14]THORNSPIRE ELDER: Now we do. Sometimes the reason arrives late. That doesn't mean the keeping was wasted.]")
  else
    pbMessage("\\w[14]THORNSPIRE ELDER: This village has been isolationist by design for generations. We keep records that no one else does.")
    pbMessage("\\w[14]THORNSPIRE ELDER: Callum thinks that's valuable. He might be right.]")
  end
end

# ── DEEPMERE (Map 022) ───────────────────────────────────────────────────────

def pbNPC_Dorlan
  if $game_switches[GS::SEAL_DORLAN]
    if $game_switches[GS::ORRET_ARENA_BUILT]
      pbMessage("\\w[14]DORLAN: The Arena up at Tessaveil — I've heard about it. The Poison-type practitioner who built it.]")
      pbMessage("\\w[14]DORLAN: Accountability without self-destruction. [Pause.] I might go up and fight him. Just to see what that looks like in practice.]")
    else
      pbMessage("\\w[14]DORLAN: The community is stable. The water quality readings have been improving for six weeks.")
      pbMessage("\\w[14]DORLAN: I still check the upper passage every morning for signs of Carnival activity. Old reflex.]")
    end
  else
    if $game_switches[GS::DEEPMERE_FOUND]
      pbMessage("\\w[14]DORLAN: Are you ready?")
      choice = pbMessage("\\w[14]Challenge Dorlan?\n1) Yes.\n2) Not yet.", [1, 2], 1)
      pbMasqueBattle("Dorlan") if choice == 0
    else
      pbScene_DeepmerDiscovery
    end
  end
end

def pbNPC_Deepmere_Resident
  if !$game_switches[GS::DEEPMERE_FOUND]
    pbMessage("\\w[14][They look at you with caution.]")
    pbMessage("\\w[14]RESIDENT: Dorlan said you might be alright. She doesn't say that often.]")
  elsif $game_switches[GS::ROOT_VEIN_STABLE]
    pbMessage("\\w[14]RESIDENT: The resonance in the walls is different since the grid came back up. Less anxious. That's the only word for it.")
    pbMessage("\\w[14]RESIDENT: We've lived with anxious walls for three years. This feels — quieter.]")
  else
    pbMessage("\\w[14]RESIDENT: We've known something was wrong for years. We just didn't have a name for it — or a way out.]")
  end
end

# ── GENERAL USE ──────────────────────────────────────────────────────────────

def pbNPC_Generic_Trainer
  pbMessage("\\w[14]TRAINER: I've been working on my Veil Form strategy. Going underground changes everything about how you have to think.")
end

def pbNPC_Generic_Townsfolk
  lines = [
    "\\w[14]TOWNSFOLK: The Veilmarch is the biggest festival of the year. Everything closes and everyone celebrates.",
    "\\w[14]TOWNSFOLK: Masks are traditional — the artisans in Mercavell make them by hand. The Carnival ones are a bit different.",
    "\\w[14]TOWNSFOLK: I went underground once. Didn't stay long. The Veil Meter went to thirty percent before I turned around.",
    "\\w[14]TOWNSFOLK: Cord Ashveil's been doing Masque battles since he was twelve. He's very good. Very irritating about it too.",
    "\\w[14]TOWNSFOLK: The Deepmere community sends traders up through the Crossing sometimes. Good prices on cave mushrooms."
  ]
  pbMessage(lines[rand(lines.length)])
end
