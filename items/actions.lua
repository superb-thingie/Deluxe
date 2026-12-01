SMODS.Atlas{
	key = "actions",
	path = "actions.png",
	px = 71,
	py = 95
}

SMODS.Sticker {
    key = "draw",
    badge_colour = G.C.UNO,
    pos = { x = 0, y = 1 },
    atlas = 'actions',
    needs_enable_flag = true,
    config = { extra = { drawn_cards = 1 } },
    calculate = function(self, card, context)
        if context.cardarea == G.play and context.main_scoring then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    draw_card(G.deck, G.hand, self.config.extra.drawn_cards * 100 / 2, 'up', true)
                    return true
                end
            }))
            return {
                message = localize('card_draw')
            }   
        end
    end
}

SMODS.Sticker {
    key = "skip",
    badge_colour = G.C.UNO,
    pos = { x = 1, y = 0 },
    atlas = 'actions',
    needs_enable_flag = true,
    config = { extra = { blind_size = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.blind_size } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.GAME.blind.chips = math.floor(G.GAME.blind.chips -
                    G.GAME.blind.chips * ((self.config.extra.blind_size / 100) or 1.0))
                G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)

                local chips_UI = G.hand_text_area.blind_chips
                G.FUNCS.blind_chip_UI_scale(G.hand_text_area.blind_chips)
                G.HUD_blind:recalculate()
                chips_UI:juice_up()

                if not silent then play_sound('xblindsize') end
                
                if G.GAME.chips - G.GAME.blind.chips >= 0 then
                    G.STATE = G.STATES.HAND_PLAYED
                    G.STATE_COMPLETE = true
                    end_round()
                end
                
                return true
            end
        }))
        end
    end
}
SMODS.Sticker {
    key = "reverse",
    badge_colour = G.C.UNO,
    pos = { x = 0, y = 0 },
    atlas = 'actions',
    needs_enable_flag = true,
    config = { extra = { discard = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.discard } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            ease_discard(self.config.extra.discard)
            SMODS.calculate_effect({
                localize("k_ele_discard")
            })
        end
    end
}
SMODS.Sticker {
    key = "seven",
    badge_colour = G.C.UNO,
    pos = { x = 1, y = 1 },
    atlas = 'actions',
    needs_enable_flag = true,
    config = { extra = { denom = 2, num = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.num, self.config.extra.denom } }
    end,
    calculate = function(self, card, context)
        if context.drawing_to_play_area
            and context.other_card == card
            and SMODS.pseudorandom_probability(card, 'seven_comeback', self.config.extra.num, self.config.extra.denom) then
            return {
                return_to_hand = true
            }  
        end
    end
}
  
  


