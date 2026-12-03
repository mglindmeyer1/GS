-- Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "26"
MacroBook = "9"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Grape Daifuku +1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- Set to true to run organizer on job changes
Organizer = false

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assign equipsets for them
state.OffenseMode:options('DT','TP','PDL','ACC','SB') -- ACC effects WS and TP modes
state.OffenseMode:set('DT')

--Weapon Modes
state.WeaponMode:options('Scythe','Great Sword','Sword','Club','Axe')
state.WeaponMode:set('Scythe')

-- Initialize Player
jobsetup(LockStylePallet,MacroBook,MacroSet)

-- Additional local binds
send_command('bind ^` input /ja "Hasso" <me>')
send_command('bind !` input /ja "Seigan" <me>')
send_command('bind @` gs c cycle SkillchainMode')

function get_sets()

	gear = gear or {}
	gear.da_jse_back = { name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
	gear.wsd_jse_back = { name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon Skill Damage +10%',}}
	gear.wsdv_jse_back = { name="Ankou's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','Weapon Skill Damage +10%',}}

	sets.Weapons = {}

	sets.Weapons['Scythe'] = {
		main="Apocalypse",
		sub="Utu Grip",
	}

	sets.Weapons['Great Sword'] = {
		main="Agwu's Claymore",
		sub="Utu Grip",
	}

	sets.Weapons['Sword'] = {
		main="Naegling",
		sub="Blurred Shield +1",
	}

	sets.Weapons['Club'] = {
		main="Loxotic Mace +1",
		sub="Blurred Shield +1",
	}

	sets.Weapons['Axe'] = {
		main="Lycurgos",
		sub="Utu Grip",
	}

	sets.Weapons.Shield = {
		sub="Blurred Shield +1",
	}

	sets.Idle = {
		ammo="Staunch Tathlum",
		head="Hjarrandi Helm",
		neck="Loricate Torque +1",
		left_ear="Etiolation Earring",
		right_ear="Ethereal Earring",
		body="Hjarrandi Breast.",
		hands="Nyame Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Carmine Cuisses +1",
		feet="Nyame Sollerets",
	}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {
		ammo="Staunch Tathlum",
		head="Nyame Helm",
		neck="Loricate Torque +1",
		left_ear="Etiolation Earring",
		right_ear="Ethereal Earring",
		body="Sakpata's Plate",
		hands="Nyame Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Carmine Cuisses +1",
		feet="Nyame Sollerets",
	}
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.Resting = set_combine(sets.Idle, {})
	sets.Idle.MEVA = {
		ammo="Staunch Tathlum +1",
		head="Loess Barbuta +1",
		neck="Warder's Charm +1",
		left_ear="Genmei Earring",
		right_ear="Ethereal Earring",
		body="Tartarus Platemail",
		hands="Sulev. Gauntlets +2",
		left_ring="Gelatinous Ring +1",
		right_ring="Moonlight Ring",
		back="Moonlight Cape",
		waist="Flume Belt +1",
		legs="Sulev. Cuisses +2",
		feet="Amm Greaves",
	}
	
	sets.Movement = {
		legs="Carmine Cuisses +1",
	}

	sets.Cursna_Received = {
		neck="Nicander's Necklace",
		left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.Subtle_Blow = {
		body="Dagon Breast.",
		feet="Sakpata's Leggings",
		hands="Sakpata's Gauntlets",
		right_ring="Niqmaddu Ring",
	}

	sets.Max_HP = {
		ammo="Egoist's Tathlum",
		head="Ratri Sallet",
		neck="Dualism Collar +1",
		left_ear="Tuisto Earring",
		right_ear="Odnowa Earring +1",
		body="Heath. Cuirass +2",
		hands="Ratri Gadlings",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",
		waist="Oneiros Belt",
		legs="Ratri Cuisses",
		feet="Ratri Sollerets",
	}

	sets.OffenseMode = {
		ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",
		neck="Abyssal Beads +1",
		left_ear="Dedition Earring",
		right_ear="Cessance Earring",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Niqmaddu Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
	}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.DT = {
		ammo="Aurgelmir Orb",
		head="Hjarrandi Helm",
		neck="Abyssal Beads +1",
		left_ear="Odnowa Earring +1",
		right_ear="Telos Earring",
		body="Hjarrandi Breast.",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Chirich Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Ig. Flanchard +3",
		feet="Sakpata's Leggings",
	}
	
	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.ACC = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		neck="Abyssal Beads +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Chirich Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Flamma Dirs +2",
		feet="Flam. Gambieras +2",
	}
	
	sets.OffenseMode.PDT = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow)

	sets.DualWield = {}

	sets.Precast = {}

	sets.Precast.FastCast = {
		ammo="Sapience Orb",
		head="Carmine Mask",
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		body="Odyss. Chestplate",
		hands="Leyline Gloves",
		left_ring="Weatherspoon Ring",
		right_ring="Kishar Ring",
		back="Moonlight Cape",
		waist="Flume Belt +1",
		legs="Eschite Cuisses",
		feet="Carmine Greaves",
	}
		
	sets.Enmity = {}

	sets.Midcast = {
		ammo="Staunch Tathlum",
		head="Carmine Mask",
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		body="Odyss. Chestplate",
		hands="Leyline Gloves",
		left_ring="Weatherspoon Ring",
		right_ring="Kishar Ring",
		back="Moonlight Cape",
		waist="Tempus Fugit",
		legs="Eschite Cuisses",
		feet="Carmine Greaves",
	}
	
	sets.Midcast.SIRD = set_combine(sets.Midcast, {})
	sets.Midcast.Enhancing = set_combine(sets.Midcast, {})

	sets.Midcast.Enfeebling = {
		ammo="Pemphredo Tathlum",
		head="Carmine Mask",
		neck="Erra Pendant",
		left_ear="Digni. Earring",
		right_ear="Malignance Earring",
		body="Ig. Cuirass +4",
		hands="Flam. Manopolas +2",
		left_ring="Stikini Ring",
		right_ring="Stikini Ring",
		back="Toro Cape",
		waist="Eschan Stone",
		legs="Flamma Dirs +2",
		feet="Heath. Sollerets +2",
	}
	sets.Midcast.Enfeebling.MACC = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Potency = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Duration = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Drain = {
		ammo="Pemphredo Tathlum",
		head="Heath. Burgeon. +2",
		neck="Erra Pendant",
		left_ear="Digni. Earring",
		right_ear="Malignance Earring",
		body="Carmine Scale Mail",
		hands="Fall. Fin. Gaunt. +3",
		left_ring="Evanescence Ring",
		right_ring="Archon Ring",
		back="Niht Mantle",
		waist="Eschan Stone",
		legs="Heathen's Flanchard +2",
		feet="Ratri Sollerets",
	}
	sets.Midcast.Enfeebling.Aspir = sets.Midcast.Enfeebling.Drain

	sets.Midcast.Dark = {
		ammo="Pemphredo Tathlum",
		head="Heath. Burgeon. +2",
		neck="Erra Pendant",
		left_ear="Digni. Earring",
		right_ear="Malignance Earring",
		body="Carmine Scale Mail",
		hands="Fall. Fin. Gaunt. +3",
		left_ring="Stikini Ring",
		right_ring="Stikini Ring",
		back="Niht Mantle",
		waist="Eschan Stone",
		legs="Heathen's Flanchard +2",
		feet="Ratri Sollerets",
	}
	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Dark, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Dark, {back="Ankou's Mantle"})
	sets.Midcast.Dark.Enhancing = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast['Dread Spikes'] = set_combine(sets.Midcast.Dark, 
	{head="Ratri Sallet",neck="Dualism Collar +1", ammo="Egoist's Tathlum",ear1="Tuisto Earring",ear2="Odnowa Earring +1",
	body="Heath. Cuirass +2",hands="Ratri Gadlings",ring1="Moonlight Ring", ring2="Gelatinous Ring +1",
	waist="Oneiros Belt",legs="Ratri Cuisses", back="Moonbeam Cape"})
	
	sets.Midcast['Stun'] = {
		ammo="Pemphredo Tathlum",
		head="Carmine Mask",
		neck="Erra Pendant",
		left_ear="Digni. Earring",
		right_ear="Malignance Earring",
		body="Flamma Korazin +2",
		hands="Flam. Manopolas +2",
		left_ring="Stikini Ring",
		right_ring="Stikini Ring",
		back="Toro Cape",
		waist="Eschan Stone",
		legs="Eschite Cuisses",
		feet="Flam. Gambieras +2",
	}
	
	sets.DrainWeapon = {main="Misanthropy",sub="Niobid Strap"}
	
	sets.Self_Healing = {neck="Phalaina Locket",hands="Buremte Gloves",right_ring="Kunaji Ring",waist="Gishdubar Sash"}
	sets.Cure_Received = {neck="Phalaina Locket",hands="Buremte Gloves",right_ring="Kunaji Ring",waist="Gishdubar Sash"}
	sets.Self_Refresh = {waist="Gishdubar Sash"}

	sets.JA = {}
	sets.JA["Provoke"] = sets.Precast.Enmity
	sets.JA["Blood Weapon"] = {}
	sets.JA["Souleater"] = {}
	sets.JA["Arcane Circle"] = {}
	sets.JA["Weapon Bash"] = {}
	sets.JA["Nether Void"] = {}
	sets.JA["Arcane Crest"] = {}
	sets.JA["Scarlet Delirium"] = {}
	sets.JA["Soul Enslavement"] = {}
	sets.JA["Consume Mana"] = {}
	
	sets.JA['Diabolic Eye'] = {}
	sets.JA['Dark Seal'] = {}
	sets.JA['Last Resort'] = {back="Ankou's Mantle"}

	sets.WS = {
		ammo="Knobkierrie",
		head="Heath. Burgeon. +2",
		neck="Abyssal Beads +1",
		left_ear="Lugra Earring +1",
		right_ear="Moonshade Earring",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		left_ring="Sroda Ring",
		right_ring="Niqmaddu Ring",
		back=gear.wsd_jse_back,
		waist="Fotia Belt",
		legs="Sulev. Cuisses +2",
		feet="Nyame Sollerets",
	}

	sets.WS.ACC = set_combine(sets.WS, {neck="Combatant's Torque"})
	sets.WS.PDL = set_combine(sets.WS, {})
	sets.WS.WSD = set_combine(sets.WS, {})
	sets.WS.CRIT = set_combine(sets.WS, {})
	sets.WS.Multi_Hit = set_combine(sets.WS, {})
	sets.WS.SB = sets.Subtle_Blow

	sets.WS['Catastrophe'] = set_combine(sets.WS, {
		head="Heath. Burgeon. +2",
		right_ear="Thrud Earring",
		body="Ignominy Cuirass +4",
		hands="Ratri Gadlings",
		left_ring="Epaminondas's Ring",
		waist="Sailfi Belt +1",
		legs="Fall. Flanchard +4",
		feet="Nyame Sollerets",
	})

	sets.WS['Origin'] = set_combine(sets.WS, {})

	sets.WS['Entropy'] = set_combine(sets.WS['Catastrophe'], {
		ammo="Seething Bomblet",
		right_ear="Malignance Earring",
	})

	sets.WS['Quietus'] = sets.WS['Catastrophe']

	sets.WS['Cross Reaper'] = sets.WS['Catastrophe']

	sets.WS['Insurgency'] = set_combine(sets.WS['Catastrophe'], {
		legs="Ratri Cuisses",
		feet="Sakpata's Leggings",
	})

	sets.WS['Torcleaver'] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		body="Ignominy Cuirass +4",
		left_ring="Epaminondas's Ring",
		waist="Sailfi Belt +1",
		legs="Fall. Flanchard +4",
		feet="Nyame Sollerets",
		back=gear.wsdv_jse_back,
	})

	sets.WS['Fimbulvetr'] = set_combine(sets.WS, {})
	sets.WS['Scourge'] = set_combine(sets.WS, {})

	sets.WS['Resolution'] = set_combine(sets.WS, {
		right_ear="Thrud Earring",
		head="Heath. Burgeon. +2",
		legs="Ig. Flanchard +3",
		back=gear.da_jse_back,
	})
	
	sets.WS['Upheaval'] = set_combine(sets.WS, {
		right_ear="Thrud Earring",
		head="Heath. Burgeon. +2",
		legs="Ig. Flanchard +3",
		back=gear.wsdv_jse_back,
	})

	sets.WS['Savage Blade'] = set_combine(sets.WS['Torcleaver'], {
		back=gear.wsd_jse_back,
	})

	sets.WS['Judgment'] = sets.WS['Savage Blade']

	sets.TreasureHunter = {
		head="Volte Cap",waist="Chaac Belt",legs="Volte Hose",
	}

	sets.MaxTP = {left_ear="Lugra Earring +1",right_ear="Brutal Earring",}
	sets.AccMaxTP = {left_ear="Mache Earring +1",right_ear="Telos Earring"}
	sets.AccDayMaxTPWSEars = {left_ear="Mache Earring +1",right_ear="Telos Earring"}
	sets.DayMaxTPWSEars = {left_ear="Ishvara Earring",right_ear="Brutal Earring",}
	sets.AccDayWSEars = {left_ear="Mache Earring +1",right_ear="Telos Earring"}
	sets.DayWSEars = {left_ear="Brutal Earring",right_ear="Moonshade Earring",}

	sets.buff = {}
	sets.buff.Sleep = {head="Frenzy Sallet"}
	sets.buff.Doom = {}

