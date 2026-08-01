-- Load and initialize the include file.
include('Mirdain-Include')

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

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDL','SB','MEVA') -- ACC effects WS and TP modes

--Set default mode (TP,ACC,DT)
state.OffenseMode:set('DT')

-- Set to true to run organizer on job changes
Organizer = false

--Weapons options
state.WeaponMode:options('Unlocked','Solstice','Daybreak','Bunzi')
state.WeaponMode:set('Unlocked')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Goal 2200 HP/1400 MP
function get_sets()

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Solstice'] = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
	}

	sets.Weapons['Bunzi'] = {
		main="Bunzi's Rod",
		sub="Culminus",
		range="Dunna",
	}

	sets.Weapons['Daybreak'] = {
		main="Daybreak",
		sub="Genmei Shield",
		range="Dunna",
	}

	sets.Weapons['Unlocked'] = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
	}

	sets.Weapons.Sleep = {
		main="Solstice",
	}

	--Shield used when not dual wield.
	sets.Weapons.Shield = {
		sub="Genmei Shield",
	}

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
		head="Befouled Crown",
		body="Agwu's Robe",
		hands="Bagua Mitaines +1",
		legs="Assid. Pants +1",
		feet="Nyame Sollerets",
		neck="Loricate Torque +1",
		waist="Fucho-no-Obi",
		left_ear="Handler's Earring +1",
		right_ear="Antivenom Earring",
		left_ring="Stikini Ring +1",
		right_ring="Shneddick Ring",
		back="Umbra Cape",
	}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.Resting = set_combine(sets.Idle, {})

	-- Sets for Idle when player has a pet
	sets.Idle.Pet =  {
		main={ name="Solstice", augments={'Mag. Acc.+20','Pet: Damage taken -4%','"Fast Cast"+5',}},
		sub="Culminus",
		range="Dunna",
		head="Azimuth Hood +2",
		body={ name="Telchine Chas.", augments={'Pet: "Regen"+3','Enh. Mag. eff. dur. +8',}},
		hands="Geomancy Mitaines",
		legs="Psycloth Lappas",
		feet="Bagua Sandals +1",
		neck={ name="Bagua Charm +1", augments={'Path: A',}},
		waist="Isa Belt",
		left_ear="Handler's Earring +1",
		right_ear="Hypaspist Earring",
		left_ring="Stikini Ring +1",
		right_ring="Murky Ring",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Pet: "Regen"+10','Pet: Damage taken -5%',}},
}

	-- Used to swap into movement gear when the player is moving and not engaged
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

	sets.TreasureHunter = {
		ammo="Per. Lucky Egg",
		waist="Chaac Belt",
		hands={ name="Merlinic Dastanas", augments={'Accuracy+20','"Conserve MP"+4','"Treasure Hunter"+2','Accuracy+18 Attack+18','Mag. Acc.+16 "Mag.Atk.Bns."+16',}},
	}

	sets.OffenseMode = {
		main="Daybreak",
		sub="Genmei Shield",
		head="Jhakri Coronal +1",
		body="Jhakri Robe +1",
		hands="Jhakri Cuffs +1",
		legs="Jhakri Slops +1",
		feet="Jhakri Pigaches +1",
		neck="Combatant's Torque",
		waist="Grunfeld Rope",
		left_ring="Petrov Ring",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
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

	-- Used for Magic Spells
	sets.Precast.FastCast = {
		main="Grioavolr",
		sub="Clerisy Strap",
		range="Dunna",
		head="Vanya Hood",
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		body="Shango Robe",
		hands="Geomancy Mitaines +3",
		left_ring="Prolix Ring",
		right_ring="Lebeche Ring",
		back="Lifestream Cape",
		waist="Embla Sash",
		legs="Geomancy Pants",
		feet="Regal Pumps",
	}

	sets.Precast.Cure = {}
	sets.Precast.Enhancing = {}
	sets.Precast.Elemental = {}
	sets.Precast.Utsusemi = {}
	sets.Precast.Blue_Magic = {}
	sets.Precast.Songs = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
		head="Vanya Hood",
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		body="Agwu's Robe",
		hands="Agwu's Gages",
		left_ring="Kishar Ring",
		right_ring="Rahab Ring",
		back="Lifestream Cape",
		waist="Embla Sash",
		legs="Geomancy Pants",
		feet="Regal Pumps +1",
	}

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Cure Set
	sets.Midcast.Cure = {
		main="Bunzi's Rod",
		sub="Sors Shield",
		head="Vanya Hood",
		body="Vanya Robe",
		hands="Telchine Gloves",
		legs="Geomancy Pants",
		feet="Vanya Clogs",
		neck="Voltsurge Torque",
		left_ear="Mendi. Earring",
		right_ear="Roundel Earring",
		left_ring="Stikini Ring +1",
		right_ring="Lebeche Ring",
		back="Tempered Cape +1",
		waist="Austerity Belt",
	}

	-- CuragaSet
	sets.Midcast.Curaga = set_combine( sets.Midcast.Cure, {})

	-- Enhancing Skill
	sets.Midcast.Enhancing = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
		body="Telchine Chas.",
		hands="Telchine Gloves",
		legs="Telchine Braconi",
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Etiolation Earring",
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
		main="Solstice",
		sub="Culminus",
		range="Dunna",
		head="Azimuth Hood +2",
		body="Bagua Tunic",
		hands="Geomancy Mitaines",
		legs="Bagua Pants +3",
		feet="Azimuth Gaiters +1",
		neck="Deceiver's Torque",
		waist="Austerity Belt",
		left_ear="Mendi. Earring",
		right_ear="Gifted Earring",
		left_ring="Stikini Ring +1",
		right_ring="Sangoma Ring",
		back="Lifestream Cape",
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
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear="Azimuth Earring",
		left_ring="Stikini Ring +1",
		right_ring="Acumen Ring",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10',}},
	}

	-- Used for Burst Mode
	sets.Midcast.Burst = set_combine( sets.Midcast.Nuke, {neck="Mizu. Kunikazari",left_ring="Locus Ring", right_ring="Jhakri Ring" })

	-- Cursna Set
	sets.Midcast.Cursna = set_combine( sets.Midcast.Cure, {
		left_ring="Menelaus's Ring",
		right_ring="Haoma's Ring",
	})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		waist="Siegel Sash",
	})

	-- Aquaveil Set
	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands="Regal Cuffs",
	})

	-- Stun Set
	sets.Midcast["Stun"] = set_combine( sets.Midcast.Nuke,{})

	sets.Midcast["Diaga"] = set_combine (sets.Midcast.Enfeebling, sets.TreasureHunter)

	sets.Midcast["Dispelga"] = set_combine (sets.Midcast.Enfeebling, sets.TreasureHunter,{
		main="Daybreak"
	})

	sets.Midcast.Refresh = {}
	sets.Midcast.Aspir = {}
	sets.Midcast.Drain = {}
	sets.Midcast.Regen = {}
	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})

	sets.Geomancy = {}

	-- Indi Duration
	sets.Geomancy.Indi = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
		head="Azimuth Hood +2",
		body="Bagua Tunic",
		hands="Geomancy Mitaines",
		legs="Bagua Pants +3",
		feet="Azimuth Gaiters +2",
		neck="Deceiver's Torque",
		waist="Austerity Belt",
		left_ear="Mendi. Earring",
		right_ear="Gifted Earring",
		left_ring="Stikini Ring +1",
		right_ring="Sangoma Ring",
		back="Lifestream Cape",
	}

	sets.Geomancy.Indi.Entrust = set_combine(sets.Geomancy.Indi, {})

	-- Geo Potency
	sets.Geomancy.Geo = {
		main="Solstice",
		sub="Culminus",
		range="Dunna",
		head="Azimuth Hood +2",
		body="Bagua Tunic",
		hands="Geomancy Mitaines",
		legs="Bagua Pants +3",
		feet="Azimuth Gaiters +1",
		neck="Deceiver's Torque",
		waist="Austerity Belt",
		left_ear="Mendi. Earring",
		right_ear="Gifted Earring",
		left_ring="Stikini Ring +1",
		right_ring="Sangoma Ring",
		back="Lifestream Cape",
	}

	sets.Pet_Midcast = {}

	-- Will be used to keep max HP of Luopan when casting spells but switches when below 70% to the Idle.Pet set.
	sets.Luopan = {
		head="Bagua Galero",
	}

	-- Luopan Idle Modes
	sets.luopan = {}
	sets.luopan.Tank = sets.Idle.Pet
	sets.luopan.Regen = set_combine(sets.luopan.Tank, {
		body="Telchine Chas.",
		hands="Telchine Gloves",
		legs="Telchine Braconi",
		feet="Telchine Pigaches"
	})
	sets.luopan.Damage = set_combine(sets.luopan.Tank, {
		main="Solstice",
		sub="Culminus",
		head="Mallquis Chapeau",
		body="Bagua Tunic",
		hands="Bagua Mitaines +1"
	})

	-- Job Abilities
	sets.JA = {}
	sets.JA["Collimated Fervor"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Bolster"] = {
		body="Bagua Tunic", 
	}
	sets.JA["Full Circle"] = {
		head="Bagua Galero",
	}
	sets.JA["Lasting Emanation"] = {}
	sets.JA["Ecliptic Attrition"] = {} 
	sets.JA["Life Cycle"] = {
		body="Geomancy Tunic",
	}
	sets.JA["Blaze of Glory"] = {}
	sets.JA["Dematerialzie"] = {}
	sets.JA["Theurgic Focus"] = {}
	sets.JA["Concentric Pulse"] = {
		head="Bagua Galero",
	}
	sets.JA["Mending Halation"] = {
		legs="Bagua Pants +3",
	}
	sets.JA["Radial Arcana"] = {
		feet="Bagua Sandals +1",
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
		neck="Combatant's Torque",
		waist="Grunfeld Rope",
		left_ear="Brutal Earring",
		right_ear="Telos Earring",
		left_ring="Petrov Ring",
		right_ring="Chirich Ring +1",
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
			equip(sets.luopan[luopan_mode])
		end
	end
end
-- Function is called when the job lua is unloaded
function user_file_unload()

end

function check_buff_JA()
	local buff = 'None'
	--local ja_recasts = windower.ffxi.get_ability_recasts()
	return buff
end

function check_buff_SP()
	local buff = 'None'
	--local sp_recasts = windower.ffxi.get_spell_recasts()
	return buff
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
	end
	return equipSet
end

function Cycle_Timer()
	if player.status == "Idle" then
		Luopan()
	end
end
