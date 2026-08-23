-- Turin

-- Load and initialize the include file.
include('Mirdain-Include')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "13"
MacroBook = "13"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- Set to true to run organizer on job changes
Organizer = false

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assign equipsets for them
state.OffenseMode:options('DT','TP','PDL','MEVA','ACC','SB','CRIT') -- ACC effects WS and TP modes
state.OffenseMode:set('DT')

--Modes for specific to Dragoon
state.WeaponMode:options('Trishula','Savage Blade','Shining One','Unlocked')
state.WeaponMode:set('Trishula')

-- Initialize Player
jobsetup(LockStylePallet,MacroBook,MacroSet)

send_command('bind ^` input /ja "Hasso" <me>')
send_command('bind !` input /ja "Seigan" <me>')
send_command('bind ^f11 gs c cycle MagicalDefenseMode')
send_command('bind @f7 gs c toggle AutoJumpMode')
send_command('bind @` gs c cycle SkillchainMode')

function get_sets()

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Trishula'] = {main="Trishula",sub="Utu Grip"}

	sets.Weapons['Shining One'] = {
		main="Shining One",
		sub="Utu Grip",
	}

	sets.Weapons['Savage Blade'] = {
		main="Naegling",
	}

	-- This stops GS from chaning weapons (Abyssea Proc etc)
	sets.Weapons['Unlocked'] ={}

	sets.Weapons.Shield = {}

	-- Standard Idle set
	sets.Idle = {ammo="Staunch Tathlum +1",
		head="Loess Barbuta +1",neck="Loricate Torque +1",left_ear="Genmei Earring",right_ear="Ethereal Earring",
		body="Tartarus Platemail",hands="Sulev. Gauntlets +2",left_ring="Defending Ring",right_ring="Dark Ring",
		back="Shadow Mantle",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Amm Greaves"}

	sets.Idle.Pet = set_combine(sets.Idle, {
		head="Peltast's Mezail +3",
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},

	})
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})
	sets.Idle.Resting = set_combine(sets.Idle, {})
	
	sets.Movement = {
		legs={ name="Carmine Cuisses +1", augments={'HP+80','STR+12','INT+12',}},
	}

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.OffenseMode = {ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",neck="Shulmanu Collar",left_ear="Brutal Earring",right_ear="Sherida Earring",
		body=gear.valorous_wsd_body,hands=gear.valorous_acc_hands,left_ring="Petrov Ring",right_ring="Niqmaddu Ring",
		back="Brigantia's Mantle",waist="Ioskeha Belt",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}
	--Base TP set to build off
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		head="Hjarrandi Helm",
		hands="Pel. Vambraces +3",
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
		feet="Pelt. Schyn. +3",
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},
	})
	
	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {
	    head={ name="Gleti's Mask", augments={'Path: A',}},
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		hands={ name="Gleti's Gauntlets", augments={'Path: A',}},
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
		feet={ name="Gleti's Boots", augments={'Path: A',}},
	})

	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
	    head={ name="Gleti's Mask", augments={'Path: A',}},
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		hands={ name="Gleti's Gauntlets", augments={'Path: A',}},
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
		feet={ name="Gleti's Boots", augments={'Path: A',}},
	})

	-- With 29 Auspice 70 Subtle Blow
	sets.OffenseMode.SB =  set_combine(sets.OffenseMode, {
		left_ear="Sherida Earring", -- SB II 5
		body="Dagon Breast.", -- SB II 10
		left_ring="Niqmaddu Ring", -- SB 5
		legs={ name="Gleti's Breeches", augments={'Path: A',}}, -- SB 15
		right_ear="Pel. Earring +1", -- SB 6
	})

	sets.OffenseMode.ACC = {ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",neck="Shulmanu Collar",left_ear="Mache Earring +1",right_ear="Telos Earring",
		body=gear.valorous_wsd_body,hands=gear.valorous_acc_hands,left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back="Brigantia's Mantle",waist="Ioskeha Belt",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}

	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Peltast's Mezail +3",
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		hands="Pel. Vambraces +3",
		legs="Pelt. Cuissots +3",
		feet="Pelt. Schyn. +3",
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Sherida Earring",
		right_ear="Pel. Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Moonlight Ring",
		back={ name="Brigantia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
	})
  
	sets.DualWield = {}

	sets.Precast = {}

	-- Used for Magic Spells (Fast Cast)
	sets.Precast.FastCast = {ammo="Impatiens",
		head="Carmine Mask +1",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",
		body=gear.taeon_pet_body,hands="Leyline Gloves",left_ring="Lebeche Ring",right_ring="Prolix Ring",
		back="Moonlight Cape",waist="Flume Belt +1",legs="Founder's Hose",feet="Carmine Greaves +1"}
		
	sets.Enmity = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {ammo="Staunch Tathlum +1",
		head="Carmine Mask +1",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",
		body=gear.taeon_pet_body,hands="Leyline Gloves",left_ring="Lebeche Ring",right_ring="Prolix Ring",
		back="Moonlight Cape",waist="Tempus Fugit",legs="Founder's Hose",feet="Carmine Greaves +1"}
	sets.Midcast.Enhancing = set_combine(sets.Idle, {})
	sets.Midcast.Enfeebling = set_combine(sets.Idle, {})
	
	--Job Abilities
	sets.JA = {}
	sets.JA["Berserk"] = {}
	sets.JA["Warcry"] = {}
	sets.JA["Defender"] = {}
	sets.JA["Aggressor"] = {}
	sets.JA["Provoke"] = sets.Precast.Enmity
	sets.JA["Third Eye"] = {}
	sets.JA["Meditate"] = {}
	sets.JA["Warding Circle"] = {}
	sets.JA["Hasso"] = {}
	sets.JA["Seigan"] = {}
	sets.JA['Call Wyvern'] = {
		body={ name="Ptero. Mail +3", augments={'Enhances "Spirit Surge" effect',}},
	}
	sets.JA['Spirit Surge'] = {
		body={ name="Ptero. Mail +3", augments={'Enhances "Spirit Surge" effect',}},
		--legs="Vishap Brais +3",
		--feet={ name="Ptero. Greaves +3", augments={'Enhances "Empathy" effect',}},
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},
	}
	sets.JA['Ancient Circle'] = {} --legs="Vishap Brais +3"
	sets.JA['Spirit Link'] = {
		--head="Vishap Armet +3",
		hands="Pel. Vambraces +3",
		--feet={ name="Ptero. Greaves +3", augments={'Enhances "Empathy" effect',}},
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},
	}

	sets.Jump = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Hjarrandi Helm",
		body="Hjarrandi Breast.",
		hands="Flam. Manopolas +2",
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
		feet="Flam. Gambieras +2",
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Reiki Yotai",
		left_ear="Sherida Earring",
		right_ear="Telos Earring",
		left_ring="Crepuscular Ring",
		right_ring="Moonlight Ring",
		back={ name="Brigantia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
	}

	sets.JA['Jump'] = {ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",neck="Ganesha's Mala",left_ear="Brutal Earring",right_ear="Sherida Earring",
		body=gear.valorous_wsd_body,hands=gear.valorous_acc_hands,left_ring="Petrov Ring",right_ring="Niqmaddu Ring",
		back="Brigantia's Mantle",waist="Windbuffet Belt +1",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}

	sets.JA['High Jump'] = set_combine(sets.Jump, {})

	sets.JA['Spirit Jump'] = set_combine(sets.Jump, {
		legs="Pelt. Cuissots +3",
		feet="Pelt. Schyn. +3",
	})

	sets.JA['Soul Jump'] = set_combine(sets.Jump, {
		legs="Pelt. Cuissots +3",
	})
	
	sets.JA['Super Jump'] = set_combine(sets.Jump, {
	})
	
	sets.JA['Angon'] = {ammo="Angon"}
		-- Wyvern Ability Gear Sets Below
	sets.Pet_Midcast = {}

	sets.Pet_Midcast['Steady Wing'] = {}

	sets.Pet_Midcast['Smiting Breath'] = {
		--head={ name="Ptero. Armet +3", augments={'Enhances "Deep Breathing" effect',}},
    	neck={ name="Dgn. Collar +2", augments={'Path: A',}},
	}

	sets.Pet_Midcast['Restoring Breath'] = {
		--head={ name="Ptero. Armet +3", augments={'Enhances "Deep Breathing" effect',}},
    	--legs="Vishap Brais +3",
    	--feet={ name="Ptero. Greaves +3", augments={'Enhances "Empathy" effect',}},
    	neck={ name="Dgn. Collar +2", augments={'Path: A',}},
	}

	sets.Pet_Midcast.Breath = {
		--head={ name="Ptero. Armet +3", augments={'Enhances "Deep Breathing" effect',}},
    	neck={ name="Dgn. Collar +2", augments={'Path: A',}},
	}

	sets.Pet_Midcast['Flame Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Frost Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Sand Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Gust Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Hydro Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Lightning Breath'] = sets.Pet_Midcast.Breath
	 
	-- Used to Tag TH on a mob (TH4 is max in gear non-THF)
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
	--WS Sets
	sets.WS = {ammo="Knobkierrie",
		head="Flam. Zucchetto +2",neck="Fotia Gorget",left_ear="Moonshade Earring",right_ear="Sherida Earring",
		body=gear.valorous_wsd_body,hands="Sulev. Gauntlets +2",left_ring="Regal Ring",right_ring="Niqmaddu Ring",
		back="Brigantia's Mantle",waist="Fotia Belt",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}

	sets.WS.ACC = set_combine(sets.precast.WS, {neck="Shulmanu Collar"})

	sets.WS.PDL = set_combine(sets.WS, {
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		hands={ name="Gleti's Gauntlets", augments={'Path: A',}},
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
	})

	sets.WS.WSD = set_combine(sets.WS, {
		right_ear="Thrud Earring",
		hands={ name="Ptero. Fin. G. +3", augments={'Enhances "Angon" effect',}},
	})

	sets.WS.CRIT = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Gleti's Mask", augments={'Path: A',}},
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		hands={ name="Gleti's Gauntlets", augments={'Path: A',}},
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
		feet={ name="Gleti's Boots", augments={'Path: A',}},
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		right_ear="Pel. Earring +1",
		left_ring="Lehko's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Brigantia's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
	}

	-- Impulse Drive
	sets.WS['Impulse Drive'] = set_combine(sets.WS.CRIT, {
		ammo="Knobkierrie",
		head="Peltast's Mezail +3",
		right_ear="Thrud Earring",
		left_ring="Sroda Ring",
		hands={ name="Ptero. Fin. G. +3", augments={'Enhances "Angon" effect',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	})
	sets.WS['Impulse Drive']['PDL'] = set_combine(sets.WS.CRIT, {
		ammo="Knobkierrie",
		head="Peltast's Mezail +3",
		left_ring="Sroda Ring",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	})

	-- Savage Blade
	sets.WS['Savage Blade'] = set_combine(sets.WS.WSD, {})
	sets.WS['Savage Blade']['PDL'] = set_combine(sets.WS.WSD, {
		right_ear="Pel. Earring +1",
		body="Pelt. Plackart +3",
		right_ring="Epaminondas's Ring",
	})

	-- Geirskogul
	sets.WS['Geirskogul'] = set_combine(sets.WS, {
		neck="Fotia Gorget",
		left_ear="Sherida Earring",
		left_ring="Regal Ring",
	})
	sets.WS['Geirskogul']['PDL'] = set_combine(sets.WS, {
		left_ring="Epaminondas's Ring",
		left_ear="Pel. Earring +1",
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		waist="Fotia Belt",
	})

	-- Drakesbane
	sets.WS['Drakesbane'] = set_combine(sets.precast.WS, {})
	sets.WS['Drakesbane']['PDL'] = set_combine(sets.WS, {
		ammo="Crepuscular Pebble",
		head={ name="Gleti's Mask", augments={'Path: A',}},
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		hands={ name="Gleti's Gauntlets", augments={'Path: A',}},
		legs="Pelt. Cuissots +3",
		feet={ name="Gleti's Boots", augments={'Path: A',}},
		left_ring="Lehko's Ring",
		left_ear="Thrud Earring",
	})

	-- Camlann's Torment
	sets.WS["Camlann's Torment"] = set_combine(sets.WS, {
		waist="Fotia Belt",
	})
	sets.WS["Camlann's Torment"]['PDL'] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		body={ name="Gleti's Cuirass", augments={'Path: A',}},
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
	})

	-- Stardiver
	sets.WS['Stardiver'] = set_combine(sets.precast.WS, {})
	sets.WS['Stardiver']['PDL'] = set_combine(sets.WS.CRIT, {
		neck={ name="Dgn. Collar +2", augments={'Path: A',}},
		left_ring="Sroda Ring",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
	})

	sets.WS['Sonic Thrust'] = sets.WS.CRIT
	sets.WS['Raiden Thrust'] = sets.WS.WSD
	sets.WS['Thunder Thrust'] = sets.WS.WSD
	sets.WS['Leg Sweep'] = sets.WS.WSD
	sets.WS['Diarmuid'] = sets.WS.WSD
	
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
--Function is called when a lua is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind ^f11')
	send_command('unbind @f7')
	send_command('unbind @`')

end

--Function used to automate Job Ability use
function check_buff_JA()
	buff = 'None'
	local ja_recasts = windower.ffxi.get_ability_recasts()

	if player.sub_job == 'SAM' and player.sub_job_level == 49 then
		if not buffactive['Hasso'] and not buffactive['Seigan'] and ja_recasts[138] == 0 then
			buff = "Hasso"
		elseif not buffactive['Meditate'] and ja_recasts[134] == 0 then
			buff = "Meditate"
		end
	end

	if player.sub_job == 'WAR' and player.sub_job_level == 49 then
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
	--local sp_recasts = windower.ffxi.get_spell_recasts()
	return buff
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