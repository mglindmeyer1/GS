-- Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "7"
MacroBook = "17"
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
state.WeaponMode:options('Musa','Mpaca','Akademos','Khatvanga','Unlocked','Locked')
state.WeaponMode:set('Unlocked')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')


function get_sets()

	gear.nuke_jse_back = "Lugh's Cape"
	gear.helix_jse_back = "Bookworm's Cape"

	--Set the weapon options.  This is set below in job customization section
	sets.Weapons = {}

	sets.Weapons['Musa'] ={
		main={ name="Pedagogy Staff", augments={'Path: C',}},
		sub="Enki Strap",
	}

	sets.Weapons['Mpaca'] ={
		main={ name="Mpaca's Staff", augments={'Path: A',}},
		sub="Enki Strap",
	}

	sets.Weapons['Akademos'] ={
		main="Akademos",
		sub="Niobid Strap",
	}

	sets.Weapons['Khatvanga'] ={
		main="Khatvanga",
		sub="Bloodrain Strap",
	}

	sets.Weapons['Unlocked'] ={
		main="Mpaca's Staff",
		sub="Oneiros Grip",
	}
	
	sets.Weapons.Shield ={
		main="Daybreak",
		sub="Genmei Shield",
	}

	sets.Weapons.Sleep ={
		main="Opashoro",
	}

	-- Standard idle set
	sets.Idle = {main="Mpaca's Staff",sub="Oneiros Grip",ammo="Homiliary",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear="Etiolation Earring",right_ear="Alabaster Earring",
		body="Arbatel Gown +2",hands=gear.chiron_hands_REF,left_ring="Shneddick Ring",right_ring="Murky Ring",
		back="Moonbeam Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Arbatel Loafers +2"}

	-- 'TP','PDL','ACC','DT','PDT','MEVA'
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {main="Malignance Pole",sub="Mensch Strap",ammo="Staunch Tathlum",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear="Etiolation Earring",right_ear="Alabaster Earring",
		body="Arbatel Gown +2",hands=gear.chiron_hands_REF,left_ring="Defending Ring",right_ring="Murky Ring",
		back="Moonbeam Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Arbatel Loafers +2"}
	sets.Idle.PDT = set_combine(sets.Idle.DT, {})
	sets.Idle.Resting = {main="Chatoyant Staff",sub="Oneiros Grip",ammo="Homiliary",
		head="Befouled Crown",neck="Chrys. Torque",left_ear="Etiolation Earring",right_ear="Ethereal Earring",
		body="Amalric Doublet",hands=gear.chiron_hands_REF,left_ring="Defending Ring",right_ring="Murky Ring",
		back="Umbra Cape",waist="Fucho-no-Obi",legs="Assid. Pants +1",feet=gear.chironic_refresh_feet}
	sets.Idle.MEVA = {main="Daybreak",sub="Genmei Shield",ammo="Staunch Tathlum",
		head=gear.merlinic_nuke_head,neck="Warder's Charm +1",left_ear="Etiolation Earring",right_ear="Sanare Earring",
		body=gear.merlinic_nuke_body,hands="Gende. Gages +1",left_ring="Vengeful Ring",right_ring="Purity Ring",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Merlinic Shalwar",feet="Amalric Nails"}

	-- Set is only applied when sublimation is charging
	sets.Idle.Sublimation = {
		head="Acad. Mortar. +1",
		body="Peda. Gown +3",
		waist="Embla Sash",
	}

	-- Set to swap into when player is moving
	sets.Movement = {
		feet="Arbatel Loafers +2",
		left_ring="Shneddick Ring",
	}

	-- Set to be used if you get Cursna
	sets.Cursna_Received = {
		neck="Nicander's Necklace",
		left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	-- Sets are used for when player is engaged
	sets.OffenseMode = {main="Malignance Pole",sub="Kaja Grip",ammo="Hasty Pinion +1",
		head="Jhakri Coronal +2",neck="Asperity Necklace",left_ear="Telos Earring",right_ear="Cessance Earring",
		body="Arbatel Gown +2",hands=gear.chiron_hands_DA,left_ring="Chirich Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Goading Belt",legs="Jhakri Slops +1",feet="Battlecast Gaiters"}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.PDT = {main="Malignance Pole", sub="Oneiros Grip",ammo="Staunch Tathlum",
		head="Gende. Caubeen",neck="Loricate Torque +1",left_ear="Etiolation Earring",right_ear="Alabaster Earring",
		body="Vrikodara Jupon",hands="Gende. Gages +1",left_ring="Defending Ring",right_ring="Murky Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Nyame Flanchard",feet=gear.chironic_refresh_feet}
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, { })

	-- Set to use when Dual Wielding
	sets.DualWield = {}

	-- Fast cast sets
	sets.Precast = {}

	sets.Precast.FastCast = {main="Mpaca's Staff",sub="Clerisy Strap",ammo="Incantor Stone",
		head="Amalric Coif",neck="Voltsurge Torque",left_ear="Loquacious Earring",right_ear="Malignance Earring",
		body="Pinga Tunic",hands="Gendewitha Gages",left_ring="Weatherspoon Ring",right_ring="Kishar Ring",
		back="Swith Cape",waist="Embla Sash",legs="Psycloth Lappas",feet="Regal Pumps +1"}

	sets.Precast.Enhancing = set_combine(sets.Precast.FastCast, {waist="Siegel Sash"})

	sets.Precast.Cure = set_combine(sets.Precast.FastCast, {main="Serenity",sub="Clerisy Strap",left_ear="Mendicant's Earring",back="Pahtli Cape",legs="Doyen Pants",feet="Vanya Clogs"})

	sets.Precast.Healing = set_combine(sets.Precast.FastCast, {})

	-- Swaps for Grimoire Fast Cast
	sets.Precast.Grimoire = {}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Light Arts"] = {}
	sets.JA["Penury"] = {legs="Arbatel Pants +1"}
	sets.JA["Celerity"] = {feet="Peda. Loafers"}
	sets.JA["Rapture"] = {head="Arbatel Bonnet +2"}
	sets.JA["Accession"] = {}
	sets.JA["Perpetuance"] = {hands="Arbatel Bracers +2"}
	sets.JA["Addendum: White"] = {}

	sets.JA["Dark Arts"] = {}
	sets.JA["Parsimony"] = {legs="Arbatel Pants +1"}
	sets.JA["Alacrity"] = {feet="Peda. Loafers"}
	sets.JA["Ebullience"] = {head="Arbatel Bonnet +2"}
	sets.JA["Manifestation"] = {}
	sets.JA["Focalization"] = {}
	sets.JA["Immanence"] = {hands="Arbatel Bracers +2"}
	sets.JA["Addendum: Black"] = {}

	sets.JA["Sublimation"] = {head="Acad. Mortar. +1",body="Peda. Gown +3",waist="Embla Sash"}
	sets.JA["Tabula Rasa"] = {legs="Peda. Pants +1"}
	sets.JA["Enlightenment"] = {body="Peda. Gown +3"}
	sets.JA["Modus Veritas"] = {}
	sets.JA["Libra"] = {}
	sets.JA["Caper Emissarius"] = {}

	sets.JA["Convert"] = {}

	-- ===================================================================================================================
	--		sets.midcast
	-- ===================================================================================================================

	-- Base set for midcast (FastRecast set)
	sets.Midcast = {main="Mpaca's Staff",sub="Clerisy Strap",ammo="Incantor Stone",
		head="Amalric Coif",neck="Voltsurge Torque",left_ear="Loquacious Earring",right_ear="Malignance Earring",
		body="Pinga Tunic",hands="Gendewitha Gages",left_ring="Weatherspoon Ring",right_ring="Kishar Ring",
		back="Swith Cape",waist="Witful Belt",legs="Psycloth Lappas",feet="Regal Pumps +1"}

	-- Cure Set
	sets.Midcast.Cure = {main="Daybreak",sub="Culminus",ammo="Staunch Tathlum",
		head="Gende. Caubeen",neck="Incanter's Torque",left_ear="Mendicant's Earring",right_ear="Malignance Earring",
		body="Kaykaus Bliaut",hands="Chironic Gloves",left_ring="Sirona's Ring",right_ring="Lebeche Ring",
		back="Tempered Cape",waist="Austerity Belt",legs="Psycloth Lappas",feet="Vanya Clogs"}

	sets.Midcast.LightWeatherCure = {main="Chatoyant Staff",sub="Wizzan Grip",ammo="Staunch Tathlum",
		head="Gende. Caubeen",neck="Incanter's Torque",left_ear="Mendicant's Earring",right_ear="Malignance Earring",
		body="Kaykaus Bliaut",hands="Telchine Gloves",left_ring="Sirona's Ring",right_ring="Lebeche Ring",
		back="Twilight Cape",waist="Hachirin-no-Obi",legs="Psycloth Lappas",feet="Vanya Clogs"}

	sets.Midcast.Curaga = sets.Midcast.Cure

	-- Cursna Gear
	sets.Midcast.Cursna = {main="Grioavolr",sub="Clemency Grip",ammo="Hasty Pinion +1",
		head="Amalric Coif",neck="Debilis Medallion",left_ear="Meili Earring",right_ear="Malignance Earring",
		body="Pinga Tunic",hands="Hieros Mittens",left_ring="Haoma's Ring",right_ring="Menelaus's Ring",
		back="Oretan. Cape +1",waist="Witful Belt",legs="Psycloth Lappas",feet="Vanya Clogs"}

	-- Enhancing Skill
	sets.Midcast.Enhancing = {main="Pedagogy Staff",sub="Clerisy Strap",ammo="Savant's Treatise",
		head="Telchine Cap",neck="Incanter's Torque",left_ear="Andoaa Earring",right_ear="Gifted Earring",
		body="Peda. Gown +3",hands="Telchine Gloves",left_ring="Stikini Ring",right_ring="Stikini Ring",
		back="Perimede Cape",waist="Embla Sash",legs="Telchine Braconi",feet="Telchine Pigaches"}

	-- Spells that require SKILL
	sets.Midcast.Enhancing.Skill = {}

	sets.Midcast.Enhancing.Others = {}

	-- Used for elemental Bar Magic Spells
	sets.Midcast.Enhancing.Elemental = set_combine(sets.Precast.FastCast, {legs="Shedir Seraweels"})

	sets.Midcast.Phalanx = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast.Regen = set_combine(sets.Midcast.Enhancing, {
		head="Arbatel Bonnet +2",
		back="Bookworm's Cape",
	})

	sets.Midcast.Refresh = set_combine(sets.Midcast.Enhancing, { head="Amalric Coif" })

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {main="Grioavolr",sub="Mephitas Grip",ammo="Pemphredo Tathlum",
		head="Befouled Crown",neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Shango Robe",hands="Arbatel Bracers +2",left_ring="Stikini Ring",right_ring="Stikini Ring",
		back=gear.nuke_jse_back,waist="Rumination Sash",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast.Enfeebling.MACC = {main="Grioavolr",sub="Mephitas Grip",ammo="Pemphredo Tathlum",
		head="Befouled Crown",neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Shango Robe",hands="Arbatel Bracers +2",left_ring="Stikini Ring",right_ring="Kishar Ring",
		back=gear.nuke_jse_back,waist="Rumination Sash",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast.Enfeebling.Potency = {}
	sets.Midcast.ElementalEnfeeble = set_combine(sets.Midcast.Enfeebling, {head="Amalric Coif",right_ear="Malignance Earring",back=gear.nuke_jse_back})
	sets.Midcast.IntEnfeebles = set_combine(sets.Midcast.Enfeebling, {head="Amalric Coif",left_ear="Malignance Earring",back=gear.nuke_jse_back,waist="Acuity Belt +1"})
	sets.Midcast.MndEnfeebles = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Dark = {main="Rubicundity",sub="Culminus",ammo="Pemphredo Tathlum",
		head="Arbatel Bonnet +2",neck="Erra Pendant",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Shango Robe",hands="Arbatel Bracers +2",left_ring="Stikini Ring",right_ring="Stikini Ring",
		back=gear.nuke_jse_back,waist="Refoccilation Stone",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Dark, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Dark, {})

	sets.Midcast.Kaustra = {main="Mpaca's Staff",sub="Enki Strap",ammo="Pemphredo Tathlum",
		head="Pixie Hairpin +1",neck="Saevus Pendant +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Arbatel Gown +2",hands="Arbatel Bracers +2",left_ring="Freke Ring",right_ring="Archon Ring",
		back=gear.nuke_jse_back,waist="Refoccilation Stone",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast.Drain = {main="Rubicundity",sub="Culminus",ammo="Pemphredo Tathlum",
		head="Pixie Hairpin +1",neck="Erra Pendant",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Shango Robe",hands="Arbatel Bracers +2",left_ring="Evanescence Ring",right_ring="Kishar Ring",
		back=gear.nuke_jse_back,waist="Fucho-no-Obi",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast.Aspir = sets.Midcast.Drain

	sets.Midcast["Dispelga"] = set_combine(sets.Midcast.Enfeebling, {
		main="Daybreak",
		sub="Culminus",
	})

	-- Used for Vagary / 9k Nuke
	sets.Midcast.Vagary = {main="Bunzi's Rod",sub="Culminus",ammo="Pemphredo Tathlum",
		head="Arbatel Bonnet +2",neck="Saevus Pendant +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Peda. Gown +3",hands="Mallquis Cuffs +2",left_ring="Shiva Ring +1",right_ring="Freke Ring",
		back="Swith Cape +1",waist="Witful Belt",legs="Psycloth Lappas",feet="Regal Pumps +1"}

	sets.Midcast.Nuke = {main="Bunzi's Rod",sub="Culminus",ammo="Ghastly Tathlum +1",
		head="Arbatel Bonnet +2",neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Arbatel Gown +2",hands="Arbatel Bracers +2",left_ring="Metamorph Ring +1",right_ring="Shiva Ring +1",
		back=gear.nuke_jse_back,waist="Skrymir Cord",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast.Nuke.Earth = set_combine(sets.Midcast.Nuke, { neck="Quanpur Necklace", })

	sets.Midcast.Burst = {main="Bunzi's Rod",sub="Culminus",ammo="Ghastly Tathlum +1",
		head="Agwu's Cap",neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Arbatel Gown +2",hands="Agwu's Gages",left_ring="Shiva Ring +1",right_ring="Mujin Band",
		back=gear.nuke_jse_back,waist="Hachirin-no-Obi",legs="Agwu's Slops",feet="Arbatel Loafers +2"}

	sets.Helix = {main="Bunzi's Rod",sub="Culminus",ammo="Ghastly Tathlum +1",
		head="Arbatel Bonnet +2",neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Arbatel Gown +2",hands="Agwu's Gages",left_ring="Metamorph Ring +1",right_ring="Shiva Ring +1",
		back=gear.nuke_jse_back,waist="Refoccilation Stone",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Helix.Dark = set_combine(sets.Helix, {
		head="Pixie Hairpin +1",
		right_ring="Archon Ring",
	})

	sets.Helix.Light = set_combine(sets.Helix, {
		main="Daybreak",
		left_ring="Weatherspoon Ring",
	})

	sets.HelixBurst = {main="Akademos",sub="Niobid Strap",ammo="Ghastly Tathlum +1",
		head="Agwu's Cap",neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Arbatel Gown +2",hands="Arbatel Bracers +2",left_ring="Locus Ring",right_ring="Mujin Band",
		back=gear.nuke_jse_back,waist="Refoccilation Stone",legs="Merlinic Shalwar",feet="Arbatel Loafers +2"}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		neck="Nodens Gorget",
		right_ear="Earthcry Earring",
		waist="Siegel Sash",
		legs="Shedir Seraweels",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		main="Vadose Rod",
		sub="Genmei Shield",
		head="Amalric Coif",
		hands="Regal Cuffs",
		waist="Emphatikos Rope",
		legs="Shedir Seraweels",
	})

	sets.Midcast["Klimaform"] = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast["Impact"] = {main="Daybreak",sub="Culminus",ammo="Pemphredo Tathlum",
		head=empty,neck="Argute Stole +1",left_ear="Malignance Earring",right_ear="Arbatel Earring +1",
		body="Twilight Cloak",hands="Arbatel Bracers +2",left_ring="Metamor. Ring +1",right_ring="Stikini Ring",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Arbatel Pants +2",feet="Arbatel Loafers +2"}

	sets.Midcast["Embrava"] = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast["Stun"] = {main="Mpaca's Staff",sub="Clerisy Strap",ammo="Hasty Pinion +1",
		head="Amalric Coif",neck="Voltsurge Torque",left_ear="Loquacious Earring",right_ear="Malignance Earring",
		body="Pinga Tunic",hands="Arbatel Bracers +2",left_ring="Stikini Ring",right_ring="Stikini Ring",
		back=gear.nuke_jse_back,waist="Embla Sash",legs="Psycloth Lappas",feet="Arbatel Loafers +2"}

	sets.Perpetuance = { hands="Arbatel Bracers +2" }
	sets.Immanence = { hands="Arbatel Bracers +2" }
	sets.Ebullience = { head="Arbatel Bonnet +2" }
	sets.Rapture = { head="Arbatel Bonnet +2" }
	sets.Penury = { legs="Arbatel Pants +1" }
	sets.Parsimony = { legs="Arbatel Pants +1" }
	sets.Klimaform = { feet="Arbatel Loafers +2" }
	sets.Storms = { feet="Peda. Loafers" }

	sets.WS = {ammo="Strobilus",
		head="Pixie Hairpin +1",neck="Sanctity Necklace",left_ear="Halasz Earring",right_ear="Etiolation Earring",
		body="Amalric Doublet",hands="Arbatel Bracers +2",left_ring="Mephitas's Ring",right_ring="Sangoma Ring",
		back="Pahtli Cape",waist="Shinjutsu-no-Obi",legs="Psycloth Lappas",feet="Amalric Nails"}

	sets.WS['Myrkr'] = {ammo="Strobilus",
		head="Pixie Hairpin +1",neck="Sanctity Necklace",left_ear="Halasz Earring",right_ear="Etiolation Earring",
		body="Amalric Doublet",hands="Arbatel Bracers +2",left_ring="Mephitas's Ring",right_ring="Sangoma Ring",
		back="Pahtli Cape",waist="Shinjutsu-no-Obi",legs="Psycloth Lappas",feet="Amalric Nails"}

	-- Set used to tag treasure hunter
	sets.TreasureHunter = {
		ammo="Per. Lucky Egg",
		head="Volte Cap",
		legs="Volte Hose",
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