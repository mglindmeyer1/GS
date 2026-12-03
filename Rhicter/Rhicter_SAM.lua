-- Turin
-- Rhicter SAM (Rahvin GearSwap 2.2 layout, converted from the 2.1-style file)

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

-- The in-game equip set used for lockstyle, and the macro book and set to switch to on load.
LockStylePallet = "1"
MacroBook = "1"
MacroSet = "1"

-- Pick a random lockstyle from Lockstyle_List each time this file loads.
Random_Lockstyle = false

-- The equip sets the random lockstyle picks from.
Lockstyle_List = {1,2,6,12}

-- The food item "gs c food" uses.
Food = "Grape Daifuku +1"

-- Use a Remedy on paralysis or silence, and a Holy Water on doom, automatically.
AutoItem = false

-- The offense modes this file offers. Every mode needs a sets.OffenseMode.<Mode> and a sets.Idle.<Mode>.
state.OffenseMode:options('TP','ACC','DT','SB') -- ACC mode changes both the engaged and the weaponskill sets

-- The offense mode to start in.
state.OffenseMode:set('DT')

-- The weapon modes, each naming a sets.Weapons entry below, and the one to start in.
state.WeaponMode:options('Dojikiri', 'Shining One') --'Masamune','Yoichinoyumi', 'Soboro'
state.WeaponMode:set('Dojikiri')

-- The weapon lock (F10), and the one to start in.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

-- Apply the macro book, macro set and lockstyle, bind the mode keys, and print the key list.
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Ability hotkeys carried over from the old file (plain game commands). The old Mirdain-only binds
-- (skillchain mode, stance, proc weapons, bow) were removed: RahvinGS has no such commands.
send_command('bind ^` input /ja "Hasso" <me>')
send_command('bind !` input /ja "Seigan" <me>')
send_command('bind !backspace input /ja "Third Eye" <me>')

