SMODS.Atlas{
	key = "uno",
	path = "unocards.png",
	px = 71,
	py = 95
}

SMODS.ConsumableType {
    key = 'Action',
    default = 'c_ele_draw_red',
    primary_colour = G.C.UNO,
    secondary_colour = G.C.UNO,
    collection_rows = { 4, 4 },
    shop_rate = 2
}

SMODS.Consumable {
    key = "draw_red",
    set = "Action", 
	atlas = "uno",
    pos = { x = 0, y = 3 },
	config = {
		extra = {
			select = 2,
            suit = 'Hearts'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        -- adds draw 2 stickers to selected cards, same thing with the new 16 action cards
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_draw then
                        G.hand.highlighted[i].ability.ele_draw = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "draw_yellow",
    set = "Action", 
	atlas = "uno",
    pos = { x = 1, y = 3 },
	config = {
		extra = {
			select = 2,
            suit = 'Diamonds'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_draw then
                        G.hand.highlighted[i].ability.ele_draw = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "draw_green",
    set = "Action", 
	atlas = "uno",
    pos = { x = 2, y = 3 },
	config = {
		extra = {
			select = 2,
            suit = 'Clubs'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_draw then
                        G.hand.highlighted[i].ability.ele_draw = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "draw_blue",
    set = "Action", 
	atlas = "uno",
    pos = { x = 3, y = 3 },
	config = {
		extra = {
			select = 2,
            suit = 'Spades'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_draw then
                        G.hand.highlighted[i].ability.ele_draw = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "skip_red",
    set = "Action", 
	atlas = "uno",
    pos = { x = 0, y = 1 },
	config = {
		extra = {
			select = 2,
            suit = 'Hearts'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_skip then
                        G.hand.highlighted[i].ability.ele_skip = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "skip_yellow",
    set = "Action", 
	atlas = "uno",
    pos = { x = 1, y = 1 },
	config = {
		extra = {
			select = 2,
            suit = 'Diamonds'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_skip then
                        G.hand.highlighted[i].ability.ele_skip = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "skip_green",
    set = "Action", 
	atlas = "uno",
    pos = { x = 2, y = 1 },
	config = {
		extra = {
			select = 2,
            suit = 'Clubs'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_skip then
                        G.hand.highlighted[i].ability.ele_skip = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "skip_blue",
    set = "Action", 
	atlas = "uno",
    pos = { x = 3, y = 1 },
	config = {
		extra = {
			select = 2,
            suit = 'Spades'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_skip then
                        G.hand.highlighted[i].ability.ele_skip = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "reverse_red",
    set = "Action", 
	atlas = "uno",
    pos = { x = 0, y = 2 },
	config = {
		extra = {
			select = 1,
            suit = 'Hearts'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_reverse then
                        G.hand.highlighted[i].ability.ele_reverse = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "reverse_yellow",
    set = "Action", 
	atlas = "uno",
    pos = { x = 1, y = 2 },
	config = {
		extra = {
			select = 1,
            suit = 'Diamonds'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_reverse then
                        G.hand.highlighted[i].ability.ele_reverse = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "reverse_green",
    set = "Action", 
	atlas = "uno",
    pos = { x = 2, y = 2 },
	config = {
		extra = {
			select = 1,
            suit = 'Clubs'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_reverse then
                        G.hand.highlighted[i].ability.ele_reverse = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "reverse_blue",
    set = "Action", 
	atlas = "uno",
    pos = { x = 3, y = 2 },
	config = {
		extra = {
			select = 1,
            suit = 'Spades'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_reverse then
                        G.hand.highlighted[i].ability.ele_reverse = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "seven_red",
    set = "Action", 
	atlas = "uno",
    pos = { x = 0, y = 0 },
	config = {
		extra = {
			select = 1,
            suit = 'Hearts'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_seven then
                        G.hand.highlighted[i].ability.ele_seven = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "seven_yellow",
    set = "Action", 
	atlas = "uno",
    pos = { x = 1, y = 0 },
	config = {
		extra = {
			select = 1,
            suit = 'Diamonds'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_seven then
                        G.hand.highlighted[i].ability.ele_seven = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "seven_green",
    set = "Action", 
	atlas = "uno",
    pos = { x = 2, y = 0 },
	config = {
		extra = {
			select = 1,
            suit = 'Clubs'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_seven then
                        G.hand.highlighted[i].ability.ele_seven = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "seven_blue",
    set = "Action", 
	atlas = "uno",
    pos = { x = 3, y = 0 },
	config = {
		extra = {
			select = 1,
            suit = 'Spades'
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select, localize(card.ability.extra.suit, 'suits_plural'), colours = { G.C.SUITS[card.ability.extra.suit] } } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_seven then
                        G.hand.highlighted[i].ability.ele_seven = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand or #G.hand.highlighted == 0 or #G.hand.highlighted > card.ability.extra.select then
            return false
        end

        for _, v in ipairs(G.hand.highlighted) do
            if not v:is_suit(card.ability.extra.suit) then
                return false
            end
        end

        return true
    end
}
SMODS.Consumable {
    key = "wild",
    set = "Action", 
	atlas = "uno",
    pos = { x = 0, y = 4 },
	config = {
		extra = {
			select = 2,
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                -- first define a set of actions
                local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                -- if carddosnt contain any actions
                if not ( G.hand.highlighted[1].ability.ele_seven 
                    or G.hand.highlighted[1].ability.ele_draw 
                    or G.hand.highlighted[1].ability.ele_skip 
                    or G.hand.highlighted[1].ability.ele_reverse ) then
                    -- takes a random action from that set
                    G.hand.highlighted[1]:add_sticker(pseudorandom_element(actions, pseudoseed("c_ele_wild")), true)
                    G.hand.highlighted[1]:juice_up(0.3, 0.5)
                    play_sound('tarot2')
                end
                return true
            end),
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                -- same thing here but for second card, i could compress into a for loop but if it works then it works
                if not ( G.hand.highlighted[2].ability.ele_seven 
                    or G.hand.highlighted[2].ability.ele_draw 
                    or G.hand.highlighted[2].ability.ele_skip 
                    or G.hand.highlighted[2].ability.ele_reverse ) then
                    G.hand.highlighted[2]:add_sticker(pseudorandom_element(actions, pseudoseed("c_ele_wild")), true)
                    G.hand.highlighted[2]:juice_up(0.3, 0.5)
                    play_sound('tarot2')
                end
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.extra.select
    end
}
SMODS.Consumable {
    key = "wild_draw_4",
    set = "Action", 
	atlas = "uno",
    pos = { x = 1, y = 4 },
	config = {
		extra = {
			select = 4,
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        local cards = {}
        -- get cards that don't already have an action
        for _, v in ipairs(G.hand.cards) do
            if not (v.ability.ele_draw or v.ability.ele_skip or v.ability.ele_reverse or v.ability.ele_seven) then
                cards[#cards + 1] = v
            end
        end
        local selected = {}
        -- select up to 4 unique cards
        for i = 1, math.min(card.ability.extra.select, #cards) do
            local chosen = pseudorandom_element(cards, pseudoseed('wild4_' .. i))
            selected[#selected + 1] = chosen
            -- remove selected card from the candidate pool
            for j, v in ipairs(cards) do
                if v == chosen then
                    table.remove(cards, j)
                    break
                end
            end
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                for i, v in ipairs(selected) do
                    v:add_sticker(pseudorandom_element(actions, pseudoseed('wild_action_' .. i)), true)
                    v:juice_up(0.3, 0.5)
                end
                play_sound('tarot2')
                return true
            end,
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand then return false end
        local count = 0
        for _, v in ipairs(G.hand.cards) do
            if not (v.ability.ele_draw or v.ability.ele_skip or v.ability.ele_reverse or v.ability.ele_seven) then
                count = count + 1
            end
        end
        return count > 0
    end
}

SMODS.Consumable {
    key = "wild_draw_10",
    set = "Spectral", 
	atlas = "uno",
    hidden = true,
    soul_set = 'Action',
    pos = { x = 3, y = 4 },
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                G.crit_particles = Particles(1, 1, 0, 0, {
                    timer = 0.015,
                    scale = 0.3,
                    initialize = true,
                    lifespan = 1,
                    speed = 1.1,
                    padding = -1,
                    attach = G.ROOM_ATTACH,
                    colours = {
                        G.C.WHITE,
                        G.C.GOLD,
                        G.C.DARK_EDITION,
                    },
                    fill = true
                })
                G.crit_particles.fade_alpha = 1
                G.crit_particles:fade(0.2, 0)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            func = (function()
                play_sound('ele_sfx_crit')
                card:juice_up(0.4, 0.7)
                return true
            end)
        }))
        for i = 1, #G.hand.cards do
            local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                    G.hand.cards[i]:add_sticker(pseudorandom_element(actions, pseudoseed("c_ele_wild")), true)
                    play_sound('tarot2', percent, 0.6)
                    G.hand.cards[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 1,
            func = function()
                G.crit_particles:remove()
                G.crit_particles = nil
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end
}
SMODS.ConsumableType {
    key = 'Wild_Action',
    default = 'c_ele_draw_wild',
    primary_colour = G.C.UNO,
    secondary_colour = G.C.UNO,
    collection_rows = { 4, 4 },
    shop_rate = 0,
    no_collection = true
}

SMODS.Consumable {
    key = "draw_wild",
    set = "Wild_Action", 
	atlas = "uno",
    pos = { x = 0, y = 5 },
    no_collection = true,
	config = {
		extra = {
			select = 2
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_draw then
                        G.hand.highlighted[i].ability.ele_draw = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.extra.select
    end
}
SMODS.Consumable {
    key = "reverse_wild",
    set = "Wild_Action", 
	atlas = "uno",
    pos = { x = 2, y = 5 },
    no_collection = true,
	config = {
		extra = {
			select = 1
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_reverse then
                        G.hand.highlighted[i].ability.ele_reverse = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.extra.select
    end
}
SMODS.Consumable {
    key = "skip_wild",
    set = "Wild_Action", 
	atlas = "uno",
    pos = { x = 1, y = 5 },
    no_collection = true,
	config = {
		extra = {
			select = 2
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                for i = 1, #G.hand.highlighted do
                    if not G.hand.highlighted[i].ability.ele_skip then
                        G.hand.highlighted[i].ability.ele_skip = true
                        G.hand.highlighted[i]:juice_up(0.3, 0.5)
                    end
                end
                play_sound('tarot2')
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.extra.select
    end
}
SMODS.Consumable {
    key = "wild_wild",
    set = "Wild_Action", 
	atlas = "uno",
    pos = { x = 0, y = 4 },
    no_collection = true,
	config = {
		extra = {
			select = 2,
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                -- first define a set of actions
                local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                -- if carddosnt contain any actions
                if not ( G.hand.highlighted[1].ability.ele_seven 
                    or G.hand.highlighted[1].ability.ele_draw 
                    or G.hand.highlighted[1].ability.ele_skip 
                    or G.hand.highlighted[1].ability.ele_reverse ) then
                    -- takes a random action from that set
                    G.hand.highlighted[1]:add_sticker(pseudorandom_element(actions, pseudoseed("c_ele_wild")), true)
                    G.hand.highlighted[1]:juice_up(0.3, 0.5)
                    play_sound('tarot2')
                end
                return true
            end),
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = (function()
                local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                -- same thing here but for second card, i could compress into a for loop but if it works then it works
                if not ( G.hand.highlighted[2].ability.ele_seven 
                    or G.hand.highlighted[2].ability.ele_draw 
                    or G.hand.highlighted[2].ability.ele_skip 
                    or G.hand.highlighted[2].ability.ele_reverse ) then
                    G.hand.highlighted[2]:add_sticker(pseudorandom_element(actions, pseudoseed("c_ele_wild")), true)
                    G.hand.highlighted[2]:juice_up(0.3, 0.5)
                    play_sound('tarot2')
                end
                return true
            end),
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.extra.select
    end
}
SMODS.Consumable {
    key = "wild_draw_4_wild",
    set = "Wild_Action", 
	atlas = "uno",
    pos = { x = 1, y = 4 },
    no_collection = true,
    no_collection = true,
	config = {
		extra = {
			select = 4,
		}
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.select } }
	end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        local cards = {}
        -- same thing as normal wild draw +4
        for _, v in ipairs(G.hand.cards) do
            if not (v.ability.ele_draw or v.ability.ele_skip or v.ability.ele_reverse or v.ability.ele_seven) then
                cards[#cards + 1] = v
            end
        end
        local selected = {}
        for i = 1, math.min(card.ability.extra.select, #cards) do
            local chosen = pseudorandom_element(cards, pseudoseed('wild4_' .. i))
            selected[#selected + 1] = chosen
            for j, v in ipairs(cards) do
                if v == chosen then
                    table.remove(cards, j)
                    break
                end
            end
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                for i, v in ipairs(selected) do
                    v:add_sticker(pseudorandom_element(actions, pseudoseed('wild_action_' .. i)), true)
                    v:juice_up(0.3, 0.5)
                end
                play_sound('tarot2')
                return true
            end,
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if not G.hand then return false end
        local count = 0
        for _, v in ipairs(G.hand.cards) do
            if not (v.ability.ele_draw or v.ability.ele_skip or v.ability.ele_reverse or v.ability.ele_seven) then
                count = count + 1
            end
        end
        return count > 0
    end
}
SMODS.Consumable {
    key = "wild_draw_10",
    set = "Spectral", 
	atlas = "uno",
    hidden = true,
    soul_set = 'Wild_Action',
    pos = { x = 3, y = 4 },
    no_collection = true,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                G.crit_particles = Particles(1, 1, 0, 0, {
                    timer = 0.015,
                    scale = 0.3,
                    initialize = true,
                    lifespan = 1,
                    speed = 1.1,
                    padding = -1,
                    attach = G.ROOM_ATTACH,
                    colours = {
                        G.C.WHITE,
                        G.C.GOLD,
                        G.C.DARK_EDITION,
                    },
                    fill = true
                })
                G.crit_particles.fade_alpha = 1
                G.crit_particles:fade(0.2, 0)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            func = (function()
                play_sound('ele_sfx_crit')
                card:juice_up(0.4, 0.7)
                return true
            end)
        }))
        for i = 1, #G.hand.cards do
            local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    local actions = { "ele_draw", "ele_skip", "ele_reverse", "ele_seven" }
                    G.hand.cards[i]:add_sticker(pseudorandom_element(actions, pseudoseed("c_ele_wild")), true)
                    play_sound('tarot2', percent, 0.6)
                    G.hand.cards[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 1,
            func = function()
                G.crit_particles:remove()
                G.crit_particles = nil
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand
    end
}
SMODS.Atlas{
	key = "boosters",
	path = "boosters.png",
	px = 71,
	py = 95
}
SMODS.Booster {
    key = "action_normal_1",
    weight = 1,
    kind = 'Action',
    cost = 4,
    atlas = 'boosters',
    pos = { x = 0, y = 0 },
    config = { extra = 2, choose = 1 },
    group_key = "k_action_pack",
    draw_hand = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra },
            key = self.key:sub(1, -3),
        }
    end,
    ease_background_colour = function(self, card, area, copier)
        ease_colour(G.C.DYN_UI.MAIN, G.C.UNO)
        ease_background_colour { new_colour = G.C.UI.TEXT_INACTIVE, special_colour = darken(G.C.UNO, 0.5), contrast = 3 }
    end,
    particles = function(self, card, area, copier)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.UNO, 0.4), lighten(G.C.UNO, 0.2), 
            lighten(G.C.GOLD, 0.2), lighten(G.C.RED, 0.2),
            lighten(G.C.BLUE, 0.2), lighten(G.C.GREEN, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    create_card = function(self, card, i)
        local _card
        if G.GAME.selected_back.effect.center.key == 'b_ele_allwild' and G.GAME.selected_sleeve == "sleeve_ele_allwild" then
            _card = {
                set = "Wild_Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno_wild"
            }
        else
            _card = {
                set = "Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno"
            }
        end
        return _card
    end,
}
SMODS.Booster {
    key = "action_normal_2",
    weight = 1,
    kind = 'Action',
    cost = 4,
    atlas = 'boosters',
    pos = { x = 2, y = 0 },
    config = { extra = 2, choose = 1 },
    group_key = "k_action_pack",
    draw_hand = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra },
            key = self.key:sub(1, -3),
        }
    end,
    ease_background_colour = function(self, card, area, copier)
        ease_colour(G.C.DYN_UI.MAIN, G.C.UNO)
        ease_background_colour { new_colour = G.C.UI.TEXT_INACTIVE, special_colour = darken(G.C.UNO, 0.5), contrast = 3 }
    end,
    particles = function(self, card, area, copier)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.UNO, 0.4), lighten(G.C.UNO, 0.2), 
            lighten(G.C.GOLD, 0.2), lighten(G.C.RED, 0.2),
            lighten(G.C.BLUE, 0.2), lighten(G.C.GREEN, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    create_card = function(self, card, i)
        local _card
        if G.GAME.selected_back.effect.center.key == 'b_ele_allwild' and G.GAME.selected_sleeve == "sleeve_ele_allwild" then
            _card = {
                set = "Wild_Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno_wild"
            }
        else
            _card = {
                set = "Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno"
            }
        end
        return _card
    end,
}
SMODS.Booster {
    key = "action_jumbo",
    weight = 1,
    kind = 'Action',
    cost = 6,
    atlas = 'boosters',
    pos = { x = 4, y = 0 },
    config = { extra = 4, choose = 1 },
    group_key = "k_action_pack",
    draw_hand = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra },
        }
    end,
    ease_background_colour = function(self, card, area, copier)
        ease_colour(G.C.DYN_UI.MAIN, G.C.UNO)
        ease_background_colour { new_colour = G.C.UI.TEXT_INACTIVE, special_colour = darken(G.C.UNO, 0.5), contrast = 3 }
    end,
    particles = function(self, card, area, copier)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.UNO, 0.4), lighten(G.C.UNO, 0.2), 
            lighten(G.C.GOLD, 0.2), lighten(G.C.RED, 0.2),
            lighten(G.C.BLUE, 0.2), lighten(G.C.GREEN, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    create_card = function(self, card, i)
        local _card
        if G.GAME.selected_back.effect.center.key == 'b_ele_allwild' and G.GAME.selected_sleeve == "sleeve_ele_allwild" then
            _card = {
                set = "Wild_Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno_wild"
            }
        else
            _card = {
                set = "Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno"
            }
        end
        return _card
    end,
}
SMODS.Booster {
    key = "action_mega",
    weight = 0.25,
    kind = 'Action',
    cost = 8,
    atlas = 'boosters',
    pos = { x = 7, y = 0 },
    config = { extra = 4, choose = 2 },
    group_key = "k_action_pack",
    draw_hand = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra },
        }
    end,
    particles = function(self, card, area, copier)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.UNO, 0.4), lighten(G.C.UNO, 0.2), 
            lighten(G.C.GOLD, 0.2), lighten(G.C.RED, 0.2),
            lighten(G.C.BLUE, 0.2), lighten(G.C.GREEN, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    ease_background_colour = function(self, card, area, copier)
        ease_colour(G.C.DYN_UI.MAIN, G.C.UNO)
        ease_background_colour { new_colour = G.C.UI.TEXT_INACTIVE, special_colour = darken(G.C.UNO, 0.2), contrast = 3 }
    end,
    create_card = function(self, card, i)
        local _card
        if G.GAME.selected_back.effect.center.key == 'b_ele_allwild' and G.GAME.selected_sleeve == "sleeve_ele_allwild" then
            _card = {
                set = "Wild_Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno_wild"
            }
        else
            _card = {
                set = "Action",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "ele_uno"
            }
        end
        return _card
    end,
}