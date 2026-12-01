SMODS.Sound{
    key = "sfx_amp",
    path = "tax.wav",
}
SMODS.Sound{
    key = "sfx_xamp",
    path = "xamp.ogg",
}
SMODS.Sound{
    key = "sfx_up",
    path = "snd_snap.wav",
}
SMODS.Sound{
    key = "sfx_eqmult",
    path = "EqualMult.ogg",
}
SMODS.Scoring_Parameter({
    key = 'eqmult',
    default_value = 1,
    colour = SMODS.Gradients.ele_eqmult,
    calculation_keys = { 'eqmult' },

    calc_effect = function(self, effect, scored_card, key, amount, from_edition)
        if key ~= 'eqmult' or amount == 1 or not SMODS.Calculation_Controls.mult then
            return
        end
        if effect.card and effect.card ~= scored_card then
            juice_card(effect.card)
        end
        local mult_parameter = SMODS.Scoring_Parameters.mult
        local current_mult = mult_parameter.current
        mult_parameter:modify(amount - current_mult)

        if not effect.remove_default_message then
            card_eval_status_text(
                effect.message_card or scored_card or effect.card or effect.focus,
                'extra', nil, percent, nil,
                {
                    sound = 'ele_sfx_eqmult',
                    message = localize({
                        type = 'variable',
                        key = 'a_eqmult',
                        vars = { amount },
                    }),
                    colour = SMODS.Gradients.ele_eqmult,
                }
            )
        end

        return true
    end,
})

local param_colour = SMODS.Gradients.ele_amp
SMODS.Scoring_Parameter({
    key = 'amp',
    default_value = 1,
	flame_handler = function(self)
		return {
			id = 'flame_'..self.key,
			arg_tab = self.key..'_flames',
            colour = param_colour,
			accent = param_colour
		}
	end,
    colour = param_colour,
    juice_on_update = true,
    calculation_keys = {'amp', 'xamp'},
    calc_effect = function(self, effect, scored_card, key, amount, from_edition)
        if not SMODS.Calculation_Controls.chips then return end
        if key == 'amp' and amount ~= 0 then
            if effect.card and effect.card ~= scored_card then juice_card(effect.card) end
            self:modify(amount)
            card_eval_status_text(scored_card, 'extra', nil, percent, nil,
                {sound = "ele_sfx_amp", message = localize{type = 'variable', key = 'a_tax', vars = { amount }}, colour = self.colour})
            return true
        end
        if key == 'xamp' and amount ~= 1 then
            if effect.card and effect.card ~= scored_card then juice_card(effect.card) end
            self:modify(self.current * (amount) - self.current)
            card_eval_status_text(scored_card, 'extra', nil, percent, nil,
                {sound = "ele_sfx_up", message = localize{type = 'variable', key = 'a_xtax', vars = { amount }}, colour = self.colour})
            return true
        end
    end,
})
SMODS.Scoring_Parameter({
    key = 'diviser',
    default_value = 1,
    colour = param_colour,
	flame_handler = function(self)
		return {
			id = 'flame_'..self.key,
			arg_tab = self.key..'_flames',
            colour = param_colour,
            accent = param_colour,
		}
	end,
})

SMODS.Scoring_Calculation{
    key = "amp",
    func = function(self, chips, mult, flames)
	    return (chips * mult) / SMODS.get_scoring_parameter(self.mod.prefix..'_amp', flames) 
	end,
    parameters = {'chips', 'mult', SMODS.current_mod.prefix..'_amp'},
    replace_ui = function (self) 
        local w = 2
        local h = 1 * 0.85
        local downamp = 0.8
		local scale = 0.33
            return
        {n=G.UIT.R, config={align = "cm", minh = 1, padding = 0.1}, nodes={
            {n=G.UIT.R, config={align = "cm", minh = 1, padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = 'cm'}, nodes = {
                    {n=G.UIT.R, config={align = 'cm', id = 'hand_chips'}, nodes={
                        SMODS.GUI.score_container({
                            type = 'chips',
                            text = 'chip_text',
                            align = 'cr',
                            w = w,
                            h = h,
                            scale = scale
                        })
                    }},
                }},
                {n=G.UIT.C, config={align = 'cm'}, nodes = { 
                    SMODS.GUI.operator(scale)
                }},
                {n=G.UIT.C, config={align = 'cm'}, nodes = { 
                    {n=G.UIT.R, config={align = 'cm', id = 'hand_mult'}, nodes={
                        SMODS.GUI.score_container({
                            type = 'mult',
                            align = 'cl',
                            w = w ,
                            h = h,
                            scale = scale
                        })
                    }},
                }},
            }},
            {n=G.UIT.R, config={align='cm', padding = -0.1}, nodes={
                {n=G.UIT.C, config={align='cm'}, nodes={
                    SMODS.GUI.score_container({
                        type = 'ele_diviser',
                        w = w * 1.5,
                        h = 0.01,
                        scale = 0
                    })
                }}
            }},
            {n=G.UIT.R, config={align = 'cm', padding = 0.075}, nodes={
                {n=G.UIT.C, config={align = 'cm', id = 'hand_ele_amp'}, nodes={
                    SMODS.GUI.score_container({
                        type = 'ele_amp',
                        align = 'cm',
                        w = w * downamp,
                        h = h * downamp,
                        scale = scale * downamp
                    })
                }},
            }},
        }}
    end
}

