# =============================================================================
# StoryAct4.rb — Pokemon Gilded
# =============================================================================
# Act 4 + ending: Root Veil descent, Solenne found, three-way effort,
# final battle, bittersweet ending cutscene, True Unveiling (post-game).
# =============================================================================

# -----------------------------------------------------------------------------
# Scene: Descending through The Ascent toward the Root Veil
# Trigger: player enters The Ascent (map 026) after ACT3_COMPLETE
# -----------------------------------------------------------------------------
def pbScene_AscentDescent
  pbFadeOutIn do
    pbMessage("\\w[14][The Ascent is misnamed. It descends.]")
    pbMessage("\\w[14][The architecture here is older than anything on the surface — pre-civilisation, pre-festival, pre-everything the people of Sornfall remember.]")
    pbMessage("\\w[14][Your Poketch Veil Meter is at maximum. Every Pokemon in your party has Veil Form activated or is resisting it.]")
    pbMessage("\\w[14][Something pulses below. Not hostile. Not yet.]")
    pbMessage("\\w[14][A message from Cord through the relay:]")
    pbMessage("\\w[14]CORD [relay]: I've got five of seven relay points active. The other two need on-site triggering near the root.]")
    pbMessage("\\w[14]CORD [relay]: Solenne is ahead of you. Linas found her — they're moving. Just — don't let the entity finish forming before you get there.]")
  end
end

# -----------------------------------------------------------------------------
# Scene: Finding Solenne at the Root Vein
# Trigger: entering the Root Veil (map 027) for the first time
# -----------------------------------------------------------------------------
def pbScene_SolenneAtRootVein
  return if $game_switches[GS::SOLENNE_FOUND]
  pbFadeOutIn do
    pbMessage("\\w[14][The Root Veil chamber. The walls are mineral — not stone, not crystal, something between. They pulse.]")
    pbMessage("\\w[14][Solenne is kneeling near the central formation. Around her: open Mask cases. Most are empty. Some aren't.]")
    pbMessage("\\w[14][She is exhausted. Three weeks of exhausted. She looks up.]")
    pbMessage("\\w[14]SOLENNE: You took your time.")
    pbMessage("\\w[14]LINAS: [From behind you] She's been saying that to every person who arrives like she planned the whole reunion.]")
    pbMessage("\\w[14]SOLENNE: I did plan the reunion. The plan just didn't account for... [She gestures at the pulsing walls.] ...the pace.")
    pbMessage("\\w[14]SOLENNE: I've got six back in. The Chamber needs nine. Cord's relay work should bring it to seven.")
    pbMessage("\\w[14]SOLENNE: I need two more moments where someone holds a node in place while the system tries to reject it. My hands are spent.")
    choice = pbMessage("\\w[14]Respond:\n1) Tell me what to do.\n2) Why didn't you ask for help from the start?", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_SOLENNE] = [$game_variables[GV::REL_SOLENNE] + 1, 10].min
      pbMessage("\\w[14]SOLENNE: [Something in her face shifts.] Take that one. [She points.] Hold it against the left formation. Don't let go when it pushes back.")
    else
      pbMessage("\\w[14]SOLENNE: Because the Carnival was my responsibility. The damage was mine. The repair had to be mine.")
      pbMessage("\\w[14]SOLENNE: That's not noble. It's just — I couldn't ask anyone else to carry what I'd done.")
      pbMessage("\\w[14]LINAS: [Quietly] That's not how it works, Solenne.")
      pbMessage("\\w[14]SOLENNE: I know. [Beat.] I know that now.")
    end
    $game_switches[GS::SOLENNE_FOUND] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Final stabilisation effort — before the boss battle
# Trigger: after SOLENNE_FOUND, interacting with the central formation
# -----------------------------------------------------------------------------
def pbScene_StabilisationAttempt
  return if $game_switches[GS::ROOT_VEIN_STABLE]
  pbFadeOutIn do
    pbMessage("\\w[14][You hold the node against the formation. The formation pushes back — not violently, but persistently, like a door that doesn't want to close.]")
    pbMessage("\\w[14][Solenne's hands cover yours. Linas takes the second node and presses it into the adjacent niche.]")
    pbMessage("\\w[14][From the relay: Cord's voice.]")
    pbMessage("\\w[14]CORD [relay]: Seven relay points active. The Chamber is responding. Keep — keep holding —")
    pbMessage("\\w[14][The formation shakes. The pulsing in the walls quickens — and then something at the centre of the chamber separates from the rock.]")
    pbMessage("\\w[14][Not born. Not summoned. Formed — out of the imbalance itself, given shape by nine months of instability.]")
    pbMessage("\\w[14][It is not angry. It is what anger becomes when it has no single target and nowhere to go.]")
    pbMessage("\\w[14]SOLENNE: [Stepping back] It needs the last two nodes to dissolve. It can't hold form once the grid reaches nine.]")
    pbMessage("\\w[14]SOLENNE: But the grid won't reach nine while it's actively disrupting the connections. Someone has to fight it.]")
    pbMessage("\\w[14]LINAS: [Looking at you] That's you.")
  end
