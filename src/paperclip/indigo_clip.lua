PB_UTIL.Paperclip {
  key = 'indigo_clip',
  atlas = 'paperclips',
  pos = { x = 3, y = 0 },
  badge_colour = G.C.ROSES_INDIGO,
  special = false,
  config = {
    numerator = 1,
    denominator = 3,
  },

  loc_vars = function(self, info_queue, card)

    local num, den = SMODS.get_probability_vars(card, card.ability[self.key].numerator,
      card.ability[self.key].denominator, "indigo_clip") -- i dont remeber this bemg used in other like thingies that used odds but whatever
    return {
      vars = {
        num ,
        den
      }
    }
  end,
  calculate = function(self, card, context)
    if context.main_scoring and context.cardarea == G.hand and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
      local planet = PB_UTIL.get_planet_for_hand(context.scoring_name)

      if SMODS.pseudorandom_probability(card, "indigo_clip", num, card.ability[self.key].denominator, "indigo_clip") and 
      planet == PB_UTIL.get_planet_for_hand(context.scoring_name) and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit and PB_UTIL.count_paperclips { area = G.play } > 0 then
        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
        return {
          message = localize("k_plus_planet"),
          colour = G.C.SECONDARY_SET.Planet,
          message_card = card,
          func = function()
            G.E_MANAGER:add_event(Event({
              func = function()
                SMODS.add_card { key = planet }
                G.GAME.consumeable_buffer = 0
                return true
              end
            }))
          end,
          
        }
      end
    end
  end
}

