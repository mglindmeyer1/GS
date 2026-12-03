--Yavanna

-- Rebuilt from Abaddon export 2026-11-15 11-41-55 (original backup: RDM.lua.bak-2026-11-15).
-- Every item here is owned per that export. Lines starting with --TARGET: are the original
-- endgame pieces he does not own yet; build towards them (uncomment when acquired).

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "6"
MacroBook = "3"
MacroSet = "1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = { 1, 2, 6, 12 }

-- Use "gs c food" to use the specified food item
Food = "Tropical Crepe"

--Set default mode (TP,ACC,DT)
state.OffenseMode:options('TP', 'ACC', 'DT', 'PDL', 'SB', 'CRIT', 'Enspell')
state.OffenseMode:set('DT')

--Command to Lock Style and Set the correct macros
jobsetup(LockStylePallet, MacroBook, MacroSet)

--Modes for TP
state.WeaponMode:options('Seraph Blade', 'Sanguine Blade', 'Chant du Cygne', 'Savage Blade', 'Evisceration',
	'Aeolian Edge', 'Black Halo', 'Ullr', 'Unlocked')
state.WeaponMode:set('Sanguine Blade')

-- Goal 2100 hp and 1300 MP
function get_sets()
	-- ===================================================================================================================
	--		sets.Weapons
	-- ===================================================================================================================

	--Set the weapon options.  This is set below in job customization section
	sets.Weapons = {}

	sets.Weapons['Seraph Blade'] = {
		main = "Crocea Mors",
		sub = "Kaja Rod",
		--TARGET: sub="Daybreak"
	}

	sets.Weapons['Sanguine Blade'] = {
		main = "Crocea Mors",
		sub = "Kaja Rod",
		--TARGET: sub={ name="Demers. Degen +1", augments={'Path: A',}},
	}

	sets.Weapons['Chant du Cygne'] = {
		main = "Crocea Mors",
		sub = "Tauret",
		--TARGET: sub={ name="Demers. Degen +1", augments={'Path: A',}},
	}

	sets.Weapons['Savage Blade'] = {
		main = "Naegling",
		sub = "Tauret",
		--TARGET: sub={ name="Demers. Degen +1", augments={'Path: A',}},
	}

	sets.Weapons['Evisceration'] = {
		main = "Tauret",
		sub = "Qutrub Knife",
		--TARGET: sub="Gleti's Knife",
	}

	sets.Weapons['Aeolian Edge'] = {
		main = "Tauret",
		sub = "Naegling",
		--TARGET: sub={ name="Demers. Degen +1", augments={'Path: A',}},
	}

	sets.Weapons['Black Halo'] = {
		main = "Kaja Rod",
		--TARGET: main="Maxentius",
		--TARGET: sub={ name="Machaera +2", augments={'TP Bonus +1000',}},
	}

	sets.Weapons['Ullr'] = {
		range = "Killer Shortbow",
		--TARGET: range="Ullr",
		ammo = "Aeolus Arrow",
		--TARGET: ammo="Beryllium Arrow",
	}

	sets.Weapons['Unlocked'] = {
		main = "Crocea Mors",
		sub = "Tauret",
		--TARGET: sub={ name="Demers. Degen +1", augments={'Path: A',}},
	}

	--Shield used when melee and not dual wield.
	sets.Weapons.Shield = {
		sub = "Thuellaic Ecu +1",
		--TARGET: sub="Sacro Bulwark",
	}

	sets.Weapons.Sleep = {
		--TARGET: sub="Caliburnus",
	}

	--Default arrow to use
	Ammo.RA = "Aeolus Arrow" -- TARGET: Beryllium Arrow
	Ammo.ACC = "Aeolus Arrow" -- TARGET: Beryllium Arrow

	-- ===================================================================================================================
	--		sets.Idle
	-- ===================================================================================================================

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {
		--TARGET: ammo="Staunch Tathlum +1", -- 3/3
		head = { name = "Viti. Chapeau +1", augments = { 'Enfeebling Magic duration', 'Magic Accuracy', } },
		--TARGET: head={ name="Viti. Chapeau +4", augments={'Enfeebling Magic duration','Magic Accuracy'}, priority=3}, -- +3 Refresh
		body = "Atrophy Tabard +1",
		--TARGET: body="Lethargy Sayon +3", -- 14/14  +4 Refresh
		hands = "Aya. Manopolas +2",
		--TARGET: hands="Leth. Ganth. +3", -- 11/11
		legs = "Aya. Cosciales +2",
		--TARGET: legs="Bunzi's Pants", -- 9/9
		feet = "Aya. Gambieras +2",
		--TARGET: feet={ name="Bunzi's Sabots", augments={'Path: A',}}, -- 6/6
		--TARGET: neck="Loricate Torque +1", -- 6/6
		--TARGET: waist="Carrier's Sash",
		--TARGET: left_ear={ name="Etiolation Earring", priority=1}, -- Used to Keep HP/MP pool
		right_ear = "Mendi. Earring",
		left_ear = "Eabani Earring",
		right_ring = "Shneddick Ring",
		left_ring = "Warden's Ring",
		--TARGET: right_ear={ name="Odnowa Earring +1", augments={'Path: A',}, priority=2}, --3/5
		--TARGET: left_ring={name="Stikini Ring +1", bag="wardrobe1"}, -- +1 Refresh
		--TARGET: right_ring={name="Stikini Ring +1", bag="wardrobe2"}, -- +1 Refresh
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}, -- 10/0
	}
	sets.Idle.TP = sets.Idle
	sets.Idle.ACC = sets.Idle
	sets.Idle.DT = sets.Idle
	sets.Idle.PDL = sets.Idle
	sets.Idle.SB = sets.Idle
	sets.Idle.MEVA = sets.Idle
	sets.Idle.CRIT = sets.Idle
	sets.Idle.Enspell = sets.Idle
	sets.Idle.Resting = sets.Idle

	-- Set is only applied when sublimation is charging
	sets.Idle.Sublimation = set_combine(sets.Idle, {
		--TARGET: waist="Embla Sash", -- +3 Submlimation when active
	})

	-- Gear to swap out for Movement
	sets.Movement = {
		legs = { name = "Carmine Cuisses +1", augments = { 'HP+80', 'STR+12', 'INT+12', } },
	}

	-- Set to be used if you get
	sets.Cursna_Received = {
		--TARGET: neck="Nicander's Necklace",
		--TARGET: left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		--TARGET: right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		--TARGET: waist="Gishdubar Sash",
	}

	-- ===================================================================================================================
	--		sets.OffenseMode
	-- ===================================================================================================================

	-- 'TP','ACC','DT','PDL','SB','Enspell'
	sets.OffenseMode = {
		ammo = "Aurgelmir Orb",
		--TARGET: ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head = "Aya. Zucchetto +2",
		--TARGET: head="Malignance Chapeau",
		body = "Ayanmo Corazza +2",
		--TARGET: body="Malignance Tabard",
		hands = "Aya. Manopolas +2",
		--TARGET: hands="Malignance Gloves",
		legs = "Aya. Cosciales +2",
		--TARGET: legs="Malignance Tights",
		feet = "Aya. Gambieras +2",
		--TARGET: feet="Malignance Boots",
		neck = "Null Loop",
		--TARGET: neck="Anu Torque",
		waist = "Sailfi Belt",
		--TARGET: waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear = "Sherida Earring",
		right_ear = "Suppanomimi",
		--TARGET: right_ear={ name="Leth. Earring +1",},
		left_ring = "Chirich Ring",
		--TARGET: left_ring={name="Chirich Ring +1", bag="wardrobe1"},
		right_ring = "Ayanmo Ring",
		--TARGET: right_ring={name="Chirich Ring +1", bag="wardrobe2"},
		back = "Atheling Mantle",
		--TARGET: back="Null Shawl",
	}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.PDT = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.SB = set_combine(sets.OffenseMode, {
		--TARGET: hands="Volte Mittens",
		--TARGET: legs="Volte Tights",
		--TARGET: neck="Bathy Choker +1",
		--TARGET: waist="Sarissapho. Belt",
	})

	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		--TARGET: ammo="Yetshila +1",
		--TARGET: head={ name="Blistering Sallet +1", augments={'Path: A',}},
		--TARGET: body="Adamantite Armor",
		--TARGET: hands="Leth. Ganth. +3",
		--TARGET: legs="Bunzi's Pants",
		--TARGET: feet="Thereoid Greaves",
		neck = "Null Loop",
		--TARGET: waist="Reiki Yotai",
		left_ear = "Sherida Earring",
		--TARGET: right_ear={ name="Leth. Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','"Dbl.Atk."+5',}},
		--TARGET: left_ring="Lehko's Ring",
		--TARGET: right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		--TARGET: back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10','Damage taken-5%',}},
	})

	sets.OffenseMode.Enspell = set_combine(sets.OffenseMode, {
		sub = "Thuellaic Ecu +1",
		--TARGET: sub="Ammurapi Shield",
		--TARGET: range="Ullr",
		head = "Umuthi Hat",
		body = "Atrophy Tabard +1",
		--TARGET: body="Lethargy Sayon +3",
		hands = "Aya. Manopolas +2",
		--TARGET: legs={ name="Viti. Tights +3", augments={'Enspell Damage','Accuracy',}},
		--TARGET: feet="Leth. Houseaux +3",
		--TARGET: neck="Quanpur Necklace",
		--TARGET: waist="Orpheus's Sash",
		left_ear = "Friomisi Earring",
		--TARGET: left_ear="Malignance Earring",
		--TARGET: right_ear="Leth. Earring +1",
		--TARGET: left_ring="Freke Ring",
		--TARGET: right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		--TARGET: back="Null Shawl",
	})

	sets.DualWield = {
		--TARGET: waist="Reiki Yotai",
		left_ear = "Eabani Earring",
	}

	sets.Enspell = {}

	--TARGET: sets.Saboteur = {hands="Leth. Ganth. +3",}

	sets.TreasureHunter = {
		ammo = "Per. Lucky Egg",
		--TARGET: head="Volte Cap",
		--TARGET: legs="Volte Hose",
		--TARGET: waist="Chaac Belt",
	}

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	-- Used for Magic Spells
	sets.Precast = {}

	-- 42% Fast Cast is needed on RDM (Fast Cast IX - 38%)
	-- 10% is Quick Magic limit
	sets.Precast.FastCast = {
		ammo = "Impatiens", -- 2 Quick Magic
		--TARGET: head="Bunzi's Hat", -- 10
		body = { name = "Viti. Tabard +1", augments = { 'Enhances "Chainspell" effect', } },
		--TARGET: body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}}, -- 15
		--TARGET: hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}}, -- 8
		--TARGET: legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}}, -- 7
		--TARGET: feet={ name="Bunzi's Sabots", augments={'Path: A',}},
		--TARGET: neck={ name="Unmoving Collar +1", augments={'Path: A',}, priority=3},
		--TARGET: waist="Witful Belt", -- 3 Quick Magic
		left_ear = "Loquac. Earring",
		--TARGET: left_ear={ name="Etiolation Earring", priority=1}, -- Used to Keep HP/MP pool
		--TARGET: right_ear={ name="Leth. Earring +1",}, -- 8
		--TARGET: left_ring="Lebeche Ring", -- 2 Quick Magic
		--TARGET: right_ring={ name="Etana Ring", priority=2,},
		--TARGET: back="Perimede Cape", -- 4 Quick Magic
	} -- 50%+ total Fast Cast and 11% Quick Magic

	-- Used for Enhancing Magic
	sets.Precast.Enhancing = set_combine(sets.Precast.FastCast, {})

	-- Used for Healing Magic
	sets.Precast.Cure = set_combine(sets.Precast.FastCast, {})

	sets.Precast.RA = set_combine(sets.Precast, {
		ammo = Ammo.RA,
		--TARGET: waist="Yemaya Belt", -- 0 / 5
		--TARGET: right_ring="Crepuscular Ring", -- 3
	})

	-- Flurry
	sets.Precast.RA.Flurry = set_combine(sets.Precast.RA, {})

	-- Flurry II
	sets.Precast.RA.Flurry_II = set_combine(sets.Precast.RA.Flurry, {})

	sets.Precast.BlueMagic = set_combine(sets.Precast.FastCast, {})

	-- ===================================================================================================================
	--		sets.midcast
	-- ===================================================================================================================

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	sets.Midcast.Utsusemi = set_combine(sets.Midcast, {})

	-- Ranged Attack Gear (Normal Midshot)
	sets.Midcast.RA = set_combine(sets.Midcast, {})

	-- Ranged Attack Gear (High Accuracy Midshot)
	sets.Midcast.RA.ACC = set_combine(sets.Midcast.RA, {
		ammo = Ammo.ACC,
	})

	-- Ranged Attack Gear (Physical Damage Limit)
	sets.Midcast.RA.PDL = set_combine(sets.Midcast.RA, {})

	-- Ranged Attack Gear (Critical Build)
	sets.Midcast.RA.CRIT = set_combine(sets.Midcast.RA, {})

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Cure Set
	sets.Midcast.Cure = {
		--TARGET: ammo="Staunch Tathlum +1",
		--TARGET: head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}}, -- 11
		--TARGET: body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" potency +6%','"Conserve MP"+7',}}, -- 6
		--TARGET: hands={ name="Kaykaus Cuffs +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}}, -- 11
		--TARGET: legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}}, -- 11
		--TARGET: feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}}, -- 11
		--TARGET: neck={ name="Loricate Torque +1", augments={'Path: A',}},
		--TARGET: waist="Sacro Cord",
		--TARGET: left_ear={ name="Etiolation Earring", priority=1}, -- Used to Keep HP/MP pool
		right_ear = "Mendi. Earring",
		--TARGET: right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		--TARGET: right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		--TARGET: left_ring="Defending Ring",
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
	} -- 50% Cure I, 16% Cure II

	sets.Midcast.Curaga = set_combine(sets.Midcast.Cure, {})

	-- Regen
	sets.Midcast.Regen = {
		--TARGET: feet={ name="Bunzi's Sabots", augments={'Path: A',}},
	}

	-- Enhancing Duration on SELF
	sets.Midcast.Enhancing = {
		sub = "Thuellaic Ecu +1",
		--TARGET: sub="Ammurapi Shield",
		--TARGET: ammo="Staunch Tathlum +1",
		--TARGET: head={ name="Telchine Cap", augments={'"Regen"+2','Enh. Mag. eff. dur. +10',}},
		body = { name = "Viti. Tabard +1", augments = { 'Enhances "Chainspell" effect', } },
		--TARGET: body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}}, --15
		--TARGET: hands="Atrophy Gloves +3", -- 20
		--TARGET: legs={ name="Telchine Braconi", augments={'"Regen"+2','Enh. Mag. eff. dur. +10',}},
		--TARGET: feet="Leth. Houseaux +3", -- 35
		--TARGET: neck={ name="Dls. Torque +2", augments={'Path: A',}}, --25
		--TARGET: waist="Embla Sash", --10
		--TARGET: left_ear={ name="Etiolation Earring", priority=1}, -- Used to Keep HP/MP pool
		--TARGET: right_ear="Leth. Earring +1", -- 8
		--TARGET: left_ring={name="Stikini Ring +1", bag="wardrobe1"},
		--TARGET: right_ring={name="Stikini Ring +1", bag="wardrobe2"},
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}, -- 20
	} -- 150% Duration

	-- Enhancing Duration on OTHERS
	sets.Midcast.Enhancing.Others = set_combine(sets.Midcast.Enhancing, {
		--TARGET: head="Leth. Chappel +3",
		--TARGET: body="Lethargy Sayon +3",
		--TARGET: legs="Leth. Fuseau +3",
	})

	-- Spells that require SKILL - RDM only needs 500 or more except Temper II
	sets.Midcast.Enhancing.Skill = set_combine(sets.Midcast.Enhancing, {
		sub = "Thuellaic Ecu +1",
		--TARGET: sub="Ammurapi Shield",
		--TARGET: head="Befouled Crown",
		body = { name = "Viti. Tabard +1", augments = { 'Enhances "Chainspell" effect', } },
		--TARGET: body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		--TARGET: hands={ name="Viti. Gloves +3", augments={'Enhancing Magic duration',}},
		--TARGET: legs="Atrophy Tights +3",
		--TARGET: feet="Leth. Houseaux +3",
		--TARGET: neck="Incanter's Torque",
		--TARGET: waist="Olympus Sash",
		--TARGET: left_ear="Andoaa Earring",
		--TARGET: right_ear="Mimir Earring",
	})

	-- used to boost Gain Spells
	sets.Midcast.Enhancing.Gain = set_combine(sets.Midcast.Enhancing, {
		--TARGET: hands={ name="Viti. Gloves +3", augments={'Enhancing Magic duration',}},
	})

	-- Elemental
	sets.Midcast.Enhancing.Elemental = set_combine(sets.Midcast.Enhancing, {})

	-- Status
	sets.Midcast.Enhancing.Status = set_combine(sets.Midcast.Enhancing, {})

	-- Blue Magic
	sets.Midcast.BlueMagic = {}
	sets.Midcast.BlueMagic.Skill = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Nuke = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Healing = set_combine(sets.Midcast.Cure, {})
	sets.Midcast.BlueMagic.ACC = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Enmity, {})

	-- Enfeebling
	sets.Midcast.Enfeebling = {
		--TARGET: ammo="Regal Gem",
		head = { name = "Viti. Chapeau +1", augments = { 'Enfeebling Magic duration', 'Magic Accuracy', } },
		--TARGET: head={ name="Viti. Chapeau +4", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body = "Atrophy Tabard +1",
		--TARGET: body="Atrophy Tabard +4",
		hands = "Aya. Manopolas +2",
		--TARGET: hands="Leth. Ganth. +3",
		legs = "Aya. Cosciales +2",
		--TARGET: legs={ name="Chironic Hose", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Drain" and "Aspir" potency +8','MND+1','Mag. Acc.+12',}},
		feet = "Aya. Gambieras +2",
		--TARGET: feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		--TARGET: neck={ name="Dls. Torque +2", augments={'Path: A',}},
		--TARGET: waist={ name="Obstin. Sash", augments={'Path: A',}},
		--TARGET: left_ear="Regal Earring",
		--TARGET: right_ear="Snotra Earring",
		--TARGET: left_ring={name="Stikini Ring +1", bag="wardrobe2"},
		--TARGET: right_ring={name="Stikini Ring +1", bag="wardrobe1"},
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
	}

	-- Skill Based ('Dispel','Aspir','Aspir II','Aspir III','Drain','Drain II','Drain III','Frazzle','Frazzle II','Stun','Poison','Poison II','Poisonga')
	sets.Midcast.Enfeebling.MACC = set_combine(sets.Midcast.Enfeebling, {})

	-- Potency Basted ('Paralyze','Paralyze II','Slow','Slow II','Addle','Addle II','Distract','Distract II','Distract III','Frazzle III','Blind','Blind II')
	sets.Midcast.Enfeebling.Potency = set_combine(sets.Midcast.Enfeebling, {
		--TARGET: ammo="Regal Gem", -- 10%
		body = "Atrophy Tabard +1",
		--TARGET: body="Lethargy Sayon +3", -- 14%
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}, -- 10%
		--TARGET: feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}}, -- 10%
		--TARGET: neck={ name="Dls. Torque +2", augments={'Path: A',}}, -- 10%
	})

	-- Duration Based ('Sleep','Sleep II','Sleepga','Sleepga II','Diaga','Dia','Dia II','Dia III','Bio','Bio II','Bio III','Silence','Gravity','Gravity II','Inundation','Break','Breakaga', 'Bind', 'Bind II')
	sets.Midcast.Enfeebling.Duration = set_combine(sets.Midcast.Enfeebling, {
		head = { name = "Viti. Chapeau +1", augments = { 'Enfeebling Magic duration', 'Magic Accuracy', } },
		--TARGET: head={ name="Viti. Chapeau +4", augments={'Enfeebling Magic duration','Magic Accuracy',}}, -- 15s (3 seconds x 5 merits)
		--TARGET: hands="Regal Cuffs", --20% swaps out with Saboteur active
		--TARGET: right_ear="Snotra Earring", -- 10%
		left_ring = "Kishar Ring", -- 10%
		--TARGET: waist={ name="Obstin. Sash", augments={'Path: A',}}, -- 5%
		--TARGET: neck={ name="Dls. Torque +2", augments={'Path: A',}}, -- 25%
	})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		--TARGET: neck="Nodens Gorget",
		--TARGET: waist="Siegel Sash",
		--TARGET: left_ear="Earthcry Earring",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		--TARGET: hands="Regal Cuffs",
		--TARGET: head="Amalric Coif +1"
	})

	-- Spells that require SKILL - RDM only needs +500 skill except Temper II
	sets.Midcast["Temper II"] = set_combine(sets.Midcast.Enhancing, {
		--TARGET: ammo="Psilomene",
		--TARGET: head="Befouled Crown",
		--TARGET: hands={ name="Viti. Gloves +3", augments={'Enhancing Magic duration',}},
		--TARGET: legs="Atrophy Tights +3",
		--TARGET: neck="Incanter's Torque",
		--TARGET: left_ear="Mimir Earring",
		--TARGET: right_ear="Andoaa Earring",
		--TARGET: waist="Olympus Sash",
		--TARGET: back="Perimede Cape",
	}) -- Max Enhancing 672

	sets.Midcast["Diaga"] = set_combine(sets.Midcast.Enfeebling, sets.TreasureHunter)
	sets.Midcast["Dispelga"] = set_combine(sets.Midcast.Enfeebling, sets.TreasureHunter)

	sets.Midcast.Refresh = set_combine(sets.Midcast.Enhancing, {
		--TARGET: head="Amalric Coif +1",
		body = "Atrophy Tabard +1",
		--TARGET: body="Atrophy Tabard +4",
		--TARGET: legs="Leth. Fuseau +3",
	})

	sets.Midcast.Phalanx = set_combine(sets.Midcast.Enhancing.Skill, {})

	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling.MACC, {})

	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Nuke = {
		sub = "Thuellaic Ecu +1",
		--TARGET: sub="Ammurapi Shield",
		--TARGET: ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		--TARGET: head="Leth. Chappel +3",
		--TARGET: body="Lethargy Sayon +3",
		--TARGET: hands="Leth. Ganth. +3",
		--TARGET: legs="Leth. Fuseau +3",
		--TARGET: feet="Leth. Houseaux +3",
		--TARGET: neck="Mizu. Kubikazari",
		--TARGET: waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear = "Friomisi Earring",
		--TARGET: left_ear="Regal Earring",
		--TARGET: right_ear="Malignance Earring",
		--TARGET: left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		--TARGET: right_ring="Freke Ring",
		back = { name = "Bane Cape", augments = { 'Elem. magic skill +4', 'Dark magic skill +3', '"Mag.Atk.Bns."+1', } },
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
	}

	sets.Midcast.Burst = set_combine(sets.Midcast.Nuke, {
		left_ring = "Mujin Band",
		--TARGET: neck="Mizu. Kubikazari",
	})

	-- ===================================================================================================================
	--		sets.JA
	-- ===================================================================================================================

	-- Job Abilities
	sets.JA = {}
	body = { name = "Viti. Tabard +1", augments = { 'Enhances "Chainspell" effect', } }
	--TARGET: sets.JA["Chainspell"] = {body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}}}
	sets.JA["Saboteur"] = {}
	sets.JA["Spontaneity"] = {}
	sets.JA["Stymie"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Composure"] = {}

	-- Dancer JA Section
	sets.Flourish = set_combine(sets.Idle.DT, {})

	sets.Jig = set_combine(sets.Idle.DT, {})

	sets.Step = set_combine(sets.OffenseMode.DT, {})

	sets.Samba = set_combine(sets.Idle.DT, {})

	-------------------------------------------------------------------------------
	-- Waltz Potency gear caps at 50%, while Waltz received potency caps at 30%. --
	-------------------------------------------------------------------------------
	sets.Waltz = set_combine(sets.OffenseMode.DT, {
		--TARGET: legs="Dashing Subligar", -- 10
		--ammo="Yamarang", -- 5
		--body={ name="Gleti's Cuirass", augments={'Path: A',}}, -- 10
		--hands="Slither Gloves +1", -- 5
	}) -- 10% Potency

	-- ===================================================================================================================
	--		sets.WS
	-- ===================================================================================================================

	sets.WS = {
		ammo = "Aurgelmir Orb",
		--TARGET: ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head = { name = "Herculean Helm", augments = { 'Spell interruption rate down -3%', 'Pet: AGI+1', 'Weapon skill damage +8%', 'Accuracy+4 Attack+4', 'Mag. Acc.+9 "Mag.Atk.Bns."+9', } },
		--TARGET: head={ name="Nyame Helm", augments={'Path: B',}},
		body = { name = "Herculean Vest", augments = { 'Accuracy+2', 'Weapon skill damage +4%', 'DEX+4', } },
		--TARGET: body={ name="Nyame Mail", augments={'Path: B',}},
		hands = { name = "Herculean Gloves", augments = { 'Accuracy+5', 'Weapon skill damage +4%', 'Attack+15', } },
		--TARGET: hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs = { name = "Herculean Trousers", augments = { 'Accuracy+22', 'Weapon skill damage +5%', 'VIT+5', } },
		--TARGET: legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet = { name = "Herculean Boots", augments = { 'Weapon skill damage +4%', 'AGI+3', 'Accuracy+12', } },
		--TARGET: feet="Leth. Houseaux +3",
		neck = "Null Loop",
		--TARGET: neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist = "Sailfi Belt",
		--TARGET: waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear = "Sherida Earring",
		right_ear = { name = "Moonshade Earring", augments = { 'Attack+4', 'TP Bonus +250', } },
		--TARGET: right_ear={ name="Leth. Earring +1",},
		left_ring = "Ayanmo Ring",
		--TARGET: left_ring="Sroda Ring",
		--TARGET: right_ring="Epaminondas's Ring",
		back = { name = "Rosmerta's Cape", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'Magic Damage +10', 'Weapon skill damage +10%', 'Damage taken-3%', } },
		--TARGET: back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','Weapon skill damage +10%','Damage taken-5%',}},
	}

	sets.WS.ACC = set_combine(sets.WS, {})

	sets.WS.PDL = set_combine(sets.WS,
		{
			--TARGET: ammo="Crepuscular Pebble",
			--TARGET: right_ring="Sroda Ring",
		})

	sets.WS.WSD = set_combine(sets.WS,
		{
			--TARGET: ammo="Oshasha's Treatise",
			--TARGET: left_ear="Ishvara Earring",
		})

	sets.WS.MAB = set_combine(sets.WS,
		{
			--TARGET: ammo="Oshasha's Treatise",
			--TARGET: neck="Sanctity Necklace",
			--TARGET: waist="Orpheus's Sash",
			left_ear = "Friomisi Earring",
			--TARGET: left_ear="Malignance Earring",
			--TARGET: right_ear="Regal Earring",
		})

	sets.WS.CRIT = set_combine(sets.WS, {
		--TARGET: ammo="Yetshila +1",
		--TARGET: head={ name="Blistering Sallet +1", augments={'Path: A',}},
		--TARGET: neck="Fotia Gorget",
		--TARGET: waist="Fotia Belt",
		--TARGET: right_ring="Hetairoi Ring",
		--TARGET: back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10','Damage taken-5%',}},
	})

	sets.WS.RA = set_combine(sets.WS, {})

	sets.WS.SB = sets.Subtle_Blow

	sets.WS["Seraph Blade"] = set_combine(sets.WS.MAB, {
		--TARGET: right_ring="Weather. Ring",
		right_ear = { name = "Moonshade Earring", augments = { 'Accuracy+4', 'TP Bonus +250', } },
	})

	sets.WS["Sanguine Blade"] = set_combine(sets.WS.MAB, {
		--TARGET: head="Pixie Hairpin +1",
		--TARGET: right_ring="Archon Ring",
	})

	sets.WS["Aeolian Edge"] = set_combine(sets.WS.MAB, {
		right_ear = { name = "Moonshade Earring", augments = { 'Accuracy+4', 'TP Bonus +250', } },
	})

	sets.WS["Red Lotus Blade"] = sets.WS.MAB

	sets.WS["Chant du Cygne"] = sets.WS.CRIT

	sets.WS["Savage Blade"] = sets.WS.WSD

	sets.WS["Black Halo"] = sets.WS.WSD
