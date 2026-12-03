-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "4"
MacroBook = "20"
MacroSet = "1"

luopan_mode = 'Tank'

-- Use "gs c food" to use the specified food item 
Food = "Tropical Crepe"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assign equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','SB','MEVA') -- ACC effects WS and TP modes

--Set default mode (TP,ACC,DT)
state.OffenseMode:set('DT')

-- Set to true to run organizer on job changes
Organizer = false

--Weapons options
state.WeaponMode:options('Unlocked','Idris','Bunzi','Kaja')
state.WeaponMode:set('Unlocked')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Goal 2200 HP/1400 MP
function get_sets()

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Idris'] = {
		main="Idris",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
	}

	sets.Weapons['Kaja'] = {
		main="Kaja Rod",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
	}

	sets.Weapons['Bunzi'] = {
		main="Bunzi's Rod",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
	}

	sets.Weapons['Unlocked'] = {
		main="Idris",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
	}

	sets.Weapons.Sleep = {
		main="Idris",
	}

	--Shield used when not dual wield.
	sets.Weapons.Shield = {
		sub="Culminus",
	}

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {
		main="Idris",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		body="Agwu's Robe",
		hands="Nyame Gauntlets",
		legs="Assid. Pants +1",
		feet="Nyame Sollerets",
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		waist="Fucho-no-Obi",
		left_ear="Etiolation Earring",
		right_ear="Alabaster Earring",
		left_ring="Stikini Ring +1",
		right_ring="Shneddick Ring",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Pet: "Regen"+10','Pet: Damage taken -5%',}},
	}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}

	-- Sets for Idle when player has a pet (Luopan DT capped -52% / Pet Regen +44 HP/t)
	sets.Idle.Pet = {
		main="Idris",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		body={ name="Telchine Chas.", augments={'Pet: "Regen"+3','Enh. Mag. eff. dur. +8',}},
		hands="Geo. Mitaines +1",
		legs="Nyame Flanchard",
		feet="Bagua Sandals +3",
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		waist="Isa Belt",
		left_ear="Etiolation Earring",
		right_ear="Alabaster Earring",
		left_ring="Stikini Ring +1",
		right_ring="Murky Ring",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Pet: "Regen"+10','Pet: Damage taken -5%',}},
	}

	-- Used to swap into movement gear when the player is moving and not engaged
	sets.Movement = {
		right_ring="Shneddick Ring",
	}

	-- Set to be used if you get debuffed with Cursna
	sets.Cursna_Received = {
		neck="Loricate Torque +1",
		waist="Gishdubar Sash",
	}

	sets.TreasureHunter = {}

	sets.OffenseMode = {
		main="Bunzi's Rod",
		sub="Culminus",
		ammo="Coiste Bodhar",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs={ name="Telchine Braconi", augments={'Accuracy+15 Attack+15','"Dbl.Atk."+3','STR+7 DEX+7',}},
		feet={ name="Telchine Pigaches", augments={'Accuracy+15 Attack+15','"Dbl.Atk."+3','STR+7 DEX+7',}},
		neck="Asperity Necklace",
		waist="Windbuffet Belt",
		left_ear="Telos Earring",
		right_ear="Schere Earring",
		left_ring="Petrov Ring",
		right_ring="Chirich Ring",
		back={ name="Nantosuelta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+5','"Dbl.Atk."+10','Pet: "Regen"+3',}},
	}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode,{})
	sets.OffenseMode.DT = set_combine(sets.OffenseMode,{})
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode,{})
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {})

	--Swap in when dual wielding
	sets.DualWield = {
		left_ear="Eabani Earring",
	}

	-- Precast Sets
	sets.Precast = {}

	-- Used for Magic Spells (Fast Cast 80% Cap)
	sets.Precast.FastCast = {
		main={ name="Grioavolr", augments={'Enh. Mag. eff. dur. +7','MP+72','Mag. Acc.+14',}},
		sub="Clerisy Strap",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		body="Agwu's Robe",
		hands="Agwu's Gages",
		left_ring="Rahab Ring",
		right_ring="Prolix Ring",
		back={ name="Lifestream Cape", augments={'Geomancy Skill +5','Indi. eff. dur. +19','Pet: Damage taken -5%','Damage taken-3%',}},
		waist="Embla Sash",
		legs="Agwu's Slops",
		feet="Regal Pumps +1",
	}

	sets.Precast.Cure = {}
	sets.Precast.Enhancing = {}
	sets.Precast.Elemental = {}
	sets.Precast.Utsusemi = {}
	sets.Precast.Blue_Magic = {}
	sets.Precast.Songs = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {
		main={ name="Solstice", augments={'Mag. Acc.+20','Pet: Damage taken -4%','"Fast Cast"+5',}},
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		body="Agwu's Robe",
		hands="Agwu's Gages",
		left_ring="Stikini Ring +1",
		right_ring="Metamorph Ring",
		back={ name="Lifestream Cape", augments={'Geomancy Skill +5','Indi. eff. dur. +19','Pet: Damage taken -5%','Damage taken-3%',}},
		waist="Embla Sash",
		legs="Agwu's Slops",
		feet="Azimuth Gaiters +2",
	}

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Cure Set (Cure Potency 50% Cap)
	sets.Midcast.Cure = {
		main="Bunzi's Rod",
		sub="Sors Shield",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body={ name="Vanya Robe", augments={'HP+50','MP+50','"Refresh"+2',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +7',}},
		legs="Geomancy Pants",
		feet={ name="Vanya Clogs", augments={'"Cure" potency +5%','"Cure" spellcasting time -15%','"Conserve MP"+6',}},
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		left_ear="Mendi. Earring",
		right_ear="Nourish. Earring +1",
		left_ring="Stikini Ring +1",
		right_ring="Lebeche Ring",
		back="Solemnity Cape",
		waist="Gishdubar Sash",
	}

	-- CuragaSet
	sets.Midcast.Curaga = set_combine(sets.Midcast.Cure, {})

	-- Enhancing Skill & Duration
	sets.Midcast.Enhancing = {
		main={ name="Grioavolr", augments={'Enh. Mag. eff. dur. +7','MP+72','Mag. Acc.+14',}},
		sub="Clerisy Strap",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		body={ name="Telchine Chas.", augments={'Pet: "Regen"+3','Enh. Mag. eff. dur. +8',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +7',}},
		legs={ name="Telchine Braconi", augments={'Pet: "Regen"+2','Enh. Mag. eff. dur. +7',}},
		feet="Azimuth Gaiters +2",
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Etiolation Earring",
		right_ear={ name="Azimuth Earring", augments={'System: 1 ID: 1676 Val: 0','Mag. Acc.+6',}},
		left_ring="Stikini Ring +1",
		right_ring="Shneddick Ring",
	}

	--'Barfire','Barblizzard','Baraero','Barstone','Barthunder','Barwater','Barfira','Barblizzara','Baraera','Barstonra','Barthundra','Barwatera'
	sets.Midcast.Enhancing.Elemental = {}

	--'Barsleepra','Barpoisonra','Barparalyzra','Barblindra','Barvira','Barpetra','Baramnesra','Barsilencera','Barsleep','Barpoison','Barparalyze','Barblind','Barvirus','Barpetrify','Baramnesia','Barsilence'
	sets.Midcast.Enhancing.Status = {}

	--'Temper','Temper II','Enaero','Enstone','Enthunder','Enwater','Enfire','Enblizzard','Boost-STR','Boost-DEX','Boost-VIT','Boost-AGI','Boost-INT','Boost-MND','Boost-CHR'
	sets.Midcast.Enhancing.Skill = {}

	sets.Midcast.Enhancing.Others = {}

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {
		main="Bunzi's Rod",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		body="Agwu's Robe",
		hands="Agwu's Gages",
		legs="Agwu's Slops",
		feet="Azimuth Gaiters +2",
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		waist="Acuity Belt +1",
		left_ear="Digni. Earring",
		right_ear={ name="Azimuth Earring", augments={'System: 1 ID: 1676 Val: 0','Mag. Acc.+6',}},
		left_ring="Stikini Ring +1",
		right_ring="Metamorph Ring",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10',}},
	}

	-- Free Nuke
	sets.Midcast.Nuke = {
		main="Bunzi's Rod",
		sub="Culminus",
		ammo="Ghastly Tathlum",
		head="Agwu's Cap",
		body="Agwu's Robe",
		hands="Agwu's Gages",
		legs="Agwu's Slops",
		feet="Agwu's Pigaches",
		neck="Sanctity Necklace",
		waist="Acuity Belt +1",
		left_ear="Friomisi Earring",
		right_ear={ name="Azimuth Earring", augments={'System: 1 ID: 1676 Val: 0','Mag. Acc.+6',}},
		left_ring="Stikini Ring +1",
		right_ring="Metamorph Ring",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10',}},
	}

	-- Used for Burst Mode
	sets.Midcast.Burst = set_combine(sets.Midcast.Nuke, {
		neck="Mizu. Kubikazari",
		left_ring="Beithir Ring",
		right_ring="Metamorph Ring",
	})

	-- Cursna Set
	sets.Midcast.Cursna = set_combine(sets.Midcast.Cure, {})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		waist="Embla Sash",
	})

	-- Aquaveil Set
	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		head="Azimuth Hood +2",
		hands="Agwu's Gages",
		waist="Embla Sash",
	})

	-- Stun Set
	sets.Midcast["Stun"] = set_combine(sets.Midcast.Nuke,{})

	sets.Midcast["Diaga"] = set_combine(sets.Midcast.Enfeebling, sets.TreasureHunter)

	sets.Midcast["Dispelga"] = set_combine(sets.Midcast.Enfeebling, sets.TreasureHunter, {
		main="Bunzi's Rod"
	})

	sets.Midcast.Refresh = {}
	sets.Midcast.Aspir = {}
	sets.Midcast.Drain = {}
	sets.Midcast.Regen = {}
	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})

	sets.Geomancy = {}

	-- Indi Duration & Skill
	sets.Geomancy.Indi = {
		main="Idris",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		body={ name="Bagua Tunic", augments={'Enhances "Bolster" effect',}},
		hands="Geo. Mitaines +1",
		legs={ name="Bagua Pants +3", augments={'Enhances "Mending Halation" effect',}},
		feet="Azimuth Gaiters +2",
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Mendi. Earring",
		right_ear={ name="Azimuth Earring", augments={'System: 1 ID: 1676 Val: 0','Mag. Acc.+6',}},
		left_ring="Stikini Ring +1",
		right_ring="Metamorph Ring",
		back={ name="Lifestream Cape", augments={'Geomancy Skill +5','Indi. eff. dur. +19','Pet: Damage taken -5%','Damage taken-3%',}},
	}

	sets.Geomancy.Indi.Entrust = set_combine(sets.Geomancy.Indi, {})

	-- Geo Potency & Skill
	sets.Geomancy.Geo = {
		main="Idris",
		sub="Culminus",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +2",
		body={ name="Bagua Tunic", augments={'Enhances "Bolster" effect',}},
		hands={ name="Bagua Mitaines +1", augments={'Enhances "Curative Recantation" effect',}},
		legs={ name="Bagua Pants +3", augments={'Enhances "Mending Halation" effect',}},
		feet="Azimuth Gaiters +2",
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Mendi. Earring",
		right_ear={ name="Azimuth Earring", augments={'System: 1 ID: 1676 Val: 0','Mag. Acc.+6',}},
		left_ring="Stikini Ring +1",
		right_ring="Metamorph Ring",
		back={ name="Lifestream Cape", augments={'Geomancy Skill +5','Indi. eff. dur. +19','Pet: Damage taken -5%','Damage taken-3%',}},
	}

	sets.Pet_Midcast = {}

	-- Will be used to keep max HP of Luopan when casting spells but switches when below 70% to the Idle.Pet set.
	-- Disabled 2026-10-09: Luopan HP only comes from Bagua Galero +2 or higher; this NQ one has none,
	-- and it was holding Bagua on over Azimuth Hood +2 while the luopan stayed above 68%.
	-- Put the head back here once it is upgraded to +2/+3.
	sets.Luopan = {
		-- head={ name="Bagua Galero", augments={'Enhances "Primeval Zeal" effect',}},
	}

	-- Luopan Idle Modes
	sets.luopan = {}
	sets.luopan.Tank = sets.Idle.Pet
	sets.luopan.Regen = set_combine(sets.luopan.Tank, {
		body={ name="Telchine Chas.", augments={'Pet: "Regen"+3','Enh. Mag. eff. dur. +8',}},
		hands="Geo. Mitaines +1",
		legs={ name="Telchine Braconi", augments={'Pet: "Regen"+2','Enh. Mag. eff. dur. +7',}},
		feet="Azimuth Gaiters +2"
	})
	sets.luopan.Damage = set_combine(sets.luopan.Tank, {
		main="Idris",
		sub="Culminus",
		head="Azimuth Hood +2",
		body={ name="Bagua Tunic", augments={'Enhances "Bolster" effect',}},
		hands={ name="Bagua Mitaines +1", augments={'Enhances "Curative Recantation" effect',}}
	})

	-- Job Abilities
	sets.JA = {}
	sets.JA["Collimated Fervor"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Bolster"] = {
		body={ name="Bagua Tunic", augments={'Enhances "Bolster" effect',}}, 
	}
	sets.JA["Full Circle"] = {
		head={ name="Bagua Galero", augments={'Enhances "Primeval Zeal" effect',}},
	}
	sets.JA["Lasting Emanation"] = {}
	sets.JA["Ecliptic Attrition"] = {} 
	sets.JA["Life Cycle"] = {
		body="Geomancy Tunic",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Pet: "Regen"+10','Pet: Damage taken -5%',}},
	}
	sets.JA["Blaze of Glory"] = {}
	sets.JA["Dematerialzie"] = {}
	sets.JA["Theurgic Focus"] = {}
	sets.JA["Concentric Pulse"] = {
		head={ name="Bagua Galero", augments={'Enhances "Primeval Zeal" effect',}},
	}
	sets.JA["Mending Halation"] = {
		legs={ name="Bagua Pants +3", augments={'Enhances "Mending Halation" effect',}},
	}
	sets.JA["Radial Arcana"] = {
		feet="Bagua Sandals +3",
	}
	sets.JA["Widened Compass"] = {}
	sets.JA["Entrust"] = {}

	-- Base WS set
	sets.WS = {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Sanctity Necklace",
		waist="Grunfeld Rope",
		left_ear="Thrud Earring",
		right_ear="Ishvara Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Metamorph Ring",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10',}},
	}

	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {}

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
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end
-- Augment basic equipment sets
function midcast_custom(spell)
	local equipSet = {}
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end
-- Augment basic equipment sets
function aftercast_custom(spell)
	local equipSet = {}
	-- Maintain the High HP of the Luopan
	if Geomancy_List:contains(spell.english) then
		equipSet = set_combine(equipSet, sets.Luopan)
	else
		equipSet = set_combine(equipSet, Luopan())
	end
	return equipSet
