-- Maedhros

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "2"
MacroBook = "14"  -- Sub Job macro pallets can be defined in the sub_job_change_custom function below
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
state.WeaponMode:options('Fomalhaut', 'Savage Blade', 'Evisceration', 'Trial') --'Death Penalty', --,'Aeolian Edge'
state.WeaponMode:set('Fomalhaut')

--Enable JobMode for UI.
UI_Name = 'TP Mode'

--Melee or Ranged Mode
state.JobMode:options('Standard','Melee','Ranged','Subtle Blow')
state.JobMode:set('Standard')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Threshold for Ammunition Warning
Ammo_Warning_Limit = 99

-- Pouches used by the auto-pouch logic when out of / low on ammo (in-game item names)
Ammo_Pouches = {
	['Orichalcum Bullet'] = {pouches = {'O. Bull. Pouch'}},
	['Bronze Bullet'] = {pouches = {'Brz. Bull. Pouch'}},
}

function get_sets()
	gear = gear or {}
	gear.tp_ranger_jse_back = {name="Camulus's Mantle",augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Weapon skill damage +10%',}}
	gear.snapshot_jse_back = { name="Camulus's Mantle", augments={'INT+2','Eva.+19 /Mag. Eva.+19','"Snapshot"+10',}}
	gear.tp_jse_back = { name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}}
	gear.ranger_wsd_jse_back = {name="Camulus's Mantle",augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Weapon skill damage +10%',}}
	gear.magic_wsd_jse_back = {name="Camulus's Mantle",augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Weapon skill damage +10%',}}
	gear.str_wsd_jse_back = {name="Camulus's Mantle",augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}


	--Set the weapon options.  This is set below in job customization section

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Savage Blade'] = {
		main="Naegling",
		sub="Gleti's Knife",
		range={ name="Anarchy +2", augments={'Delay:+60','TP Bonus +1000',}},
	}

	sets.Weapons['Evisceration'] = {
		main="Tauret",
		sub="Gleti's Knife",
		range="Fomalhaut",
	}

	sets.Weapons['Fomalhaut'] = {
		main="Naegling",
		sub="Gleti's Knife",
		range="Fomalhaut",
	}


	sets.Weapons['Trial'] = {
		ammo=Ammo.Bullet.Trial,
		main="Extinction",
		sub="Kam'lanaut's Sword",
		range="Anarchy",
	}

	--sets.Weapons['Death Penalty'] = {
		--main={ name="Rostam", augments={'Path: A'}, bag="Wardrobe 4"},
		--sub="Tauret",
		--range={ name="Death Penalty", augments={'Path: A',}},
	--}

	sets.Weapons['Aeolian Edge'] = {
		ammo=Ammo.Bullet.MAG_WS,
		main={ name="Rostam", augments={'Path: A'}, bag="Wardrobe 4"},
		sub="Tauret",
		range={ name="Anarchy +2", augments={'Delay:+60','TP Bonus +1000',}},
	}

	sets.Weapons.Melee = {
		sub={ name="Gleti's Knife", augments={'Path: A',}},
	}

	sets.Weapons['Subtle Blow'] = {
		sub={ name="Gleti's Knife", augments={'Path: A',}}, -- Used for SB II
	}

	sets.Weapons.Ranged = {main="Kustawi +1",sub="Nusku Shield",range="Fomalhaut"}

	sets.Weapons.Shield = {
		sub={ name="Nusku Shield", priority=1},
	}

	sets.Weapons.Sleep = {
		range="Earp",
	}

	-- Ammo Selection
	Ammo.Bullet.RA = "Chrono Bullet"		-- TP Ammo
	Ammo.Bullet.WS = "Chrono Bullet"		-- Physical Weaponskills
	Ammo.Bullet.CRIT = "Chrono Bullet"		-- Critical Hit Mode
	Ammo.Bullet.PDL = "Chrono Bullet"		-- Physical Damage Mode
	Ammo.Bullet.SB = "Chrono Bullet"		-- Subtle Blow Mode
	Ammo.Bullet.MAB = "Orichalcum Bullet"	-- Magical Weaponskills
	Ammo.Bullet.MACC = "Chrono Bullet"		-- Magic Accuracy
	Ammo.Bullet.QD = "Animikii Bullet"		-- Quick Draw
	Ammo.Bullet.MAG_WS = "Orichalcum Bullet"	-- Magic Weapon Skills
	Ammo.Bullet.Trial = "Bronze Bullet"	-- Trial Weapon Ammo

	-- Standard Idle set with -DT,Refresh,Regen with NO movement gear
	sets.Idle = {ammo = Ammo.Bullet.RA,
        head="Nyame Helm",neck="Loricate Torque +1",left_ear ="Alabaster Earring",right_ear ="Odnowa Earring +1",
        body="Nyame Mail",hands="Nyame Gauntlets",left_ring ="Murky Ring",right_ring ="Shadow Ring",
        back="Shadow Mantle",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Nyame Sollerets"}
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {ammo = Ammo.Bullet.RA,
        head="Nyame Helm",neck="Loricate Torque +1",left_ear ="Etiolation Earring",right_ear ="Sanare Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",left_ring ="Defending Ring",right_ring ="Dark Ring",
        back="Shadow Mantle",waist="Flume Belt +1",legs="Nyame Flanchard",feet="Malignance Boots"}
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.MEVA = {ammo = Ammo.Bullet.RA,
        head="Nyame Helm",neck="Loricate Torque +1",left_ear ="Etiolation Earring",right_ear ="Sanare Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",left_ring ="Defending Ring",right_ring ="Dark Ring",
        back="Shadow Mantle",waist="Flume Belt +1",legs="Nyame Flanchard",feet="Malignance Boots"}
	sets.Idle.Resting = set_combine(sets.Idle, {})

	sets.Movement = {legs="Carmine Cuisses +1"}

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.Subtle_Blow = {
		neck="Bathy Choker +1",
		right_ring={ name="Chirich Ring +1", bag="wardrobe2"},
	}

	--The following sets augment the base TP set above for Dual Wielding
	sets.DualWield = {
		waist="Reiki Yotai",
		right_ear="Eabani Earring",
	}

	sets.OffenseMode = {ammo = Ammo.Bullet.RA, 
		head="Dampening Tam",neck="Asperity Necklace",left_ear ="Cessance Earring",right_ear ="Telos Earring",
		body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",left_ring ="Petrov Ring",right_ring ="Epona's Ring",
		back=gear.tp_jse_back,waist="Windbuffet Belt",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	--Base TP set to build off when melee'n
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	--This set is used when OffenseMode is DT and Enaged
	sets.OffenseMode.DT = {ammo = Ammo.Bullet.RA, 
        head="Malignance Chapeau",neck="Loricate Torque +1",left_ear ="Cessance Earring",right_ear ="Brutal Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring ="Defending Ring",right_ring ="Petrov Ring",
        back=gear.tp_jse_back,waist="Windbuffet Belt",legs="Chas. Culottes +2",feet="Malignance Boots"}

	--This set is used when OffenseMode is PDL and Enaged
	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.PDL,
		legs="Malignance Tights",
	})

	--This set is used when OffenseMode is CRIT and Enaged
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.CRIT,
	    head="Null Masque",
		body={ name="Ikenga's Vest", augments={'Path: A',}},
		hands="Chasseur's Gants +3",
		legs="Malignance Tights",
		feet="Osh. Leggings +1",
		neck="Null Loop",
		waist="Reiki Yotai",
		left_ear="Telos Earring",
		right_ear="Chas. Earring +1",
		left_ring="Lehko's Ring",
		right_ring="Epona's Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','Crit.hit rate+10','Damage taken-5%',}},
	})

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	sets.OffenseMode.ACC = {ammo = Ammo.Bullet.RA, 
		head="Malignance Chapeau",neck="Defiant Collar",left_ear ="Cessance Earring",right_ear ="Telos Earring",
		body="Mummu Jacket +2",hands="Mummu Wrists +2",left_ring ="Chirich Ring +1",right_ring ="Chirich Ring +1",
		back=gear.tp_jse_back,waist="Olseni Belt",legs="Chas. Culottes +2",feet=gear.herc_feet_TA}

	-- Subtle Blow Set
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.SB,
		body="Adamantite Armor",
		legs="Chas. Culottes +3",
		neck="Null Loop",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring={ name="Chirich Ring +1", bag="wardrobe1", priority=2},
		right_ring={ name="Chirich Ring +1", bag="wardrobe2", priority=1},
	})

	--This set is used when OffenseMode is MEVA and Enaged
	sets.OffenseMode.MEVA = {ammo = Ammo.Bullet.RA, 
        head="Malignance Chapeau",neck="Loricate Torque +1",left_ear ="Cessance Earring",right_ear ="Brutal Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring ="Defending Ring",right_ring ="Petrov Ring",
        back=gear.tp_jse_back,waist="Windbuffet Belt",legs="Chas. Culottes +2",feet="Malignance Boots"}

	sets.Precast = {}
	-- 70 snapshot is Cap.  Need 60 due to 10 from gifts
	-- Snapshot / Rapidshot
	-- Rapid shot is like quick magic
	-- Snapshot is like Fast Cast
	-- Flurry is 15% Snapshot
	-- Flurry II 30% Snapshot

	--No flurry - 60 Snapshot needed
	sets.Precast.RA = {ammo = Ammo.Bullet.RA,
        head="Ikenga's Hat",neck="Comm. Charm +1",
        body="Laksa. Frac +2",hands="Carmine Fin. Ga.",left_ring ="Crepuscular Ring",
        back=gear.snapshot_jse_back,waist="Impulse Belt",legs="Adhemar Kecks",feet="Adhemar Gamashes"} -- Totals 59/43

	-- Flurry - 45 Snapshot Needed
	sets.Precast.RA.Flurry = set_combine(sets.Precast.RA, {waist="Yemaya Belt",legs="Adhemar Kecks"}) -- Totals 45/63

	-- Flurry II - 30 Snapshot Needed
	sets.Precast.RA.Flurry_II = set_combine( sets.Precast.RA.Flurry, { 
		feet={ name="Pursuer's Gaiters", augments={'Rng.Acc.+10','"Rapid Shot"+10','"Recycle"+15',}} -- 0/10
    }) -- Totals 35/73

	-- Fast Cast for Magic
	sets.Precast.FastCast = {
        head="Carmine Mask",neck="Baetyl Pendant",left_ear ="Enchntr. Earring +1",right_ear ="Loquac. Earring",
        body="Samnuha Coat",hands="Leyline Gloves",left_ring ="Weatherspoon Ring",right_ring ="Lebeche Ring",
        back="Moonbeam Cape",waist="Flume Belt +1",legs="Rawhide Trousers",feet="Carmine Greaves"} -- 65 FC

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {
        head="Carmine Mask",neck="Baetyl Pendant",left_ear ="Enchntr. Earring +1",right_ear ="Loquac. Earring",
        body="Dread Jupon",hands="Leyline Gloves",left_ring ="Kishar Ring",right_ring ="Lebeche Ring",
        back="Moonbeam Cape",waist="Flume Belt +1",legs="Rawhide Trousers",feet="Carmine Greaves"}

	-- Ranged Attack Gear (Normal Midshot)
    sets.Midcast.RA = {ammo = Ammo.Bullet.RA,
        head="Ikenga's Hat",neck="Ocachi Gorget",left_ear ="Enervating Earring",right_ear ="Telos Earring",
        body="Ikenga's Vest",hands="Ikenga's Gloves",left_ring ="Petrov Ring",right_ring ="Apate Ring",
        back=gear.tp_ranger_jse_back,waist="Yemaya Belt",legs="Chas. Culottes +2",feet="Ikenga's Clogs"}

	sets.Midcast.RA.ACC = {ammo = Ammo.Bullet.RA,
        head="Ikenga's Hat",neck="Comm. Charm +1",left_ear ="Enervating Earring",right_ear ="Telos Earring",
        body="Ikenga's Vest",hands="Ikenga's Gloves",left_ring ="Longshot Ring",right_ring ="Paqichikaji Ring",
        back=gear.tp_ranger_jse_back,waist="Yemaya Belt",legs="Chas. Culottes +2",feet="Ikenga's Clogs"}

	-- Ranged PDL
	sets.Midcast.RA.PDL = set_combine(sets.Midcast.RA, {
		ammo = Ammo.Bullet.PDL,
		left_ring="Sroda Ring",
    })

	-- Ranged Attack Gear (Critical Build)
    sets.Midcast.RA.SB = set_combine(sets.Midcast.RA, {
		ammo = Ammo.Bullet.SB,
		-- 10 II from gleti's Knife
		head={ name="Ikenga's Hat", augments={'Path: A',}}, -- 5 II
		hands={ name="Ikenga's Gloves", augments={'Path: A',}}, -- 15
		left_ring={ name="Chirich Ring +1",  bag="wardrobe1"}, -- 10
		right_ring={ name="Chirich Ring +1",  bag="wardrobe2"}, -- 10
    })

	-- Ranged CRIT
	sets.Midcast.RA.CRIT = set_combine(sets.Midcast.RA, {
		ammo = Ammo.Bullet.CRIT,
		head={ name="Ikenga's Hat", augments={'Path: A',}},
		feet="Osh. Leggings +1",
		legs="Ikenga's Trousers",
		waist="K. Kachina Belt +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		right_ear="Chas. Earring +1",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','Crit.hit rate+10','Damage taken-5%',}},
    })

	-- Ranged Attack Gear (Triple Shot Midshot)
	sets.Midcast.RA.TripleShot = set_combine(sets.Midcast.RA, {
        head="Oshosi Mask +1", -- Missing
        body="Chasseur's Frac +3", --14
        hands="Lanun Gants +4", -- Tripple shot becomes Quad shot
        legs="Osh. Trousers +1", -- Missing
        feet="Osh. Leggings +1", --3
    }) --28
	sets.Midcast.FastRecast = sets.Midcast
	sets.Midcast.Utsusemi = sets.Midcast.FastRecast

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
	sets.JA["Wild Card"] = {
	    feet={ name="Lanun Bottes +4", augments={'Enhances "Wild Card" effect',}},
	}
	sets.JA["Phantom Roll"] = {
		main={ name="Lanun Knife",priority=1}, -- +8 Effect and 60 sec Duration
		sub={ name="Nusku Shield", priority=2},
		range="Compensator", -- 20 sec Duration
		head={ name="Lanun Tricorne +2", augments={'Enhances "Winning Streak" effect',}}, -- 50% Job ability Bonus
		hands="Chasseur's Gants +2", --60 sec Duration
		--neck="Regal Necklace", -- 20 sec Duration
		right_ring="Luzaf's Ring", -- 16 yalm range
		back={ name="Camulus's Mantle", augments={'INT+2','Eva.+19 /Mag. Eva.+19','"Snapshot"+10',}}, -- 30 sec Duration
	}
	sets.JA["Random Deal"] = {
	    body={ name="Lanun Frac +3", augments={'Enhances "Loaded Deck" effect',}},
	}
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

	sets.Fold = {hands={ name="Lanun Gants", augments={'Enhances "Fold" effect',}}}

	--Base Set used for all rolls
	sets.PhantomRoll = {
		right_ring="Luzaf's Ring", -- 16 yalm range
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
	sets.WS = {ammo = Ammo.Bullet.WS, 
        head=gear.herc_head_ACC,neck="Caro Necklace",left_ear ="Moonshade Earring",right_ear ="Telos Earring",
        body="Laksa. Frac +2",hands="Meg. Gloves +2",left_ring ="Apate Ring",right_ring ="Ifrit Ring +1",
        back=gear.str_wsd_jse_back,waist="Fotia Belt",legs="Meg. Chausses +2",feet="Lanun Bottes +3"}

	-- Critical Hit set used in OffenseMode.CRIT
	sets.WS.CRIT = set_combine(sets.WS, { ammo = Ammo.Bullet.CRIT, })

	-- Accuracy sets used in OffenseMode.ACC
	sets.WS.ACC = {ammo = Ammo.Bullet.WS, 
        head="Carmine Mask",neck="Caro Necklace",left_ear ="Digni. Earring",right_ear ="Telos Earring",
        body=gear.herc_body_WSD,hands="Meg. Gloves +2",left_ring ="Rufescent Ring",right_ring ="Begrudging Ring",
        back=gear.str_wsd_jse_back,waist="Grunfeld Rope",legs="Carmine Cuisses +1",feet="Lanun Bottes +3"}

	-- Equipment to augment WS for Physical Damage Limit (Capped Attack)
	sets.WS.PDL = set_combine(sets.WS, {
		ammo = Ammo.Bullet.PDL,
		left_ring="Sroda Ring",
	})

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
		ammo = Ammo.Bullet.RA,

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
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%','Damage taken-5%',}},
	}

	sets.WS.RA.ACC = set_combine(sets.WS.RA, {})

	sets.WS.RA.PDL = set_combine(sets.WS.RA, {
		ammo = Ammo.Bullet.PDL,
		left_ring="Sroda Ring",
		head="Ikenga's Hat",
		legs="Ikenga's Trousers",
		feet="Ikenga's Clogs",
	})

	sets.WS.RA.CRIT = set_combine(sets.WS.RA, {
		ammo = Ammo.Bullet.CRIT, })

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

	sets.WS["Savage Blade"] = set_combine(sets.WS, {
		left_ring="Sroda Ring",
	})

	sets.WS["Fast Blade"] = set_combine(sets.WS, {})
	sets.WS["Burning Blade"] = set_combine(sets.WS, {})
	sets.WS["Flat Blade"] = set_combine(sets.WS, {})
	sets.WS["Shining Blade"] = set_combine(sets.WS, {})
	sets.WS["Circle Blade"] = set_combine(sets.WS, {})
	sets.WS["Spirits Within"] = set_combine(sets.WS, {})
	sets.WS["Requiescat"] = set_combine(sets.Precast.WS, {head="Carmine Mask",right_ring ="Rufescent Ring",legs="Carmine Cuisses +1",feet="Carmine Greaves"})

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
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%','Damage taken-5%',}},
	})
	sets.WS["Numbing Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Slug Shot"] = set_combine(sets.WS, sets.WS.RA, {
		
	})

	sets.WS["Last Stand"] = set_combine(sets.WS, sets.WS.RA, {

	})

	sets.WS["Wildfire"] = {ammo=gear.MAbullet,
        head=gear.herc_head_MAB,neck="Comm. Charm +1",left_ear ="Crematio Earring",right_ear ="Friomisi Earring",
        body="Lanun Frac +3",hands="Carmine Fin. Ga. +1",left_ring ="Acumen Ring",right_ring ="Arvina Ringlet +1",
        back=gear.magic_wsd_jse_back,waist="Eschan Stone",legs=gear.herc_legs_MAB,feet="Lanun Bottes +3"}

	sets.WS["Leaden Salute"] = set_combine(sets.WS.MAB, {
		head="Pixie Hairpin +1",
		right_ring="Archon Ring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		waist="Svelt. Gouriz +1",   -- Changes based off elemental function
	})

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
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
	if state.WeaponMode.value == 'Trial' then
		equipSet = set_combine(equipSet, { ammo = Ammo.Bullet.Trial })
	end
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