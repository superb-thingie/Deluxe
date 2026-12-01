SMODS.Atlas {
    key = "sleeves",
    path = "sleeves.png",
    px = 73,
    py = 95
}

CardSleeves.Sleeve {
    key = "lightning",
    atlas = "sleeves",
    pos = { x = 0, y = 0 },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_ele_lightning" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key }
    end,
    calculate = function(self, sleeve, context)
        if context.initial_scoring_step then
            if self.get_current_deck_key() == "b_ele_lightning" then
                local equalize = (hand_chips + mult) / 2
                
                hand_chips = mod_chips(equalize)
                mult = mod_mult(equalize)

                update_hand_text({delay = 0}, { hand_chips = equalize, mult = equalize })
                G.E_MANAGER:add_event(Event({
                    func = (function()
                    local text = localize('balanced')
                        play_sound('gong', 1.2, 0.2)
                        play_sound('gong', 1.2*1.5, 0.1)
                        play_sound('tarot1', 1.6, 0.8)
                        ease_colour(G.C.UI_MULT, G.C.PLASMA)
                        ease_colour(G.C.UI_CHIPS, G.C.PLASMA)
                        attention_text({
                            scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                        })
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            blockable = false,
                            blocking = false,
                            delay =  0.8,
                            func = (function()
                                    ease_colour(G.C.UI_MULT, G.C.RED, 0.8)
                                    ease_colour(G.C.UI_CHIPS, G.C.BLUE, 0.8)
                                return true
                            end)
                        }))
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            blockable = false,
                            blocking = false,
                            no_delete = true,
                            delay =  1.3,
                            func = (function()
                                G.C.UI_MULT[1], G.C.UI_MULT[2], G.C.UI_MULT[3], G.C.UI_MULT[4] = G.C.RED[1], G.C.RED[2], G.C.RED[3], G.C.RED[4]
                                G.C.UI_CHIPS[1], G.C.UI_CHIPS[2], G.C.UI_CHIPS[3], G.C.UI_CHIPS[4] = G.C.BLUE[1], G.C.BLUE[2], G.C.BLUE[3], G.C.BLUE[4]
                                return true
                            end)
                        }))
                        return true
                    end)
                }))
                delay(0.8)
            else
                local equal = math.sqrt(mult * hand_chips)
                
                mult = mod_mult(equal)
                hand_chips = mod_chips(equal)
    
                update_hand_text({delay = 0}, {chips = hand_chips, mult = mult})
                G.E_MANAGER:add_event(Event({
                    func = (function()
                        local text = localize('equalized')
                            play_sound('gong', 0.94*0.75, 0.3)
                            play_sound('gong', 0.94*1.125, 0.2)
                            play_sound('tarot1', 1.5)
                            ease_colour(G.C.UI_CHIPS, G.C.GOLD)
                            ease_colour(G.C.UI_MULT, G.C.GOLD)
                            attention_text({
                                scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                            })
                            G.E_MANAGER:add_event(Event({
                                trigger = 'after',
                                blockable = false,
                                blocking = false,
                                delay =  0.8,
                                func = (function()
                                        ease_colour(G.C.UI_CHIPS, G.C.BLUE, 0.8)
                                        ease_colour(G.C.UI_MULT, G.C.RED, 0.8)
                                    return true
                                end)
                            }))
                            G.E_MANAGER:add_event(Event({
                                trigger = 'after',
                                blockable = false,
                                blocking = false,
                                no_delete = true,
                                delay =  1.3,
                                func = (function()
                                    G.C.UI_CHIPS[1], G.C.UI_CHIPS[2], G.C.UI_CHIPS[3], G.C.UI_CHIPS[4] = G.C.BLUE[1], G.C.BLUE[2], G.C.BLUE[3], G.C.BLUE[4]
                                    G.C.UI_MULT[1], G.C.UI_MULT[2], G.C.UI_MULT[3], G.C.UI_MULT[4] = G.C.RED[1], G.C.RED[2], G.C.RED[3], G.C.RED[4]
                                    return true
                                end)
                            }))
                            return true
                        end)
                }))
                delay(0.8)
                return true
            end
        end
    end,
    apply = function(self, back)
        G.GAME.modifiers.scaling = (G.GAME.modifiers.scaling or 1) + 1
    end,
}
CardSleeves.Sleeve {
    key = "luxury",
    atlas = "sleeves",
    pos = { x = 1, y = 0 },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_ele_luxury" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key }
    end,
    apply = function(self, sleeve)
        if self.get_current_deck_key() == "b_ele_luxury" then
            G.E_MANAGER:add_event(Event({
                func = function()
                    for i = 1, #G.playing_cards do
                        if G.playing_cards[i]:get_id() == 13 then
                            G.playing_cards[i]:set_ability("m_steel", nil, nil)
                        end
                    end
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            func = function()
                for i = 1, #G.playing_cards do
                    if G.playing_cards[i]:get_id() == 14 then
                        G.playing_cards[i]:set_ability("m_gold", nil, nil)
                    end
                end
                return true
            end
        }))
    end,
}
CardSleeves.Sleeve {
    key = "crit",
    atlas = "sleeves",
    pos = { x = 3, y = 0 },
    config = { extra = { repetitions = 1, repetitions_dupe = 2, amp = 0.1, crit_chance = 3, crit_dupe = 3, crit_fail = 9 } },
    loc_vars = function(self)
        local num, denom = SMODS.get_probability_vars(self, 1, self.config.extra.crit_chance, 'ele_crit')
        local e, good_denom = SMODS.get_probability_vars(self, 1, self.config.extra.crit_dupe, 'ele_crit')
        local e, bad_denom = SMODS.get_probability_vars(self, 1, self.config.extra.crit_fail, 'ele_crit')
        local key
        if self.get_current_deck_key() == "b_ele_crit" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key, vars = { num, denom, bad_denom, self.config.extra.amp, good_denom } }
    end,
	calculate = function(self, card, context)
        if self.get_current_deck_key() == "b_ele_crit" then
            if context.repetition and context.cardarea == G.play then
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_dupe, "Critical Deck") then
                    return {
                        repetitions = self.config.extra.repetitions_dupe
                    },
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
                                    G.C.RED,
                                    G.C.BLUE,
                                },
                                fill = true
                            })
                            G.crit_particles.fade_alpha = 1
                            G.crit_particles:fade(0.2, 0)
                            return true
                        end
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        func = (function()
                            local text = localize('supercrit')
                                play_sound('multhit2', 0.5)
                                play_sound('multhit2', 0.7)
                                play_sound('tarot1')
                                attention_text({
                                    scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                                })
                            return true
                        end)
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 1,
                        func = function()
                            G.crit_particles:fade(0.5)
                            return true
                        end
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 1,
                        func = function()
                            G.crit_particles:remove()
                            G.crit_particles = nil
                            return true
                        end
                    }))
                end
            end
            if context.repetition and context.cardarea == G.play then
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_dupe, "Critical Deck") then return end
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_chance, "Critical Deck") then
                    return {
                        repetitions = self.config.extra.repetitions
                    },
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
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        func = (function()
                            local text = localize('crit')
                                play_sound('multhit2', 0.7)
                                play_sound('tarot1')
                                attention_text({
                                    scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                                })
                            return true
                        end)
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 1,
                        func = function()
                            G.crit_particles:fade(0.5)
                            return true
                        end
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 1,
                        func = function()
                            G.crit_particles:remove()
                            G.crit_particles = nil
                            return true
                        end
                    }))
                end
            end
            if context.individual and context.cardarea == G.play then
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_dupe, "Critical Deck") then return end
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_chance, "Critical Deck") then return end
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_fail, "Critical Deck") then
                    return {
                        amp = self.config.extra.amp
                    },
                    G.E_MANAGER:add_event(Event({
                        func = (function()
                            local text = localize('fail')
                                play_sound('tarot1')
                                attention_text({
                                    scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                                })
                            return true
                        end)
                    }))
                end
            end
        end
        if self.get_current_deck_key() ~= "b_ele_crit" then
            if context.repetition and context.cardarea == G.play then
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_dupe, "Critical Deck") then return end
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_chance, "Critical Deck") then
                    return {
                        repetitions = self.config.extra.repetitions
                    },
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
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        func = (function()
                            local text = localize('crit')
                                play_sound('multhit2', 0.7)
                                play_sound('tarot1')
                                attention_text({
                                    scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                                })
                            return true
                        end)
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 1,
                        func = function()
                            G.crit_particles:fade(0.5)
                            return true
                        end
                    })),
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 1,
                        func = function()
                            G.crit_particles:remove()
                            G.crit_particles = nil
                            return true
                        end
                    }))
                end
            end
            if context.individual and context.cardarea == G.play then
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_dupe, "Critical Deck") then return end
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_chance, "Critical Deck") then return end
                if SMODS.pseudorandom_probability(self, "ele_crit", 1, self.config.extra.crit_fail, "Critical Deck") then
                    return {
                        amp = self.config.extra.amp
                    },
                    G.E_MANAGER:add_event(Event({
                        func = (function()
                            local text = localize('fail')
                                play_sound('tarot1')
                                attention_text({
                                    scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                                })
                            return true
                        end)
                    }))
                end
            end
        end
    end
}
CardSleeves.Sleeve {
    key = "bec",
    atlas = "sleeves",
    pos = { x = 2, y = 0 },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_ele_bec" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key }
    end,
    apply = function(self, sleeve)
        if self.get_current_deck_key() == "b_ele_bec" then
            G.E_MANAGER:add_event(Event({
                func = function()
                    if not G.HUD then return false end
                    SMODS.set_scoring_calculation('ele_super_bec')
                    play_sound('tarot1')
                    return true
                end
            }))
            G.GAME.compress_scaling = true
        end
        if self.get_current_deck_key() ~= "b_ele_bec" then
            G.E_MANAGER:add_event(Event({
                func = function()
                    if not G.HUD then return false end
                    SMODS.set_scoring_calculation('ele_bec')
                    play_sound('tarot1')
                    return true
                end
            }))
            G.GAME.compress_scaling = true
        end
    end,
}
CardSleeves.Sleeve {
    key = "ultraviolet",
    atlas = "sleeves",
    pos = { x = 4 , y = 0 },
    config = { extra = { cards = 10, base_tax = 1/0.9, base_tax_down = 0.9, low_factor = 1.5 } },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_ele_ultraviolet" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key, vars = { self.config.extra.cards, self.config.extra.base_tax, self.config.extra.base_tax_down, self.config.extra.low_factor } }
    end,
    calculate = function(self, back, context)
        if self.get_current_deck_key() == "b_ele_ultraviolet" then
            if context.individual and context.cardarea == G.play and (
                SMODS.has_enhancement(context.other_card, 'm_ele_opposite') or
                SMODS.has_enhancement(context.other_card, 'm_ele_invert') or
                SMODS.has_enhancement(context.other_card, 'm_ele_lead') or
                SMODS.has_enhancement(context.other_card, 'm_ele_corrupt') or
                SMODS.has_enhancement(context.other_card, 'm_ele_radio') or
                SMODS.has_enhancement(context.other_card, 'm_ele_mag') or
                SMODS.has_enhancement(context.other_card, 'm_ele_fragile') or
                SMODS.has_enhancement(context.other_card, 'm_ele_hollow') ) then
                
                G.GAME.ultraviolet_pitch_count =
                    (G.GAME.ultraviolet_pitch_count or 0) + 0.2
                local tax = SMODS.Scoring_Parameters.ele_amp
                local extra_tax = tax.current - tax.default_value
                tax.current = (tax.default_value * self.config.extra.base_tax_down) + extra_tax
                tax.default_value = tax.default_value * self.config.extra.base_tax_down
                update_hand_text({delay = 0}, {
                    [tax.key] = tax.current
                }) 

                local pitch = 1 - (G.GAME.ultraviolet_pitch_count - 0.999) / (#G.play - 0.998) * 0.3
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = (function()
                        play_sound('ele_sfx_up', pitch)
                        return true
                    end)
                }))
            end
            if context.final_scoring_step then
                local tax = SMODS.Scoring_Parameters.ele_amp
                tax.default_value = tax.default_value * self.config.extra.base_tax / self.config.extra.low_factor
                update_hand_text({delay = 0}, {
                    [tax.key] = tax.current
                })
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = (function()
                        play_sound('ele_sfx_amp')
                        local deck_card = G.deck.cards[1] or G.deck
                        attention_text({
                            text = "X1.11 Base Tax",
                            scale = 0.7,
                            hold = 1.4,
                            backdrop_colour = SMODS.Gradients.ele_amp,
                            align = "tm",
                            major = deck_card,
                            offset = { x = 0, y = -0.05 * G.CARD_H },
                        })
                        if deck_card and deck_card.juice_up then
                            deck_card:juice_up(0.6, 0.1)
                        end
                        return true
                    end)
                }))
                G.GAME.ultraviolet_pitch_count = 0
            end
        end
        if self.get_current_deck_key() ~= "b_ele_ultraviolet" then
            if context.individual and context.cardarea == G.play and (
                SMODS.has_enhancement(context.other_card, 'm_ele_opposite') or
                SMODS.has_enhancement(context.other_card, 'm_ele_invert') or
                SMODS.has_enhancement(context.other_card, 'm_ele_lead') or
                SMODS.has_enhancement(context.other_card, 'm_ele_corrupt') or
                SMODS.has_enhancement(context.other_card, 'm_ele_radio') or
                SMODS.has_enhancement(context.other_card, 'm_ele_mag') or
                SMODS.has_enhancement(context.other_card, 'm_ele_fragile') or
                SMODS.has_enhancement(context.other_card, 'm_ele_hollow') ) then
                
                G.GAME.ultraviolet_pitch_count =
                    (G.GAME.ultraviolet_pitch_count or 0) + 0.2
                local tax = SMODS.Scoring_Parameters.ele_amp
                local extra_tax = tax.current - tax.default_value
                tax.current = (tax.default_value * self.config.extra.base_tax_down) + extra_tax
                tax.default_value = tax.default_value * self.config.extra.base_tax_down
                update_hand_text({delay = 0}, {
                    [tax.key] = tax.current
                }) 

                local pitch = 1 - (G.GAME.ultraviolet_pitch_count - 0.999) / (#G.play - 0.998) * 0.3
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = (function()
                        play_sound('ele_sfx_up', pitch)
                        return true
                    end)
                }))
            end
            if context.final_scoring_step then
                local tax = SMODS.Scoring_Parameters.ele_amp
                tax.default_value = tax.default_value * self.config.extra.base_tax
                update_hand_text({delay = 0}, {
                    [tax.key] = tax.current
                })
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = (function()
                        play_sound('ele_sfx_amp')
                        local deck_card = G.deck.cards[1] or G.deck
                        attention_text({
                            text = "X1.11 Base Tax",
                            scale = 0.7,
                            hold = 1.4,
                            backdrop_colour = SMODS.Gradients.ele_amp,
                            align = "tm",
                            major = deck_card,
                            offset = { x = 0, y = -0.05 * G.CARD_H },
                        })
                        if deck_card and deck_card.juice_up then
                            deck_card:juice_up(0.6, 0.1)
                        end
                        return true
                    end)
                }))
                G.GAME.ultraviolet_pitch_count = 0
            end
        end
    end,
    apply = function(self, back)
        if self.get_current_deck_key() ~= "b_ele_ultraviolet" then
        G.E_MANAGER:add_event(Event({
                func = function()
                    local pool = {}
                    for _, card in ipairs(G.playing_cards) do
                        pool[#pool + 1] = card
                    end
                    for i = 1, math.min(self.config.extra.cards, #pool) do
                        local selected = pseudorandom_element(pool, pseudoseed('ultraviolet' .. i))
                        local attenuator = SMODS.poll_enhancement {
                            key = "ele_utraviolet",
                            guaranteed = true,
                            options = {
                                'm_ele_opposite', 'm_ele_invert', 'm_ele_lead',
                                'm_ele_radio', 'm_ele_mag', 'm_ele_corrupt',
                                'm_ele_fragile',
                            }
                        }
                        selected:set_ability(attenuator, nil, nil)
                        for j, card in ipairs(pool) do
                            if card == selected then
                                table.remove(pool, j)
                                break
                            end
                        end
                    end
                    return true
                end
            }))
        end
    end,
}
CardSleeves.Sleeve {
    key = "allwild",
    atlas = "sleeves",
    pos = { x = 5, y = 0 },
    config = { consumables = { "c_ele_wild_draw_4" }, extra = { rate = 1.5 } },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_ele_allwild" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key }
    end,
    apply = function(self, sleeve)
        if self.get_current_deck_key() == "b_ele_allwild" then
            delay(0.4)
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, consumable_key in ipairs(self.config.consumables) do
                        SMODS.add_card({ key = consumable_key })
                    end
                    return true
                end
            }))
        else  
            G.E_MANAGER:add_event(Event({
                func = function()
                G.GAME.action_rate = 0
                G.GAME.wild_action_rate = 4 * self.config.extra.rate
                    return true
                end
            }))
        end
    end,
    calculate = function(self, card, context)
        if context.create_booster_card and context.booster.config.center.kind == "Action" then
            return {
                booster_create_flags = {
                    set = "Wild_Action",
                    area = G.pack_cards,
                    skip_materialize = true,
                    soulable = true,
                    key_append = "ele_uno_wild"
                }
            }
        end
    end
}
CardSleeves.Sleeve {
    key = "alchemy",
    atlas = "sleeves",
    pos = { x = 6, y = 0 },
    config = { consumables = { "c_ele_invert" }, extra = { deck_card = 1 } },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_ele_alchemy" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key }
    end,
    apply = function(self, sleeve)
        if self.get_current_deck_key() == "b_ele_alchemy" then
            delay(0.4)
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, consumable_key in ipairs(self.config.consumables) do
                        SMODS.add_card({ key = consumable_key })
                    end
                    return true
                end
            }))
        end
    end,
    calculate = function(self, card, context)
        if self.get_current_deck_key() == "b_ele_alchemy" then return end
        if context.after then
            local enhanced = {}
            for _, scored_card in ipairs(context.scoring_hand) do
                if SMODS.has_enhancement(scored_card, 'm_ele_opposite') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_bonus', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_invert') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_mult', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_lead') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_gold', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_radio') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_steel', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_mag') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_wild', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_hollow') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_stone', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_fragile') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_glass', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
                if SMODS.has_enhancement(scored_card, 'm_ele_corrupt') and not scored_card.debuff and not scored_card.alchemified then
                    enhanced[#enhanced + 1] = scored_card
                    scored_card.alchemified = true
                    scored_card:set_ability('m_lucky', nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            scored_card.alchemified = nil
                            return true
                        end
                    }))
                end
            end
            if #enhanced > 0 then
                return {
                    message = localize ('enhance'),
                    colour = SMODS.Gradients.ele_rainbow
                }
            end
        end
        if context.end_of_round and context.main_eval then
            local attenuator = SMODS.poll_enhancement { 
                key = "ele_alchemy", 
                guaranteed = true, 
                options = { 
                    'm_ele_opposite', 'm_ele_invert','m_ele_lead',
                    'm_ele_radio', 'm_ele_mag','m_ele_corrupt', 
                    'm_ele_fragile',
                } 
            }
            for i = 1, self.config.extra.deck_card do
                draw_card(G.deck, G.play)
            end
            delay(1)
            for i = 1, self.config.extra.deck_card do
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.play.cards[i]:juice_up()
                        G.play.cards[i]:set_ability(attenuator)
                        SMODS.calculate_effect({message = localize({set = 'Enhanced', key = attenuator, type = 'name_text'}), instant = true}, G.play.cards[i])
                        return true
                    end
                }))
                delay(1)
            end
            delay(1)
            for i = 1, self.config.extra.deck_card do
                draw_card(G.play, G.deck)
            end
        end
    end,
}