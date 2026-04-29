# =============================================================================
# ShopInventories.rb — Pokemon Gilded
# =============================================================================
# All shop stock definitions. Called from NPC methods and map events.
# Uses pbPokemonMart (PE built-in) for standard shops.
# Custom shops (Mask Merchant, Archive, Underground Market) use filtered UI.
# =============================================================================

# -----------------------------------------------------------------------------
# Standard Poke Mart stock by town tier
# Passed directly to pbPokemonMart as item-price arrays
# -----------------------------------------------------------------------------

SHOP_CALDER_HOLLOW = [
  [:POKEBALL, 200], [:POTION, 300], [:ANTIDOTE, 100], [:PARALYZEHEAL, 200],
  [:BURNHEAL, 250], [:ESCAPEROPE, 550], [:REPEL, 350]
].freeze

SHOP_MERCAVELL = [
  [:POKEBALL, 200], [:GREATBALL, 600], [:POTION, 300], [:SUPERPOTION, 700],
  [:ANTIDOTE, 100], [:PARALYZEHEAL, 200], [:BURNHEAL, 250], [:FULLHEAL, 600],
  [:ESCAPEROPE, 550], [:REPEL, 350], [:SUPERSODA, 300]
].freeze

SHOP_DROVEN_SHELF = [
  [:POKEBALL, 200], [:GREATBALL, 600], [:SUPERPOTION, 700], [:REVIVE, 1500],
  [:FULLHEAL, 600], [:ESCAPEROPE, 550], [:REPEL, 350], [:SUPERREPEL, 500],
  [:XATTACK, 500], [:XDEFENSE, 550]
].freeze

SHOP_ALLERVAST = [
  [:POKEBALL, 200], [:GREATBALL, 600], [:ULTRABALL, 1200], [:SUPERPOTION, 700],
  [:HYPERPOTION, 1200], [:REVIVE, 1500], [:FULLHEAL, 600], [:MAXREPEL, 700],
  [:FULLRESTORE, 3000], [:XATTACK, 500], [:XSPECIALATTACK, 350],
  [:XSPEED, 350], [:XDEFENSE, 550]
].freeze

SHOP_FERRENVEIL = [
  [:POKEBALL, 200], [:GREATBALL, 600], [:ULTRABALL, 1200], [:SUPERPOTION, 700],
  [:HYPERPOTION, 1200], [:REVIVE, 1500], [:MAXREVIVE, 4000], [:FULLHEAL, 600],
  [:MAXREPEL, 700], [:FULLRESTORE, 3000], [:ELIXIR, 3000]
].freeze

SHOP_THORNSPIRE = [
  [:POKEBALL, 200], [:GREATBALL, 600], [:ULTRABALL, 1200], [:HYPERPOTION, 1200],
  [:MAXPOTION, 2500], [:REVIVE, 1500], [:MAXREVIVE, 4000], [:FULLRESTORE, 3000],
  [:MAXREPEL, 700], [:ELIXIR, 3000], [:MAXELIXIR, 4500]
].freeze

SHOP_DEEPMERE_UNDERGROUND = [
  [:POKEBALL, 200], [:GREATBALL, 600], [:DUSKBALL, 1000], [:HYPERPOTION, 1200],
  [:MAXPOTION, 2500], [:REVIVE, 1500], [:FULLHEAL, 600], [:FULLRESTORE, 3000],
  [:MAXREPEL, 700], [:ESCAPEROPE, 550]
].freeze

# -----------------------------------------------------------------------------
# Standard mart call helpers — map events call these by name
# -----------------------------------------------------------------------------

def pbShop_CalderHollow
  pbPokemonMart(SHOP_CALDER_HOLLOW)
end

def pbShop_Mercavell
  pbPokemonMart(SHOP_MERCAVELL)
end

def pbShop_DrovenShelf
  pbPokemonMart(SHOP_DROVEN_SHELF)
end

def pbShop_Allervast
  pbPokemonMart(SHOP_ALLERVAST)
end

def pbShop_Ferrenveil
  pbPokemonMart(SHOP_FERRENVEIL)
end

def pbShop_Thornspire
  pbPokemonMart(SHOP_THORNSPIRE)
end

def pbShop_DeepmereUnderground
  pbPokemonMart(SHOP_DEEPMERE_UNDERGROUND)
end

# -----------------------------------------------------------------------------
# Mask Merchant Perel — sells Tier 1 Masks
# Stock expands as Masques are earned
# -----------------------------------------------------------------------------
MASK_MERCHANT_BASE = [
  [:WARMASK, 2000], [:TIDALMASK, 2000], [:STONEHIDE, 2000], [:THORNVEIL, 2000]
].freeze

MASK_MERCHANT_MID = MASK_MERCHANT_BASE + [
  [:SPARKMASK, 2000], [:GROUNDMASK, 2000], [:POISONVEIL, 2000], [:ICEVEIL, 2000]
].freeze

MASK_MERCHANT_LATE = MASK_MERCHANT_MID + [
  [:SHADOWMASK, 2000], [:STEELFACE, 2000], [:WINDVEIL, 2000], [:DRAGONFACE, 2000]
].freeze

MASK_MERCHANT_FULL = MASK_MERCHANT_LATE + [
  [:LIGHTMASK, 2000], [:SPIRITMASK, 2000], [:BRAWLMASK, 2000], [:BLANKFACE, 2000],
  [:SEALEDMASK, 1500]
].freeze

