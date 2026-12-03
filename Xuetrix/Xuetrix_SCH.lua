-- Xuetrix

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "13"
MacroBook = "18"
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
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA')
state.OffenseMode:set('DT')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

--Weapon Modes
state.WeaponMode:options('Musa','Mpaca','Unlocked','Locked')
state.WeaponMode:set('Unlocked')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

send_command('bind ^` gs c cycle ElementalMode')
send_command('bind !` gs c scholar power')
send_command('bind @` gs c cycle MagicBurstMode')
send_command('bind ^q gs c weapons Khatvanga;gs c set CastingMode OccultAcumen')
send_command('bind !q gs c weapons default;gs c reset CastingMode')
send_command('bind @f10 gs c cycle RecoverMode')
send_command('bind @f8 gs c toggle AutoNukeMode')
send_command('bind !pause gs c toggle AutoSubMode')
send_command('bind @^` input /ja "Parsimony" <me>')
send_command('bind ^backspace input /ma "Stun" <t>')
send_command('bind !backspace gs c scholar speed')
send_command('bind @backspace gs c scholar aoe')
send_command('bind ^= input /ja "Dark Arts" <me>')
send_command('bind != input /ja "Light Arts" <me>')
send_command('bind ^\\\\ input /ma "Protect V" <t>')
send_command('bind @\\\\ input /ma "Shell V" <t>')
send_command('bind !\\\\ input /ma "Reraise III" <me>')

