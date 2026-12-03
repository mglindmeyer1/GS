
--Yavanna

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "4"
MacroBook = "3"
MacroSet = "1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- Use "gs c food" to use the specified food item 
Food = "Tropical Crepe"

--Set default mode (TP,ACC,DT)
state.OffenseMode:options('TP','ACC','DT','SB','CRIT','Enspell')
state.OffenseMode:set('DT')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

--Modes for TP
state.WeaponMode:options('Savage Blade', 'Evisceration', 'Aeolian Edge', 'Black Halo', 'Ullr', 'Unlocked', 'Seraph Blade', 'Sanguine Blade', 'Chant du Cygne')
state.WeaponMode:set('Savage Blade')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

-- Goal 2100 hp and 1300 MP
function get_sets()

	-- ===================================================================================================================
	--		sets.Weapons
	-- ===================================================================================================================

	--Set the weapon options.  This is set below in job customization section
	sets.Weapons = {}

	sets.Weapons['Seraph Blade'] ={
		main={ name="Vitiation Sword", augments={'Path: C',}},
		sub="Bunzi's Rod",
	}

	sets.Weapons['Sanguine Blade'] ={
		main={ name="Vitiation Sword", augments={'Path: C',}},
		sub="Bunzi's Rod",
	}

	sets.Weapons['Chant du Cygne'] ={
		main={ name="Vitiation Sword", augments={'Path: C',}},
		sub="Bunzi's Rod",
	}

	sets.Weapons['Savage Blade'] ={
		main="Naegling",
		sub="Blurred Knife +1",
	}

	sets.Weapons['Evisceration'] ={
		main="Tauret",
		sub="Blurred Knife +1",
	}

	sets.Weapons['Aeolian Edge'] ={
		main="Tauret",
		sub="Blurred Knife +1",
	}

	sets.Weapons['Black Halo'] ={
		main="Naegling",
		sub="Bunzi's Rod",
	}

	sets.Weapons['Unlocked'] ={
		main="Naegling",
		sub="Tauret",
	}

	--Shield used when melee and not dual wield.
	sets.Weapons.Shield = {
		sub="Ammurapi Shield",
	}

	sets.Weapons.Sleep = {
		sub="Ammurapi Shield",
	}

	--Default arrow to use
	Ammo.RA = "Bronze Bullet"
	Ammo.ACC = "Bronze Bullet"

	-- ===================================================================================================================
	--		sets.Idle
	-- ===================================================================================================================

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {
		ammo="Psilomene",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Atrophy Tabard +3",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Alabaster Earring", -- DT-5, HP+100 (was Eabani Earring)
		right_ear="Mendi. Earring",
		left_ring="Murky Ring", -- DT-10, SIRD 3 (was Warp Ring)
		right_ring="Shneddick Ring",
		back="Moonbeam Cape"
	}
	sets.Idle.TP = sets.Idle
	sets.Idle.ACC = sets.Idle
	sets.Idle.DT = sets.Idle
	sets.Idle.SB = sets.Idle
	sets.Idle.MEVA = sets.Idle
	sets.Idle.CRIT = sets.Idle
	sets.Idle.Enspell = sets.Idle
	sets.Idle.Resting = sets.Idle

	-- Set is only applied when sublimation is charging
	sets.Idle.Sublimation = {
		waist="Embla Sash", -- +3 Submlimation when active
	}

	-- Gear to swap out for Movement
	sets.Movement = {
		right_ring="Shneddick Ring",
	}

	-- Set to be used if you get 
	sets.Cursna_Received = {
		neck="Loricate Torque +1",
		waist="Flume Belt",
	}

	-- ===================================================================================================================
	--		sets.OffenseMode
	-- ===================================================================================================================

	-- 'TP','ACC','DT','PDL','SB','Enspell'
	sets.OffenseMode = {
		ammo="Psilomene",
		head="Aya. Zucchetto +2",
		body="Ayanmo Corazza +2",
		hands="Aya. Manopolas +2",
		legs="Taeon Tights",
		feet="Taeon Boots",
		neck="Anu Torque", -- (was Asperity Necklace)
		waist="Dynamic Belt",
		left_ear="Bladeborn Earring",
		right_ear="Steelflash Earring",
		left_ring="Chirich Ring",
		right_ring="Chirich Ring",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10',}}
	}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		left_ear="Alabaster Earring", -- DT-5, HP+100 (was Bladeborn Earring); sets.DualWield overrides both ears while dual wielding
		left_ring="Murky Ring", -- DT-10, SIRD 3 (was Chirich Ring)
	})
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {
		neck="Subtlety Spec.",
		left_ring="Ayanmo Ring",
	})
	sets.OffenseMode.PDT = set_combine(sets.OffenseMode, {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
	})
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
	})

	sets.OffenseMode.SB = set_combine(sets.OffenseMode, { 
		neck="Bathy Choker",
		left_ring="Chirich Ring",
		right_ring="Chirich Ring",
	})

	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, { 
		head={ name="Taeon Chapeau", augments={'Accuracy+20 Attack+20','"Triple Atk."+2','STR+7 DEX+7',}},
		legs={ name="Taeon Tights", augments={'Accuracy+20 Attack+20','"Triple Atk."+2','STR+7 DEX+7',}},
		feet={ name="Taeon Boots", augments={'Accuracy+25','"Triple Atk."+2','STR+7 DEX+7',}},
		left_ear="Sherida Earring",
		left_ring="Petrov Ring",
		right_ring="Ayanmo Ring",
	})

	sets.OffenseMode.Enspell = set_combine(sets.OffenseMode, { 
		sub="Ammurapi Shield",
		head="Atrophy Chapeau +3",
		body="Atrophy Tabard +3",
		hands="Atrophy Gloves +3",
		legs="Atrophy Tights +3",
		feet="Atro. Boots +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
		waist="Flume Belt",
		left_ear="Sortiarius Earring",
		right_ear="Mendi. Earring",
		left_ring="Stikini Ring",
		right_ring="Ayanmo Ring",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}},
	})

	sets.DualWield = {
		left_ear="Eabani Earring", right_ear="Sherida Earring", legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
	}

	sets.Enspell = {}

	sets.Saboteur = {hands="Atrophy Gloves +3",}

	sets.TreasureHunter = {}

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	-- Used for Magic Spells
	sets.Precast = {}

	-- 42% Fast Cast is needed on RDM (Fast Cast IX - 38%)
	-- 10% is Quick Magic limit
	sets.Precast.FastCast = {
		ammo="Psilomene",
		head="Atrophy Chapeau +3",
		body="Atrophy Tabard +3",
		hands="Aya. Manopolas +2",
		legs="Aya. Cosciales +2",
		feet="Atro. Boots +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
		waist="Witful Belt",
		left_ear="Loquac. Earring",
		right_ear="Mendi. Earring",
		left_ring="Stikini Ring",
		right_ring="Ayanmo Ring",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}} 
	}

	-- Used for Enhancing Magic
	sets.Precast.Enhancing = set_combine(sets.Precast.FastCast, {})

	-- Used for Healing Magic
	sets.Precast.Cure = set_combine(sets.Precast.FastCast, {})

	sets.Precast.RA = set_combine(sets.Precast, {})	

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
	sets.Midcast.RA.ACC = set_combine(sets.Midcast.RA, {})


	-- Ranged Attack Gear (Critical Build)
	sets.Midcast.RA.CRIT = set_combine(sets.Midcast.RA, {})

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Cure Set
	sets.Midcast.Cure = {
		ammo="Ombre Tathlum +1",
		head={ name="Vanya Hood", augments={'MND+10','Spell interruption rate down +15%','"Conserve MP"+6',}},
		body={ name="Kaykaus Bliaut", augments={'MP+60','"Cure" potency +5%','"Conserve MP"+6',}},
		hands="Bunzi's Gloves",
		legs={ name="Vanya Slops", augments={'HP+50','Mag. Evasion+15','Phys. dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'"Cure" potency +5%','"Cure" spellcasting time -15%','"Conserve MP"+6',}},
		neck="Lasaia Pendant",
		waist="Austerity Belt",
		left_ear="Beatific Earring",
		right_ear="Mendi. Earring",
		left_ring="Ephedra Ring",
		right_ring="Menelaus's Ring",
		back="Solemnity Cape",
	}

	sets.Midcast.Curaga = set_combine(sets.Midcast.Cure, {})

	-- Regen
	sets.Midcast.Regen = {
		feet="Bunzi's Sabots",
	}

	-- Enhancing Duration on SELF
	sets.Midcast.Enhancing = {
		ammo="Ombre Tathlum +1",
		sub="Ammurapi Shield", -- Enhancing duration +10%, INT (was Culminus)
		head="Atrophy Chapeau +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
		body="Atrophy Tabard +3",
		hands="Atrophy Gloves +3",
		waist="Embla Sash",
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
		feet="Leth. Houseaux +2",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}},
	}

	-- Enhancing Duration on OTHERS
	sets.Midcast.Enhancing.Others = {
		sub="Ammurapi Shield",
		head="Leth. Chappel +1",
		body="Lethargy Sayon",
		legs="Leth. Fuseau +1",
		feet="Leth. Houseaux +2",
	}

	-- Spells that require SKILL - RDM only needs 500 or more except Temper II
	sets.Midcast.Enhancing.Skill = {
		sub="Ammurapi Shield",
		head="Atrophy Chapeau +3",
		body="Atrophy Tabard +3",
		hands="Atrophy Gloves +3",
		legs="Atrophy Tights +3",
		feet="Atro. Boots +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
	}

	-- used to boost Gain Spells
	sets.Midcast.Enhancing.Gain = {
		sub="Ammurapi Shield",
		hands="Atrophy Gloves +3",
	}

	-- Elemental
	sets.Midcast.Enhancing.Elemental = {}

	-- Status
	sets.Midcast.Enhancing.Status = {}

	-- Blue Magic
	sets.Midcast.BlueMagic = {}
	sets.Midcast.BlueMagic.Skill = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Nuke = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Healing = set_combine(sets.Midcast.Cure, {})
	sets.Midcast.BlueMagic.ACC = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Enmity, {})

	-- Enfeebling
	sets.Midcast.Enfeebling = {
		ammo="Ombre Tathlum +1",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Atrophy Tabard +3",
		hands="Atrophy Gloves +3",
		legs="Atrophy Tights +3",
		feet="Atro. Boots +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
		waist="Witful Belt",
		left_ear="Sortiarius Earring",
		right_ear="Domin. Earring +1",
		left_ring="Stikini Ring",
		right_ring="Ayanmo Ring",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}} 
	}

	-- Skill Based
	sets.Midcast.Enfeebling.MACC = {}

	-- Potency Based
	sets.Midcast.Enfeebling.Potency = {
		body="Lethargy Sayon",
		feet="Atro. Boots +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
	}

	-- Duration Based
	sets.Midcast.Enfeebling.Duration = {
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		hands="Atrophy Gloves +3",
		right_ear="Sortiarius Earring",
		left_ring="Stikini Ring",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
	}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		neck="Loricate Torque +1",
		waist="Embla Sash",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		head="Atrophy Chapeau +3",
	})

	-- Spells that require SKILL - RDM only needs +500 skill except Temper II
	sets.Midcast["Temper II"] = set_combine(sets.Midcast.Enhancing, {
		ammo="Psilomene",
		head="Atrophy Chapeau +3",
		hands="Atrophy Gloves +3",
		legs="Atrophy Tights +3",
		feet="Atro. Boots +3",
		neck={ name="Dls. Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}},
	})

	sets.Midcast["Diaga"] = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast["Dispelga"] = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Refresh = set_combine(sets.Midcast.Enhancing, {
		body="Atrophy Tabard +3",
		legs="Leth. Fuseau +1",
	})

	sets.Midcast.Phalanx = set_combine(sets.Midcast.Enhancing.Skill, {})

	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling.MACC, {})

	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Nuke = {
		ammo="Ombre Tathlum +1",
		sub="Ammurapi Shield",
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs={ name="Amalric Slops", augments={'MP+60','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
		feet="Bunzi's Sabots",
		neck="Stoicheion Medal",
		waist="Eschan Stone",
		left_ear="Sortiarius Earring",
		right_ear="Regal Earring", -- MP+20, INT/MND/CHR+10, MAB+7 (was Hermetic Earring)
		left_ring="Acumen Ring",
		right_ring="Stikini Ring",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}},
	}

	sets.Midcast.Burst = set_combine(sets.Midcast.Nuke, {
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
	})

	-- ===================================================================================================================
	--		sets.JA
	-- ===================================================================================================================

	-- Job Abilities
	sets.JA = {}
	sets.JA["Chainspell"] = {body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}}}
	sets.JA["Saboteur"] = {hands="Atrophy Gloves +3"}
	sets.JA["Spontaneity"] = {}
	sets.JA["Stymie"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Composure"] = {}

	-- Dancer JA Section
	sets.Flourish = set_combine(sets.Idle.DT, {})

	sets.Jig = set_combine(sets.Idle.DT, {})

	sets.Step = set_combine(sets.OffenseMode.DT, {})

	sets.Samba = set_combine(sets.Idle.DT, {})

	sets.Waltz = set_combine(sets.OffenseMode.DT, {})

	-- ===================================================================================================================
	--		sets.WS
	-- ===================================================================================================================

	sets.WS = {
		ammo="Psilomene",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Ygnas's Resolve +1",
		waist="Flume Belt",
		left_ear="Sherida Earring", -- was Steelflash Earring,
		right_ear="Bladeborn Earring",
		left_ring="Ayanmo Ring",
		right_ring="Petrov Ring",
		back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
	}

	sets.WS.ACC = {
		neck="Subtlety Spec.",
	}

	sets.WS.HighBuff = {}

	sets.WS.WSD = set_combine(sets.WS, {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Ygnas's Resolve +1",
		left_ear="Sherida Earring", -- was Brutal Earring,
		back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
	})

	sets.WS.MAB = set_combine(sets.WS, {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Stoicheion Medal",
		waist="Eschan Stone",
		left_ear="Sortiarius Earring",
		right_ear="Regal Earring", -- MP+20, INT/MND/CHR+10, MAB+7 (was Hermetic Earring)
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}},
	})

	sets.WS.CRIT = {
		head={ name="Taeon Chapeau", augments={'Accuracy+20 Attack+20','"Triple Atk."+2','STR+7 DEX+7',}},
		legs={ name="Taeon Tights", augments={'Accuracy+20 Attack+20','"Triple Atk."+2','STR+7 DEX+7',}},
		feet={ name="Taeon Boots", augments={'Accuracy+25','"Triple Atk."+2','STR+7 DEX+7',}},
		left_ear="Sherida Earring", -- was Brutal Earring,
		left_ring="Petrov Ring",
		right_ring="Ayanmo Ring",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10',}},
	}

	sets.WS.RA = set_combine(sets.WS, {})

	sets.WS.SB = sets.Subtle_Blow

	sets.WS["Seraph Blade"] = set_combine(sets.WS.MAB, {})

	sets.WS["Sanguine Blade"] = set_combine(sets.WS.MAB, {
		head="Pixie Hairpin +1",
	})

	sets.WS["Aeolian Edge"] = set_combine(sets.WS.MAB, {})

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
function pretarget_custom(spell,action)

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
	-- Ammurapi Shield in the sub slot for nukes, only when WeaponMode is Unlocked
	if spell.skill == 'Elemental Magic' and state.WeaponMode.value == 'Unlocked' then
		equipSet = set_combine(equipSet, {sub="Ammurapi Shield"})
	end
	return equipSet
end

-- Augment basic equipment sets
function aftercast_custom(spell)
	local equipSet = {}

	return equipSet
end

--Function is called when the player gains or loses a buff
function buff_change_custom(name,gain)
	local equipSet = {}
	return equipSet
end

--This function is called when a update request the correct equipment set
function choose_set_custom()
	local equipSet = {}

	return equipSet
end

--Function is called when the player changes states
function status_change_custom(new,old)
	local equipSet = {}

	return equipSet
end

--Function is called when a self command is issued
function self_command_custom(command)

end

-- This function is called when the job file is unloaded
function user_file_unload()

end



function pet_change_custom(pet,gain)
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