end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

-- Called when the player's subjob changes.
function sub_job_change_custom(new, old)
	-- Typically used for Macro pallet changing
end

--Adjust custom precast actions
function pretarget_custom(spell, action)

end

-- Augment basic equipment sets
function precast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Augment basic equipment sets
function midcast_custom(spell)
	local equipSet = {}
	if buffactive['Saboteur'] and spell.skill == 'Enfeebling Magic' then
		equipSet = sets.Saboteur
	end
	return equipSet
end

-- Augment basic equipment sets
function aftercast_custom(spell)
	local equipSet = {}

	return equipSet
end

--Function is called when the player gains or loses a buff
function buff_change_custom(name, gain)
	local equipSet = {}
	return equipSet
end

--This function is called when a update request the correct equipment set
function choose_set_custom()
	local equipSet = {}

	return equipSet
end

--Function is called when the player changes states
function status_change_custom(new, old)
	local equipSet = {}

	return equipSet
end

--Function is called when a self command is issued
function self_command_custom(command)

end

-- This function is called when the job file is unloaded
function user_file_unload()

end

--Function used to automate Job Ability use
function check_buff_JA()
	local buff = 'None'

	return buff
end

--Function used to automate Spell use
function check_buff_SP()
	local buff = 'None'

	return buff
end

function pet_change_custom(pet, gain)
	local equipSet = {}

	return equipSet
end

function pet_aftercast_custom(spell)
	local equipSet = {}

	return equipSet
end

function pet_midcast_custom(spell)
	local equipSet = {}

	return equipSet
end