SMODS.Scoring_Calculation{
    key = "bec",
    func = function(self, chips, mult, flames)
	    return ( math.max(chips , mult) ) / SMODS.get_scoring_parameter(self.mod.prefix..'_amp', flames) 
	end,
    parameters = {'chips', 'mult', SMODS.current_mod.prefix..'_amp'},
    replace_ui = function (self) 
        local w = 2
        local h = 1 * 0.85
        local downamp = 0.8
		local scale = 0.33
            return
        {n=G.UIT.R, config={align = "cm", minh = 1, padding = 0.1}, nodes={
            {n=G.UIT.R, config={align = "cm", minh = 1, padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = "cl", id = 'hand_operator_container'}, nodes={
                    {n=G.UIT.T, config={text = "max(", scale = scale * 1.5, colour = SMODS.Gradients.ele_chult, shadow = true}},
                }},
                {n=G.UIT.C, config={align = 'cm'}, nodes = {
                    {n=G.UIT.R, config={align = 'cm', id = 'hand_chips'}, nodes={
                        SMODS.GUI.score_container({
                            type = 'chips',
                            text = 'chip_text',
                            align = 'cm',
                            w = w * downamp,
                            h = h,
                            scale = scale
                        })
                    }},
                }},
                {n=G.UIT.C, config={align = 'cm'}, nodes = { 
                    {n=G.UIT.R, config={align = 'cm', id = 'hand_mult'}, nodes={
                        SMODS.GUI.score_container({
                            type = 'mult',
                            align = 'cm',
                            w = w * downamp,
                            h = h,
                            scale = scale
                        })
                    }},
                }},
                {n=G.UIT.C, config={align = "cl", id = 'hand_operator_container'}, nodes={
                    {n=G.UIT.T, config={text = ")", scale = scale * 1.5, colour = SMODS.Gradients.ele_chult, shadow = true}},
                }},
            }},
            {n=G.UIT.R, config={align='cm', padding = -0.1}, nodes={
                {n=G.UIT.C, config={align='cm'}, nodes={
                    SMODS.GUI.score_container({
                        type = 'ele_diviser',
                        w = w * 1.5,
                        h = 0.01,
                        scale = 0
                    })
                }}
            }},
            {n=G.UIT.R, config={align = 'cm', padding = 0.075}, nodes={
                {n=G.UIT.C, config={align = 'cm', id = 'hand_ele_amp'}, nodes={
                    SMODS.GUI.score_container({
                        type = 'ele_amp',
                        align = 'cm',
                        w = w * downamp,
                        h = h * downamp,
                        scale = scale * downamp
                    })
                }},
            }},
        }}
    end
}
SMODS.Scoring_Calculation{
    key = "super_bec",
    func = function(self, chips, mult, flames)
	    return ( chips + mult ) / SMODS.get_scoring_parameter(self.mod.prefix..'_amp', flames) 
	end,
    parameters = {'chips', 'mult', SMODS.current_mod.prefix..'_amp'},
    replace_ui = function (self) 
        local w = 2
        local h = 1 * 0.85
        local downamp = 0.8
		local scale = 0.33
            return
        {n=G.UIT.R, config={align = "cm", minh = 1, padding = 0.1}, nodes={
            {n=G.UIT.R, config={align = "cm", minh = 1, padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = 'cm'}, nodes = {
                    {n=G.UIT.R, config={align = 'cm', id = 'hand_chips'}, nodes={
                        SMODS.GUI.score_container({
                            type = 'chips',
                            text = 'chip_text',
                            align = 'cr',
                            w = w,
                            h = h,
                            scale = scale
                        })
                    }},
                }},
                {n=G.UIT.C, config={align = "cl", id = 'hand_operator_container'}, nodes={
                    {n=G.UIT.T, config={text = "+", scale = scale * 2, colour = G.C.UI_CHIPS, shadow = true}},
                }},
                {n=G.UIT.C, config={align = 'cm'}, nodes = { 
                    {n=G.UIT.R, config={align = 'cm', id = 'hand_mult'}, nodes={
                        SMODS.GUI.score_container({
                            type = 'mult',
                            align = 'cl',
                            w = w,
                            h = h,
                            scale = scale
                        })
                    }},
                }},
            }},
            {n=G.UIT.R, config={align='cm', padding = -0.1}, nodes={
                {n=G.UIT.C, config={align='cm'}, nodes={
                    SMODS.GUI.score_container({
                        type = 'ele_diviser',
                        w = w * 1.5,
                        h = 0.01,
                        scale = 0
                    })
                }}
            }},
            {n=G.UIT.R, config={align = 'cm', padding = 0.075}, nodes={
                {n=G.UIT.C, config={align = 'cm', id = 'hand_ele_amp'}, nodes={
                    SMODS.GUI.score_container({
                        type = 'ele_amp',
                        align = 'cm',
                        w = w * downamp,
                        h = h * downamp,
                        scale = scale * downamp
                    })
                }},
            }},
        }}
    end
}
local start_run_ref = Game.start_run
function Game:start_run(args)
    local ret = start_run_ref(self, args)
    -- Only reset Tax when starting a NEW run
    if not args or not args.savetext then
        SMODS.set_scoring_calculation("ele_amp")
        local tax = SMODS.Scoring_Parameters.ele_amp
        tax.default_value = 1
        tax.current = tax.default_value
        update_hand_text({delay = 0}, {
            [tax.key] = tax.current
        })
    end
    return ret
end
