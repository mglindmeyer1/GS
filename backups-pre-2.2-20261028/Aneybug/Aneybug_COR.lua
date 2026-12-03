-- Maedhros

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "8"
MacroBook = "18"  -- Sub Job macro pallets can be defined in the sub_job_change_custom function below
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
state.WeaponMode:options('Savage Blade','Fomalhaut','Death Penalty','Aeolian Edge','Evisceration','Trial')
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

-- Pouches used by the auto-pouch logic when out of / low on ammo (in-game item names)
Ammo_Pouches = {
	['Eminent Bullet'] = {pouches = {'Em. Bul. Pouch'}},
	['Bronze Bullet'] = {pouches = {'Brz. Bull. Pouch'}},
}

function get_sets()

	--Set the weapon options.  This is set below in job customization section

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Savage Blade'] = {
		main="Naegling",
		sub="Gleti's Knife",
		range="Holliday",
	}

	sets.Weapons['Evisceration'] = {
		main="Tauret",
		sub="Gleti's Knife",
		range="Holliday",
	}

	sets.Weapons['Fomalhaut'] = {
		main="Naegling",
		sub="Gleti's Knife",
		range="Holliday",
	}

	sets.Weapons['Death Penalty'] = {
		main="Naegling",
		sub="Gleti's Knife",
		range="Holliday",
	}

	sets.Weapons['Aeolian Edge'] = {
		ammo=Ammo.Bullet.MAG_WS,
		main="Naegling",
		sub="Gleti's Knife",
		range="Holliday",
	}

	sets.Weapons['Trial'] = {
		ammo=Ammo.Bullet.Trial,
		main="Extinction",
		sub="Nihility",
		range="Anarchy",
	}

	sets.Weapons.Melee = {
		sub="Gleti's Knife",
	}

	sets.Weapons['Subtle Blow'] = {
		sub="Gleti's Knife",
	}

	sets.Weapons.Ranged = {
		sub="Gleti's Knife",
	}

	sets.Weapons.Shield = {
		sub={ name="Nusku Shield", priority=1},
	}

	sets.Weapons.Sleep = {
		range="Earp",
	}

	-- Ammo Selection
	Ammo.Bullet.RA = "Eminent Bullet"		-- TP Ammo
	Ammo.Bullet.WS = "Eminent Bullet"		-- Physical Weaponskills
	Ammo.Bullet.CRIT = "Eminent Bullet"		-- Critical Hit Mode
	Ammo.Bullet.PDL = "Eminent Bullet"		-- Physical Damage Mode
	Ammo.Bullet.SB = "Eminent Bullet"		-- Subtle Blow Mode
	Ammo.Bullet.MAB = "Eminent Bullet"		-- Magical Weaponskills
	Ammo.Bullet.MACC = "Eminent Bullet"		-- Magic Accuracy
	Ammo.Bullet.QD = "Eminent Bullet"		-- Quick Draw
	
	Ammo.Bullet.MAG_WS = "Eminent Bullet"	-- Magic Weapon Skills
	Ammo.Bullet.Trial = "Bronze Bullet"	-- Trial Weapon Ammo

	-- Standard Idle set with -DT,Refresh,Regen with NO movement gear
	sets.Idle = {ammo = Ammo.Bullet.RA, 
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Eabani Earring",
		right_ear="Alabaster Earring",
		left_ring="Murky Ring",
		right_ring="Shneddick Ring",
		back="Shadow Mantle",
	}
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.Resting = set_combine(sets.Idle, {})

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
		right_ring={ name="Chirich Ring +1", bag="wardrobe2"},
	}

	--The following sets augment the base TP set above for Dual Wielding
	sets.DualWield = {
		--waist="Reiki Yotai",
		right_ear="Eabani Earring",
	}

	sets.OffenseMode = {ammo = Ammo.Bullet.RA, 
		head={ name="Adhemar Bonnet", augments={'DEX+10','AGI+10','Accuracy+15',}},
		body="Adhemar Jacket +1",
		hands="Adhemar Wristbands +1",
		legs={ name="Samnuha Tights", augments={'STR+10','DEX+10','"Dbl.Atk."+3','"Triple Atk."+3',}},
		feet={ name="Herculean Boots", augments={'Accuracy+25 Attack+25','"Triple Atk."+2','STR+4','Accuracy+1','Attack+3',}},
		neck="Asperity Necklace",
		waist="Windbuffet Belt",
		left_ear="Brutal Earring",
		right_ear="Eabani Earring",
		left_ring="Epona's Ring",
		right_ring="Petrov Ring",
		back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dual Wield"+10',}},
	}

	--Base TP set to build off when melee'n
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	--This set is used when OffenseMode is DT and Enaged
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.RA,
		head="Nyame Helm",
		hands="Nyame Gauntlets",
		feet="Nyame Sollerets",
		neck="Loricate Torque +1",
		right_ring="Gelatinous Ring",
	})


	--This set is used when OffenseMode is PDL and Enaged
	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.PDL,})

	--This set is used when OffenseMode is CRIT and Enaged
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.CRIT,})

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {})

	-- Subtle Blow Set
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.SB,})

	--This set is used when OffenseMode is MEVA and Enaged
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {})

	sets.Precast = {}
	-- 70 snapshot is Cap.  Need 60 due to 10 from gifts
	-- Snapshot / Rapidshot
	-- Rapid shot is like quick magic
	-- Snapshot is like Fast Cast
	-- Flurry is 15% Snapshot
	-- Flurry II 30% Snapshot

	--No flurry - 60 Snapshot needed
	sets.Precast.RA = {
		range="Holliday",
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
		head="Haruspex Hat",
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="",
		body="",
		hands="",
		left_ring="Lebeche Ring",
		right_ring="Prolix Ring",
		back="",
		waist="",
		legs="",
		feet=""
	} -- 65 FC

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	-- Ranged Attack Gear (Normal Midshot)
	-- Ranged Attack Gear (Normal Midshot)
	sets.Midcast.RA = {
		ammo = Ammo.Bullet.RA,
		head="Ikenga's Hat",
		body="Ikenga's Vest",
		hands="Ikenga's Gloves",
		legs="Ikenga's Trousers",
		feet="Ikenga's Clogs",
		neck="Ocachi Gorget",
		waist="Eschan Stone",
		left_ear="Neritic Earring",
		right_ear="Digni. Earring",
		left_ring="Cacoethic Ring",
		right_ring="Petrov Ring",
		back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%',}},
	}


	sets.Midcast.RA.ACC = set_combine(sets.Midcast.RA, {})

	-- Ranged PDL
	sets.Midcast.RA.PDL = set_combine(sets.Midcast.RA, {
		ammo = Ammo.Bullet.PDL,})

	-- Ranged Attack Gear (Critical Build)
	sets.Midcast.RA.SB = set_combine(sets.Midcast.RA, {
		ammo = Ammo.Bullet.SB,})

	-- Ranged CRIT
	sets.Midcast.RA.CRIT = set_combine(sets.Midcast.RA, {
		ammo = Ammo.Bullet.CRIT,})

	-- Ranged Attack Gear (Triple Shot Midshot)
	sets.Midcast.RA.TripleShot = set_combine(sets.Midcast.RA, {})

	sets.Midcast.Utsusemi = set_combine(sets.Idle, {})

	-- Quick Draw Gear Sets
	sets.QuickDraw = {}

	sets.QuickDraw.ACC = {
		ammo = Ammo.Bullet.QD,}

	sets.QuickDraw.DMG = {
		ammo = Ammo.Bullet.QD,}

	sets.QuickDraw.STP = {
		ammo = Ammo.Bullet.QD,}

	-- Quick Draw 
	sets.QuickDraw["Fire Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Ice Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Wind Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Earth Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Thunder Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Water Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Light Shot"] = set_combine( sets.QuickDraw.DMG, {})
	sets.QuickDraw["Dark Shot"] = set_combine( sets.QuickDraw.DMG, {})

	-- Job Abilities
	sets.JA = {}
	sets.JA["Wild Card"] = {
		body=""
	}
	sets.JA["Phantom Roll"] = {
		main={ name="Lanun Knife", augments={'Path: C',}},
		range="Compensator",
		head="Lanun Tricorne",
		body="Nyame Mail",
		hands="Chasseur's Gants +2",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Commodore Charm",
		waist="Flume Belt",
		left_ear="Alabaster Earring",
		right_ear="Eabani Earring",
		left_ring="Murky Ring",
		right_ring="Luzaf's Ring",
		back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dual Wield"+10',}},
	}




	sets.JA["Random Deal"] = {
		body=""
	}
	sets.JA["Snake Eye"] = {}
	sets.JA["Fold"] = {}			-- Use gloves for bust
	sets.JA["Triple Shot"] = {}		-- Gear to be worn during Midshot
	sets.JA["Cutting Cards"] = {}
	sets.JA["Crooked Cards"] = {}
	sets.JA["Double-Up"] = {
		right_ring="Luzaf's Ring", -- 16 yalm range
	}

	sets.Waltz = set_combine(sets.OffenseMode.DT, {})

	sets.Fold = {}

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
		head="Adhemar Bonnet",
		body="Adhemar Jacket +1",
		hands="Meg. Gloves +2",
		legs="Meg. Chausses +2",
		feet="Herculean Boots",
		neck="Asperity Necklace",
		waist="Sailfi Belt",
		left_ear="Ishvara Earring",
		right_ear="Brutal Earring",
		left_ring="Petrov Ring",
		right_ring="Rajas Ring",
		back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%',}},
	}

	-- Critical Hit set used in OffenseMode.CRIT
	sets.WS.CRIT = set_combine(sets.WS, { ammo = Ammo.Bullet.CRIT,})

	-- Accuracy sets used in OffenseMode.ACC
	sets.WS.ACC = set_combine(sets.WS, { ammo = Ammo.Bullet.WS,})

	-- Equipment to augment WS for Physical Damage Limit (Capped Attack)
	sets.WS.PDL = set_combine(sets.WS, {
		ammo = Ammo.Bullet.PDL,})

	sets.WS.SB = sets.Subtle_Blow

	sets.WS.MAB = {
		ammo = Ammo.Bullet.MAB,

		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Baetyl Pendant",
		waist="Eschan Stone",
		left_ear="Hecate's Earring",
		right_ear="Friomisi Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Acumen Ring",
		back="Izdubar Mantle",
	}

	sets.WS.MEVA = set_combine(sets.WS, {
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})

	-- Ranged Base Set (Augments the sets.WS)
	sets.WS.RA = {
		ammo = Ammo.Bullet.RA,

		head="Meghanada Visor +2",
		body="Meg. Cuirie +2",
		hands="Meg. Gloves +2",
		legs="Meg. Chausses +2",
		feet="Meg. Jam. +2",
		neck="Ocachi Gorget",
		waist="Eschan Stone",
		left_ear="Ishvara Earring",
		right_ear="Moonshade Earring",
		left_ring="Petrov Ring",
		right_ring="Meghanada Ring",
		back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+5','Weapon skill damage +10%',}},
	}

	sets.WS.RA.ACC = set_combine(sets.WS.RA, {})

	sets.WS.RA.PDL = set_combine(sets.WS.RA, {
		ammo = Ammo.Bullet.PDL,})

	sets.WS.RA.CRIT = set_combine(sets.WS.RA, {
		ammo = Ammo.Bullet.CRIT,})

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

	sets.WS['Aeolian Edge'] = set_combine(sets.WS.MAB, {})

	sets.WS["Savage Blade"] = {
		head="Adhemar Bonnet",
		body="Adhemar Jacket +1",
		hands="Meg. Gloves +2",
		legs="Meg. Chausses +2",
		feet="Herculean Boots",
		neck="Asperity Necklace",
		waist="Sailfi Belt",
		left_ear="Ishvara Earring",
		right_ear="Brutal Earring",
		right_ring="Epaminondas's Ring",
		left_ring="Epona's Ring",
		back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%',}},
	}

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
	sets.WS["Sniper Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Numbing Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Slug Shot"] = set_combine(sets.WS, sets.WS.RA, {})

	sets.WS["Last Stand"] = set_combine(sets.WS, sets.WS.RA, {})

	sets.WS["Wildfire"] = set_combine(sets.WS.MAB, {})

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