function get_sets()

	--Set the weapon options.  This is set below in job customization section
	sets.Weapons = {}

	sets.Weapons['Musa'] ={
		main="Mpaca's Staff",
		sub="Enki Strap",
	}

	sets.Weapons['Mpaca'] ={
		main={ name="Mpaca's Staff", augments={'Path: A',}},
		sub="Enki Strap",
	}

	sets.Weapons['Unlocked'] ={
		main="Mpaca's Staff",
		sub="Enki Strap",
	}
	
	sets.Weapons.Shield ={
		main="Daybreak",
		sub="Sors Shield",
	}

	sets.Weapons.Sleep ={
		main="Kaja Rod",
	}

	-- Standard idle set
	sets.Idle = {
    main="Mpaca's Staff",
    sub="Enki Strap",
    ammo="Staunch Tathlum",
    head="Arbatel Bonnet +2",
    body="Arbatel Gown +3",
    hands="Arbatel Bracers +2",
    legs="Assiduity Pants",
    feet="Arbatel Loafers +2",
    neck="Loricate Torque +1",
    waist="Embla Sash",
    left_ear="Alabaster Earring",
    right_ear="Domin. Earring +1",
    left_ring="Gurebu's Ring",
    right_ring="Shneddick Ring",
    back={ name="Mecisto. Mantle", augments={'Cap. Point+38%','DEX+1','Mag. Acc.+3','DEF+10',}},
}
	-- 'TP','PDL','ACC','DT','PDT','MEVA'
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {main="Mpaca's Staff", sub="Enki Strap",ammo="Staunch Tathlum",
        head="Arbatel Bonnet +2",neck="Loricate Torque +1",left_ear="Alabaster Earring",right_ear="Mendi. Earring",
        body="Arbatel Gown +3",hands="Arbatel Bracers +2",left_ring="Shneddick Ring",right_ring="Murky Ring",
        back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},waist="Embla Sash",legs="Assiduity Pants",feet="Arbatel Loafers +2"}
	sets.Idle.PDT = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}
	sets.Idle.MEVA = set_combine(sets.Idle, {
		neck="Loricate Torque +1",
		waist="Slipor Sash",
	})

	-- Set is only applied when sublimation is charging
	sets.Idle.Sublimation = {
		head="Acad. Mortar. +3", -- +4 Submlimation when active
		right_ring="Defending Ring",
	    waist="Embla Sash", -- +3 Submlimation when active
	}

	-- Set to swap into when player is moving
	sets.Movement = {
		-- feet="Herald's Gaiters" (not owned)
	}

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring="Menelaus's Ring",
		right_ring="Murky Ring",
		waist="Slipor Sash",
	}

	-- Sets are used for when player is engaged
	sets.OffenseMode = {main="Bolelabunga",sub="Sors Shield",ammo="Staunch Tathlum",
        head="Arbatel Bonnet +2",neck="Loricate Torque +1",left_ear="Alabaster Earring",right_ear="Mendi. Earring",
        body="Arbatel Gown +3",hands="Arbatel Bracers +2",left_ring="Defending Ring",right_ring="Murky Ring",
        back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},waist="Embla Sash",legs="Assiduity Pants",feet="Arbatel Loafers +2"}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.PDT = {main="Mpaca's Staff", sub="Enki Strap",ammo="Staunch Tathlum",
        head="Arbatel Bonnet +2",neck="Loricate Torque +1",left_ear="Alabaster Earring",right_ear="Mendi. Earring",
        body="Arbatel Gown +3",hands="Arbatel Bracers +2",left_ring="Defending Ring",right_ring="Murky Ring",
        back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},waist="Embla Sash",legs="Assiduity Pants",feet="Arbatel Loafers +2"}
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, { })

	-- Set to use when Dual Wielding
	sets.DualWield = {}

	-- Set to use when casting spells (sent with Mid-Cast packet - only concern is HP/MP and Fastcast)
	sets.Precast = {}

	sets.Precast.FastCast = {
    main="Mpaca's Staff",
    sub="Enki Strap",
    ammo="Incantor Stone",
    head="Acad. Mortar. +3",
    body="Acad. Gown +3",
    hands="Acad. Bracers +2",
    legs="Acad. Pants +2",
    feet="Regal Pumps +1",
    neck="Loricate Torque +1",
    waist="Witful Belt",
    left_ear="Loquac. Earring",
    right_ear="Mendi. Earring",
    left_ring="Kishar Ring",
    right_ring="Prolix Ring",
    back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},
} -- and 25% Grimoire all in one

	sets.Precast.Enhancing = set_combine(sets.Precast.FastCast, {})

	sets.Precast.Cure = set_combine(sets.Precast.FastCast, {})

	sets.Precast.Healing = set_combine(sets.Precast.FastCast, {})

	-- Swaps for Grimoire Fast Cast (Should be over 80% FC)
	sets.Precast.Grimoire = {}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Light Arts"] = {}
	sets.JA["Penury"] = {}
	sets.JA["Celerity"] = {}
	sets.JA["Rapture"] = {}
	sets.JA["Accession"] = {}
	sets.JA["Perpetuance"] = {}
	sets.JA["Addendum: White"] = {}

	sets.JA["Dark Arts"] = {}
	sets.JA["Parsimony"] = {}
	sets.JA["Alacrity"] = {}
	sets.JA["Ebullience"] = {}
	sets.JA["Manifestation"] = {}
	sets.JA["Focalization"] = {}
	sets.JA["Immanence"] = {}
	sets.JA["Addendum: White"] = {}

	sets.JA["Sublimation"] = {}
	sets.JA["Tabula Rasa"] = {legs="Acad. Pants +2"}
	sets.JA["Modus Veritas"] = {}
	sets.JA["Libra"] = {}
	sets.JA["Caper Emissarius"] = {}

	sets.JA["Convert"] = {}

	-- ===================================================================================================================
	--		sets.midcast
	-- ===================================================================================================================

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {main="Mpaca's Staff",sub="Mensch Strap",ammo="Incantor Stone",
		head="Merlinic Hood",neck="Loricate Torque +1",left_ear="Loquac. Earring",right_ear="Mendi. Earring",
		body="Jhakri Robe +2",hands="Chironic Gloves",left_ring="Kishar Ring",right_ring="Prolix Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},waist="Witful Belt",legs="Vanya Slops",feet="Regal Pumps +1"}
	-- Cure Set
	sets.Midcast.Cure = {
    main="Daybreak",
    sub="Sors Shield",
    ammo="Hydrocera",
    head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
    body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
    hands={ name="Telchine Gloves", augments={'Mag. Acc.+15 "Mag.Atk.Bns."+15','"Cure" spellcasting time -4%','"Regen" potency+3',}},
    legs="Acad. Pants +2",
    feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
    neck={ name="Clr. Torque +1", augments={'Path: A',}},
    waist="Shinjutsu-no-Obi +1",
    left_ear="Nourish. Earring +1",
    right_ear="Mendi. Earring",
    left_ring="Gurebu's Ring",
    right_ring="Naji's Loop",
    back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},
}
	-- Cursna Gear
	sets.Midcast.Cursna = set_combine(sets.Midcast.Cure, {
		body="Acad. Gown +3",
		legs="Acad. Pants +2",
		feet="Kaykaus Boots +1",
		neck="Nicander's Necklace",
	    left_ring="Menelaus's Ring",
		right_ring="Levia. Ring +1",
	})

	-- Enhancing Skill
	sets.Midcast.Enhancing = {
		main="Mpaca's Staff",
		sub="Enki Strap",
		ammo="Pemphredo Tathlum",
		head={ name="Telchine Cap", augments={'Mag. Acc.+9 "Mag.Atk.Bns."+9','"Cure" spellcasting time -6%','Enh. Mag. eff. dur. +5',}},
		body="Acad. Gown +3",
		hands={ name="Telchine Gloves", augments={'Mag. Acc.+15 "Mag.Atk.Bns."+15','"Cure" spellcasting time -4%','"Regen" potency+3',}},
		legs="Vanya Slops",
		feet="Merlinic Crackows",
		neck="Melic Torque",
		waist="Embla Sash",
		left_ear="Hermetic Earring",
		right_ear="Alabaster Earring",
		left_ring="Gurebu's Ring",
		right_ring="Sangoma Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},
	}

	-- Spells that require SKILL
	sets.Midcast.Enhancing.Skill = {}

	sets.Midcast.Enhancing.Others = {}

	--Used for elemental Bar Magic Spells
	sets.Midcast.Enhancing.Elemental = {}

	sets.Midcast.Phalanx = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast.Regen = set_combine(sets.Midcast.Enhancing, {
		body="Acad. Gown +3",
		back="Lugh's Cape",
		head="Arbatel Bonnet +2",
	})

	sets.Midcast.Refresh = set_combine(sets.Midcast.Enhancing, { })

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {
		ammo="Pemphredo Tathlum",
		head="Acad. Mortar. +3",
		body="Acad. Gown +3",
		hands="Acad. Bracers +2",
		legs="Arbatel Pants +2",
		feet="Acad. Loafers +2",
		neck="Mizu. Kubikazari",
		waist="Demonry Sash",
		left_ear="Hermetic Earring",
		right_ear="Calamitous Earring",
		left_ring="Sangoma Ring",
		right_ring="Levia. Ring +1",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Magic dmg. taken-10%',}},
	}

	sets.Midcast.Enfeebling.MACC = {}
	sets.Midcast.Enfeebling.Potency = {}
	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling.MACC, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast["Dispelga"] = set_combine(sets.Midcast.Enfeebling, {
		main="Daybreak",
		sub="Sors Shield",
	})

	 -- Used for Vagary (6k+ nuke no kill)
	sets.Midcast.Vagary = {
	    main="Mpaca's Staff",
		ammo="Incantor Stone",
		head="Merlinic Hood",
		body="Jhakri Robe +2",
		hands="Chironic Gloves",
		legs="Chironic Hose",
		feet="Merlinic Crackows",
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Hermetic Earring",
		right_ear="Alabaster Earring",
		left_ring="Sangoma Ring",
		right_ring="Kishar Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','"Fast Cast"+10','Magic dmg. taken-10%',}},
	}

	sets.Midcast.Nuke = {
		main={ name="Bunzi's Rod", augments={'Path: A',}},
		sub="Sors Shield",
		ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",
		body="Arbatel Gown +3",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
		neck="Mizu. Kubikazari",
		waist="Searing Sash",
		left_ear="Hermetic Earring",
		right_ear="Calamitous Earring",
		left_ring="Sangoma Ring",
		right_ring="Mephitas's Ring +1",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Magic dmg. taken-10%',}},
	}

	sets.Midcast.Nuke.Earth = set_combine(sets.Midcast.Nuke, { neck="Quanpur Necklace", })

	sets.Midcast.Burst = set_combine(sets.Midcast.Nuke, {})

	sets.Helix = set_combine(sets.Midcast.Nuke, {
		ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",
		body="Arbatel Gown +3",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
		neck="Mizu. Kubikazari",
		waist="Searing Sash",
		left_ear="Hermetic Earring",
		right_ear="Calamitous Earring",
		left_ring="Sangoma Ring",
		right_ring="Mephitas's Ring +1",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Magic dmg. taken-10%',}},
	})

	sets.Helix.Dark = set_combine(sets.Helix, {
        head="Bunzi's Hat",
        left_ring="Evanescence Ring",
    })

    sets.Helix.Light = set_combine(sets.Helix, {
        main="Daybreak",
        left_ring="Sangoma Ring"
    })

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		ammo="Incantor Stone",
		head="Arbatel Bonnet +2",
		body="Arbatel Gown +3",
		hands="Chironic Gloves",
		legs="Arbatel Pants +2",
		feet="Merlinic Crackows",
		waist="Embla Sash",
		left_ring="Defending Ring",
		right_ring="Gurebu's Ring",
		neck="Loricate Torque +1",
		left_ear="Alabaster Earring",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		head="Merlinic Hood"
	})

	sets.Midcast["Klimaform"] = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast["Impact"] = set_combine(sets.Midcast.Enfeebling, {
		body="Acad. Gown +3",	
	})

	sets.Midcast["Embrava"] = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast["Stun"] = set_combine(sets.Midcast.Enfeebling.MACC, {})

	sets.Perpetuance = { hands="Arbatel Bracers +2", }
	sets.Immanence = { hands="Arbatel Bracers +2", }
	sets.Ebullience = { head="Arbatel Bonnet +2", }
	sets.Rapture = { head="Arbatel Bonnet +2", }
	sets.Penury = { legs="Arbatel Pants +2", } -- not swapped due to duration
	sets.Parsimony = { legs="Arbatel Pants +2", }
	sets.Klimaform = { feet="Arbatel Loafers +2", }
	sets.Storms = { feet="Acad. Loafers +2", }

	sets.WS = {
		ammo="Oshasha's Treatise",
		head="Welkin Crown",
		body="Arbatel Gown +3",
		hands="Chironic Gloves",
		legs="Chironic Hose",
		feet="Merlinic Crackows",
		neck="Sibyl Scarf",
		waist="Eschan Stone",
		left_ear="Calamitous Earring",
		right_ear="Hermetic Earring",
		left_ring="Sangoma Ring",
		right_ring="Mephitas's Ring +1",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Magic dmg. taken-10%',}},
	}

	-- Set used to tag treasure hunger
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
	local equipSet = {}
	if spell.type == "WhiteMagic" and (buffactive["Light Arts"] or buffactive["Addendum: White"]) then 
		log("Grimoire Set (White)")
		equipSet = set_combine(equipSet, sets.Precast.Grimoire)
	elseif spell.type == "BlackMagic" and (buffactive["Dark Arts"] or buffactive["Addendum: Black"]) then
		log("Grimoire Set (Dark)")
		equipSet = set_combine(equipSet, sets.Precast.Grimoire)
	end
	return equipSet
