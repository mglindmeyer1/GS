-- Turin

-- Maedhros

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "19"
MacroBook = "16"
MacroSet = "1"

--Uses Items Automatically
AutoItem = false

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDL','SB','MEVA') -- ACC effects WS and TP modes

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

-- Set to true to run organizer on job changes
Organizer = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

--Set Mode to Damage Taken as Default
state.OffenseMode:set('DT')

--Modes for specific to Ninja
state.WeaponMode:options('Decimation','Pangu','Unlocked', 'Locked')
state.WeaponMode:set('Decimation')

--Enable JobMode for UI.
UI_Name = 'Pet'

--Modes for specific Pets
state.JobMode:options('None','FatsoFargann','ScissorlegXerin','GenerousArthur','BlackbeardRandy','AcuexFamiliar')
state.JobMode:set('FatsoFargann')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

send_command('bind ^f7 gs c cycle JugMode')
send_command('bind !f7 gs c cycle CorrelationMode')
send_command('bind @f7 gs c cycle PetMode')
send_command('bind ^backspace gs c cycle RewardMode')
send_command('bind @f8 gs c toggle AutoReadyMode')
send_command('bind !` gs c ready default')

function get_sets()

	-- This uses a set Jug based off the Pet selected in the "JobMode"
	sets.Jugs = {}
	sets.Jugs['FatsoFargann'] = {ammo="C. Plasma Broth" }
	sets.Jugs['AcuexFamiliar'] = {ammo="Venomous Broth"}
	sets.Jugs['GenerousArthur'] = {ammo="Dire Broth"}
	sets.Jugs['BlackbeardRandy'] = {ammo="Meaty Broth"}
	sets.Jugs['ScissorlegXerin'] = {ammo="Spicy Broth"}

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Decimation'] = {
		main="Dolichenus",
		sub="Ikenga's Axe",
	}

	sets.Weapons['Pangu'] = {
		main="Pangu",
		sub="Ikenga's Axe",
	}

	sets.Weapons['Shield'] = {}
	sets.Weapons['Sleep'] = {}
	sets.Weapons['Unlocked'] = {}

	-- Standard Idle set with -DT, Refresh, Regen and movement gear
	sets.Idle = {main="Izizoeksi",sub=gear.PDTMABKumbha,ammo="Staunch Tathlum +1",
		head="Jumalik Helm",neck="Loricate Torque +1",left_ear="Sanare Earring",right_ear="Genmei Earring",
		body="Jumalik Mail",hands="Macabre Gaunt. +1",left_ring="Defending Ring",right_ring="C. Palug Ring",
		back="Solemnity Cape",waist="Flume Belt +1",legs="Tali'ah Sera. +2",feet="Skd. Jambeaux +1"}

	sets.Idle.Pet = set_combine(sets.Idle,{
		hands={ name="Gleti's Gauntlets", augments={'Path: A',}},
		feet={ name="Gleti's Boots", augments={'Path: A',}},
	    right_ear="Nukumi Earring +1",
		right_ring="C. Palug Ring",
		back={ name="Artio's Mantle", augments={'Pet: M.Acc.+20 Pet: M.Dmg.+20','Eva.+20 /Mag. Eva.+20','Pet: Mag. Acc.+10','Pet: "Regen"+10','Pet: Damage taken -5%',}},
	})

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.Resting = set_combine(sets.Idle, {})

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = {
		--feet="Hermes' Sandals",
	}

    -- Set to be used if you get cursna casted on you
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.OffenseMode = {main="Izizoeksi",ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Asperity Necklace",left_ear="Brutal Earring",right_ear="Sherida Earring",
		body="Malignance Tabard",hands="Malignance Gloves",left_ring="Petrov Ring",right_ring="Epona's Ring",
		back="Ground. Mantle +1",waist="Windbuffet Belt +1",legs="Malignance Tights",feet="Malignance Boots"}
	--Base TP set to build off
	sets.OffenseMode.TP = set_combine (sets.OffenseMode, {})

	--This set is used when OffenseMode is DT and Enaged (Augments the TP base set)
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		body="Malignance Tabard",
		legs="Malignance Tights",
		left_ring={ name="Moonlight Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Moonlight Ring", bag="wardrobe2", priority=1},
		back={ name="Artio's Mantle", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}},
	})

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	sets.OffenseMode.ACC = {ammo="Falcon Eye",
		head="Malignance Chapeau",neck="Combatant's Torque",left_ear="Mache Earring +1",right_ear="Telos Earring",
		body="Malignance Tabard",hands="Malignance Gloves",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back="Ground. Mantle +1",waist="Olseni Belt",legs="Malignance Tights",feet="Malignance Boots"}

	sets.OffenseMode.PDL = set_combine(sets.OffenseMode,{})

	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {
		neck="Warder's Charm +1",
	})

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	-- Cap is 75% - 50% limit in I or II
	sets.OffenseMode.SB = {}

	sets.DualWield = {
		left_ear="Eabani Earring",
		waist="Reiki Yotai",
	}

	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {ammo="Impatiens",
		neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",
		body="Jumalik Mail",hands="Leyline Gloves",left_ring="Kishar Ring",right_ring="Prolix Ring"}

	sets.Precast.Enmity = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {
		head="Gavialis Helm",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",
		body=gear.taeon_pet_body,hands="Leyline Gloves",left_ring="Defending Ring",right_ring="Prolix Ring",
		back="Moonlight Cape",waist="Klouskap Sash",legs="Tali'ah Sera. +2",feet="Tot. Gaiters +1"}
	-- Pet Moves

	-- Default
	sets.Pet_Midcast = {
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Gleti's Boots", augments={'Path: A',}},
		neck={ name="Bst. Collar +2", augments={'Path: A',}},
		waist="Incarnation Sash",
		left_ear="Ferine Earring",
		right_ear="Nukumi Earring +1",
		right_ring="C. Palug Ring",
		back={ name="Artio's Mantle", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}},
	}

	-- TP based Ready moves
	sets.Pet_Midcast.TP = set_combine(sets.Pet_Midcast, {})

	-- Magic Attack Bonus Ready moves
	sets.Pet_Midcast.MAB = set_combine(sets.Pet_Midcast, {})

	-- Debuff moves that need MACC
	sets.Pet_Midcast.MACC = set_combine(sets.Pet_Midcast, {
		ammo={ name="Hesperiidae", augments={'Path: A',}},
		left_ear="Crep. Earring",
		back={ name="Artio's Mantle", augments={'Pet: M.Acc.+20 Pet: M.Dmg.+20','Eva.+20 /Mag. Eva.+20','Pet: Mag. Acc.+10','Pet: "Regen"+10','Pet: Damage taken -5%',}},
	})

	sets.Pet_Midcast.Multi = set_combine(sets.Pet_Midcast, {

	})

	-- Example for a specific move overwrite
	sets.Pet_Midcast['TP Drainkiss'] = set_combine(sets.Pet_Midcast.MACC, { })

	-- Ready JA command
	sets.Ready = {
		hands="Nukumi Manoplas +1",
		legs={ name="Gleti's Breeches", augments={'Path: A',}},
	}

	-- Job Abilities
	sets.JA = {}
	sets.JA['Familiar'] = {legs="Ankusa Trousers +1"}
	sets.JA['Charm'] = {}
	sets.JA['Gauge'] = set_combine(sets.Idle, {})
	sets.JA['Tame'] = {head="Totemic Helm +1"}
	sets.JA['Reward'] = {
		neck="Phalaina Locket",left_ear="Etiolation Earring",right_ear="Domesticator's Earring", 
		body="Tot. Jackcoat +3",hands="Regimen Mittens",left_ring="Stikini Ring +1",right_ring="Stikini Ring +1",
		back="Pastoralist's Mantle",waist="Klouskap Sash",legs="Ankusa Trousers +1",feet="Ankusa Gaiters +3"}
	sets.JA['Call Beast'] = set_combine(sets.Idle, 
	{
	    hands={ name="Ankusa Gloves +3", augments={'Enhances "Beast Affinity" effect',}},
	})
	sets.JA['Feral Howl'] = set_combine(sets.Idle, 
	{
	    body={ name="An. Jackcoat +3", augments={'Enhances "Feral Howl" effect',}},
	})
	sets.JA['Unleash'] = set_combine(sets.Idle, {})
	sets.JA['Bestial Loyalty'] = set_combine(sets.Idle, 
	{
		hands={ name="Ankusa Gloves +3", augments={'Enhances "Beast Affinity" effect',}},
	})
	sets.JA['Killer Instinct'] = set_combine(sets.Idle, 
	{
		head={ name="Ankusa Helm +3", augments={'Enhances "Killer Instinct" effect',}},
	})

	-- Pet Commands
	sets.JA['Fight'] = set_combine(sets.Idle, {})
	sets.JA['Heel'] = set_combine(sets.Idle, {})
	sets.JA['Leave'] = set_combine(sets.Idle, {})
	sets.JA['Stay'] = set_combine(sets.Idle, {})
	sets.JA['Snarl'] = set_combine(sets.Idle, {})
	sets.JA['Ready'] = set_combine(sets.Idle, {}) -- This is not called for a Ready Move
	sets.JA['Spur'] = {back="Artio's Mantle",feet="Nukumi Ocreae +1"}
	sets.JA['Run Wild'] = set_combine(sets.Idle, {})	

	--Default WS set base
	sets.WS = {ammo="Voluspa Tathlum",
		head="Meghanada Visor +2",neck="Combatant's Torque",left_ear="Brutal Earring",right_ear="Sherida Earring",
		body="Meg. Cuirie +2",hands="Meg. Gloves +2",left_ring="Regal Ring",right_ring="Ilabrat Ring",
		back="Bleating Mantle",waist="Fotia Belt",legs="Meg. Chausses +2",feet="Meg. Jam. +2"}

	sets.WS.SB = set_combine( sets.WS, { -- This maximize SB

	})

	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {ammo="Voluspa Tathlum",
		head=gear.valorous_pet_head,neck="Combatant's Torque",left_ear="Mache Earring +1",right_ear="Telos Earring",
		body="Malignance Tabard",hands="Leyline Gloves",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back="Ground. Mantle +1",waist="Olseni Belt",legs="Flamma Dirs +2",feet="Nukumi Ocreae +1"}

	sets.WS.PDL = set_combine(sets.WS,{})

	--WS Sets
	sets.WS["Ragin Axe"] = set_combine(sets.WS,{})
	sets.WS["Smash Axe"] = set_combine(sets.WS,{})
	sets.WS["Gale Axe"] = set_combine(sets.WS,{})
	sets.WS["Avalanche Axe"] = set_combine(sets.WS,{})
	sets.WS["Spinning Axe"] = set_combine(sets.WS,{})
	sets.WS["Rampage"] = set_combine(sets.WS,{})
	sets.WS["Calamity"] = set_combine(sets.WS,{})
	sets.WS["Mistral Axe"] = set_combine(sets.WS,{})
	sets.WS["Decimation"] = set_combine(sets.WS,{})
	sets.WS["Bora Axe"] = set_combine(sets.WS,{})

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
	equipSet = {}
	if spell.name:contains('Maneuver') then
		equipSet = sets.JA.Maneuver
	elseif spell.type == 'WeaponSkill' then
		if state.OffenseMode.value == "MEVA" then
			equipSet = { neck="Warder's Charm +1", }
		end
	end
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

	return choose_gear()
