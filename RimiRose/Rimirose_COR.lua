-- Maedhros

-- Load and initialize the include file.
include('Mirdain-Include')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "3"
MacroBook = "2"  -- Sub Job macro pallets can be defined in the sub_job_change_custom function below
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Grape Daifuku +1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- Add CRIT the base modes to allow AM3 Critical Builds
state.OffenseMode:options('TP','ACC','DT','PDL','CRIT','MEVA','SB')
state.OffenseMode:set('TP')

--Modes for specific to Corsair
state.WeaponMode:options('Savage Blade','Evisceration') --'Fomalhaut','Death Penalty','Aeolian Edge',
state.WeaponMode:set('Savage Blade')

--Enable JobMode for UI.
UI_Name = 'TP Mode'

--Melee or Ranged Mode
state.JobMode:options('Standard','Melee','Ranged','Subtle Blow')
state.JobMode:set('Standard')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Threshold for Ammunition Warning
Ammo_Warning_Limit = 99

function get_sets()

	--Set the weapon options.  This is set below in job customization section

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Savage Blade'] = {
		main="Naegling",
		sub="Tauret",
		range="Compensator",
	}

	sets.Weapons['Evisceration'] = {
		main="Tauret",
		sub="Blurred Knife +1",
		range="Compensator",
	}

	sets.Weapons['Fomalhaut'] = {
		main={ name="Rostam", augments={'Path: A'}, bag="Wardrobe 4"},
		sub={ name="Rostam", augments={'Path: C'}, bag="Wardrobe 2"},
		range={ name="Fomalhaut", augments={'Path: A',}},
	}

	sets.Weapons['Death Penalty'] = {
		main={ name="Rostam", augments={'Path: A'}, bag="Wardrobe 4"},
		sub="Tauret",
		range={ name="Death Penalty", augments={'Path: A',}},
	}

	sets.Weapons['Aeolian Edge'] = {
		ammo=Ammo.Bullet.MAG_WS,
		main={ name="Rostam", augments={'Path: A'}, bag="Wardrobe 4"},
		sub="Tauret",
		range={ name="Anarchy +2", augments={'Delay:+60','TP Bonus +1000',}},
	}

	sets.Weapons.Melee = {
		sub="Gleti's Knife",
	}

	sets.Weapons['Subtle Blow'] = {
		sub={ name="Gleti's Knife", augments={'Path: A',}}, -- Used for SB II
	}

	sets.Weapons.Ranged = {
		sub={ name="Kustawi +1", augments={'Path: A',}},
	}

	sets.Weapons.Shield = {
		sub={ name="Nusku Shield", priority=1},
	}

	sets.Weapons.Sleep = {
		range="Earp",
	}

	-- Ammo Selection
	Ammo.Bullet.RA = "Bronze Bullet"		-- TP Ammo
	Ammo.Bullet.WS = "Bronze Bullet"		-- Physical Weaponskills
	Ammo.Bullet.CRIT = "Chrono Bullet"		-- Critical Hit Mode
	Ammo.Bullet.PDL = "Chrono Bullet"		-- Physical Damage Mode
	Ammo.Bullet.SB = "Chrono Bullet"		-- Subtle Blow Mode
	Ammo.Bullet.MAB = "Living Bullet"		-- Magical Weaponskills
	Ammo.Bullet.MACC = "Chrono Bullet"		-- Magic Accuracy
	Ammo.Bullet.QD = "Hauksbok Bullet"		-- Quick Draw
	Ammo.Bullet.MAG_WS = "Living Bullet"	-- Magic Weapon Skills

	-- Standard Idle set with -DT,Refresh,Regen with NO movement gear
	sets.Idle = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Nayme Sollerets",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Flashward Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.TP = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Nayme Sollerets",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Flashward Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.ACC = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Nayme Sollerets",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Flashward Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.DT = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Nayme Sollerets",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Flashward Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.PDL = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Herculean Boots",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Infused Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.CRIT = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Herculean Boots",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Infused Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.MEVA = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Herculean Boots",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Infused Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }
	sets.Idle.Resting = {head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Herculean Boots",
        neck="Loricate Torque +1", waist="Flume Belt", left_ear = "Eabani earring", right_ear = "Infused Earring", left_ring = "Shneddick Ring", right_ring = "Meghanada Ring", back="Moonbeam Cape"
    }

	sets.Movement = {
		right_ring="Shneddick Ring",

	}

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.Subtle_Blow = {
		neck="Bathy Choker +1",
		left_ring = "Chirich Ring",right_ring = "Chirich Ring"
	}

	--The following sets augment the base TP set above for Dual Wielding
	sets.DualWield = {
		waist="Reiki Yotai",
		right_ear="Eabani Earring",
	}

	sets.OffenseMode = {head="Taeon Chapeau",
    body="Adhemar Jacket", 
    hands="Adhemar Wristbands",
    legs="Meg. Chausses +2",
    feet="Taeon Boots",
    neck="Asperity Necklace",
    waist="Dynamic Belt",
    left_ear = "Eabani Earring",
    right_ear = "Assuage Earring",
    left_ring = "Petrov Ring",
    right_ring = "Chirich Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	--Base TP set to build off when melee'n
	sets.OffenseMode.TP = {head="Taeon Chapeau",
    body="Adhemar Jacket", 
    hands="Adhemar Wristbands",
    legs="Meg. Chausses +2",
    feet="Taeon Boots",
    neck="Asperity Necklace",
    waist="Dynamic Belt",
    left_ear = "Eabani Earring",
    right_ear = "Assuage Earring",
    left_ring = "Petrov Ring",
    right_ring = "Chirich Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	--This set is used when OffenseMode is DT and Enaged
	sets.OffenseMode.DT = {head="Meghanada Visor +2",
    body="Meghanada Cuirie +2", 
    hands="Meghanada Gloves +2",
    legs="Meg. Chausses +2",
    feet="Meg. Jam. +2",
    neck="Loricate Torque +1",
    waist="Flume Belt",
    left_ear = "Eabani Earring",
    right_ear = "Assuage Earring",
    left_ring = "Chirich Ring",
    right_ring = "Chirich Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	--This set is used when OffenseMode is PDL and Enaged
	sets.OffenseMode.PDL = {head="Adhemar Bonnet +1",
    body="Adhemar Jacket +1", 
    hands="Adhemar Wristbands +1",
    legs="Meg. Chausses +2",
    feet="Herculean Boots",
    neck="Lissome Necklace",
    waist="Windbuffet Belt",
    left_ear = "Mache Earring",
    right_ear = "Chasseur's Earring +1",
    left_ring = "Petrov Ring",
    right_ring = "Rajas Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	--This set is used when OffenseMode is CRIT and Enaged
	sets.OffenseMode.CRIT = {head="Mummu Bonnet +2",
    body="Mummu Jacket +2", 
    hands="Mummu Wrists +2",
    legs="Mummu Kecks +2",
    feet="Herculean Boots",
    neck="Lissome Necklace",
    waist="Windbuffet Belt",
    left_ear = "Mache Earring",
    right_ear = "Chasseur's Earring +1",
    left_ring = "Petrov Ring",
    right_ring = "Rajas Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	sets.OffenseMode.ACC = {head="Adhemar Bonnet +1",
    body="Adhemar Jacket +1", 
    hands="Adhemar Wristbands +1",
    legs="Meg. Chausses +2",
    feet="Herculean Boots",
    neck="Lissome Necklace",
    waist="Windbuffet Belt",
    left_ear = "Mache Earring",
    right_ear = "Chasseur's Earring +1",
    left_ring = "Petrov Ring",
    right_ring = "Rajas Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	-- Subtle Blow Set
	sets.OffenseMode.SB = {head="Adhemar Bonnet +1",
    body="Adhemar Jacket +1", 
    hands="Adhemar Wristbands +1",
    legs="Meg. Chausses +2",
    feet="Herculean Boots",
    neck="Lissome Necklace",
    waist="Windbuffet Belt",
    left_ear = "Mache Earring",
    right_ear = "Chasseur's Earring +1",
    left_ring = "Petrov Ring",
    right_ring = "Rajas Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	--This set is used when OffenseMode is MEVA and Enaged
	sets.OffenseMode.MEVA = {head="Adhemar Bonnet +1",
    body="Adhemar Jacket +1", 
    hands="Adhemar Wristbands +1",
    legs="Meg. Chausses +2",
    feet="Herculean Boots",
    neck="Lissome Necklace",
    waist="Windbuffet Belt",
    left_ear = "Mache Earring",
    right_ear = "Chasseur's Earring +1",
    left_ring = "Petrov Ring",
    right_ring = "Rajas Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Store TP +10'}}}

	sets.Precast = {}
	-- 70 snapshot is Cap.  Need 60 due to 10 from gifts
	-- Snapshot / Rapidshot
	-- Rapid shot is like quick magic
	-- Snapshot is like Fast Cast
	-- Flurry is 15% Snapshot
	-- Flurry II 30% Snapshot

	--No flurry - 60 Snapshot needed
	sets.Precast.RA = {
    range = "Holliday",
    head="Ikenga's Hat",
    neck="Commodore Charm",
    body="Ikenga's Vest",
    hands="Ikenga's Gloves",
    legs="Ikenga's Trousers",
    feet="Ikenga's Clogs",
    waist="Eschan Stone",
} -- Totals 59/43

	-- Flurry - 45 Snapshot Needed
	sets.Precast.RA.Flurry = set_combine(sets.Precast.RA, {
		body="Laksa. Frac +4", -- 0/20
	}) -- Totals 45/63

	-- Flurry II - 30 Snapshot Needed
	sets.Precast.RA.Flurry_II = set_combine( sets.Precast.RA.Flurry, { 
		feet={ name="Pursuer's Gaiters", augments={'Rng.Acc.+10','"Rapid Shot"+10','"Recycle"+15',}} -- 0/10
    }) -- Totals 35/73

	-- Fast Cast for Magic
	sets.Precast.FastCast = {
        head="Haruspex Hat", neck="Voltsuge Torque", left_ear = "Loquasious Earring", right_ear = "",
        body="", hands="", left_ring = "Lebeche Ring", right_ring = "Prolix Ring",
        back="", waist="", legs="", feet=""
    } -- 65 FC

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	-- Ranged Attack Gear (Normal Midshot)
    sets.Midcast.RA = {
    range = "Holliday",
    head="Meghanada Visor +2",
    neck="Ocachi Gorget",
    body="Meghanada Cuirie +2",
    hands="Meghanada Gloves +2",
    legs="Meghanada Chausses +2",
    feet="Meghanada Gambieras +2",
    left_ring = "Cacoethic Ring",
    right_ring = "Petrov Ring",
    left_ear = "Neritic Earring",
    right_ear = "Dignitary's Earring",
    waist="Eschan Stone",
	back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%',}},
}

	sets.Midcast.RA.ACC = {
    range = "Holliday",
    head="Meghanada Visor +2",
    neck="Ocachi Gorget",
    body="Meghanada Cuirie +2",
    hands="Meghanada Gloves +2",
    legs="Meghanada Chausses +2",
    feet="Meghanada Gambieras +2",
    left_ring = "Cacoethic Ring",
    right_ring = "Petrov Ring",
    left_ear = "Neritic Earring",
    right_ear = "Dignitary's Earring",
    waist="Eschan Stone",
}

	-- Ranged PDL
	sets.Midcast.RA.PDL = {
    range = "Holliday",
    head="Ikenga's Hat",
    neck="Ocachi Gorget",
    body="Ikenga's Vest",
    hands="Ikenga's Gloves",
    legs="Ikenga's Trousers",
    feet="Ikenga's Clogs",
    left_ring = "Cacoethic Ring",
    right_ring = "Petrov Ring",
    left_ear = "Neritic Earring",
    right_ear = "Dignitary's Earring",
    waist="Eschan Stone",
}

	-- Ranged Attack Gear (Critical Build)
    sets.Midcast.RA.SB = {
    range = "Holliday",
    head="Ikenga's Hat",
    neck="Ocachi Gorget",
    body="Ikenga's Vest",
    hands="Ikenga's Gloves",
    legs="Ikenga's Trousers",
    feet="Ikenga's Clogs",
    left_ring = "Cacoethic Ring",
    right_ring = "Petrov Ring",
    left_ear = "Neritic Earring",
    right_ear = "Dignitary's Earring",
    waist="Eschan Stone",
}

	-- Ranged CRIT
	sets.Midcast.RA.CRIT = {
    range = "Holliday",
    head="Ikenga's Hat",
    neck="Ocachi Gorget",
    body="Ikenga's Vest",
    hands="Ikenga's Gloves",
    legs="Ikenga's Trousers",
    feet="Ikenga's Clogs",
    left_ring = "Cacoethic Ring",
    right_ring = "Petrov Ring",
    left_ear = "Neritic Earring",
    right_ear = "Dignitary's Earring",
    waist="Eschan Stone",
}

	-- Ranged Attack Gear (Triple Shot Midshot)
	sets.Midcast.RA.TripleShot = {
    range = "Holliday",
    head="Ikenga's Hat",
    neck="Ocachi Gorget",
    body="Ikenga's Vest",
    hands="Ikenga's Gloves",
    legs="Ikenga's Trousers",
    feet="Ikenga's Clogs",
    left_ring = "Cacoethic Ring",
    right_ring = "Petrov Ring",
    left_ear = "Neritic Earring",
    right_ear = "Dignitary's Earring",
    waist="Eschan Stone",
	back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%',}},
} --28

	sets.Midcast.Utsusemi = set_combine(sets.Idle, {})

	-- Quick Draw Gear Sets
	sets.QuickDraw = {}

	sets.QuickDraw.ACC = {
		ammo = Ammo.Bullet.QD,
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Malignance Tights",
		feet="Malignance Boots",
		neck={ name="Comm. Charm +2", augments={'Path: A',}},
		waist="Eschan Stone",
		left_ear="Hermetic Earring",
		right_ear="Crep. Earring",
		left_ring="Kishar Ring",
		right_ring="Crepuscular Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Phys. dmg. taken-10%',}},
	}

	sets.QuickDraw.DMG = {
		ammo = Ammo.Bullet.QD,
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Lanun Frac +3", augments={'Enhances "Loaded Deck" effect',}},
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Chass. Bottes +3",
		neck={ name="Comm. Charm +2", augments={'Path: A',}},
		waist="Orpheus's Sash",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Dingir Ring",
		right_ring="Ilabrat Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20','AGI+10','Weapon skill damage +10%','Damage taken-5%',}},
	}

	sets.QuickDraw.STP = {
		ammo = Ammo.Bullet.QD,
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Chas. Culottes +3",
		feet="Malignance Boots",
		neck="Iskur Gorget",
		waist="Yemaya Belt",
		left_ear="Telos Earring",
		right_ear="Crep. Earring",
		left_ring="Crepuscular Ring",
		right_ring="Ilabrat Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Phys. dmg. taken-10%',}},
	}

	-- Quick Draw 
	sets.QuickDraw["Fire Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Ice Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Wind Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Earth Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Thunder Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Water Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Light Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Dark Shot"] = set_combine( sets.QuickDraw.DMG, {
	    right_ring="Archon Ring",
	    head="Pixie Hairpin +1",
	})

	-- Job Abilities
	sets.JA = {}
	sets.JA["Wild Card"] = {body=""}
	sets.JA["Phantom Roll"] = {main="Lanun Knife",range = "Compenstor",head="Lanun Tricorne",hands="Nvrch. Gants +1",left_ring = "Barataria Ring",back="Camulus's Mantle"}
	sets.JA["Random Deal"] = {body=""}
	sets.JA["Snake Eye"] = {
	    legs={ name="Lanun Trews +3", augments={'Enhances "Snake Eye" effect',}},
	}
	sets.JA["Fold"] = {}			-- Use gloves for bust
	sets.JA["Triple Shot"] = {}		-- Gear to be worn during Midshot
	sets.JA["Cutting Cards"] = {}
	sets.JA["Crooked Cards"] = {}
	sets.JA["Double-Up"] = {
		right_ring="Luzaf's Ring", -- 16 yalm range
	}

	sets.Waltz = set_combine(sets.OffenseMode.DT, {
		ammo="Yamarang", -- 5
		hands="Slither Gloves +1", -- 5
		legs="Dashing Subligar", -- 10
	}) -- 20% Potency

	sets.Fold = {hands={ name="Lanun Gants +4", augments={'Enhances "Fold" effect',}}}

	--Base Set used for all rolls
	sets.PhantomRoll = {right_ring="Luzaf's Ring", -- 16 yalm range
	}

	sets.PhantomRoll["Fighter's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Monk's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Healer's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Wizard's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Warlock's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Rogue's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Gallant's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Chaos Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Beast Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Choral Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Hunter's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Samurai Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Ninja Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Drachen Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Evoker's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Magus's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Corsair's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Puppet Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Dancer's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Scholar's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Bolter's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Caster's Roll"] = set_combine(sets.JA["Phantom Roll"], {legs="Chas. Culottes +3",})
	sets.PhantomRoll["Tactician's Roll"] = set_combine(sets.JA["Phantom Roll"], {body="Chasseur's Frac +3"})
	sets.PhantomRoll["Allies' Roll"] = set_combine(sets.JA["Phantom Roll"], {hands="Chasseur's Gants +2"})
	sets.PhantomRoll["Miser's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Companion's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Avenger's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Naturalist's Roll"] = sets.JA["Phantom Roll"]
    sets.PhantomRoll["Courser's Roll"] = set_combine(sets.JA["Phantom Roll"], {feet="Chass. Bottes +3"})
    sets.PhantomRoll["Blitzer's Roll"] = set_combine(sets.JA["Phantom Roll"], {head="Chass. Tricorne +3"})

	-- Melee Base set
	sets.WS = {head="Taeon Chapeau", body="Adhemar Jacket", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
    feet="Meg. Jam. +2", neck="Caro Necklace", waist="Grunfeld Rope", 
    left_ear = "Ishvara Earring", right_ear = "Brutal Earring", left_ring = "Petrov Ring", right_ring = "Rajas Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
}

	-- Critical Hit set used in OffenseMode.CRIT
	sets.WS.CRIT = {head="Adhemar Bonnet +1", body="Adhemar Jacket +1", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
    feet="Herculean Boots", neck="Caro Necklace", waist="Grunfeld Rope", 
    left_ear = "Ishvara Earring", right_ear = "Brutal Earring", left_ring = "Petrov Ring", right_ring = "Rajas Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
}

	-- Accuracy sets used in OffenseMode.ACC
	sets.WS.ACC = {head="Adhemar Bonnet +1", body="Adhemar Jacket +1", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
    feet="Herculean Boots", neck="Caro Necklace", waist="Grunfeld Rope", 
    left_ear = "Ishvara Earring", right_ear = "Brutal Earring", left_ring = "Petrov Ring", right_ring = "Rajas Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
}

	-- Equipment to augment WS for Physical Damage Limit (Capped Attack)
	sets.WS.PDL = {head="Adhemar Bonnet +1", body="Adhemar Jacket +1", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
    feet="Herculean Boots", neck="Caro Necklace", waist="Grunfeld Rope", 
    left_ear = "Ishvara Earring", right_ear = "Brutal Earring", left_ring = "Petrov Ring", right_ring = "Rajas Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
}

	sets.WS.SB = sets.Subtle_Blow

	sets.WS.MAB = set_combine(sets.WS, {
		ammo=Ammo.Bullet.MAB,
		feet={ name="Lanun Bottes +4", augments={'Enhances "Wild Card" effect',}},
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear="Crematio Earring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20','AGI+10','Weapon skill damage +10%','Damage taken-5%',}},
	})

	sets.WS.MEVA = set_combine(sets.WS, {
	    neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})

	-- Ranged Base Set (Augments the sets.WS)
	sets.WS.RA = {
		head={ name="Lanun Tricorne +4", augments={'Enhances "Winning Streak" effect',}},
		body={ name="Ikenga's Vest", augments={'Path: A',}},
		hands="Chasseur's Gants +3",
		legs={ name="Ikenga's Trousers", augments={'Path: A',}},
		feet={ name="Ikenga's Clogs", augments={'Path: A',}},
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		right_ear="Ishvara Earring",
		left_ring="Regal Ring",
		right_ring="Dingir Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%',}},
	}

	sets.WS.RA.ACC = set_combine(sets.WS.RA, {})

	sets.WS.RA.PDL = set_combine(sets.WS.RA, {
		left_ring="Sroda Ring",
		head="Ikenga's Hat",
		legs="Ikenga's Trousers",
		feet="Ikenga's Clogs",
	})

	sets.WS.RA.CRIT = set_combine(sets.WS.RA, { })

	--These set are used when a weaponskill is used with that level of aftermath with the correct weapon
	--They Augment any built weaponskill set - Same formatting as the OffenseModes
	sets.WS.AM = {}
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}

	sets.WS.RA.AM = {}
	sets.WS.RA.AM1 = {}
	sets.WS.RA.AM2 = {}
	sets.WS.RA.AM3 = {}
	sets.WS.RA.AM1['Armageddon'] = {}
	sets.WS.RA.AM2['Armageddon'] = {}
	sets.WS.RA.AM3['Armageddon'] = {}

	sets.WS['Aeolian Edge'] = set_combine(sets.WS.MAB, {
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	})

	sets.WS["Savage Blade"] = {
    head="Taeon Chapeau", body="Adhemar Jacket", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
    feet="Meg. Jam. +2", neck="Asperity Necklace", waist="Grunfeld Rope", 
    left_ear = "Ishvara Earring", right_ear = "Brutal Earring", left_ring = "Petrov Ring", right_ring = "Rajas Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
}

	sets.WS["Evisceration"] = set_combine(sets.WS, {Head="Mummu Bonnet +2", Body="Mummu Jacket +2", Hands="Mummu Wrists +2", Legs="Mummu Kecks +2", Feet="Mummu Gamash. +2", Neck="Asperity Necklace", Waist="Grunfeld Rope", Left_Ear="Ishvara Earring", Right_Ear="Brutal Earring", Left_Ring="Petrov Ring", Right_Ring="Rajas Ring", Back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Critical hit rate +10%',}},
})
	sets.WS["Fast Blade"] = set_combine(sets.WS, {})
	sets.WS["Burning Blade"] = set_combine(sets.WS, {})
	sets.WS["Flat Blade"] = set_combine(sets.WS, {})
	sets.WS["Shining Blade"] = set_combine(sets.WS, {})
	sets.WS["Circle Blade"] = set_combine(sets.WS, {})
	sets.WS["Spirits Within"] = set_combine(sets.WS, {})
	sets.WS["Requiescat"] = set_combine(sets.WS, {})

	-- Ranged WS
	sets.WS["Hot Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Split Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Sniper Shot"] = set_combine(sets.WS, sets.WS.RA, { -- MAX ACC for skillchaining
	    head="Chass. Tricorne +3",
		body="Chasseur's Frac +3",
		hands="Chasseur's Gants +3",
		legs="Chas. Culottes +3",
		feet={ name="Ikenga's Clogs", augments={'Path: A',}},
		neck="Iskur Gorget",
		waist={ name="Tellen Belt", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Crep. Earring",
		left_ring="Crepuscular Ring",
		right_ring="Karieyh Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%',}},
	})
	sets.WS["Numbing Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Slug Shot"] = set_combine(sets.WS, sets.WS.RA, {
		
	})

	sets.WS["Last Stand"] = {
    head="Meghanada Visor +2",
    body="meg. Cuirie +2",
    hands="Meg. Gloves +2",
    legs="Meg. Chausses +2",
    feet="Meg. Jam. +2",
    neck="Ocachi Gorget",
    waist="Eschan Stone",
    left_ear = "Ishvara Earring",
    right_ear = "Moonshade Earring",
    left_ring = "Petrov Ring",
    right_ring = "Meghanada Ring",
    back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%',}},
}

	sets.WS["Wildfire"] = {
    head="Nyame Helm",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets",
    neck="Baetyl Pendant",
    waist="Eschan Stone",
    left_ear = "Hectate's Earring",
    right_ear = "Friomisi Earring",
    left_ring = "Epaminondas's Ring",
    right_ring = "Acumen Ring",
    back="Izdubar Mantle",
}

	sets.WS["Leaden Salute"] = set_combine(sets.WS.MAB, {
		head="Pixie Hairpin +1",
		right_ring="Archon Ring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		waist="Svelt. Gouriz +1",   -- Changes based off elemental function
	})

	sets.TreasureHunter = {
		waist="Chaac Belt",
	}
end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

-- Called when the player's subjob changes.
function sub_job_change_custom(new, old)
	-- Typically used for Macro pallet changing
end

--Adjust custom precast actions
function pretarget_custom(spell,action)
end

-- Augment basic equipment sets
function precast_custom(spell)
	equipSet = {}
	if spell.english == 'Fold' and buffactive['Bust'] == 2 then
		equipSet = set_combine(equipSet, sets.Fold)
    end
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end
-- Augment basic equipment sets
function midcast_custom(spell)
	equipSet = {}
	if spell.english == 'Fold' and buffactive['Bust'] == 2 then
		equipSet = set_combine(equipSet, sets.Fold)
    end
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end
-- Augment basic equipment sets
function aftercast_custom(spell)
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end
--Function is called when the player gains or loses a buff
function buff_change_custom(name,gain)
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end
--This function is called when a update request the correct equipment set
function choose_set_custom()
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end
--Function is called when the player changes states
function status_change_custom(new,old)
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end

--Function is called when a self command is issued
function self_command_custom(command)
end

function user_file_unload()
	--send_command('lua u autocor')
end

function check_buff_JA()
	buff = 'None'
	local ja_recasts = windower.ffxi.get_ability_recasts()
	if player.sub_job == 'WAR' then
		if not buffactive['Berserk'] and ja_recasts[1] == 0 then
			buff = "Berserk"
		elseif not buffactive['Aggressor'] and ja_recasts[4] == 0 then
			buff = "Aggressor"
		elseif not buffactive['Warcry'] and ja_recasts[2] == 0 then
			buff = "Warcry"
		end
	end
	return buff
end

function check_buff_SP()
	buff = 'None'
	return buff
end

function Job_Mode_Check(equipSet)
	if state.JobMode.value == 'Melee' then
		equipSet = set_combine(equipSet, sets.Weapons.Melee)
	elseif state.JobMode.value == 'Ranged' then
		equipSet = set_combine(equipSet, sets.Weapons.Ranged)
	elseif state.JobMode.value == 'Subtle Blow' then
		equipSet = set_combine(equipSet, sets.Weapons['Subtle Blow'])
	end
	if DualWield == false then
		if TwoHand == false then
			equipSet = set_combine(equipSet, sets.Weapons.Shield)
		end
	end
	return equipSet
end

function pet_change_custom(pet,gain)
	equipSet = {}
	return equipSet
end

function pet_aftercast_custom(spell)
	equipSet = {}
	return equipSet
end

function pet_midcast_custom(spell)
	equipSet = {}
	return equipSet
end