end
--Function is called when the player gains or loses a buff
function buff_change_custom(name,gain)
	local equipSet = {}
	-- Maintain the High HP of the Luopan when you use Blaze of Glory
	if name == "Blaze of Glory" and not gain then
		equipSet = set_combine(equipSet, sets.Luopan)
	end
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end
--This function is called when a update request the correct equipment set
function choose_set_custom()
	local equipSet = {}
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end
--Function is called when the player changes states
function status_change_custom(new,old)
	local equipSet = {}
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end

function pet_change_custom(pet,gain)
	local equipSet = {}
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end

function pet_aftercast_custom(spell)
	local equipSet = {}
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end

function pet_midcast_custom(spell)
	local equipSet = {}
	equipSet = set_combine(equipSet, Luopan())
	return equipSet
end

--Function is called when a self command is issued
function self_command_custom(command)
	if command == 'lmode' then
		if luopan_mode == 'Tank' then
			luopan_mode = 'Regen'
		elseif luopan_mode == 'Regen' then
			luopan_mode = 'Damage'
		else
			luopan_mode = 'Tank'
		end
		windower.add_to_chat(200, 'Luopan Mode: '..luopan_mode)
		if pet.isvalid and pet.name == 'Luopan' then
			local lset = sets.luopan[luopan_mode]
			if state.WeaponMode.value ~= 'Unlocked' then
				lset = set_combine(lset, {})
				lset.main = nil
				lset.sub = nil
				lset.range = nil
			end
			equip(lset)
		end
	end
end
-- Function is called when the job lua is unloaded
function user_file_unload()

end



function Luopan() --  This maintains the extra 600hp during midcast of spells when Luopan is deployed
	local equipSet = {}
	if pet.isvalid then
		equipSet = set_combine(equipSet, sets.luopan[luopan_mode])
		
		-- Swap the right head
		local head_item = player.equipment.head
		local relic_equiped = false
		if head_item and head_item:contains("Bagua") then relic_equiped = true end
		if relic_equiped and pet.hpp > 68 then
			equipSet = set_combine(equipSet, sets.Luopan)
		end
		if state.WeaponMode.value ~= 'Unlocked' then
			equipSet.main = nil
			equipSet.sub = nil
			equipSet.range = nil
		end
	end
	return equipSet
end

function Cycle_Timer()
	if player.status == "Idle" then
		Luopan()
	end
end