end

-- Called when the pet dies or is summoned
function pet_change_custom(pet,gain)
	equipSet = {}

	return equipSet
end

-- Called during a pet midcast
function pet_midcast_custom(spell)
	equipSet = {}
		local message = 'Pet Not Set'
		if Ready_Standard[spell.name] then
			equipSet = set_combine(equipSet, sets.Pet_Midcast)
			message = 'Pet Standard Set'
		end
		if Ready_TP[spell.name] then
			equipSet = set_combine(equipSet, sets.Pet_Midcast.TP)
			message = 'Pet TP Set'
		end
		if Ready_Magic[spell.name] then
			equipSet = set_combine(equipSet, sets.Pet_Midcast.MAB)
			message = 'Pet Magic Set'
		end
		if Ready_Debuff[spell.name] then
			equipSet = set_combine(equipSet, sets.Pet_Midcast.MACC)
			message = 'Pet Magic Accuracy Set'
		end
		if Ready_Multi[spell.name] then
			equipSet = set_combine(equipSet, sets.Pet_Midcast.Multi)
			message = 'Pet Multi-Attack Set'
		end
		info(message)
	return equipSet
end

-- Called after the performs an action
function pet_aftercast_custom(spell)
	equipSet = {}

	return equipSet
end

--Function is called when the player gains or loses a buff
function buff_change_custom(name,gain)
	equipSet = {}

	return choose_gear()
end

--This function is called when a update request the correct equipment set
function choose_set_custom()
	equipSet = {}

	return choose_gear()
end
--Function is called when the player changes states
function status_change_custom(new,old)
	equipSet = {}

	return choose_gear()
end
--Function is called when a self command is issued
function self_command_custom(command)

end
--Custom Function
function choose_gear()
	equipSet = {}

	return equipSet
end

function check_buff_JA()
	buff = 'None'
	local ja_recasts = windower.ffxi.get_ability_recasts()

	-- Sub job has least priority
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
	--local sp_recasts = windower.ffxi.get_spell_recasts()
	return buff
end

-- This function is called when the job file is unloaded
function user_file_unload()
	send_command('unbind ^f7')
	send_command('unbind !f7')
	send_command('unbind @f7')
	send_command('unbind ^backspace')
	send_command('unbind @f8')
	send_command('unbind !`')

end