end

# -----------------------------------------------------------------------------
# Final Boss: Root Vein Entity (Aureveil/Vaundral overlap)
# Called after StabilisationAttempt scene
# -----------------------------------------------------------------------------
def pbScene_FinalBoss
  return if $game_switches[GS::ROOT_VEIN_STABLE]
  pbFadeOutIn do
    pbMessage("\\w[14][The entity resolves into form. It is two things trying to be one thing — Aureveil's crystalline silhouette and Vaundral's cavern depth, overlapping.]")
    pbMessage("\\w[14][It does not speak. It waits.]")
  end
  # Field effect: Root Veil Zone (highest tier — all Veil abilities active, 2.5× SE)
  pbActivateArena(:RootVeilZone) rescue nil
  # Battle
  trainer = PokeBattle_Trainer.new("Root Vein Entity", :LEGENDARYBOSS)
  party = [pbLoadFakemon(:ROOTVEINENTITY, 70)]
  result = pbTrainerBattle(trainer, party,
    "",  # no pre-battle message — scene already handled it
    "\\w[14][The entity's form begins to fracture.]",
    canLose: false)
  pbScene_FinalBossConclusion(result)
end

def pbScene_FinalBossConclusion(won)
  pbFadeOutIn do
    pbMessage("\\w[14][The entity does not fall. It dissolves — slowly, like morning fog in sunlight, rather than a defeated thing.]")
    pbMessage("\\w[14][The last two nodes click into place. From somewhere above — far above, through miles of rock — a sound travels down.]")
    pbMessage("\\w[14][Not music. Something before music. Something the caves have been trying to make for nine months and finally can.]")
    pbMessage("\\w[14]CORD [relay, breathless]: It's holding. Nine nodes active. The Chamber's — it's running. It's actually running.]")
    pbMessage("\\w[14][Solenne sits down on the floor. She doesn't cry. She just sits there.]")
    pbMessage("\\w[14]LINAS: [Softly] Is it enough?")
    pbMessage("\\w[14]CORD [relay]: It'll hold. It won't be at full capacity. Some of the areas that lost coverage — they'll recover slowly. Years, maybe.")
    pbMessage("\\w[14]CORD [relay]: But it'll hold.]")
    pbMessage("\\w[14][Solenne looks at the now-quiet niches around the chamber. Nine glowing. Nine dark.]")
    pbMessage("\\w[14]SOLENNE: The other nine —")
    pbMessage("\\w[14]LINAS: Were lost before you arrived. Ost's records. Some of them have been gone for centuries.]")
    pbMessage("\\w[14][Solenne looks at this information for a long time.]")
    pbMessage("\\w[14]SOLENNE: I thought I'd broken everything. [Pause.] I only broke most of it.]")
    pbMessage("\\w[14]LINAS: That's a strange thing to be relieved about.")
    pbMessage("\\w[14]SOLENNE: It's a strange day.")
    $game_switches[GS::ROOT_VEIN_STABLE] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: Ending cutscene — bittersweet resolution
