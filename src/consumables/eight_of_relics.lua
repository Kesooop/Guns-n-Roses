PB_UTIL.MinorArcana {
  key = 'eight_of_relics',
  config = {
    extra = {
      max_jokers = 1
    }
  },
  attributes = {
    'destroy_card',
    'generation',
    'joker',
    'rarity'
  },
  atlas = 'consumables',
  pos = { x = 0, y = 1 },
  paperback_credit = {
    coder = { 'kesooop' },
    artist = { 'kesooop' }
  },
  can_use = function(self, card)
    if #G.jokers.highlighted == card.ability.extra.max_jokers then
      return not SMODS.is_eternal(G.jokers.highlighted[1], card)
    end
  end,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.max_jokers
      }
    }
  end,

  use = function(self, card, area)
    local joker = G.jokers.highlighted[1]
    local set = pseudorandom_element({
        'Tarot',
        'Planet',
        'paperback_minor_arcana'
},'eight_of_relics')
local set2 = pseudorandom_element({ --there's probably a better way to do this i lowk dont know tho
        'Tarot',
        'Planet',
        'paperback_minor_arcana'
},'eight_of_relics')
    if not SMODS.is_eternal(G.jokers.highlighted[1], card) then
    G.E_MANAGER:add_event(Event {
      trigger = 'after',
      delay = 0.4,
      func = function()
        PB_UTIL.destroy_joker(joker)
        if G.consumeables.config.card_limit > #G.consumeables.cards then
        play_sound('timpani')
          PB_UTIL.try_spawn_card {
            set = set,
            instant = true
          }
          PB_UTIL.try_spawn_card {
            set = set2,
            instant = true
          }
        return true
      end
    end
    })
  end
end
}