end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

-- Called when the player's subjob changes.
function sub_job_change_custom(new, old)
	if player.sub_job == 'SAM' then
		send_command('input /macro set 1')
	elseif player.sub_job == 'WAR' then
		send_command('input /macro set 2')
	elseif player.sub_job == 'DNC' then
		send_command('input /macro set 3')
	else
		send_command('input /macro set 1')
	end
end

--Adjust custom precast actions
function pretarget_custom(spell,action)
	
end

-- Augment basic equipment sets
function precast_custom(spell)
	local equipSet = {}
	if spell.type == 'WeaponSkill' then
		-- Moonshade Earring swap at 3000 TP
		if player.tp >= 3000 then
			if state.OffenseMode.value == 'ACC' and sets.AccMaxTP then
				equipSet = set_combine(equipSet, sets.AccMaxTP)
			elseif sets.MaxTP then
				equipSet = set_combine(equipSet, sets.MaxTP)
			end
		end
	end
	return equipSet
end

-- Augment basic equipment sets
function midcast_custom(spell)
	local equipSet = {}
	if spell.name == "Dread Spikes" then
		equipSet = sets.Max_HP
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
	if name == 'sleep' and gain then
		equipSet = sets.buff.Sleep
	elseif name == 'doom' and gain then
		equipSet = sets.buff.Doom
	end
	return equipSet
end

--This function is called when a update request the correct equipment set
function choose_set_custom()
	local equipSet = {}
	if buffactive['sleep'] then
		equipSet = set_combine(equipSet, sets.buff.Sleep)
	elseif buffactive['doom'] then
		equipSet = set_combine(equipSet, sets.buff.Doom)
	end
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

--Function is called when a lua is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind @`')
end

--Function used to automate Job Ability use
function check_buff_JA()
	local buff = 'None'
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
	local buff = 'None'
	return buff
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