# Trigger: after ROOT_VEIN_STABLE, player exits Root Veil toward surface
# -----------------------------------------------------------------------------
def pbScene_Ending
  return if $game_switches[GS::ACT4_COMPLETE]
  return unless $game_switches[GS::ROOT_VEIN_STABLE]
  pbFadeOutIn do
    pbMessage("\\w[14][Three days later. Surface. Calder Hollow.]")
    pbMessage("\\w[14][The gilded tint in the fountain is fading. Ashe's botanical monitors show slow recovery beginning in the lake margin.]")
    pbMessage("\\w[14][The Carnival has disbanded. Brisca organised the return of equipment. Some performers stayed in Sornfall. Some left quietly.]")
    pbMessage("\\w[14][Cord is sitting on the shrine steps. He has Ost's paper spread across his knees.]")
    pbMessage("\\w[14]CORD: The seven active nodes are holding. The relay network I set up will monitor pressure for instability.]")
    pbMessage("\\w[14]CORD: Linas is staying underground. She asked me to tell you — she's not lost down there. She's working.)
    pbMessage("\\w[14]CORD: She said the caves are actually very interesting when they're not trying to destabilise the surface world.]")
    pbMessage("\\w[14][A small sound — nearly a laugh.]")
    pbMessage("\\w[14]CORD: Solenne left this morning. Before dawn. She didn't say goodbye to anyone — but she left a note at the Veil Archive office.")
    pbMessage("\\w[14]CORD: 'I'm going to find the other nine. I don't know if that's possible. I'm going to try anyway.' That's all it said.]")
    pbMessage("\\w[14]CORD: [He folds the paper.] Is that a redemption arc? I don't know. Maybe it's just someone deciding what the rest of their life is for.]")

    rel_cord = $game_variables[GV::REL_CORD]
    if rel_cord >= 7
      pbMessage("\\w[14]CORD: You stuck around when you didn't have to. That matters.")
      pbMessage("\\w[14]CORD: Come back when the autumn festival is on. If there is one. I think there will be.")
    elsif rel_cord >= 4
      pbMessage("\\w[14]CORD: I don't really know how to thank you. So I won't. But — I'm glad you were there.]")
    else
      pbMessage("\\w[14]CORD: We didn't agree on much. But the grid's holding. That's what counts.]")
    end

    pbMessage("\\w[14][The shrine behind him glows faintly. Nine points of light, visible through the stone.]")
    pbMessage("\\w[14][Stable. Probably.]")
    pbMessage("\\w[14][That's enough.]")

    pbMessage("\\w[14] ")
    pbMessage("\\w[14]— POKEMON GILDED —")
    pbMessage("\\w[14] ")
    pbMessage("\\w[14]The story continues. The Unveiled Circuit awaits.")
    pbMessage("\\w[14]Check the notice board at Allervast for post-game content.")

    $game_switches[GS::ACT4_COMPLETE] = true
    $game_switches[GS::POSTGAME_UNLOCKED] = true
  end
end

# -----------------------------------------------------------------------------
# Scene: True Unveiling cutscene
# Called from MasqueArenas.rb check_unveiled_completion when all 6 Unveiled done
# -----------------------------------------------------------------------------
def pbScene_TrueUnveiling
  pbFadeOutIn do
    pbMessage("\\w[14][The Resonance Chamber. All eighteen niches.]")
    pbMessage("\\w[14][Nine glow — the active nodes. Nine are dark.]")
    pbMessage("\\w[14][And then, from somewhere impossibly far below, something moves upward through the rock.]")
    pbMessage("\\w[14][Not the entity. Not destabilisation. Something returning.]")
    pbMessage("\\w[14][A light enters the tenth niche. Then the eleventh.]")
    pbMessage("\\w[14][A message — from Solenne, through Cord's relay:]")
    pbMessage("\\w[14]SOLENNE [relay, distant]: I found two more. They were in a ruin in the northern highlands. Pre-civilisation storage site.]")
    pbMessage("\\w[14]SOLENNE [relay]: I'm sending them through the transit system. Don't ask how. Just receive them.]")
    pbMessage("\\w[14][Twelve niches glowing now. Then thirteen. Then fourteen.]")
    pbMessage("\\w[14][Cord enters the Chamber. He stops. He looks at the fourteen lit niches and four dark ones.]")
    pbMessage("\\w[14]CORD: She found four more?]")
    pbMessage("\\w[14]LINAS [from the passage below]: She found four more. The transmission is still going. I think there are more coming.]")
    pbMessage("\\w[14][Fifteen. Sixteen. Seventeen.]")
    pbMessage("\\w[14][The Chamber changes. The darkness that was 'something missing rather than absent' — leaves.]")
    pbMessage("\\w[14][Eighteen.]")
    pbMessage("\\w[14][A sound. Not music. Not before music.]")
    pbMessage("\\w[14][Music.]")
    pbMessage("\\w[14]CORD: [Quietly] 'It's enough. It'll hold.' [Beat.] I was wrong about what enough was.]")
    pbMessage("\\w[14][The grid — complete, for the first time in living memory — hums.]")
    pbMessage("\\w[14] ")
    pbMessage("\\w[14]— TRUE UNVEILING —")
    pbMessage("\\w[14]The True Underveil Extension is now accessible.")
    pbMessage("\\w[14]Aureveil and Vaundral await deep below.")
  end
end

# -----------------------------------------------------------------------------
# Scene: Solenne's Arc — 4 optional post-game quiet scenes
# Each triggered by specific post-game location visits
# -----------------------------------------------------------------------------
def pbScene_SolenneArc1
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  return if $game_variables[GV::REL_SOLENNE] >= 1 rescue false
  pbFadeOutIn do
    pbMessage("\\w[14][Allervast Outskirts. The mining facility is closed. Someone has bolted the outer doors from the outside.]")
    pbMessage("\\w[14][Solenne is standing at the fence. She has a notebook. She's not writing in it.]")
    pbMessage("\\w[14]SOLENNE: I thought coming here would feel like something.")
    pbMessage("\\w[14]SOLENNE: It just looks like a fence.")
    pbMessage("\\w[14][She doesn't seem to mind you being here.]")
    pbMessage("\\w[14]SOLENNE: The Carnival wasn't the extraction. The extraction was — a mistake inside the Carnival. I keep trying to separate those things.")
    pbMessage("\\w[14]SOLENNE: I don't know if they're separable.")
    $game_variables[GV::REL_SOLENNE] = [$game_variables[GV::REL_SOLENNE] + 1, 10].min
  end
end

def pbScene_SolenneArc2
  return unless $game_switches[GS::POSTGAME_UNLOCKED] && $game_variables[GV::REL_SOLENNE] >= 1
  return if $game_variables[GV::REL_SOLENNE] >= 3 rescue false
  pbFadeOutIn do
    pbMessage("\\w[14][Lake Gildmere. Ashe is here too — she and Solenne are standing at opposite ends of the dock, not speaking.]")
    pbMessage("\\w[14][The water is less gold now. The margins are showing green.]")
    pbMessage("\\w[14]ASHE: [Not looking at Solenne] It's recovering.]")
    pbMessage("\\w[14]SOLENNE: [Not looking at Ashe] I can see that.]")
    pbMessage("\\w[14][A long silence.]")
    pbMessage("\\w[14]ASHE: It'll take two more years for the botanical margin to return to pre-arrival state. If conditions are stable.]")
    pbMessage("\\w[14]SOLENNE: Two years.]")
    pbMessage("\\w[14]ASHE: At least. Plants don't forgive quickly. They just — recover, when the conditions allow it.]")
    pbMessage("\\w[14][Neither of them says anything else. But Ashe doesn't leave.]")
    $game_variables[GV::REL_SOLENNE] = [$game_variables[GV::REL_SOLENNE] + 1, 10].min
  end
end

def pbScene_SolenneArc3
  return unless $game_switches[GS::POSTGAME_UNLOCKED] && $game_variables[GV::REL_SOLENNE] >= 3
  return if $game_variables[GV::REL_SOLENNE] >= 6 rescue false
  pbFadeOutIn do
    pbMessage("\\w[14][Deepmere. Dorlan is showing Solenne the community's water quality boards.]")
    pbMessage("\\w[14][Dorlan doesn't look comfortable. Solenne doesn't look comfortable. The boards are very detailed.]")
    pbMessage("\\w[14]DORLAN: This one was from six months before you arrived. This one is from now.]")
    pbMessage("\\w[14]SOLENNE: The pressure levels are —]")
    pbMessage("\\w[14]DORLAN: Still recovering. Yes.]")
    pbMessage("\\w[14]SOLENNE: Is there anything I can —]")
    pbMessage("\\w[14]DORLAN: [Cuts across, not unkindly] You found the missing nodes. That was what needed doing.]")
    pbMessage("\\w[14]DORLAN: The rest is time. You can't do time faster.]")
    pbMessage("\\w[14]SOLENNE: [Quietly] No.]")
    pbMessage("\\w[14][She looks at the boards for a long time. Then:]")
    pbMessage("\\w[14]SOLENNE: Can I come back? To see the comparison readings. When they improve.]")
    pbMessage("\\w[14]DORLAN: [A pause.] Yes.]")
    $game_variables[GV::REL_SOLENNE] = [$game_variables[GV::REL_SOLENNE] + 1, 10].min
  end
end

def pbScene_SolenneArc4
  return unless $game_switches[GS::POSTGAME_UNLOCKED] && $game_variables[GV::REL_SOLENNE] >= 6
  pbFadeOutIn do
    pbMessage("\\w[14][The Resonance Chamber. Eighteen niches glowing. Solenne stands in the centre.]")
    pbMessage("\\w[14][She spent eleven months finding those last nine nodes. She doesn't look proud. She looks tired.]")
    pbMessage("\\w[14]SOLENNE: I keep waiting for it to feel finished.]")
    choice = pbMessage("\\w[14]Respond:\n1) Maybe it isn't finished. Maybe it's just different now.\n2) You did what needed doing. That's enough.", [1, 2], 1)
    if choice == 0
      $game_variables[GV::REL_SOLENNE] = [$game_variables[GV::REL_SOLENNE] + 1, 10].min
      pbMessage("\\w[14]SOLENNE: [A long breath.] Different. I think I can work with different.]")
    else
      pbMessage("\\w[14]SOLENNE: [Quietly] I'm not sure I believe you. But I think I needed to hear it.]")
    end
    pbMessage("\\w[14]SOLENNE: I'm not coming back to Sornfall after this. Too much of the Carnival is still here — in the architecture, in how people look at me.]")
    pbMessage("\\w[14]SOLENNE: But I'm glad I came back once. To see it working.]")
    pbMessage("\\w[14][She leaves the Chamber without looking back.]")
    pbMessage("\\w[14][The grid hums steadily behind her.]")
  end
end