end

-- Augment basic equipment sets
function midcast_custom(spell)
	local equipSet = {}

	if buffactive["Immanence"] then
		log("Immanence Set")
		equipSet = set_combine(equipSet, sets.Immanence)
	end

	if buffactive["Ebullience"] then
		log("Ebullience Set")
		equipSet = set_combine(equipSet, sets.Ebullience)
	end

	if buffactive["Rapture"] then
		log("Rapture Set")
		equipSet = set_combine(equipSet, sets.Rapture)
	end

	-- Skipping Penury due to lack of duration gear (Embrava)
	--[[
	if buffactive["Penury"] then
		log("Penury Set")
		equipSet = sets.Penury
	end
	]]--

	if buffactive["Parsimony"] then
		log("Parsimony Set") 
		equipSet = set_combine(equipSet, sets.Parsimony)
	end

	if buffactive["Perpetuance"] then
		log("Perpetuance Set")
		equipSet = set_combine(equipSet, sets.Perpetuance)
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
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind @`')
	send_command('unbind ^q')
	send_command('unbind !q')
	send_command('unbind @f10')
	send_command('unbind @f8')
	send_command('unbind !pause')
	send_command('unbind @^`')
	send_command('unbind ^backspace')
	send_command('unbind !backspace')
	send_command('unbind @backspace')
	send_command('unbind ^=')
	send_command('unbind !=')
	send_command('unbind ^\\\\')
	send_command('unbind @\\\\')
	send_command('unbind !\\\\')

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
