SMODS.Joker {
    key = 'journal_1',
    atlas = 'jokers',
    pos = {
        x = 1,
        y = 0
    },
    config ={
        extra = {
        }
    },
    rarity = 2,
    cost = 7,

      	add_to_deck = function(self, card, from_debuff)
		G.GAME.paperback_minor_arcana_rate = G.GAME.paperback_minor_arcana_rate + 3
        G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) - 1
        end,
        remove_from_deck = function(self, card, from_debuff)
		G.GAME.paperback_minor_arcana_rate = G.GAME.paperback_minor_arcana_rate - 3
        G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) + 1
        end,
}