-- Turin

-- Morwen

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "20"
MacroBook = "10"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Tropical Crepe"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','SB','MEVA') -- ACC effects WS and TP modes

--Set default mode (TP,ACC,DT)
state.OffenseMode:set('DT')

-- Set to true to run organizer on job changes
Organizer = false

--Weapons options
state.WeaponMode:options('Idris','Black Halo','Unlocked')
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
send_command('bind ^` gs c cycle ElementalMode')
send_command('bind !` input /ja "Full Circle" <me>')
send_command('bind @f8 gs c toggle AutoNukeMode')
send_command('bind @` gs c cycle MagicBurstMode')
send_command('bind @f10 gs c cycle RecoverMode')
send_command('bind ^backspace input /ja "Entrust" <me>')
send_command('bind !backspace input /ja "Life Cycle" <me>')
send_command('bind @backspace input /ma "Sleep II" <t>')
send_command('bind ^delete input /ma "Aspir III" <t>')
send_command('bind @delete input /ma "Sleep" <t>')

function get_sets()

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Idris'] = {
		main="Idris",
		sub="Genmei Shield",
	}

	sets.Weapons['Black Halo'] = {
		main="Maxentius",
		sub="Genmei Shield",
	}

	sets.Weapons['Unlocked'] = {
		main="Daybreak",
		sub="Genmei Shield",
	}

	sets.Weapons.Sleep = {
		main="Lorg Mor",
	}

	--Shield used when not dual wield.
	sets.Weapons.Shield = {
		sub="Genmei Shield",
	}

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {main="Mpaca's Staff",sub="Umbra Strap",ammo="Staunch Tathlum +1",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear="Genmei Earring",right_ear="Ethereal Earring",
		body="Jhakri Robe +2",hands=gear.merlinic_refresh_hands,left_ring="Stikini Ring +1",right_ring="Stikini Ring +1",
		back="Umbra Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet=gear.merlinic_refresh_feet}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {main="Malignance Pole",sub="Umbra Strap",ammo="Staunch Tathlum +1",
		head="Nyame Helm",neck="Loricate Torque +1",left_ear="Genmei Earring",right_ear="Ethereal Earring",
		body="Jhakri Robe +2",hands="Nyame Gauntlets",left_ring="Defending Ring",right_ring="Shadow Ring",
		back="Shadow Mantle",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Mallquis Clogs +2"}
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}

	-- Sets for Idle when player has a pet
	sets.Idle.Pet = { --2278/1482
		head="Azimuth Hood +3", -- 11/11
		neck={ name="Bagua Charm +2", augments={'Path: A',}},
		body="Adamantite Armor",
		feet={ name="Bagua Sandals +4", augments={'Enhances "Radial Arcana" effect',}},
		left_ring="Defending Ring",
		hands="Geo. Mitaines +4",
    } -- 54 PDT / 45 MDT (with shield)

	--Used to swap into movement gear when the player is moving and not engaged
	sets.Movement = {
		left_ring="Defending Ring",
		feet="Geo. Sandals +4",
	}

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.merlinic_treasure_feet})

	sets.OffenseMode = {ammo="Hasty Pinion +1",
		head="Befouled Crown",neck="Asperity Necklace",left_ear="Cessance Earring",right_ear="Brutal Earring",
		body="Jhakri Robe +2",hands="Gazu Bracelets +1",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back="Moonlight Cape",waist="Witful Belt",legs="Assid. Pants +1",feet="Battlecast Gaiters"}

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
	sets.Precast.FastCast = {main=gear.grioavolr_fc_staff,sub="Clerisy Strap +1",ammo="Impatiens",
		head="Amalric Coif +1",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Malignance Earring",
		body="Zendik Robe",hands="Volte Gloves",left_ring="Kishar Ring",right_ring="Lebeche Ring",
		back="Perimede Cape",waist="Witful Belt",legs="Geo. Pants +1",feet="Regal Pumps +1"}

	sets.Precast.Cure = {}
	sets.Precast.Enhancing = {}
	sets.Precast.Elemental = {}
	sets.Precast.Utsusemi = {}
	sets.Precast.Blue_Magic = {}
	sets.Precast.Songs = {}


	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {main=gear.grioavolr_fc_staff,sub="Clerisy Strap +1",
		head="Amalric Coif +1",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Malignance Earring",
		body="Zendik Robe",hands="Volte Gloves",left_ring="Kishar Ring",right_ring="Prolix Ring",
		back="Lifestream Cape",waist="Witful Belt",legs="Geo. Pants +1",feet="Regal Pumps +1"}
	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Cure Set
	sets.Midcast.Cure = {main=gear.gada_healing_club,sub="Sors Shield",ammo="Hasty Pinion +1",
        head="Amalric Coif +1",neck="Incanter's Torque",left_ear="Gifted Earring",right_ear="Etiolation Earring",
        body="Zendik Robe",hands="Telchine Gloves",left_ring="Janniston Ring",right_ring="Menelaus's Ring",
        back="Tempered Cape +1",waist="Witful Belt",legs="Geo. Pants +1",feet="Vanya Clogs"}
	-- CuragaSet
	sets.Midcast.Curaga = set_combine( sets.Midcast.Cure, {})

	-- Enhancing Skill
	sets.Midcast.Enhancing = {
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'Song spellcasting time -6%',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Pet: "Regen"+10','Pet: "Regen"+5',}},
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
		main={ name="Idris", augments={'Path: A',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Geo. Galero +3",
		body="Geomancy Tunic +3",
		hands="Azimuth Gloves +3",
		legs="Geomancy Pants +3",
		feet="Geo. Sandals +3",
		neck={ name="Bagua Charm +2", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring={ name="Stikini Ring +1",  bag="wardrobe2"},
		right_ring={ name="Stikini Ring +1",  bag="wardrobe3"},
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
	}

	-- Free Nuke
	sets.Midcast.Nuke = {
		main={ name="Idris", augments={'Path: A',}},
		sub="Ammurapi Shield",
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Ea Hat +1",
		body="Ea Houppe. +1",
		hands="Azimuth Gloves +3",
		legs="Azimuth Tights +3",
		feet="Azimuth Gaiters +3",
		neck="Mizu. Kubikazari",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
	}

	-- Used for Burst Mode
	sets.Midcast.Burst = set_combine( sets.Midcast.Nuke, {})

	-- Cursna Set
	sets.Midcast.Cursna = set_combine( sets.Midcast.Cure, {
	    left_ring="Menelaus's Ring",
		right_ring="Haoma's Ring",
	})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		left_ring={ name="Stikini Ring +1",  bag="wardrobe1"},
		right_ring={ name="Stikini Ring +1",  bag="wardrobe3"},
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

	sets.Midcast["Dispelga"] = set_combine (sets.Midcast.Enfeebling.MACC, sets.TreasureHunter,{
		main="Daybreak"
	})

	sets.Midcast.Refresh = {}
	sets.Midcast.Aspir = {}
	sets.Midcast.Drain = {}
	sets.Midcast.Regen = {}
	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling.MACC, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})

	sets.Geomancy = {}

	-- Indi Duration
	sets.Geomancy.Indi = {
		main={ name="Idris", augments={'Path: A',}},
		sub="Genmei Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Bagua Galero +4", augments={'Enhances "Primeval Zeal" effect',}},
		body="Azimuth Coat +3",
		hands="Geo. Mitaines +3",
		legs={ name="Bagua Pants +3", augments={'Enhances "Mending Halation" effect',}}, -- 21
		feet="Azimuth Gaiters +3", -- 30
		neck={ name="Bagua Charm +2", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Lifestream Cape", augments={'Geomancy Skill +8','Indi. eff. dur. +20','Pet: Damage taken -3%',}},
	}

	sets.Geomancy.Indi.Entrust = set_combine(sets.Geomancy.Indi, {
		main={ name="Gada", augments={'Indi. eff. dur. +11','Mag. Acc.+2','"Mag.Atk.Bns."+13',}},
	})

	-- Geo Potency
	sets.Geomancy.Geo = set_combine( sets.Geomancy.Indi, {
		legs={ name="Nyame Flanchard", augments={'Path: B',}}, -- 8/8
		feet="Azimuth Gaiters +3", -- 11/11
	})

	sets.Pet_Midcast = {}

	-- Will be used to keep max HP of Luopan when casting spells but switches when below 70% to the Idle.Pet set.
	sets.Luopan = {
		head={ name="Bagua Galero +4", augments={'Enhances "Primeval Zeal" effect',}},
	}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Collimated Fervor"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Bolster"] = {
	    body={ name="Bagua Tunic +3", augments={'Enhances "Bolster" effect',}}, 
	}
	sets.JA["Full Circle"] = {
		head="Azimuth Hood +3", -- 3
		hands={ name="Bagua Mitaines +4", augments={'Enhances "Curative Recantation" effect',}},
	}
	sets.JA["Lasting Emanation"] = {}
	sets.JA["Ecliptic Attrition"] = {} 
	sets.JA["Life Cycle"] = {
		body="Geomancy Tunic +3",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Pet: "Regen"+10','Pet: "Regen"+5',}},
	}
	sets.JA["Blaze of Glory"] = {}
	sets.JA["Dematerialzie"] = {}
	sets.JA["Theurgic Focus"] = {}
	sets.JA["Concentric Pulse"] = {}
	sets.JA["Mending Halation"] = {
	    legs={ name="Bagua Pants +3", augments={'Enhances "Mending Halation" effect',}},
	}
	sets.JA["Radial Arcana"] = {
	    feet={ name="Bagua Sandals +4", augments={'Enhances "Radial Arcana" effect',}},
	}
	sets.JA["Widened Compass"] = {}
	sets.JA["Entrust"] = {}

	-- Base WS set
	sets.WS = {}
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

end
-- Function is called when the job lua is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind @f8')
	send_command('unbind @`')
	send_command('unbind @f10')
	send_command('unbind ^backspace')
	send_command('unbind !backspace')
	send_command('unbind @backspace')
	send_command('unbind ^delete')
	send_command('unbind @delete')

end



function Luopan() --  This maintains the extra 600hp during midcast of spells when Luopan is deployed
	local equipSet = {}
	local head_item = player.equipment.head
	local relic_equiped = false
	if head_item and head_item:contains("Bagua") then relic_equiped = true end
	-- Swap the right head
	if pet.isvalid and relic_equiped then
		if pet.hpp > 68 then
			log('Relic ['..pet.hpp..']% HP')
			equipSet = sets.Luopan
		else
			log('Regen ['..pet.hpp..']% HP')
			equip_set_command()
		end
	end
	return equipSet
end

function Cycle_Timer()
	if player.status == "Idle" then
		Luopan()
	end
end
