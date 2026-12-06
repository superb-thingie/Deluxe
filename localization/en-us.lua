return {
    descriptions = {
        Enhanced = {
            m_ele_div = {
                name = "Div Card",
                text = {
                    "{C:mult}+#2#{} Mult",
                    "{C:ele_amp}+#1#{} Tax",
                },
            },
            m_ele_opposite = {
                name = "Opposite Card",
                text = {
                    "{C:FF5D00}#1#{} extra chips",
                },
            },
            m_ele_invert = {
                name = "Inverted Card",
                text = {
                    "{C:5BE0E5}#1#{} Mult",
                },
            },
            m_ele_lead = {
                name = "Lead Card",
                text = {
                    "{X:mult,C:white} X#1# {} Mult",
                    "while this card",
                    "stays in hand",
                },
            },
            m_ele_radio = {
                name = "Radioactive Card",
                text = {
                    "{C:green,E:1} -0.4 probabilities {}",
                    "while this card",
                    "stays in hand",
                },
            },
            m_ele_mag = {
                name = "Magnetic Card",
                text = {
                    "{C:attention} always selected {}",
                    "when drawn to hand",
                },
            },
            m_ele_corrupt = {
                name = "Corrupted Card",
                text = {
                    "",
                },
            },
            m_ele_fragile = {
                name = "Fragile Card",
                text = {
                    "{X:mult,C:white}X#1#{} mult",
                    "{C:green}#2# in #3#{} chance to",
                    "destroy card",
                },
            },
            m_ele_hollow = {
                name = "Hollow Card",
                text = {
                    "no rank or suit",
                    "destroy card when played",
                },
            },
        },
        Edition = {
            e_ele_iridescent = {
                name = "Special",
                text = {
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:attention}before{} scoring",
                },
            },
            e_ele_tinted = {
                name = "Tinted",
                text = {
                    "{C:mult}+#2#{} Mult",
                    "{C:ele_amp}+#1#{} Tax",
                },
            },
        },
        Blind = {
            bl_ele_candle_final = {
                name = "Tangerine Candle",
                text = {
					'Chips and Mult are',
					'Compressed after calculation'
                },
            },
            bl_ele_club_final = {
                name = "Citrine Club",
                text = {
                    "Round score is",
                    "divided by #1# every hand",
                },
            },
            bl_ele_scepter_final = {
                name = "Mulberry Scepter",
                text = {
					'Blind size increases',
					'by #1#% per card played'
                },
            },
            bl_ele_coin_final = {
                name = "Emerald Coin",
                text = {
                    "1 in 3 card are drawn face down",
                    "1 in 4 card are debuffed",
                },
            },
            bl_ele_hourglass_final = {
                name = "Golden Hourglass",
                text = {
                    "Discard 2/3",
                    "of your deck",
                },
            },
            bl_ele_observer = {
                name = "The Observer",
                text = {
					'Played Diamond cards',
					'give +#1# Tax'
                },
            },
            bl_ele_boat = {
                name = "The Boat",
                text = {
					'Played Spade cards',
					'give +#1# Tax'
                },
            },
            bl_ele_smile = {
                name = "The Smile",
                text = {
					'Played Heart cards',
					'give +#1# Tax',
					':)'
                },
            },
            bl_ele_fox = {
                name = "The Fox",
                text = {
					'Played Club cards',
					'give +#1# Tax'
                },
            },
            bl_ele_laconism = {
                name = "The Laconism",
                text = {
                    "Round score is",
                    "divided by #1# every hand",
                },
            },
            bl_ele_fox = {
                name = "The Goose",
                text = {
                    "Cards played previously",
                    "this Ante give +#1# Tax ",
                },
            },
        },
        Joker = {
            j_ele_cheerful = {
                name = "Cheerful Joker",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "if played hand contains",
                    "a {C:attention}#3#",
                },
            },
            j_ele_goofy = {
                name = "Goofy Joker",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "if played hand contains",
                    "a {C:attention}#3#",
                },
            },
            j_ele_bonkers = {
                name = "Bonkers Joker",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "if played hand contains",
                    "a {C:attention}#3#",
                },
            },
            j_ele_insane = {
                name = "Insane Joker",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "if played hand contains",
                    "a {C:attention}#3#",
                },
            },
            j_ele_comical = {
                name = "Comical Joker",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "if played hand contains",
                    "a {C:attention}#3#",
                },
            },
            j_ele_capacitor = {
                name = "Capacitor",
                text = {
                    "Gains {C:mult}+#1#{} Mult",
                    "at {C:attention}end of round",
                    "{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
                },
            },
            j_ele_magnet = {
                name = "Magnet",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "for each {C:attention}Steel Card{} played",
                },
            },
            j_ele_erratic = {
                name = "Prism",
                text = {
                    "{C:chips}+#1#{} Chips, {C:mult}+#2#{} Mult, and {C:ele_amp}+#3#{} Tax",
                    "for each played card with {V:1}#4#{} suit",
                    "{s:0.8}suit changes at end of round",
                },
            },
            j_ele_geiger = {
                name = "Geiger Counter",
                text = {
                    "Gains {C:mult}+#2#{} Mult when score catches on fire",
                    "Gains {C:ele_amp}+#4#{} Tax otherwise",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult, {C:ele_amp}+#3#{C:inactive} Tax)",
                },
            },
            j_ele_mint = {
                name = "Mint Gum",
                text = {
                    "{C:ele_amp}+#1#{} Tax, {C:mult}+#3#{} Mult",
                    "{C:ele_amp}+#2#{} Tax and {C:mult}-#4#{} Mult",
                    "per round played",
                },
            },
            j_ele_spectro = {
                name = "Abstract art",
                text = {
                    "{C:mult}+#2#{} Mult and {C:ele_amp}+#1#{} Tax",
                    "for each {C:attention}scored{} card",
                },
            },
            j_ele_speaker = {
                name = "Hypercube",
                text = {
                    "{X:mult,C:white}X#2#{} Mult before scoring",
                    "if hand contains exactly {C:attention}4{} cards",
                    "Otherwise {C:ele_amp}+#1#{} Tax",
                },
            },
            j_ele_wave = {
                name = "Sine Wave",
                text = {
                    "{C:attention}Alternates{} between",
                    "{C:ele_amp}+#1#{} Tax and",
                    "{C:ele_amp}-#1#{} Tax per",
                    "hand played",
                },
            },
            j_ele_stonks = {
                name = "Stonks",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult for",
                    "each {C:money}$#3#{} you have",
                    "{C:inactive}(Currently {C:chips}+#4#{C:inactive} Chips and {C:mult}+#5#{C:inactive} Mult )",
                },
            },
            j_ele_mixel = {
                name = "Mixel Joker",
                text = {
                    "{C:mult}+#1#{} Mult for every",
                    "{C:attention}unique rank{} in played hand",
                    "{C:ele_amp}+#2#{} Tax for every additional",
                    "{C:attention}matching rank{} in played hand",
                },
            },
            j_ele_brain = {
                name = "Big Brain",
                text = {
                    "Balance {C:chips}Chips{} and {C:mult}Mult{}",
                    "to a {C:chips}#1#{} : {C:mult}#2#{} ratio",
                },
            },
            j_ele_calculator = {
                name = "Calculator",
                text = {
                    "{O:mult,C:white}=#1#{} Mult",
                },
            },
            j_ele_triad = {
                name = "Triad Trevor",
                text = {
                    "Played cards with",
                    "{C:attention}triad{} rank give",
                    "{X:ele_amp,C:white}X#1#{} Tax when scored",
                    "{C:inactive}(9, 6, 3)",
                },
            },
            j_ele_mandelbrot = {
                name = "Mandelbrot Set",
                text = {
                    "Gains {O:mult,C:white}=#2#{} Mult",
                    "if hand contains an {C:ele_attenuator}attenuator{}",
                    "{C:inactive}(Currently {O:mult,C:white}=#1#{C:inactive} Mult )",
                },
            },
            j_ele_shadow = {
                name = "Shadow Art",
                text = {
                    "{X:mult,C:white}X#1#{} Mult for",
                    "every {C:ele_attenuator}attenuator{} scored",
                },
            },
            j_ele_bootleg = {
                name = "Bootleg Joker",
                text = {
                    "This jocker have {O:mult,C:white}=#2#{} Multi added",
                    "if ther's a {C:attention}random{} rank playing",
                    "{C:inactive}(Current {C:attention}#3#{C:inactive} rank and {O:mult,C:white}=#1#{C:inactive} multer )",
                },
            },
        },
        Tarot = {
            c_ele_effigy = {
                name = "Effigy",
                text = {
                    "Enhances {C:attention}#1#{}",
                    "selected card to",
                    "a {C:attention}#2#",
                },
            },
        },
        Action = {
            c_ele_draw_red = {
                name = "Draw +2",
                text = {
                    "Adds a {O:action,C:white}Draw 2{} action",
                    "to {C:attention}#1#{} selected {V:1}Heart{} cards",
                },
            },
            c_ele_draw_yellow = {
                name = "Draw +2",
                text = {
                    "Adds a {O:action,C:white}Draw 2{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Diamond{} cards",
                },
            },
            c_ele_draw_green = {
                name = "Draw +2",
                text = {
                    "Adds a {O:action,C:white}Draw 2{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Club{} cards",
                },
            },
            c_ele_draw_blue = {
                name = "Draw +2",
                text = {
                    "Adds a {O:action,C:white}Draw 2{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Spade{} cards",
                },
            },
            c_ele_skip_red = {
                name = "Skip",
                text = {
                    "Adds a {O:action,C:white}Skip{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Heart{} cards",
                },
            },
            c_ele_skip_yellow = {
                name = "Skip",
                text = {
                    "Adds a {O:action,C:white}Skip{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Diamond{} cards",
                },
            },
            c_ele_skip_green = {
                name = "Skip",
                text = {
                    "Adds a {O:action,C:white}Skip{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Club{} cards",
                },
            },
            c_ele_skip_blue = {
                name = "Skip",
                text = {
                    "Adds a {O:action,C:white}Skip{} action",
                    "to up to {C:attention}#1#{} selected {V:1}Spade{} cards",
                },
            },
            c_ele_reverse_red = {
                name = "Reverse",
                text = {
                    "Adds a {O:action,C:white}Reverse{} action",
                    "to {C:attention}#1#{} selected {V:1}Heart{} card",
                },
            },
            c_ele_reverse_yellow = {
                name = "Reverse",
                text = {
                    "Adds a {O:action,C:white}Reverse{} action",
                    "to {C:attention}#1#{} selected {V:1}Diamond{} card",
                },
            },
            c_ele_reverse_green = {
                name = "Reverse",
                text = {
                    "Adds a {O:action,C:white}Reverse{} action",
                    "to {C:attention}#1#{} selected {V:1}Club{} card",
                },
            },
            c_ele_reverse_blue = {
                name = "Reverse",
                text = {
                    "Adds a {O:action,C:white}Reverse{} action",
                    "to {C:attention}#1#{} selected {V:1}Spade{} card",
                },
            },
            c_ele_seven_red = {
                name = "Seven",
                text = {
                    "Adds a {O:action,C:white}Swap{} action",
                    "to {C:attention}#1#{} selected {V:1}Heart{} card",
                },
            },
            c_ele_seven_yellow = {
                name = "Seven",
                text = {
                    "Adds a {O:action,C:white}Swap{} action",
                    "to {C:attention}#1#{} selected {V:1}Diamond{} card",
                },
            },
            c_ele_seven_green = {
                name = "Seven",
                text = {
                    "Adds a {O:action,C:white}Swap{} action",
                    "to {C:attention}#1#{} selected {V:1}Club{} card",
                },
            },
            c_ele_seven_blue = {
                name = "Seven",
                text = {
                    "Adds a {O:action,C:white}Swap{} action",
                    "to {C:attention}#1#{} selected {V:1}Spade{} card",
                },
            },
            c_ele_wild = {
                name = "Wild",
                text = {
                    "Adds a {C:attention}random{} action",
                    "to up to {C:attention}#1#{} selected cards",
                },
            },
            c_ele_wild_draw_4 = {
                name = "Wild Draw 4",
                text = {
                    "Adds a {C:attention}random{} action",
                    "to {C:attention}#1#{} random cards",
                },
            },
        },
        Wild_Action = {
            c_ele_draw_wild = {
                name = "Wild Draw +2",
                text = {
                    "Adds a {O:action,C:white}Draw 2{} action",
                    "to {C:attention}#1#{} selected cards",
                },
            },
            c_ele_skip_wild = {
                name = "Wild Skip",
                text = {
                    "Adds a {O:action,C:white}Skip{} action",
                    "to up to {C:attention}#1#{} selected cards",
                },
            },
            c_ele_reverse_wild = {
                name = "Wild Reverse",
                text = {
                    "Adds a {O:action,C:white}Reverse{} action",
                    "to {C:attention}#1#{} selected card",
                },
            },
            c_ele_wild_wild = {
                name = "Wild",
                text = {
                    "Adds a {C:attention}random{} action",
                    "to up to {C:attention}#1#{} selected cards",
                },
            },
            c_ele_wild_draw_4_wild = {
                name = "Wild Draw 4",
                text = {
                    "Adds a {C:attention}random{} action",
                    "to {C:attention}#1#{} random cards",
                },
            },
        },
        Spectral = {
            c_ele_duality = {
                name = "Duality",
                text = {
                    "Add {C:dark_edition,T:e_polychrome}Polychrome{} effect",
                    "to {C:attention}#1#{} selected card in hand",
                    "and convert it into an {C:ele_attenuator}Attenuator",
                },
            },
            c_ele_invert = {
                name = "Invert",
                text = { 
                    "Select up to {C:attention}#1#{} cards",
                    "copy the {C:attention}enhancement{} of the {C:attention}rightmost{}",
                    "into the {C:attention}rest{} of the cards",
                    "Convert the {C:attention}rightmost{} into an {C:ele_attenuator}Attenuator"
                },
            },
            c_ele_tung = {
                name = "Density",
                text = {
                    "{C:attention}+#1#{} hand size",
                    "Add {C:attention}#2#{} random {C:ele_attenuator,T:m_ele_lead}Lead{}",
                    "cards to you hand",
                },
            },
            c_ele_draw = {
                name = "Quadruple",
                text = {
                    "Gain {C:money}$#1#{}",
                    "Add {C:attention}#2#{} random {C:ele_attenuator}Attenuator{}",
                    "cards to you hand",
                },
            },
            c_ele_wild_draw_10 = {
                name = "Wild Draw 10",
                text = {
                    "Adds a {C:attention}random{} action",
                    "to {C:legendary,E:1}all held{} cards",
                },
            },
        },
        Tag = {
            tag_ele_irid = {
                name = "Special Tag",
                text = {
                    "Next base edition shop",
                    "Joker is free and",
                    "becomes {C:dark_edition,T:e_ele_special}Special",
                },
            },
            tag_ele_tint = {
                name = "Tinted Tag",
                text = {
                    "Next base edition shop",
                    "Joker is free and",
                    "becomes {C:dark_edition,T:e_ele_tinted}Tinted",
                },
            },
            tag_ele_uno = {
                name = "Uno Tag",
                text = {
                    "Gives a free",
                    "{O:action,C:white}Mega Uno Pack",
                },
            },
        },
        Back = {
            b_ele_lightning = {
                name = "Lightning Deck",
                text = {
                    "Equalize {C:chips}Chips{} and {C:mult}Mult{}",
                    "before scoring",
                    "Required score scales",
                    "faster for each {C:attention}Ante",
                },
            },
            b_ele_luxury = {
                name = "Luxurious Deck",
                text = {
                    "{C:attention}Ace{} cards start",
                    "as {C:money,T:m_gold}Gold Cards",
                },
            },
            b_ele_crit = {
                name = "Critical Deck",
                text = {
                    "Played {C:attention}card{} has",
                    "a {C:green}#1# in #2#{} chance to {C:attention}retrigger{}",
                    "or a {C:green}#1# in #3#{} chance for {C:ele_amp}+#4#{} Tax",
                },
            },
            b_ele_bec = {
                name = "B.E.C. Deck",
                text = {
                    "{C:inactive,s:0.75}Bose-Einstein Condensate deck",
                    "Only the maximum of {C:chips}Chips{}",
                    "or {C:mult}Mult{} is picked for score",
                    "Score requirement scales {C:dark_edition}linearly",
                },
            },
            b_ele_ultraviolet = {
                name = "Utraviolet Deck",
                text = {
                    "{X:ele_amp,C:white}X#2#{} base tax when hand is played",
                    "{C:ele_attenuator}Attenuators{} give",
                    "{X:ele_amp,C:white}X#3#{} base tax when played",
                    "{C:attention}#1#{} random cards start as {C:ele_attenuator}Attenuators{}",
                },
            },
            b_ele_allwild = {
                name = "Uno All Wild Deck",
                text = {
                    "{O:action,C:white}Action{} cards",
                    "appear more frequently",
                    "{O:action,C:white} Action{} cards are replaced",
                    "with their {C:ele_rainbow,E:1}wild{} versions",
                },
            },
            b_ele_alchemy = {
                name = "Alchemy Deck",
                text = {
                    "{C:ele_attenuator}Attenuators{} are {C:attention}enhanced{}",
                    "to their {C:attention}enhancement{} equivalent after scoring",
                    "Convert a {C:attention}random{} card in deck",
                    "into an {C:ele_attenuator}Attenuator{} at end of round",
                },
            },
        },
        Sleeve = {
            sleeve_ele_lightning = {
                name = "Lightning Sleeve",
                text = {
                    "Equalize {C:chips}Chips{} and {C:mult}Mult{}",
                    "before scoring",
                    "Required score scales",
                    "faster for each {C:attention}Ante",
                },
            },
            sleeve_ele_lightning_alt = {
                name = "Lightning Sleeve",
                text = {
                    "Balance {C:chips}Chips{} and {C:mult}Mult{}",
                    "before scoring",
                },
            },
            sleeve_ele_luxury = {
                name = "Luxurious Sleeve",
                text = {
                    "{C:attention}Ace{} cards start",
                    "as {C:money,T:m_gold}Gold Cards",
                },
            },
            sleeve_ele_luxury_alt = {
                name = "Luxurious Sleeve",
                text = {
                    "{C:attention}King{} cards start",
                    "as {C:attention,T:m_steel}Steel Cards",
                },
            },
            sleeve_ele_crit = {
                name = "Critical Sleeve",
                text = {
                    "Played {C:attention}card{} has",
                    "a {C:green}#1# in #2#{} chance to {C:attention}retrigger{}",
                    "or a {C:green}#1# in #3#{} chance for {C:ele_amp}+#4#{} Tax",
                },
            },
            sleeve_ele_crit_alt = {
                name = "Critical Sleeve",
                text = {
                    "Played {C:attention}card{} has",
                    "an additional {C:green}#1# in #2#{} chance",
                    "to {C:attention}retrigger{}",
                },
            },
            sleeve_ele_bec = {
                name = "B.E.C. Sleeve",
                text = {
                    "{C:inactive,s:0.5}Bose-Einstein Condensate sleeve{}",
                    "Only the maximum of {C:chips}Chips{}",
                    "or {C:mult}Mult{} is picked for score",
                    "Score requirement scales {C:dark_edition}linearly",
                },
            },
            sleeve_ele_bec_alt = {
                name = "B.E.C. Sleeve",
                text = {
                    "{C:chips}Chips{} and {C:mult}Mult{} are",
                    "added instead",
                },
            },
            sleeve_ele_ultraviolet = {
                name = "Utraviolet Sleeve",
                text = {
                    "{X:ele_amp,C:white}X#2#{} base tax when hand is played",
                    "{C:ele_attenuator}Attenuators{} give",
                    "{X:ele_amp,C:white}X#3#{} base tax when played",
                    "{C:attention}#1#{} random cards start as {C:ele_attenuator}Attenuators{}",
                },
            },
            sleeve_ele_ultraviolet_alt = {
                name = "Utraviolet Sleeve",
                text = {
                    "base tax gained from hands",
                    "scales {X:ele_amp,C:white}X#4#{} slower"
                },
            },
            sleeve_ele_allwild = {
                name = "Uno All Wild Sleeve",
                text = {
                    "{O:action,C:white}Action{} cards",
                    "appear more frequently",
                    "{O:action,C:white} Action{} cards are replaced",
                    "with their {C:ele_rainbow,E:1}wild{} versions",
                },
            },
            sleeve_ele_allwild_alt = {
                name = "Uno All Wild Sleeve",
                text = {
                    "start with a {O:action,C:white,T:c_ele_wild_draw_4}Wild Draw +4{} card",
                },
            },
            sleeve_ele_alchemy = {
                name = "Alchemy Sleeve",
                text = {
                    "{C:ele_attenuator}Attenuators{} are {C:attention}enhanced{}",
                    "to their {C:attention}enhancement{} equivalent after scoring",
                    "Convert a {C:attention}random{} card in deck",
                    "into an {C:ele_attenuator}Attenuator{} at end of round",
                },
            },
            sleeve_ele_alchemy_alt = {
                name = "Alchemy Sleeve",
                text = {
                    "start with an {C:spectral,T:c_ele_invert}Invert{} card",
                },
            },
        },
        Other = {
            ele_draw = {
                name = "Draw +2",
                text = {
                    "Draw an {C:attention}extra{} card",
                    "when scored",
                },
            },
            ele_skip = {
                name = "Skip",
                text = {
                    "{C:FF5D00}-#1#%{} blind size",
                    "when scored",
                },
            },
            ele_reverse = {
                name = "Reverse",
                text = {
                    "{C:red}+#1#{} discard",
                    "when scored",
                },
            },
            ele_seven = {
                name = "Swap",
                text = {
                    "{C:green}#1# in #2#{} chance of",
                    "{C:attention}returning{} to hand",
                    "after scoring",
                },
            },
            p_ele_action_normal = {
                name = "Uno Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{O:action,C:white} Action{} cards to",
                    "be used immediately",
                },
            },
            p_ele_action_jumbo = {
                name = "Jumbo Uno Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{O:action,C:white} Action{} cards to",
                    "be used immediately",
                },
            },
            p_ele_action_mega = {
                name = "Mega Uno Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{O:action,C:white} Action{} cards to",
                    "be used immediately",
                },
            },
            undiscovered_ele_action = {
                name = "Not Discovered",
                text = {
                    "Purchase or use",
                    "this card in an",
                    "unseeded run to",
                    "learn what it does",
                },
            },
        },
    },
    misc = {
        labels = {
            ele_Action = "Action",
            ele_Wild_Action = "Action",
            ele_iridescent = "Iridescent",
            ele_tinted = "Tinted",
            ele_draw = "Draw +2",
            ele_skip = "Skip",
            ele_reverse = "Reverse",
            ele_seven = "Swap",
        },
        dictionary = {
        k_action = "Action",
        k_wild_action = "Action",
        b_action_cards = "Action Cards",
        b_wild_action_cards = "Action Cards",
        k_action_pack = "Uno Pack",
        metal_ready = "Ready!",
		scepter_up = '+X0.1',
		equalized = 'Equalized',
		balanced = 'Balanced',
		compressed = 'Compressed',
		drank = 'Drank!',
		eaten = 'Munched!',
		mint_loss = '+0.05 Tax -4 mult',
		plus_tarot = '+1 Tarot',
		oops = '+0.1 Tax',
        crit = "Critical Hit!",
        fail = "Critical Fail...",
        tax_up = "Tax Increased",
        card_draw = "+1 Card Drawn",
        supercrit = "Super Critical Hit!!",
        enhance = "Enhanced",
        },
        v_dictionary = {
            a_eqmult = '=#1# Mult',
            a_tax = '+#1# Tax',
            a_xtax = 'X#1# Tax',
        },
    }
}