def pbShopInventory_MaskMerchantPerel
  masques = pbMasquesEarned
  stock = if masques >= 8
    MASK_MERCHANT_FULL
  elsif masques >= 5
    MASK_MERCHANT_LATE
  elsif masques >= 3
    MASK_MERCHANT_MID
  else
    MASK_MERCHANT_BASE
  end
  pbMessage("\\w[14]PEREL: Finest Masks in Sornfall. Well — second finest. The Masque Leaders have the good ones.")
  pbPokemonMart(stock)
end

# -----------------------------------------------------------------------------
# Veil Archive librarian — sells Veil-related items
# Available in Allervast post-game (map 010, Archive building)
# -----------------------------------------------------------------------------
ARCHIVE_SHOP = [
  [:VEILMETERDEVICE, 500], [:SEALEDMASK, 1500], [:VEILACCELERATOR, 800],
  [:VEILRESET, 1200], [:EXPEDITIONPACK, 3000], [:PHOTODEXCAMERA, 2500],
  [:MASKARCHIVELOG, 1000]
].freeze

def pbShop_VeilArchiveLibrarian
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  pbMessage("\\w[14]LIBRARIAN: The archive also runs a small supply shop. For the serious collector.")
  pbPokemonMart(ARCHIVE_SHOP)
end

# -----------------------------------------------------------------------------
# Underground Market in Deepmere — rare cave items
# Available after DEEPMERE_FOUND
# -----------------------------------------------------------------------------
UNDERGROUND_MARKET = [
  [:DUSKBALL, 1000], [:DEEPSEAMSCALE, 2000], [:DEEPSEAMTOOTH, 2000],
  [:LIGHTCLAY, 3000], [:NEVERMELTICE, 3000], [:SPELLTAG, 3000],
  [:SOFTSAND, 3000], [:HARDSTONE, 3000], [:BLACKSLUDGE, 4000],
  [:VEILACCELERATOR, 800], [:SEALEDMASK, 1500]
].freeze

def pbShop_UndergroundMarket
  return unless $game_switches[GS::DEEPMERE_FOUND]
  pbMessage("\\w[14]MARKET VENDOR: We source everything from the deeper passages. You won't find this stock on the surface.")
  pbPokemonMart(UNDERGROUND_MARKET)
end

# -----------------------------------------------------------------------------
# Resonance Hall Prize Exchange — post-game Battle Tower prizes
# Tracks wins via GV::RESONANCE_HALL_WINS, exchanges for tokens
# -----------------------------------------------------------------------------
RESONANCE_HALL_PRIZES = [
  { item: :EXPCANDY_L,    cost: 5,   name: "Exp. Candy L" },
  { item: :PPUP,          cost: 8,   name: "PP Up" },
  { item: :PPMAX,         cost: 20,  name: "PP Max" },
  { item: :ABILITYCAPSULE, cost: 30, name: "Ability Capsule" },
  { item: :MINTBASIL,     cost: 20,  name: "Nature Mint" },
  { item: :BOTTLECAP,     cost: 25,  name: "Bottle Cap" },
  { item: :GOLDBOTTLECAP, cost: 100, name: "Gold Bottle Cap" },
  { item: :SOLENNEMASK,   cost: 200, name: "Solenne's Mask (TIER 3)" }
].freeze

def pbShop_ResonanceHallExchange
  return unless $game_switches[GS::POSTGAME_UNLOCKED]
  wins = $game_variables[GV::RESONANCE_HALL_WINS] || 0
  tokens = wins / 5  # 1 token per 5 consecutive wins (simplified)
  pbMessage("\\w[14]EXCHANGE CLERK: You have #{tokens} Prize Tokens. What would you like?")

  options = RESONANCE_HALL_PRIZES.map { |p| "#{p[:name]} (#{p[:cost]} Tokens)" }
  options << "Cancel"
  loop do
    choice = pbShowCommands(nil, options, options.length - 1)
    break if choice == options.length - 1
    prize = RESONANCE_HALL_PRIZES[choice]
    if tokens >= prize[:cost]
      pbMessage("\\w[14]You received #{prize[:name]}!")
      $bag.pbStoreItem(prize[:item], 1)
      tokens -= prize[:cost]
      $game_variables[GV::RESONANCE_HALL_WINS] = [wins - (prize[:cost] * 5), 0].max
    else
      pbMessage("\\w[14]CLERK: You need #{prize[:cost]} tokens for that. You have #{tokens}.")
    end
  end
end

# -----------------------------------------------------------------------------
# Expedition System shop — outfit Pokemon for timed expeditions
# Unlocked by EXPEDITION_PACK_GIVEN flag
# -----------------------------------------------------------------------------
def pbShop_ExpeditionOutfitter
  return unless $game_switches[GS::EXPEDITION_PACK_GIVEN]
  pbMessage("\\w[14]OUTFITTER: Send your team on underground expeditions. They bring back rare items and Veil Form triggers.")
  pbMessage("\\w[14]OUTFITTER: Each expedition takes real time. Check back when they return.")
  # Expedition supply items
  expedition_stock = [
    [:EXPEDITIONPACK, 3000], [:REVIVE, 1500], [:FULLHEAL, 600],
    [:ESCAPEROPE, 550], [:MAXREPEL, 700]
  ]
  pbPokemonMart(expedition_stock)
end
