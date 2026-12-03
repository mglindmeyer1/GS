-- Turin

-- Load and initialize the include file.
include('Mirdain-Include')
include('Rhicter-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "6"
MacroBook = "2"
if player.sub_job == 'DNC' then
	MacroSet = "4"
elseif player.sub_job == 'WAR' then
	MacroSet = "5"
elseif player.sub_job == 'NIN' then
	MacroSet = "6"
else
	MacroSet = "7"
end

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

--Set default mode (TP,ACC,DT,PDL)
state.OffenseMode:options('TP','ACC','DT','PDL','SB','MEVA','CRIT')
state.OffenseMode:set('DT')

--Weapons options
state.WeaponMode:options('Evisceration','Aeneas','Aeolian','Savage','ProcWeapons','Throwing','SwordThrowing','Bow')
state.WeaponMode:set('Evisceration')

-- Ambush Mode state
state.AmbushMode = M(false, 'Ambush Mode')

-- Skillchain Mode state (just in case)
state.SkillchainMode = M{['description']='Skillchain Mode', 'Off', 'Normal'}

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

function get_sets()
	gear = gear or {}
	gear.da_jse_back = {name="Toutatis's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Dbl.Atk."+10',}}
	gear.wsd_jse_back = {name="Toutatis's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Dbl.Atk."+10',}}

	-- Weapon setup
	sets.Weapons = {}
	sets.Weapons['Aeneas'] = {main="Gleti's Knife",sub="Tauret"}
	sets.Weapons['Aeolian'] = {main="Malevolence",sub="Malevolence"}
	sets.Weapons['Savage'] = {main="Naegling",sub="Gleti's Knife"}
	sets.Weapons['ProcWeapons'] = {main="Blurred Knife +1",sub="Atoyac"}
	sets.Weapons['Evisceration'] = {main="Tauret",sub="Gleti's Knife"}
	sets.Weapons['Throwing'] = {main="Aeneas",sub="Gleti's Knife",range="Raider's Bmrng.",ammo=empty}
	sets.Weapons['SwordThrowing'] = {main="Naegling",sub="Gleti's Knife",range="Raider's Bmrng.",ammo=empty}
	sets.Weapons['Bow'] = {main="Aeneas",sub="Kustawi +1",range="Kaja Bow",ammo="Chapuli Arrow"}

	sets.Weapons.Shield = {}
	sets.Weapons.Sleep = {
		sub="Mpu Gandring",
	}

	-- Standard Idle set with -DT, Refresh, Regen and movement gear
	sets.Idle = {ammo="Staunch Tathlum",
        head="Gleti's Mask",neck="Loricate Torque +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
        body="Gleti's Cuirass",hands="Gleti's Gauntlets",left_ring="Defending Ring",right_ring="Gelatinous Ring +1",
        back="Moonbeam Cape",waist="Flume Belt",legs="Gleti's Breeches",feet="Jute Boots +1"}
	sets.Idle.Resting = set_combine(sets.Idle, {})
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {ammo="Staunch Tathlum",
        head="Nyame Helm",neck="Loricate Torque +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Moonlight Ring",right_ring="Gelatinous Ring +1",
        back="Shadow Mantle",waist="Flume Belt",legs="Nyame Flanchard",feet="Jute Boots +1"}
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.MEVA = {ammo="Staunch Tathlum",
		head="Malignance Chapeau",neck="Loricate Torque +1",left_ear="Etiolation Earring",right_ear="Sanare Earring",
		body="Malignance Tabard",hands="Malignance Gloves",left_ring="Defending Ring",right_ring="Shadow Ring",
		back="Engulfer Cape +1",waist="Engraved Belt",legs="Malignance Tights",feet="Malignance Boots"}

	sets.Movement = {feet="Jute Boots +1"}

	-- Cursna Received Set
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.OffenseMode = {}

	--Base TP set to build off
	sets.OffenseMode.TP = {ammo="Aurgelmir Orb",
        head="Adhemar Bonnet +1",neck="Anu Torque",left_ear="Dedition Earring",right_ear="Sherida Earring",
        body="Adhemar Jacket +1",hands="Adhemar Wristbands",left_ring="Hetairoi Ring",right_ring="Epona's Ring",
        back="Canny Cape",waist="Patentia Sash",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	--This set is used when OffenseMode is DT and Engaged (Augments the TP base set)
	sets.OffenseMode.DT = {ammo="Aurgelmir Orb",
        head="Malignance Chapeau",neck="Loricate Torque +1",left_ear="Brutal Earring",right_ear="Sherida Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
        back=gear.da_jse_back,waist="Reiki Yotai",legs="Malignance Tights",feet="Malignance Boots"}

	--This set is used when OffenseMode is ACC and Engaged (Augments the TP base set)
	sets.OffenseMode.ACC = {ammo="Yamarang",
        head="Pill. Bonnet +3",neck="Combatant's Torque",left_ear="Telos Earring",right_ear="Sherida Earring",
        body="Pillager's Vest +3",hands="Floral Gauntlets",left_ring="Ilabrat Ring",right_ring="Regal Ring",
        back=gear.da_jse_back,waist="Olseni Belt",legs="Pill. Culottes +3",feet="Malignance Boots"}

	sets.OffenseMode.PDL = set_combine(sets.OffenseMode.TP, {})
	sets.OffenseMode.SB = set_combine(sets.OffenseMode.TP, {})
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {})
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode.TP, {})

	-- Dual Wield
	sets.DualWield = {}

	-- Extra Melee sets. Apply these on top of melee sets.
	sets.Suppa = {left_ear="Suppanomimi", right_ear="Telos Earring"}
	sets.DWEarrings = {left_ear="Suppanomimi",right_ear="Eabani Earring"}
	sets.DWMax = {left_ear="Suppanomimi",right_ear="Eabani Earring",body="Adhemar Jacket +1",hands="Floral Gauntlets",waist="Patentia Sash"}
	sets.Parry = {hands="Turms Mittens",left_ring="Defending Ring"}
	sets.Ambush = {}

	-- Precast Sets
	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {ammo="Impatiens",
		head=gear.herculean_fc_head,neck="Voltsurge Torque",left_ear="Etiolation Earring",right_ear="Loquac. Earring",
		body="Dread Jupon",hands="Leyline Gloves",left_ring="Lebeche Ring",right_ring="Prolix Ring",
		legs="Rawhide Trousers"}

	sets.Precast.Utsusemi = set_combine(sets.Precast.FastCast, {neck="Magoraga Beads",body="Passion Jacket"})

	sets.Enmity = {
	    ammo="Sapience Orb", -- 2
	    left_ear="Cryptic Earring", -- 4
		right_ear="Friomisi Earring", --2
		left_ring="Petrov Ring", -- 4
	}

	-- Used for Ranged Attack
	sets.Precast.RA = {}

	-- Midcast Sets
	sets.Midcast = {
        head=gear.herculean_fc_head,neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",
        body="Dread Jupon",hands="Leyline Gloves",left_ring="Defending Ring",right_ring="Prolix Ring",
        back="Moonlight Cape",waist="Tempus Fugit",legs="Rawhide Trousers",feet="Malignance Boots"}

	sets.Midcast.SIRD = {}
	sets.Midcast.Cure = {}
	sets.Midcast.Enhancing = {}
	sets.Midcast.Enfeebling = {}

	sets.Midcast.Utsusemi = set_combine(sets.Midcast, {back="Mujin Mantle"})

	sets.Midcast.Dia = set_combine(sets.Midcast, sets.TreasureHunter)
	sets.Midcast.Diaga = set_combine(sets.Midcast, sets.TreasureHunter)
	sets.Midcast['Dia II'] = set_combine(sets.Midcast, sets.TreasureHunter)
	sets.Midcast.Bio = set_combine(sets.Midcast, sets.TreasureHunter)
	sets.Midcast['Bio II'] = set_combine(sets.Midcast, sets.TreasureHunter)

	sets.Midcast.RA = {
        head="Malignance Chapeau",neck="Iskur Gorget",left_ear="Telos Earring",right_ear="Enervating Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Apate Ring",right_ring="Regal Ring",
        back=gear.da_jse_back,waist="Chaac Belt",legs="Malignance Tights",feet="Malignance Boots"}

	sets.Midcast.RA.ACC = {
        head="Malignance Chapeau",neck="Iskur Gorget",left_ear="Telos Earring",right_ear="Enervating Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Apate Ring",right_ring="Regal Ring",
        back=gear.da_jse_back,waist="Chaac Belt",legs="Malignance Tights",feet="Malignance Boots"}

	sets.Midcast["Stoneskin"] = {
		waist="Siegel Sash",
	}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Perfect Dodge"] = {hands="Plunderer's Armlets +1"}
	sets.JA["Steal"] = {feet="Pillager's Poulaines"}
	sets.JA["Flee"] = {feet="Pillager's Poulaines"}
	sets.JA["Hide"] = {body="Pillager's Vest +2"}
	sets.JA["Sneak Attack"] = {}
	sets.JA["Mug"] = {}
	sets.JA["Trick Attack"] = {hands="Pillager's Armlets"}
	sets.JA["Accomplice"] = {head="Skulker's Bonnet"}
	sets.JA["Feint"] = {}
	sets.JA["Despoil"] = {legs="Skulker's Culottes",feet="Skulk. Poulaines"}
	sets.JA["Collaborator"] = {head="Skulker's Bonnet"}
	sets.JA["Conspirator"] = {body="Skulker's Vest"}
	sets.JA["Bully"] = {}
	sets.JA["Larceny"] = {}

	-- Dancer JA Section
	sets.Flourish = {}
	sets.Jig = {}
	sets.Step = {ammo="C. Palug Stone",
        head="Malignance Chapeau",neck="Combatant's Torque",left_ear="Mache Earring +1",right_ear="Odr Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
        back=gear.da_jse_back,waist="Olseni Belt",legs="Malignance Tights",feet="Malignance Boots"}
	sets.Samba = {}

	sets.JA['Violent Flourish'] = {ammo="C. Palug Stone",
        head="Malignance Chapeau",neck="Combatant's Torque",left_ear="Digni. Earring",right_ear="Odr Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
        back=gear.da_jse_back,waist="Olseni Belt",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.JA['Animated Flourish'] = sets.TreasureHunter
	sets.JA.Provoke = sets.TreasureHunter

	-------------------------------------------------------------------------------
	-- Waltz Potency gear caps at 50%, while Waltz received potency caps at 30%. -- 
	-------------------------------------------------------------------------------
	sets.Waltz = {ammo="Yamarang",
        head="Mummu Bonnet +2",neck="Unmoving Collar +1",left_ear="Enchntr. Earring +1",right_ear="Handler's Earring +1",
        body=gear.herculean_waltz_body,hands=gear.herculean_waltz_hands,left_ring="Defending Ring",right_ring="Valseur's Ring",
        back="Moonlight Cape",waist="Chaac Belt",legs="Dashing Subligar",feet=gear.herculean_waltz_feet}

	--Default WS set base
	sets.WS = {ammo="Aurgelmir Orb",
        head=gear.herc_head_ACC,neck="Caro Necklace",left_ear="Brutal Earring",right_ear="Odr Earring",
        body="Adhemar Jacket +1",hands="Meg. Gloves +2",left_ring="Apate Ring",right_ring="Epona's Ring",
        back=gear.da_jse_back,waist="Grunfeld Rope",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {neck="Combatant's Torque",left_ear="Mache Earring +1",right_ear="Odr Earring",body="Meg. Cuirie +2",waist="Olseni Belt",legs="Meg. Chausses +2",feet="Malignance Boots"}

	sets.WS.MAB = {ammo="Seeth. Bomblet +1",
        head=gear.herculean_nuke_head,neck="Baetyl Pendant",left_ear="Friomisi Earring",right_ear="Crematio Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Metamor. Ring +1",right_ring="Shiva Ring +1",
        back=gear.wsd_jse_back,waist="Chaac Belt",legs="Nyame Flanchard",feet=gear.herculean_nuke_feet}

	--WS Sets
	sets.WS["Wasp Sting"] = {}
	sets.WS["Viper Bite"] = {}
	sets.WS["Shadowstitch"] = {}
	sets.WS["Gust Slash"] = {}
	sets.WS["Cyclone"] = {}
	sets.WS["Energy Steal"] = {}
	sets.WS["Energy Drain"] = {}
	sets.WS["Dancing Edge"] = {}

	sets.WS["Rudra's Storm"] = set_combine(sets.WS, {neck="Caro Necklace",left_ear="Moonshade Earring",right_ear="Odr Earring",body=gear.herc_body_WSD})
	sets.WS["Rudra's Storm"].ACC = {neck="Combatant's Torque",left_ear="Moonshade Earring",right_ear="Odr Earring",body="Meg. Cuirie +2",waist="Olseni Belt",legs="Meg. Chausses +2",feet="Malignance Boots",back=gear.wsd_jse_back}
	sets.WS["Rudra's Storm"].DT = {neck="Loricate Torque +1",left_ring="Defending Ring",right_ring="Dark Ring"}
	-- SA/TA/SATA modifiers for Rudra's
	sets.WS["Rudra's Storm"].SA = {ammo="Yetshila +1",body="Meg. Cuirie +2",legs="Pill. Culottes +3"}
	sets.WS["Rudra's Storm"].TA = {ammo="Yetshila +1",body="Meg. Cuirie +2",hands="Pill. Armlets +3",legs="Pill. Culottes +3"}
	sets.WS["Rudra's Storm"].SATA = {ammo="Yetshila +1",body="Meg. Cuirie +2",hands="Pill. Armlets +3",legs="Pill. Culottes +3"}

	sets.WS["Mandalic Stab"] = set_combine(sets.WS, {head="Lilitu Headpiece",neck="Caro Necklace",left_ear="Moonshade Earring",right_ear="Ishvara Earring",body=gear.herc_body_WSD,back=gear.wsd_jse_back})
	sets.WS["Mandalic Stab"].ACC = {neck="Caro Necklace",left_ear="Moonshade Earring",body="Meg. Cuirie +2",back=gear.wsd_jse_back}
	-- SA/TA/SATA modifiers for Mandalic
	sets.WS["Mandalic Stab"].SA = {ammo="Yetshila +1",head="Adhemar Bonnet +1",body="Meg. Cuirie +2",legs="Pill. Culottes +3"}
	sets.WS["Mandalic Stab"].TA = {ammo="Yetshila +1",head="Adhemar Bonnet +1",body="Meg. Cuirie +2",hands="Pill. Armlets +3",legs="Pill. Culottes +3"}
	sets.WS["Mandalic Stab"].SATA = {ammo="Yetshila +1",head="Adhemar Bonnet +1",body="Meg. Cuirie +2",hands="Pill. Armlets +3",legs="Pill. Culottes +3"}

	sets.WS["Shark Bite"] = set_combine(sets.WS, {head="Lilitu Headpiece",neck="Caro Necklace",left_ear="Moonshade Earring",right_ear="Ishvara Earring",body=gear.herc_body_WSD,back=gear.wsd_jse_back})
	sets.WS["Shark Bite"].ACC = {neck="Caro Necklace",left_ear="Moonshade Earring",body="Meg. Cuirie +2",back=gear.wsd_jse_back}
	-- SA/TA/SATA modifiers for Shark Bite
	sets.WS["Shark Bite"].SA = {ammo="Yetshila +1",body="Meg. Cuirie +2",legs="Pill. Culottes +3"}
	sets.WS["Shark Bite"].TA = {ammo="Yetshila +1",body="Meg. Cuirie +2",hands="Pill. Armlets +3",legs="Pill. Culottes +3"}
	sets.WS["Shark Bite"].SATA = {ammo="Yetshila +1",body="Meg. Cuirie +2",hands="Pill. Armlets +3",legs="Pill. Culottes +3"}
	
	sets.WS['Evisceration'] = set_combine(sets.WS, {ammo="Yetshila",head="Adhemar Bonnet +1",left_ear="Moonshade Earring",right_ear="Odr Earring",neck="Shadow Gorget",body="Abnoba Kaftan",hands="Mummu Wrists +1",left_ring="Begrudging Ring",waist="Fotia Belt",legs="Pill. Culottes +1"})
	sets.WS['Evisceration'].ACC = {ammo="Yetshila +1",head="Adhemar Bonnet +1",left_ear="Moonshade Earring",right_ear="Odr Earring",neck="Fotia Gorget",body="Sayadio's Kaftan",hands="Mummu Wrists +2",left_ring="Begrudging Ring",waist="Fotia Belt",legs="Mummu Kecks +2",feet="Mummu Gamash. +2"}

	sets.WS["Savage Blade"] = set_combine(sets.WS, {head="Lilitu Headpiece",neck="Caro Necklace",left_ear="Moonshade Earring",right_ear="Ishvara Earring",body="Adhemar Jacket +1",back=gear.wsd_jse_back,waist="Sailfi Belt +1"})
	sets.WS["Savage Blade"].ACC = {neck="Caro Necklace",left_ear="Moonshade Earring",body="Meg. Cuirie +2",back=gear.wsd_jse_back}
	sets.WS["Savage Blade"].DT = {neck="Loricate Torque +1",left_ring="Defending Ring",right_ring="Dark Ring"}
	-- SA/TA/SATA modifiers for Savage Blade
	sets.WS["Savage Blade"].SA = {ammo="Yetshila +1",body="Meg. Cuirie +2",legs="Pill. Culottes +3"}
	sets.WS["Savage Blade"].TA = {ammo="Yetshila +1",body="Meg. Cuirie +2",legs="Pill. Culottes +3"}
	sets.WS["Savage Blade"].SATA = {ammo="Yetshila +1",body="Meg. Cuirie +2",legs="Pill. Culottes +3"}

	sets.WS['Last Stand'] = {
        head="Pill. Bonnet +3",neck="Fotia Gorget",left_ear="Telos Earring",right_ear="Enervating Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Apate Ring",right_ring="Regal Ring",
        back=gear.wsd_jse_back,waist="Fotia Belt",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.WS['Empyreal Arrow'] = {
        head="Pill. Bonnet +3",neck="Fotia Gorget",left_ear="Telos Earring",right_ear="Enervating Earring",
        body="Malignance Tabard",hands="Malignance Gloves",left_ring="Apate Ring",right_ring="Regal Ring",
        back=gear.wsd_jse_back,waist="Fotia Belt",legs="Malignance Tights",feet="Malignance Boots"}

	sets.WS['Aeolian Edge'] = set_combine(sets.WS.MAB, {
		feet="Skulk. Poulaines +3",
	})

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {left_ear="Ishvara Earring",right_ear="Sherida Earring"}
	sets.AccMaxTP = {left_ear="Mache Earring +1",right_ear="Sherida Earring"}

	-- Custome sets for each jobsetup
	sets.Custom = {}

	sets.TreasureHunter = {hands="Plunderer's Armlets +1",waist="Chaac Belt",legs="Volte Hose",feet="Skulk. Poulaines"}

	sets.buff = {}
	sets.buff.Doom = {}
	sets.buff.Sleep = {head="Frenzy Sallet"}
end

-- Called when the player's subjob changes.
function sub_job_change_custom(new, old)
	-- Typically used for Macro pallet changing
	if player.sub_job == 'DNC' then
		send_command('input /macro set 4')
	elseif player.sub_job == 'WAR' then
		send_command('input /macro set 5')
	elseif player.sub_job == 'NIN' then
		send_command('input /macro set 6')
	else
		send_command('input /macro set 7')
	end
end

--Adjust custom precast actions
function pretarget_custom(spell,action)

end

-- Augment basic equipment sets
function precast_custom(spell)
	local equipSet = {}
	if spell.type == 'WeaponSkill' then
		local ws_name = spell.english
		local sa = buffactive['Sneak Attack']
		local ta = buffactive['Trick Attack']
		
		if sa and ta then
			if sets.WS[ws_name] and sets.WS[ws_name].SATA then
				equipSet = set_combine(equipSet, sets.WS[ws_name].SATA)
			end
		elseif sa then
			if sets.WS[ws_name] and sets.WS[ws_name].SA then
				equipSet = set_combine(equipSet, sets.WS[ws_name].SA)
			end
		elseif ta then
			if sets.WS[ws_name] and sets.WS[ws_name].TA then
				equipSet = set_combine(equipSet, sets.WS[ws_name].TA)
			end
		end
		
		if state.AmbushMode.value == true and sets.Ambush and not sa and not ta then
			equipSet = set_combine(equipSet, sets.Ambush)
		end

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
	if state.AmbushMode.value == true and sets.Ambush then
		equipSet = set_combine(equipSet, sets.Ambush)
	end
	if buffactive['sleep'] then
		equipSet = set_combine(equipSet, sets.buff.Sleep)
	elseif buffactive['doom'] then
		equipSet = set_combine(equipSet, sets.buff.Doom)
	end
	return equipSet
end

--Function is called when the player changes states
function status_change_custom(new,old)
	equipSet = {}

	return equipSet
end

--Function is called when a self command is issued
function self_command_custom(command)
	if command == 'toggle ambushmode' then
		state.AmbushMode:toggle()
		info('Ambush Mode is now ' .. (state.AmbushMode.value and 'On' or 'Off'))
		equip_set_command()
	elseif command == 'weapons procweapons' then
		state.WeaponMode:set('ProcWeapons')
		info('Weapon Mode: ['..state.WeaponMode.value..']')
		equip_set_command()
	elseif command == 'weapons swordthrowing' then
		state.WeaponMode:set('SwordThrowing')
		info('Weapon Mode: ['..state.WeaponMode.value..']')
		equip_set_command()
	elseif command == 'weapons magicweapons' then
		state.WeaponMode:set('Aeolian')
		info('Weapon Mode: ['..state.WeaponMode.value..']')
		equip_set_command()
	elseif command == 'weapons default' then
		state.WeaponMode:set('Aeneas')
		info('Weapon Mode: ['..state.WeaponMode.value..']')
		equip_set_command()
	end
end

function check_buff_JA()
	buff = 'None'
	--local ja_recasts = windower.ffxi.get_ability_recasts()
	return buff
end

function check_buff_SP()
	buff = 'None'
	--local sp_recasts = windower.ffxi.get_spell_recasts()
	return buff
end

-- This function is called when the job file is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind @`')
	send_command('unbind @f10')
	send_command('unbind ^backspace')
	send_command('unbind ^q')
	send_command('unbind !q')
	send_command('unbind !backspace')
	send_command('unbind ^r')
	send_command('unbind !r')
	send_command('unbind ^\\')
	send_command('unbind !\\')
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
