--Luthien

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "5"
MacroBook = "4"
MacroSet = "1"

-- Use "gs c food" to use the specified food item
Food = "Tropical Crepe"

--Modes for specific to bard
state.WeaponMode:options('Savage Blade', 'Rudra\'s Storm', 'Evisceration') --'Staff','Mordant Rime','Aeolian Edge','Shining Strike','Shining Blade'
state.WeaponMode:set('Savage Blade')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked', 'Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff', 'HighBuff')
state.BuffLevel:set('MidBuff')

--Default to DT Mode
state.OffenseMode:set('TP')

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP', 'ACC', 'DT', 'SB', 'MEVA', 'CRIT') -- ACC effects WS and TP modes

--Command to Lock Style and Set the correct macros
jobsetup(LockStylePallet, MacroBook, MacroSet)

function get_sets()
	--Set the weapon options.  This is set below in job customization section
	sets.Weapons = {}

	sets.Weapons['Mordant Rime'] = {
		main = { name = "Carnwenhan", augments = { 'Path: A', } },
		sub = "Crepuscular Knife",
	}

	sets.Weapons['Aeolian Edge'] = {
		main = { name = "Carnwenhan", augments = { 'Path: A', } },
		sub = { name = "Gleti's Knife", augments = { 'Path: A', } },
	}

	sets.Weapons['Shining Strike'] = {
		main = "Daybreak",
		sub = "Crepuscular Knife",
	}

	sets.Weapons['Shining Blade'] = {
		main = "Naegling",
		sub = "Daybreak",
	}

	sets.Weapons['Savage Blade'] = {
		main = "Naegling",
		sub = { name = "Fusetto +2", augments = { 'TP Bonus +1000', } },
	}

	sets.Weapons['Staff'] = {
		main = "Xoanon",
		sub = "Alber Strap",
	}

	sets.Weapons['Evisceration'] = {
		main = 'Tauret',
		sub = { name = "Gleti's Knife", augments = { 'Path: A', } },
	}

	sets.Weapons['Rudra\'s Storm'] = {
		sub = "Fusetto +2",
		main = "Aeneas",

	}

	sets.Weapons.Songs = {
		main = { name = "Carnwenhan", augments = { 'Path: A', } },
		sub = { name = "Kali", augments = { 'Mag. Acc.+15', 'String instrument skill +10', 'Wind instrument skill +10', } },
	}

	sets.Weapons.Shield = { sub = "Genmei Shield", }

	sets.Weapons.Sleep = { range = "Loughnashade", }

	sets.Weapons.Songs.Precast = {}
	sets.Weapons.Songs.Midcast = {}

	-- Instruments to use
	Instrument = {}
	Instrument.Count = { name = "Blurred Harp" }
	Instrument.Potency = { name = "Miracle Cheer" }
	Instrument.Enfeebling = { name = "Miracle Cheer" }
	Instrument.Pianissimo = { name = "Miracle Cheer" }
	-- Note all song types that can be Pianissimo'd can be defined
	Instrument.Pianissimo.Ballad = { name = "Miracle Cheer" }
	Instrument.Pianissimo.Minne = { name = "Miracle Cheer" }
	Instrument.AOE_Sleep = { name = "Blurred Harp" }

	Instrument.Idle = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }
	Instrument.TP = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }
	Instrument.Mordant = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }
	Instrument.QuickMagic = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }
	Instrument.FastCast = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }
	Instrument.WS = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }
	Instrument.MAB = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } }

	-- HP/MP Balancing Goal
	-- HP: 2200 MP: 550

	-- Standard Idle set
	sets.Idle = {
		head = "Bunzi's Hat",
		body = "Fili Hongreline +2",
		hands = "Fili Manchettes +2",
		legs = "Fili Rhingrave +2",
		feet = "Fili Cothurnes +2",
		neck = "Loricate Torque +1",
		waist = "Flume Belt",
		left_ear = "Etiolation Earring",
		right_ear = "Alabaster Earring",
		left_ring = "Murky Ring",
		right_ring = "Shadow Ring",
		back = "Shadow Mantle",
	}

	sets.Idle.Resting = {}

	-- These are used based off your OffenseMode
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = { feet = "Fili Cothurnes +2" }

	-- Set to be used if you get cursna casted on you
	sets.Cursna_Received = {
		neck = "Nicander's Necklace",
		left_ring = { name = "Eshmun's Ring", bag = "wardrobe1", priority = 2 },
		right_ring = { name = "Eshmun's Ring", bag = "wardrobe2", priority = 1 },
		waist = "Gishdubar Sash",
	}

	--The following sets augment the base TP set
	sets.DualWield = {
		waist = "Sailfi Belt",
	}

	sets.OffenseMode = {}

	--Base TP set to build off
	sets.OffenseMode.TP = {
		range = Instrument.TP,
		head = "Bunzi's Hat",
		body = "Ayanmo Corazza +2",
		hands = "Bunzi's Gloves",
		legs = { name = "Telchine Braconi", augments = { 'Accuracy+15 Attack+15', '"Dbl.Atk."+3', 'STR+7 DEX+7', } },
		feet = { name = "Telchine Pigaches", augments = { 'Accuracy+15 Attack+15', '"Dbl.Atk."+3', 'STR+7 DEX+7', } },
		neck = { name = "Bard's Charm +1", augments = { 'Path: A', } },
		waist = "Windbuffet Belt",
		left_ear = "Telos Earring",
		right_ear = "Digni. Earring",
		left_ring = "Chirich Ring",
		right_ring = "Chirich Ring",
		back = { name = "Intarabus's Cape", augments = { 'DEX+20', 'Accuracy+20 Attack+20', '"Dbl.Atk."+10', } },
	}

	--This set is used when OffenseMode is DT and Enaged
	sets.OffenseMode.DT = {
		head = "Aya. Zucchetto +2",
		body = "Ayanmo Corazza +2",
		hands = "Bunzi's Gloves",
		legs = "Aya. Cosciales +2",
		feet = "Aya. Gambieras +2",
		neck = "Loricate Torque +1",
		waist = "Sailfi Belt",
		left_ear = "Etiolation Earring",
		right_ear = "Alabaster Earring",
		left_ring = "Murky Ring",
		right_ring = "Petrov Ring",
		back = "Umbra Cape",
	}

	--This set is used when OffenseMode is ACC and Enaged
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode.TP, {})


	--This set is used when OffenseMode is MEVA and Enaged
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {})

	--This set is used when OffenseMode is SB and Enaged
	sets.OffenseMode.SB = set_combine(sets.OffenseMode.TP, {})

	--This set is used when OffenseMode is CRIT and Enaged
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode.TP, {})

	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {
		head = "Bunzi's Hat",
		neck = "Voltsurge Torque",
		left_ear = "Etiolation Earring",
		right_ear = "Loquacious Earring",
		body = "Inyanga Jubbah +2",
		hands = "Gendewitha Gages",
		left_ring = "Prolix Ring",
		right_ring = "Lebeche Ring",
		back = { name = "Intarabus's Cape", augments = { 'CHR+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'Mag. Acc.+5', '"Fast Cast"+10', } },
		waist = "Embla Sash",
		legs = "Ayanmo Cosciales +2",
		feet = "Fili Cothurnes +2",
	}

	-- Used for Songs
	sets.Precast.Songs = set_combine(sets.Precast.FastCast, {
		range = "Marsyas",
		head = "Fili Calot",
	})
	-- Used for "-Cure casting time"
	sets.Precast.Cure = {}
	-- Used for "-Enhancing casting time"
	sets.Precast.Enhancing = {}
	-- Used for "Utsusemi casting time"
	sets.Precast.Utsusemi = {}
	-- Used for "Blue Magic casting time"
	sets.Precast.Blue_Magic = {}

	-- Default song duration / strength
	-- Default song duration / strength
	sets.Midcast = set_combine(sets.Idle, {
		range = "Miracle Cheer",
		head = "Inyanga Tiara +2",
		body = "Fili Hongreline +2",
		hands = "Inyanga Dastanas +2",
		legs = "Inyanga Shalwar +2",
		feet = "Brioso Slippers +2",
		neck = "Moonbow Whistle",
		waist = "Aswang Sash",
		left_ear = "",
		right_ear = "Fili Earring",
		left_ring = "Stikini Ring +1",
		right_ring = "Inyanga Ring",
		back = { name = "Intarabus's Cape", augments = { 'CHR+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'Mag. Acc.+5', '"Fast Cast"+10', } },
	})

	-- Reduce Durations for Dummy songs (Ballad is lowest duration)
	sets.Midcast.DummySongs = set_combine(sets.Idle, {})

	-- Cure Set
	sets.Midcast.Cure = {
		head = "Vanya Hood",
		neck = "Loricate Torque +1",
		left_ear = "Loquacious Earring",
		right_ear = "Mendi. Earring",
		body = "Kaykaus Bliaut",
		hands = "Telchine Gloves",
		left_ring = "Janniston Ring",
		right_ring = "Lebeche Ring",
		back = "Tempered Cape +1",
		waist = "Bishop's Sash",
		legs = "Kaykaus Tights",
		feet = "Kaykaus Boots",
	}

	sets.Midcast.Regen = {}
	sets.Midcast.Refresh = {}

	-- Base set for duration
	sets.Midcast.Enhancing = {
		head = "Vanya Hood",
		neck = "Loricate Torque +1",
		left_ear = "Loquacious Earring",
		right_ear = "Mendi. Earring",
		body = "Kaykaus Bliaut",
		hands = "Telchine Gloves",
		left_ring = "Janniston Ring",
		right_ring = "Lebeche Ring",
		back = "Tempered Cape +1",
		waist = "Bishop's Sash",
		legs = "Kaykaus Tights",
		feet = "Kaykaus Boots",
	}

	--Used for elemental Bar Magic Spells
	sets.Midcast.Enhancing.Elemental = {}
	sets.Midcast.Enhancing.Status = {}
	sets.Midcast.Enhancing.Skill = {}
	sets.Midcast.Enhancing.Gain = {}

	-- Curaga Set (different rules than cure)
	sets.Midcast.Curaga = sets.Midcast.Cure

	-- Cursna Set
	sets.Midcast.Cursna = set_combine(sets.Midcast.Cure, {
		hands = "Inyan. Dastanas +2",
	})

	sets.Midcast.Divine = {}
	sets.Midcast.Phalanx = {}

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {
		range = "Miracle Cheer",
		head = "Brioso Roundlet +2",
		body = "Fili Hongreline +2",
		hands = "Brioso Cuffs +2",
		legs = "Inyanga Shalwar +2",
		feet = "Brioso Slippers +2",
		neck = "Moonbow Whistle",
		waist = "Ovate Rope",
		left_ear = "",
		right_ear = "Fili Earring",
		left_ring = "Stikini Ring +1",
		right_ring = "Inyanga Ring",
		back = { name = "Intarabus's Cape", augments = { 'CHR+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'Mag. Acc.+5', '"Fast Cast"+10', } },
	}

	sets.Midcast.Enfeebling.MACC = {}
	sets.Midcast.Enfeebling.Potency = {}
	sets.Midcast.Enfeebling.Duration = {}

	-- Bard Specific Sets

	-- Max duration
	sets.Midcast.Lullaby = set_combine(sets.Midcast.Enfeebling, {
		range = "Blurred Harp",
	})

	sets.Midcast.Finale = {}
	sets.Midcast.Requiem = {}
	sets.Midcast.Elegy = {}
	sets.Midcast.Prelude = {}
	sets.Midcast.Madrigal = { head = "Fili Calot" }
	sets.Midcast.Minuet = { body = "Fili Hongreline +2" }
	sets.Midcast.March = { hands = "Fili Manchettes +2" }
	sets.Midcast.Ballad = { legs = "Fili Rhingrave +2" }
	sets.Midcast.Scherzo = { feet = "Fili Cothurnes +2" }
	sets.Midcast.Mazurka = {}
	sets.Midcast.Paeon = { head = "Brioso Roundlet +2" }
	sets.Midcast.Threnody = {}
	sets.Midcast.Minne = {}
	sets.Midcast.Mambo = {}
	sets.Midcast.Carol = {}
	sets.Midcast.Etude = {}
	sets.Midcast.Dirge = {}
	sets.Midcast.Sirvente = {}
	sets.Midcast.Aria = {}

	sets.Midcast['Honor March'] = {
		range = "Marsyas",
		head = "Fili Calot",
		body = "Fili Hongreline +2",
		hands = "Fili Manchettes +2",
		legs = "Inyanga Shalwar +2",
		feet = "Brioso Slippers +2",
		neck = "Moonbow Whistle",
	}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = {
		waist = "Siegel Sash",
	}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Nightingale"] = {}
	sets.JA["Troubadour"] = {}
	sets.JA["Soul Voice"] = {}
	sets.JA["Tenuto"] = {}
	sets.JA["Marcato"] = {}
	sets.JA["Clarion"] = {}
	sets.JA["Pianissimo"] = {}

	-- Dancer JA Section

	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, {})
	sets.Step = set_combine(sets.Idle.DT, {})
	sets.Samba = set_combine(sets.Idle.DT, {})
	sets.Waltz = set_combine(sets.Idle.DT, {
		range = Instrument.Idle,                                                                                                            -- 4
		legs = "Dashing Subligar",                                                                                                          -- 10
		back = { name = "Intarabus's Cape", augments = { 'MND+20', 'Eva.+20 /Mag. Eva.+20', 'Mag. Evasion+10', '"Waltz" potency +10%', 'Mag. Evasion+15', } }, --10
	})                                                                                                                                      -- 24% Potency

	--Default WS set base
	sets.WS = {
		range = { name = "Linos", augments = { 'Accuracy+14 Attack+14', 'Weapon skill damage +3%', 'DEX+8', } },
		head = "Bunzi's Hat",
		body = "Bihu Jstcorps. +3",
		hands = "Bunzi's Gloves",
		legs = { name = "Telchine Braconi", augments = { 'Accuracy+15 Attack+15', '"Dbl.Atk."+3', 'STR+7 DEX+7', } },
		feet = { name = "Telchine Pigaches", augments = { 'Accuracy+15 Attack+15', '"Dbl.Atk."+3', 'STR+7 DEX+7', } },
		neck = { name = "Bard's Charm +1", augments = { 'Path: A', } },
		waist = "Grunfeld Rope",
		left_ear = "Brutal Earring",
		right_ear = "Ishvara Earring",
		left_ring = "Petrov Ring",
		right_ring = "Epaminondas's Ring",
		back = { name = "Intarabus's Cape", augments = { 'DEX+20', 'Accuracy+20 Attack+20', '"Dbl.Atk."+10', } },
	}
	sets.WS.RA = {}

	sets.WS.WSD = set_combine(sets.WS, {})
	sets.WS.WSD.RA = {}

	sets.WS.MAB = set_combine(sets.WS, {
		neck = "Sanctity Necklace",
		waist = "Grunfeld Rope",
	})

	sets.WS.ACC = {}
	sets.WS.ACC.RA = {}

	sets.WS.MEVA = {
		neck = "Loricate Torque +1",
	}

	sets.WS.CRIT = {}
	sets.WS.CRIT.RA = {}

	sets.WS.SB = {
		left_ring = "Chirich Ring",
		right_ring = "Chirich Ring",
	}
	sets.WS.SB.RA = {}

	sets.WS.HighBuff = {}

	sets.WS["Savage Blade"] = set_combine(sets.WS, {
		back = { name = "Intarabus's Cape", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'Weapon skill damage +10%', } },
	})

	sets.WS["Mordant Rime"] = set_combine(sets.WS, {
		back = { name = "Intarabus's Cape", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'Weapon skill damage +10%', } },
	})

	sets.WS["Rudra's Storm"] = set_combine(sets.WS, {
		back = { name = "Intarabus's Cape", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'Weapon skill damage +10%', } },
	})
	sets.WS["Rudra\'s Storm"] = sets.WS["Rudra's Storm"]

	sets.WS["Evisceration"] = set_combine(sets.WS, {})
	sets.WS["Eviceration"] = sets.WS["Evisceration"]

	sets.WS["Aeolian Edge"] = set_combine(sets.WS.MAB, {})

	sets.WS["Burning Blade"] = sets.WS.MAB
	sets.WS["Shining Blade"] = set_combine(sets.WS.MAB, {})
	sets.WS["Shining Strike"] = set_combine(sets.WS.MAB, {})
	sets.WS["Shell Crusher"] = set_combine(sets.WS, {})

	sets.TreasureHunter = {
		body = "Volte Jupon",
		legs = "Volte Hose",
		waist = "Chaac Belt",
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
function pretarget_custom(spell, action)

end

-- Augment basic equipment sets
function precast_custom(spell)
	equipSet = {}

	return equipSet
end

-- Augment basic equipment sets
function midcast_custom(spell)
	equipSet = {}

	return equipSet
end

-- Augment basic equipment sets
function aftercast_custom(spell)
	equipSet = {}

	return equipSet
end

--Function is called when the player gains or loses a buff
function buff_change_custom(name, gain)
	equipSet = {}

	return equipSet
end

--This function is called when a update request the correct equipment set
function choose_set_custom()
	equipSet = {}

	return equipSet
end

--Function is called when the player changes states
function status_change_custom(new, old)
	equipSet = {}

	return equipSet
end

--Function is called when a self command is issued
function self_command_custom(command)

end

-- Function is called when the job lua is unloaded
function user_file_unload()

end

function pet_change_custom(pet, gain)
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
