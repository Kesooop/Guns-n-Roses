SMODS.Consumable {
  key = 'princess_of_pentacles',
  config = {
    extra = {
    }
  },
  attributes = {
  },
  set = "paperback_minor_arcana",
  atlas = 'consumables',
  pos = { x = 0, y = 2 },

  hidden = true,
  soul_set = "paperback_minor_arcana",
  soul_rate = 0.0036,

  can_use = function(self, card)
    return true
end
}
