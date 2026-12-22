SMODS.Joker {
    key = 'tarot_cloth',
    atlas = 'jokers',
    pos = {
        x = 3,
        y = 0
    },
    config ={
        extra = {
            ma_card = 'c_roses_paige_of_relics',
            consumables = 0,
            consumables_req = 9 
        }
    },
    rarity = 2,
    cost = 7,
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.extra.ma_card]
        return { 
         vars = {
        localize { 
            type = 'name_text', 
            key = card.ability.extra.ma_card,
            set = 'paperback_minor_arcana' },
                card.ability.extra.consumables,
                card.ability.extra.consumables_req
            } 
        }
    end,
  calculate = function(self, card, context)
    if not context.blueprint and context.using_consumeable and context.consumeable.ability.set == 'paperback_minor_arcana' then
     if card.ability.extra.consumables < card.ability.extra.consumables_req then
        card.ability.extra.consumables = card.ability.extra.consumables + 1
     elseif card.ability.extra.consumables == card.ability.extra.consumables_req then
        card.ability.extra.consumables = 0
        return 
        PB_UTIL.try_spawn_card ({ key = 'c_roses_paige_of_relics', instant = true })
    end
end
end
}
