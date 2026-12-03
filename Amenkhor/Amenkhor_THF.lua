-- Amenkhor

--Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Amenkhor-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "5"
MacroBook = "5"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

--Set default mode (TP,ACC,DT,PDL)
state.OffenseMode:set('DT')

--Weapons options
state.WeaponMode:options('Aeneas','Naegling','Evisceration')
state.WeaponMode:set('Aeneas')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

send_command('bind ^` input /ja "Flee" <me>')
send_command('bind !` input /ra <t>')
send_command('bind !f11 gs c cycle ExtraMeleeMode')
send_command('bind @` gs c cycle SkillchainMode')
send_command('bind @f10 gs c toggle AmbushMode')
send_command('bind ^backspace gs c weapons Throwing;gs c update')
send_command('bind !backspace input /ja "Hide" <me>')
send_command('bind !r gs c weapons MagicWeapons;gs c update')
send_command('bind ^\\\\ input /ja "Despoil" <t>')
send_command('bind !\\\\ input /ja "Mug" <t>')

function get_sets()
	gear = gear or {}


	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Aeneas'] = {
		main={ name="Aeneas", augments={'Path: A',}},
		sub={ name="Gleti's Knife", augments={'Path: A',}},
	}

	sets.Weapons['Naegling'] = {
		main="Naegling",
		sub="Crepuscular Knife",
	}

	sets.Weapons['Evisceration'] = {
		main="Tauret",
		sub={ name="Aeneas", augments={'Path: A',}},
	}

	sets.Weapons.Shield = {}
	sets.Weapons.Sleep = {
		sub="Mpu Gandring",
	}

	-- Standard Idle set with -DT, Refresh, Regen and movement gear
	sets.Idle = {
    ammo="Staunch Tathlum",
    head="Gleti's Mask",
    body="Gleti's Cuirass",
    hands="Gleti's Gauntlets",
    legs="Gleti's Breeches",
    feet="Fajin Boots",
    neck="Sanctity Necklace",
    waist={ name="Sailfi Belt +1", augments={'Path: A',}},
    left_ear="Sherida Earring",
    right_ear="Odr Earring",
    left_ring="Warp Ring",
    right_ring="Petrov Ring",
    back={ name="Canny Cape", augments={'DEX+1','AGI+1','"Dual Wield"+4',}},}
	sets.Idle.Resting = {}
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})

	sets.Movement = {
		feet="Fajin Boots",
    }

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.OffenseMode = {
    ammo="Ginsen",
    head="Malignance Chapeau",
    body="Adhemar Jacket +1",
    hands="Adhemar Wristbands +1",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck="Lissome Necklace",
    waist="Reiki Yotai",
    left_ear="Brutal Earring",
    right_ear="Sherida Earring",
    left_ring="Epona's Ring",
    right_ring="Hetairoi Ring",
    back={ name="Canny Cape", augments={'DEX+1','AGI+1','"Dual Wield"+4',}}}
	--Base TP set to build off
	sets.OffenseMode.TP = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs={ name="Samnuha Tights", augments={'STR+10','DEX+10','"Dbl.Atk."+3','"Triple Atk."+3',}},
		feet={ name="Gleti's Boots", augments={'Path: A',}},
		neck={ name="Asn. Gorget +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		right_ear="Skulk. Earring +1",
		left_ear="Sherida Earring",
		left_ring="Gere Ring",
		right_ring="Lehko's Ring",
		back="Null Shawl",
	}

	--This set is used when OffenseMode is DT and Enaged (Augments the TP base set)
	sets.OffenseMode.DT = set_combine(sets.OffenseMode.TP, {
		head="Malignance Chapeau",
		body="Adamantite Armor",
		hands="Malignance Gloves",
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
		feet="Malignance Boots",
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}, priority=1},
		left_ring={ name="Moonlight Ring", priority=3},
		waist={ name="Plat. Mog. Belt", priority=2},
	})

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode.TP, {})

	--Dual Wield need only 6 if not getting haste samba
	sets.DualWield = { 
	    --left_ear="Eabani Earring",
	    --waist="Reiki Yotai",
	}

	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {ammo="Impatiens",
		head=gear.herculean_fc_head,neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquacious Earring",
		body="Dread Jupon",hands="Leyline Gloves",left_ring="Lebeche Ring",right_ring="Prolix Ring",
		legs="Rawhide Trousers"}

	sets.Enmity = {
	    ammo="Sapience Orb", -- 2
	    left_ear="Cryptic Earring", -- 4
		right_ear="Friomisi Earring", --2
		left_ring="Petrov Ring", -- 4
	}

	-- Used for Raises and Cure spells
	sets.Precast.QuickMagic = set_combine( sets.Precast.FastCast, {

	});

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {
        head=gear.herculean_fc_head,neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquacious Earring",
        body="Dread Jupon",hands="Leyline Gloves",left_ring="Defending Ring",right_ring="Prolix Ring",
        back="Moonlight Cape",waist="Tempus Fugit",legs="Rawhide Trousers",feet=gear.herculean_dt_feet}	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}
	-- Cure Set
	sets.Midcast.Cure = {}
	-- Enhancing Skill
	sets.Midcast.Enhancing = {}
	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {}
	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = {
		waist="Siegel Sash",
	}
	sets.JA = {}
	sets.JA["Perfect Dodge"] = {hands={ name="Plun. Armlets +3", augments={'Enhances "Perfect Dodge" effect',}},}
	sets.JA["Steal"] = {}
	sets.JA["Flee"] = {}
	sets.JA["Hide"] = {}
	sets.JA["Sneak Attack"] = {}
	sets.JA["Mug"] = {}
	sets.JA["Trick Attack"] = {}
	sets.JA["Accomplice"] = {}
	sets.JA["Feint"] = {}
	sets.JA["Despoil"] = {}
	sets.JA["Collaborator"] = {}
	sets.JA["Conspirator"] = {}
	sets.JA["Bully"] = {}
	sets.JA["Larceny"] = {}

	-- Dancer JA Section

	sets.Flourish = set_combine(sets.Idle.DT, {})

	sets.Jig = set_combine(sets.Idle.DT, {})

	sets.Step = {
    ammo="Ginsen",
    head="Skormoth Mask",
    body="Mummu Jacket +2",
    hands="Plunderer's Armlets +1",
    legs="Gleti's Breeches",
    feet="Skulk. Poulaines +1",
    neck="Lissome Necklace",
    belt="Chaac Belt",
    left_ear="Brutal Earring",
    right_ear="Sherida Earring",
    left_ring="Epona's Ring",
    right_ring="Rajas Ring",
    back={ name="Canny Cape", augments={'DEX+1','AGI+1','"Dual Wield"+4',}}}

	sets.Samba = set_combine(sets.Idle.DT, {})

	-------------------------------------------------------------------------------
	-- Waltz Potency gear caps at 50%, while Waltz received potency caps at 30%. -- 
	-------------------------------------------------------------------------------
	sets.Waltz = {ammo="Yamarang",
        head="Mummu Bonnet +2",neck="Unmoving Collar +1",left_ear="Enchntr. Earring +1",right_ear="Handler's Earring +1",
        body="Gleti's Cuirass",hands=gear.herculean_waltz_hands,left_ring="Defending Ring",right_ring="Valseur's Ring",
        back="Moonlight Cape",waist="Chaac Belt",legs="Dashing Subligar",feet=gear.herculean_waltz_feet}
	--Default WS set base
	sets.WS = {
    ammo="Amar Cluster",
    head="Malignance Chapeau",
    body="Mummu Jacket +2",
    hands="Mummu Wrists +2",
    legs="Mummu Kecks +2",
    feet="Malignance Boots",
    neck="Lissome Necklace",
    waist={ name="Sailfi Belt +1", augments={'Path: A',}},
    left_ear="Sherida Earring",
    right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    left_ring="Epaminondas's Ring",
    right_ring="Cornelia's Ring",
    back="Atheling Mantle",}	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = set_combine(sets.precast.WS, {neck="Combatant's Torque",left_ear="Telos Earring",body="Meg. Cuirie +2",waist="Olseni Belt",legs="Meg. Chausses +2",feet=gear.herculean_acc_feet})

	sets.WS.MAB = set_combine( sets.WS, {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		neck="Sanctity Necklace",
		waist="Orpheus's Sash",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Karieyh Ring +1",
		right_ring="Epaminondas's Ring",
		back={ name="Toutatis's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','Weapon skill damage +10%','Damage taken-5%',}},
	})
	--WS Sets
	sets.WS["Wasp Sting"] = {}
	sets.WS["Viper Bite"] = {}
	sets.WS["Shadowstich"] = {}
	sets.WS["Gust Slash"] = {}
	sets.WS["Cyclone"] = {}
	sets.WS["Energy Steal"] = {}
	sets.WS["Energy Drain"] = {}
	sets.WS["Dancing Edge"] = {}
	sets.WS["Shark Bite"] = {}
	sets.WS["Evisceration"] = {}
	sets.WS["Aeolian Edge"] = set_combine( sets.WS.MAB, {
		feet="Skulk. Poulaines +3",
	})

	--Custome sets for each jobsetup
	sets.Custom = {}

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {main="Sandung",sub="Taming Sari",hands="Plunderer's Armlets +1",feet="Skulk. Poulaines +1",waist="Chaac Belt",head="Wh. Rarab Cap +1",ammo="Perfect Lucky Egg"})end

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
function buff_change_custom(name,gain)
	equipSet = {}

	return equipSet
end
--This function is called when a update request the correct equipment set
function choose_set_custom()
	equipSet = {}

	return equipSet
end
--Function is called when the player changes states
function status_change_custom(new,old)
	equipSet = {}

	return equipSet
end
--Function is called when a self command is issued
function self_command_custom(command)

end



-- This function is called when the job file is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind !f11')
	send_command('unbind @`')
	send_command('unbind @f10')
	send_command('unbind ^backspace')
	send_command('unbind !backspace')
	send_command('unbind !r')
	send_command('unbind ^\\\\')
	send_command('unbind !\\\\')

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