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
        if not (context.main_scoring and context.cardarea == G.play) then
            return
        end
        local blind = G.GAME.blind
        if not blind then return end
        blind.skip_queue = blind.skip_queue or {}
        table.insert(blind.skip_queue, {
            reduction = self.config.extra.blind_size,
            card = card
        })
        if blind.skip_event_active then return end
        blind.skip_event_active = true
        local duration = 120
        local step = 0
        local final_chips
        local chip_mod
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            blocking = true,

            func = function()
                if G.GAME.blind ~= blind then
                    blind.skip_event_active = false
                    return true
                end
                local activation_delay = 0
                if activation_delay > 0 then
                    activation_delay = activation_delay - 1
                    return false
                end
                -- Start the next reduction.
                if not final_chips then
                    local activation = table.remove(blind.skip_queue, 1)
                    if not activation then
                        blind.skip_event_active = false

                        if G.GAME.chips >= blind.chips
                        and not blind.skip_round_triggered then
                            blind.skip_round_triggered = true
                            end_round()
                        end
                        return true
                    end
                    if activation.card and not activation.card.removed then
                        activation.card:juice_up(0.3, 0.5)
                    end
                    local start_chips = blind.chips
                    final_chips = math.floor(
                        start_chips * (1 - activation.reduction / 100)
                    )
                    chip_mod = (start_chips - final_chips) / duration
                    step = 0
                end
                step = step + 1
                blind.chips = math.max(
                    final_chips,
                    blind.chips - G.SETTINGS.GAMESPEED * chip_mod
                )
                blind.chip_text = number_format(blind.chips)
                G.FUNCS.blind_chip_UI_scale(G.hand_text_area.blind_chips)
                G.HUD_blind:recalculate()
                if step % 5 == 0 then
                    play_sound('chips1', 1 - step * 0.005)
                end
                if step >= duration or blind.chips <= final_chips then
                    blind.chips = final_chips
                    blind.chip_text = number_format(blind.chips)
                    G.FUNCS.blind_chip_UI_scale(G.hand_text_area.blind_chips)
                    G.HUD_blind:recalculate()
                    blind:wiggle()
                    G.hand_text_area.blind_chips:juice_up()
                    final_chips = nil
                    activation_delay = 15
                end
                return false
            end
        }))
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
  
  