function get_sets()

	-- ===================================================================================================================
	--		sets.Weapons
	-- ===================================================================================================================

	sets.Weapons['Dojikiri'] = {
		main= gear.dojikiriYasutsuna,
		sub="Kaja Grip",
	}

	sets.Weapons['Masamune'] = {
		main={ name="Masamune", augments={'Path: A',}},
		sub="Utu Grip",
	}

	sets.Weapons['Yoichinoyumi'] = {
		main={ name="Dojikiri Yasutsuna", augments={'Path: A',}},
		sub="Utu Grip",
		range="Yoichinoyumi",
		ammo="Yoichi's Arrow",
	}

	sets.Weapons['Soboro'] = {
		main="Soboro Sukehiro",
		sub="Utu Grip",
	}

	sets.Weapons['Shining One'] = {
		main="Shining One",
		sub="Kaja Grip",
	}

	-- Worn in the offhand, idle or engaged, whenever the main is one-handed and no dual-wield trait
	-- is active.
	sets.Weapons.Shield = {}

	-- The arrow the ranged sets below name.
	Ammo.RA = "Yoichi's Arrow"

	-- ===================================================================================================================
	--		sets.Idle
	-- ===================================================================================================================

	-- Standard Idle set with -DT, Refresh and Regen gear
	sets.Idle = {
		ammo="Staunch Tathlum",
		head="Kasuga Kabuto +2",
		body="Kasuga Domaru +2",
		hands="Mpaca's Gloves",
		legs="Kasuga Haidate +2",
		feet="Mpaca's Boots",
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Alabaster Earring", -- DT-5, HP+100 (was Mache Earring)
		right_ear={ name="Kasuga Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
		left_ring="Murky Ring", -- DT-10, SIRD 3 (was Warp Ring)
		right_ring="Moonbeam Ring", -- HP, DT-4 (was Shneddick Ring; sets.Movement still wears Shneddick while moving)
		back="Moonbeam Cape"
	}

	-- Idle sets per offense mode, merged over sets.Idle in the matching mode.
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}

	-- Idle sets for PDT and MEVA, which this file does not offer. The engine reads one only once
	-- its mode is added to state.OffenseMode:options above with a sets.OffenseMode set of the same
	-- name. Then uncomment its lines.
	-- sets.Idle.PDT = set_combine(sets.Idle, {})
	-- sets.Idle.MEVA = set_combine(sets.Idle, {
	-- 	neck="Warder's Charm +1",
	-- 	waist="Carrier's Sash",
	-- })

	-- Merged over the idle set while you are moving and not engaged.
	sets.Movement = {
		right_ring= "Shneddick Ring",
	}

	-- Worn when another character on this machine, also running this engine, casts on you.
	-- sets.Cursna_Received is also the doom set.
	sets.Cure_Received = {}
	sets.Cursna_Received = {
		neck="Nicander's Necklace",
		left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	-- Subtle Blow gear. The engine does not automatically merge this set into any others. It is
	-- built into the SB engaged set and worn as the SB weaponskill set below. 10 + 19 for Auspice
	sets.Subtle_Blow = {
		body="Dagon Breast.", -- SB II 10
		legs={ name="Mpaca's Hose", augments={'Path: A',}}, -- SB II 5
		right_ring="Niqmaddu Ring", -- SB II 5
		head="Ken. Jinpachi +1",  -- 8
		hands="Ken. Tekko +1", -- 8
		feet="Ken. Sune-Ate +1", -- 8
		right_ear={ name="Schere Earring", augments={'Path: A',}}, -- 3
		left_ring="Chirich Ring +1", -- 10
		waist="Sarissapho. Belt", -- 5
		--neck="Bathy Choker +1", -- 11 Not needed if using Pukatrice Eggs
	}

	-- ===================================================================================================================
	--		sets.OffenseMode
	-- ===================================================================================================================

	-- The engaged base, worn in every offense mode. The set named for the current mode is merged over it.
	sets.OffenseMode = {
		ammo="Coiste Bodhar",
		head="Kasuga Kabuto +2",
		body="Kasuga Domaru +2",
		hands="Flam. Manopolas +2",
		legs="Kasuga Haidate +2",
		feet="Flam. Gambieras +2",
		neck="Sam. Nodowa +1",
		waist="Ioskeha Belt",
		left_ear="Schere Earring",
		right_ear= gear.telos,
		left_ring="Chirich Ring",
		right_ring="Flamma Ring",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}},
	}

	-- TP mode: the base with these slots changed.
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {

	})

	-- DT mode: the base with these slots changed.
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		ammo="Staunch Tathlum",
		head="Kasuga Kabuto +2",
		hands="Mpaca's Gloves",
		left_ear="Alabaster Earring", -- DT-5, HP+100 (was Schere Earring)
		left_ring="Murky Ring", -- DT-10, SIRD 3 (was Chirich Ring)
		right_ring="Moonbeam Ring", -- HP, DT-4 (was Flamma Ring)
	})

	-- ACC mode. (The old empty back="" line was removed, so the base cape stays on.)
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {
		ammo="Aurgelmir Orb +1",
		head="Wakido Kabuto +3",neck="Moonbeam Nodowa",left_ear="Mache Earring +1",right_ear="Telos Earring",
		body="Ken. Samue",hands="Wakido Kote +3",left_ring="Ramuh Ring +1",right_ring="Regal Ring",
		waist="Olseni Belt",legs="Wakido Haidate +3",feet="Wakido Sune. +3",
	})

	-- SB mode: the base with the Subtle Blow set over it.
	-- 75 total cap - Max 50 in each category
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow, {

	})

	-- Worn over the engaged set in every offense mode while Seigan is up (replaces the old
	-- choose_Seigan hook). Kasuga Kabuto adds Counter under Seigan while Third Eye is down.
	sets.OffenseMode.Seigan = {
		head="Kasuga Kabuto +2",
		body="Kasuga Domaru +3",
	}
	-- Worn while engaged with both Seigan and Third Eye up, merged after the Seigan set. Sakonji
	-- Haidate add Counter under Third Eye. Uncomment it to use it.
	-- sets.OffenseMode.Seigan['Third Eye'] = {
	--	legs={ name="Sakonji Haidate +3", augments={'Enhances "Shikikoyo" effect',}},
	-- }

	-- Aftermath sets, merged over the engaged set while the matching Aftermath is up. Masamune's
	-- Aftermath acts on melee attacks, so its sets are here.
	sets.OffenseMode.AM1 = {}
	sets.OffenseMode.AM2 = {}
	sets.OffenseMode.AM3 = {}
	sets.OffenseMode.AM1['Masamune'] = {}
	sets.OffenseMode.AM2['Masamune'] = {}
	sets.OffenseMode.AM3['Masamune'] = {}

	-- Used to Tag TH on a mob (TH4 is max in gear non-THF)
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	sets.Precast = {}

	-- 70 snapshot is Cap
	-- Rapid shot is like quick magic
	-- Snapshot is like Fast Cast

	-- True Shot Ranges (Increases RA and WS)
		-- Distances listed below are effected by Monster Size
		-- Gun ~6.5 yalms
		-- Short Bow ~8.6 yalms
		-- Crossbow ~10.7 yalms
		-- Long Bow ~ 11.8 yalms

	-- Flurry is 15% Snapshot
	-- Flurry II 30% Snapshot

	-- Ranged attack precast, where snapshot gear goes.
	sets.Precast.RA = set_combine(sets.Precast, { -- 5 Snapshot on Perun +1 Augment if used
		ammo=Ammo.RA,
		head={ name="Acro Helm", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		body={ name="Acro Surcoat", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		hands={ name="Acro Gauntlets", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		legs={ name="Acro Breeches", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		feet={ name="Acro Leggings", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		waist="Yemaya Belt",
		left_ear="Tuisto Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Crepuscular Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Smertrios's Mantle", augments={'HP+60','Rng.Acc.+20 Rng.Atk.+20','"Snapshot"+10','Damage taken-5%',}},
	})

	-- Merged over the ranged precast while Flurry is up. It needs 55 Snapshot.
	sets.Precast.RA.Flurry = set_combine(sets.Precast.RA, {

	})

	-- Merged over the ranged precast while Flurry II or Embrava is up. It needs 40 Snapshot.
	sets.Precast.RA.Flurry_II = set_combine( sets.Precast.RA.Flurry, {

	})

	-- Worn at the start of every spell. Fast cast gear goes here.
	sets.Precast.FastCast = {neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",hands="Leyline Gloves",body="Sacro Breastplate",left_ring="Lebeche Ring",right_ring="Prolix Ring"}

	-- Merged over the fast cast set when you cast Utsusemi.
	sets.Precast.Utsusemi = {}

	-- Enmity gear for Provoke (was sets.Precast.Enmity). The engine does not merge this set into any others.
	sets.Enmity = set_combine (sets.Idle.DT, {
		ammo="Sapience Orb", -- 2
		neck="Warder's Charm +1", -- 1-8
		left_ear="Cryptic Earring", -- 4
		right_ear="Friomisi Earring", --2
		waist="Kasiri Belt", -- 3
		left_ring="Petrov Ring", -- 4
		right_ring="Eihwaz Ring", -- 5
	})

	-- ===================================================================================================================
	--		sets.Midcast
	-- ===================================================================================================================

	-- Base set for midcast
	sets.Midcast = {
		head="Loess Barbuta +1",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquac. Earring",
		body="Tartarus Platemail",hands="Leyline Gloves",left_ring="Defending Ring",right_ring="Prolix Ring",
		back="Moonlight Cape",waist="Tempus Fugit",legs="Wakido Haidate +3",feet="Amm Greaves"}

	-- Spell interruption rate down. Used under every midcast except ranged attacks.
	sets.Midcast.SIRD = {}

	-- Merged over the spell interruption set when you cast Utsusemi from your ninja subjob.
	sets.Midcast.Utsusemi = {}

	-- Ranged Attack Gear (Normal Midshot)
	sets.Midcast.RA = set_combine(sets.Midcast, {
		ammo=Ammo.RA,
		head={ name="Sakonji Kabuto +3", augments={'Enhances "Ikishoten" effect',}},
		body="Kasuga Domaru +3",
		hands="Volte Mittens",
		legs="Wakido Haidate +3",
		feet="Volte Spats",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Yemaya Belt",
		left_ear="Telos Earring",
		right_ear="Crep. Earring",
		right_ring="Ilabrat Ring",
		left_ring="Crepuscular Ring",
		back={ name="Smertrios's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Damage taken-5%',}},
	})

	-- ACC mode, for high accuracy. (Ammo.ACC is not defined by this file, so the arrow stays.)
	sets.Midcast.RA.ACC = {

	}

	-- CRIT mode is not offered above, so the engine never reads this set. To use it, add 'CRIT' to
	-- the offense modes with its engaged and idle sets, then uncomment it.
	-- sets.Midcast.RA.CRIT = {}

	-- Ranged Aftermath sets, merged over the ranged midcast while the matching Aftermath is up.
	sets.Midcast.RA.AM1 = {}
	sets.Midcast.RA.AM2 = {}
	sets.Midcast.RA.AM3 = {}
	sets.Midcast.RA.AM1['Yoichinoyumi'] = {}
	sets.Midcast.RA.AM2['Yoichinoyumi'] = {}
	sets.Midcast.RA.AM3['Yoichinoyumi'] = {}

	-- ===================================================================================================================
	--		sets.JA
	-- ===================================================================================================================

	sets.JA = {}
	sets.JA["Meikyo Shisui"] = {}
	sets.JA["Berserk"] = {}
	sets.JA["Warcry"] = {}
	sets.JA["Defender"] = {}
	sets.JA["Aggressor"] = {}
	sets.JA["Provoke"] = sets.Enmity
	sets.JA["Third Eye"] = {}
	sets.JA["Meditate"] = {
		head="Wakido Kabuto +3",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%','Phys. dmg. taken-8%',}},
	}
	sets.JA["Warding Circle"] = {
		head="Wakido Kabuto +3",
	}
	sets.JA["Shikikoyo"] = {}
	sets.JA["Hasso"] = {}
	sets.JA["Seigan"] = {}
	sets.JA["Sengikori"] = {}
	sets.JA["Hamanoha"] = {}
	sets.JA["Hagakure"] = {}
	sets.JA["Konzen-ittai"] = {}
	sets.JA["Yaegasumi"] = {}

	-- Merged over sets.Idle when you use a Waltz. Waltzes do not use sets.JA.
	sets.Waltz = {}

	-- ===================================================================================================================
	--		sets.WS
	-- ===================================================================================================================

	-- Default Weapon Skill set base
	sets.WS = {
		ammo="Coiste Bodhar",
		head="Mpaca's Cap",
		body="Sakonji Domaru +3",
		hands="Kasuga Kote +2",
		legs="Hiza. Hizayoroi +2",
		feet="Kas. Sune-Ate +2",
		neck="Sam. Nodowa +1",
		waist="Sailfi Belt +1",
		left_ear="Schere Earring",
		right_ear={ name="Kasuga Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%','Phys. dmg. taken-8%',}},
	}

	-- Merged over sets.WS on every ranged weaponskill so the weaponskill fires the arrow.
	sets.WS.RA = { ammo = Ammo.RA }

	-- Worn on weaponskills in ACC mode, merged after the set named for the weaponskill.
	sets.WS.ACC = {head="Wakido Kabuto +3",neck="Moonbeam Nodowa",left_ear="Mache Earring +1",right_ear="Telos Earring",body="Sakonji Domaru +3",hands="Wakido Kote +3",left_ring="Ramuh Ring +1",feet="Wakido Sune. +3"}

	sets.WS.SB = sets.Subtle_Blow

	-- CRIT mode is not offered above, so the engine never reads this set.
	-- sets.WS.CRIT = {
	--	right_ear={ name="Schere Earring", augments={'Path: A',}},
	--	ammo="Coiste Bodhar",
	-- }

	-- Merged over every weaponskill while Buff Level (Alt+F12) is HighBuff, for physical damage
	-- limit gear. A ranged weaponskill uses sets.WS.RA.HighBuff instead.
	sets.WS.HighBuff = {}
	sets.WS.ACC.HighBuff = {}
	sets.WS.RA.HighBuff = {}

	-- Aftermath sets for weaponskills. Dojikiri Yasutsuna's Aftermath raises the damage of the
	-- skillchains your weaponskills make, so the Dojikiri mode's sets are here.
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}
	sets.WS.AM1['Dojikiri'] = {}
	sets.WS.AM2['Dojikiri'] = {}
	sets.WS.AM3['Dojikiri'] = {}

	-- Sets named for one weaponskill, merged over sets.WS.
	sets.WS["Tachi: Enpi"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Hobaku"] = set_combine (sets.WS, {})
	-- Jinpu is a hybrid (2 hits, wind, STR 30%), so it wears the full Nyame build instead of the
	-- generic MAB template. MidBuff set is the table below; HighBuff changes follow it.
	-- Not in the 2026-10-17 gear export (verify, then uncomment the guide pick):
	--   Moonshade Earring, Niqmaddu Ring, Knobkierrie, Sam. Nodowa +2.
	sets.WS["Tachi: Jinpu"] = set_combine (sets.WS, {
		-- ammo="Knobkierrie", -- guide pick, uncomment once owned (Coiste Bodhar stays until then)
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck={ name="Sam. Nodowa +1", augments={'Path: A',}}, -- guide pick: Fotia Gorget (not owned)
		waist={ name="Sailfi Belt +1", augments={'Path: A',}}, -- guide pick: Orpheus's Sash (not owned)
		left_ear="Schere Earring",
		right_ear="Ishvara Earring", -- guide pick: Moonshade Earring
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring", -- guide pick: Niqmaddu Ring
	})

	-- High buff: Sam. Nodowa +2 over Nodowa +1, Sroda Ring. The engine reads a weaponskill's own
	-- HighBuff child over the generic sets.WS.HighBuff.
	sets.WS["Tachi: Jinpu"].HighBuff = {
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		right_ring="Sroda Ring",
	}
	sets.WS["Tachi: Goten"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Kagero"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Koki"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Yukikaze"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Gekko"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Kasha"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Rana"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Ageha"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Fudo"] = set_combine (sets.WS, {})
	sets.WS["Tachi: Shoha"] = set_combine (sets.WS,
	{
		left_ring="Sroda Ring",
		legs={ name="Mpaca's Hose", augments={'Path: A',}},
		feet="Kas. Sune-Ate +2",
	})

	-- The Shining One mode's weaponskill.
	sets.WS["Impulse Drive"] = {}

	-- The Yoichinoyumi mode's weaponskill, merged over sets.WS.RA.
	sets.WS["Namas Arrow"] = {}

	-- Buff sets for weaponskills. Uncomment one to use it.
	-- sets.WS['Meikyo Shisui'] = {}
	-- sets.WS.Sekkanoki = {}
	-- sets.WS.Sengikori = {}
end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

-- Called when the subjob changes.
function sub_job_change_custom(new, old)
	-- A common use is switching the macro book or set.
end

-- Called before each action, after the engine's own checks. Call cancel_spell() here to stop the action.
function pretarget_custom(spell,action)

end

-- Called as each action starts. The table it returns is merged over the engine's precast set.
function precast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Called while each action is in progress.
function midcast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Called when each action ends.
function aftercast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Called when a buff is gained or lost. (Seigan and Third Eye gear is now handled by sets.OffenseMode.Seigan.)
function buff_change_custom(name,gain)
	local equipSet = {}

	return equipSet
end

-- Called whenever the engine rebuilds the idle or engaged set.
function choose_set_custom()
	local equipSet = {}

	return equipSet
end

-- Called when the player's status changes.
function status_change_custom(new,old)
	local equipSet = {}

	return equipSet
end

-- Called with any "gs c" command the engine does not handle itself, in lowercase.
function self_command_custom(command)

end

-- Called when the job file unloads, after the engine releases its keybinds and slot holds.
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind !backspace')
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
