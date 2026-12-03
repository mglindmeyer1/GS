-- Rhicter PLD (Rahvin GearSwap 2.2 layout, converted from the 2.1-style file; the Mirdain original is in "Rhicter New\")
-- Gear is owned gear plus planned pieces: Priwen, Aegis (lvl 99, Magic damage taken II -50%),
-- Sakpata's Sword and the Souveran +1 set.

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

-- The item that "gs c food" uses.
Food = "Miso Ramen"

-- The offense modes this job cycles through. Each needs a sets.OffenseMode.<Mode> and a
-- sets.Idle.<Mode> below. DT is the capped-DT set, MEVA the max magic evasion set (also capped DT)
-- and MDT is the Priwen-friendly Magic Damage Taken set that used to be the Ongo set.
state.OffenseMode:options('TP', 'ACC', 'DT', 'PDT', 'MEVA', 'MDT', 'AoE')
state.OffenseMode:set('DT')

-- No job-specific modes.
UI_Name = ''
UI_Name2 = ''

-- Weapon modes. Each one needs a sets.Weapons['<Mode>'] of the same name below.
state.WeaponMode:options('SakpataPriwen', 'SakpataAegis', 'MagPriwen', 'NaeglingBlurred', 'Shining One', 'None')
state.WeaponMode:set('SakpataPriwen')

-- The weapon lock (F10) and the one to start in. Locked keeps the pair the weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked', 'Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff', 'HighBuff')
state.BuffLevel:set('MidBuff')

-- Called once at load, below, to pick the macro set for the subjob.
function Macro_Sub_Job()
	local macro = 1
	if player.sub_job == 'NIN' then
		macro = 2
	elseif player.sub_job == 'RUN' then
		macro = 9
	elseif player.sub_job == 'RDM' then
		macro = 6
	elseif player.sub_job == 'BLU' then
		macro = 8
		send_command('wait 2;aset set tanking')
	elseif player.sub_job == 'DNC' then
		macro = 4
	else
		macro = 1 --War/Etc
	end
	return macro
end

-- The lockstyle set, macro book and macro set that jobsetup applies at load.
LockStylePallet = "13"
MacroBook = "10"
MacroSet = Macro_Sub_Job()

-- Apply the macro book, macro set and lockstyle, bind the mode keys, and print the key list.
jobsetup(LockStylePallet, MacroBook, MacroSet)

-- Ability hotkeys carried over from the old file (plain game commands, nothing engine specific).
send_command('bind ^backspace input /ja "Shield Bash" <t>')
send_command('bind @backspace input /ja "Cover" <stpt>')
send_command('bind !backspace input /ja "Sentinel" <me>')
send_command('bind @= input /ja "Chivalry" <me>')
send_command('bind != input /ja "Palisade" <me>')
send_command('bind ^delete input /ja "Provoke" <stnpc>')
send_command('bind !delete input /ma "Cure IV" <stal>')
send_command('bind @delete input /ma "Flash" <stnpc>')

function get_sets()

	-- ===================================================================================================================
	--		sets.Weapons
	-- ===================================================================================================================

	-- Weapon sets, one per weapon mode above. Both hands live here, so no other set names main or sub.
	sets.Weapons = {}
	sets.Weapons['SakpataPriwen'] = { main = "Sakpata's Sword", sub = "Priwen" }
	sets.Weapons['SakpataAegis'] = { main = "Sakpata's Sword", sub = "Aegis" }
	sets.Weapons['MagPriwen'] = { main = "Malignance Sword", sub = "Priwen" }
	sets.Weapons['NaeglingBlurred'] = { main = "Naegling", sub = "Blurred Shield +1" }
	-- Two-handed polearm. Rhicter has no grip PLD can wear (Kaja Grip is not PLD), so there is no sub.
	-- Alber Strap is the PLD grip if you pick one up: sub="Alber Strap"
	sets.Weapons['Shining One'] = { main = "Shining One" }
	sets.Weapons['None'] = {}

	-- The shield is part of each weapon mode, so nothing extra goes in the offhand.
	sets.Weapons.Shield = {}

	-- Merged whole over a Cure, Curaga or Cura cast on Lightsday or in Light weather. Left empty,
	-- the engine puts Chatoyant Staff in main alone if you carry one. Rhicter does not.
	sets.Weapons['Light Bonus'] = {}

	-- ===================================================================================================================
	--		sets.Idle
	-- ===================================================================================================================

	-- Worn while idle. Every action's precast and midcast also start from this set.
	sets.Idle = {
		ammo = "Staunch Tathlum",
		head = "Sakpata's Helm",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Sakpata's Cuisses",
		feet = "Sakpata's Leggings",
	}

	-- Worn over sets.Idle while idle in the matching offense mode.
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})

	-- Caps DT: DT/PDT/BDT 74% with Priwen / 68% with Aegis (cap 50; measured in game 2026-11-08, with Moonbeam Ring).
	-- Also PDT -5% from Souveran Schuhs +1.
	-- (Totals above were measured before the Alabaster Earring and Murky Ring were added below.)
	sets.Idle.DT = set_combine(sets.Idle, {
		right_ear = "Alabaster Earring", -- DT-5, HP+100 (was Eabani Earring)
		left_ring = "Moonbeam Ring", -- HP, DT-4, ACC, TP (was Purity Ring)
		right_ring = "Murky Ring", -- DT-10, SIRD 3 (was Moonbeam Ring)
		feet = "Souveran Schuhs +1",
	})

	sets.Idle.PDT = set_combine(sets.Idle, {})

	-- Magic Damage Taken set: MDT 78% with Priwen / 122% with Aegis (measured in game 2026-11-08, with Moonbeam Ring)
	-- (Terminal Helm, Souv. Handsch. +1, Purity Ring)
	sets.Idle.MDT = set_combine(sets.Idle, {
		head = "Terminal Helm",
		hands = "Souv. Handsch. +1",
		right_ear = "Alabaster Earring", -- DT-5, HP+100 (was Eabani Earring)
		right_ring = "Murky Ring", -- DT-10, SIRD 3 (was Moonbeam Ring); Purity Ring stays for MDT
		feet = "Nyame Sollerets",
	})

	-- Max magic evasion with DT still capped: 63% with Priwen / 57% with Aegis.
	sets.Idle.MEVA = set_combine(sets.Idle, {
		right_ring = "Moonbeam Ring",
		back = "Rudianos's Mantle",
		feet = "Nyame Sollerets",
	})

	sets.Idle.AoE = set_combine(sets.Idle, {})

	-- Worn over the idle set while resting.
	sets.Idle.Resting = {
		hands = "Souv. Handsch. +1",
		feet = "Souveran Schuhs +1",
	}

	-- Worn over the idle set while moving and not engaged.
	sets.Movement = { right_ring = "Shneddick Ring" }

	-- Worn while another character on this machine, running this engine, casts on you.
	-- sets.Cursna_Received is also the Doom set.
	sets.Cure_Received = { body = "Souveran Cuirass +1", legs = "Souv. Diechlings +1" }
	sets.Cursna_Received = {
		neck = "Loricate Torque +1",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		waist = "Flume Belt",
	}
	sets.Phalanx_Received = {
		hands = "Souv. Handsch. +1",
		back = "Moonbeam Cape",
		legs = "Sakpata's Cuisses",
		feet = "Souveran Schuhs +1",
	}

	-- Worn over the idle and engaged sets while Cover is up (engaged copy is set below).
	sets.Idle.Cover = {
		body = "Sakpata's Plate",
	}

	-- ===================================================================================================================
	--		sets.OffenseMode
	-- ===================================================================================================================

	-- The engaged base, merged first in every offense mode. The mode's own set goes over it.
	sets.OffenseMode = set_combine(sets.Idle, {
		ammo = "Coiste Bodhar",
		head = "Flam. Zucchetto +2",
		neck = "Asperity Necklace",
		left_ear = "Mache Earring",
		right_ear = "Ishvara Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Petrov Ring",
		right_ring = "Moonbeam Ring", -- HP, DT, ACC, TP (was Flamma Ring)
		back = "Rudianos's Mantle",
		waist = "Sailfi Belt +1",
		legs = "Flamma Dirs +2",
		feet = "Flam. Gambieras +2",
	})

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {
		feet = "Sulev. Leggings +2",
	})

	-- DT, MEVA and MDT engaged use their idle sets.
	sets.OffenseMode.DT = set_combine(sets.Idle.DT, {})

	sets.OffenseMode.PDT = set_combine(sets.OffenseMode, {
		ammo = "Staunch Tathlum",
		neck = "Loricate Torque +1",
		legs = "Sakpata's Cuisses",
		feet = "Sakpata's Leggings",
	})

	sets.OffenseMode.MEVA = set_combine(sets.Idle.MEVA, {})
	sets.OffenseMode.MDT = set_combine(sets.Idle.MDT, {})
	sets.OffenseMode.AoE = set_combine(sets.OffenseMode, {})

	-- Cover works in every engaged mode.
	sets.OffenseMode.Cover = sets.Idle.Cover

	-- Treasure Hunter gear. Rhicter has none, so the set is empty.
	sets.TreasureHunter = {}

	-- Subtle Blow gear. The engine does not read this, it is a building block.
	sets.Subtle_Blow = {
		body = "Sakpata's Plate",
		feet = "Sakpata's Leggings",
		hands = "Sakpata's Gauntlets",
		right_ring = "Chirich Ring",
	}

	-- The enmity base for the abilities and spells below. The engine does not read it.
	sets.Enmity = {
		ammo = "Staunch Tathlum",
		head = "Souv. Schaller +1",
		neck = "Moonbeam Necklace",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Souveran Cuirass +1",
		hands = "Souv. Handsch. +1",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Rudianos's Mantle",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Souveran Schuhs +1",
	}

	-- Spell interruption friendly enmity base, used by Flash, Divine and blue magic below.
	sets.Enmity_SIRD = {
		ammo = "Staunch Tathlum",
		head = "Souv. Schaller +1",
		neck = "Moonbeam Necklace",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Rudianos's Mantle",
		waist = "Flume Belt",
		legs = "Sakpata's Cuisses",
		feet = "Sakpata's Leggings",
	}

	-- DT flavored enmity base, worn for abilities in DT and PDT mode (see precast_custom below).
	sets.Enmity_DT = {
		ammo = "Staunch Tathlum",
		head = "Souv. Schaller +1",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Souveran Cuirass +1",
		hands = "Souv. Handsch. +1",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Souveran Schuhs +1",
	}

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	sets.Precast = {}

	-- Fast cast gear, worn at the start of every spell.
	sets.Precast.FastCast = {
		head = "Sakpata's Helm",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Sakpata's Leggings",
	}
	sets.Precast.Cure = {}
	sets.Precast.Enhancing = {
		waist = "Flume Belt",
	}

	-- ===================================================================================================================
	--		sets.Midcast
	-- ===================================================================================================================

	-- The base for every cast. sets.Idle is merged underneath it on every midcast.
	sets.Midcast = set_combine(sets.Idle, {
		back = "Rudianos's Mantle",
	})

	-- Spell interruption rate down. Merged under every midcast, so any specific set overwrites it.
	sets.Midcast.SIRD = {
		ammo = "Staunch Tathlum",
		head = "Souv. Schaller +1",
		neck = "Moonbeam Necklace",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Rudianos's Mantle",
		waist = "Flume Belt",
		legs = "Sakpata's Cuisses",
		feet = "Sakpata's Leggings",
	}

	-- Magic evasion gear for every spell you cast in MEVA mode. It goes on top of the spell
	-- interruption set, and the spell's own set goes on top of it. Only the pieces that differ
	-- from the idle set are listed. Cure keeps its own gear (no MEVA child on it).
	sets.Midcast.MEVA = {
		right_ring = "Moonbeam Ring",
		back = "Rudianos's Mantle",
		feet = "Nyame Sollerets",
	}

	-- Cure gear, also used for the blue magic healing spells below.
	local CURE = {
		ammo = "Staunch Tathlum",
		head = "Souv. Schaller +1",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Sakpata's Cuisses",
		feet = "Sakpata's Leggings",
	}

	-- Enhancing gear, also the base of the Stoneskin, Protect, Shell and Phalanx sets.
	local ENH = {
		ammo = "Staunch Tathlum",
		head = "Sakpata's Helm",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Souv. Handsch. +1",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Olympus Sash",
		legs = "Sakpata's Cuisses",
		feet = "Sakpata's Leggings",
	}

	-- Cure spells.
	sets.Midcast.Cure = set_combine(CURE, {})
	sets.Midcast.Cure.Self = {}
	sets.Midcast.Cure.Others = {}

	-- Enhancing magic. Raise and the other healing spells that are not cures use it too.
	sets.Midcast.Enhancing = set_combine(ENH, {})
	sets.Midcast.Enhancing.Others = {}
	-- Only the slots the enhancing set names that magic evasion changes.
	sets.Midcast.Enhancing.MEVA = {
		right_ring = "Moonbeam Ring",
		back = "Rudianos's Mantle",
		feet = "Nyame Sollerets",
	}

	-- Divine magic. Flash has a set of its own below.
	sets.Midcast.Divine = set_combine(sets.Idle, sets.Enmity, sets.Midcast.SIRD, {})
	sets.Midcast.Divine.MEVA = {
		right_ring = "Moonbeam Ring",
		feet = "Nyame Sollerets",
	}

	-- Enfeebling magic.
	sets.Midcast.Enfeebling = {}
	sets.Midcast.Dark = {}

	-- Blue magic from a blue mage subjob. The engine sorts each blue spell into one of these by its
	-- own lists: Enmity (Jettatura, Sheep Song, Geist Wall...), Healing (Healing Breeze, Wild
	-- Carrot...), Buff (Cocoon...), Nuke, ACC.
	sets.Midcast.BlueMagic = {}
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Enmity, {})
	sets.Midcast.BlueMagic.Healing = set_combine(CURE, {})
	sets.Midcast.BlueMagic.Buff = set_combine(sets.Enmity_SIRD, {})
	sets.Midcast.BlueMagic.Nuke = {}
	sets.Midcast.BlueMagic.ACC = {}

	-- Sets named for one spell. Such a set takes the place of the spell's family set (Phalanx is
	-- merged over the enhancing set instead).
	sets.Midcast["Stoneskin"] = set_combine(ENH, { waist = "Flume Belt" })
	sets.Midcast["Protect"] = set_combine(ENH, { right_ring = "Chirich Ring" })
	sets.Midcast["Shell"] = set_combine(ENH, { right_ring = "Chirich Ring" })

	sets.Midcast["Phalanx"] = set_combine(ENH, {
		hands = "Souv. Handsch. +1",
		back = "Moonbeam Cape",
		legs = "Sakpata's Cuisses",
		feet = "Souveran Schuhs +1",
	})

	sets.Midcast["Reprisal"] = {
		head = "Souv. Schaller +1",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Souveran Cuirass +1",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Sakpata's Leggings",
	}

	sets.Midcast["Crusade"] = {
		head = "Souv. Schaller +1",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Souveran Cuirass +1",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Sakpata's Leggings",
	}

	sets.Midcast["Flash"] = set_combine(sets.Idle, sets.Enmity, sets.Midcast.SIRD, {})
	sets.Midcast["Stun"] = set_combine(sets.Enmity, {})

	-- In MEVA mode these spell sets take the magic evasion pieces for the slots they name,
	-- so magic evasion wins there as it did before.
	sets.Midcast["Flash"].MEVA = { right_ring = "Moonbeam Ring", feet = "Nyame Sollerets" }
	sets.Midcast["Stoneskin"].MEVA = { right_ring = "Moonbeam Ring", back = "Rudianos's Mantle", feet = "Nyame Sollerets" }
	sets.Midcast["Protect"].MEVA = { right_ring = "Moonbeam Ring", back = "Rudianos's Mantle", feet = "Nyame Sollerets" }
	sets.Midcast["Shell"].MEVA = { right_ring = "Moonbeam Ring", back = "Rudianos's Mantle", feet = "Nyame Sollerets" }
	sets.Midcast["Phalanx"].MEVA = { right_ring = "Moonbeam Ring", back = "Rudianos's Mantle", feet = "Nyame Sollerets" }
	sets.Midcast["Reprisal"].MEVA = { right_ring = "Moonbeam Ring", back = "Rudianos's Mantle", feet = "Nyame Sollerets" }
	sets.Midcast["Crusade"].MEVA = { right_ring = "Moonbeam Ring", back = "Rudianos's Mantle", feet = "Nyame Sollerets" }
	sets.Midcast["Stun"].MEVA = { right_ring = "Moonbeam Ring", feet = "Nyame Sollerets" }

	-- ===================================================================================================================
	--		sets.JA
	-- ===================================================================================================================

	-- Job abilities. sets.JA is worn for every ability, and a set named for the ability goes over it.
	sets.JA = {}
	sets.JA["Invincible"] = set_combine(sets.Enmity, { legs = "Sakpata's Cuisses" })
	sets.JA["Holy Circle"] = set_combine(sets.Enmity, { feet = "Sakpata's Leggings" })
	sets.JA["Sentinel"] = set_combine(sets.Enmity, { feet = "Sakpata's Leggings" })
	sets.JA["Rampart"] = set_combine(sets.Enmity, {})
	sets.JA["Fealty"] = set_combine(sets.Enmity, { body = "Sakpata's Plate" })
	sets.JA["Divine Emblem"] = set_combine(sets.Enmity, { feet = "Sakpata's Leggings" })
	sets.JA["Cover"] = set_combine(sets.Enmity, { body = "Sakpata's Plate" })
	sets.JA["Shield Bash"] = set_combine(sets.Enmity, { hands = "Sakpata's Gauntlets" })
	sets.JA["Provoke"] = set_combine(sets.Enmity, {})
	sets.JA["Warcry"] = set_combine(sets.Enmity, {})
	sets.JA["Palisade"] = set_combine(sets.Enmity, {})
	sets.JA["Intervene"] = set_combine(sets.Enmity, {})
	sets.JA["Defender"] = set_combine(sets.Enmity, {})
	sets.JA["Berserk"] = set_combine(sets.Enmity, {})
	sets.JA["Aggressor"] = set_combine(sets.Enmity, {})
	sets.JA["Chivalry"] = {
		head = "Nyame Helm",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Rudianos's Mantle",
		waist = "Flume Belt",
		legs = "Nyame Flanchard",
		feet = "Sakpata's Leggings",
	}

	-- DT versions of the ability sets. precast_custom below swaps them in while in DT or PDT mode.
	sets.JA["Invincible_DT"] = set_combine(sets.Enmity_DT, { legs = "Sakpata's Cuisses" })
	sets.JA["Holy Circle_DT"] = set_combine(sets.Enmity_DT, { feet = "Sakpata's Leggings" })
	sets.JA["Sentinel_DT"] = set_combine(sets.Enmity_DT, { feet = "Sakpata's Leggings" })
	sets.JA["Rampart_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Fealty_DT"] = set_combine(sets.Enmity_DT, { body = "Sakpata's Plate" })
	sets.JA["Divine Emblem_DT"] = set_combine(sets.Enmity_DT, { feet = "Sakpata's Leggings" })
	sets.JA["Cover_DT"] = set_combine(sets.Enmity_DT, { body = "Sakpata's Plate" })
	sets.JA["Shield Bash_DT"] = set_combine(sets.Enmity_DT, { hands = "Sakpata's Gauntlets" })
	sets.JA["Provoke_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Warcry_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Palisade_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Intervene_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Defender_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Berserk_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Aggressor_DT"] = set_combine(sets.Enmity_DT, {})
	sets.JA["Chivalry_DT"] = {
		head = "Nyame Helm",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Nyame Flanchard",
		feet = "Sakpata's Leggings",
	}

	-- ===================================================================================================================
	--		sets.WS
	-- ===================================================================================================================

	-- Worn on every weaponskill. The set named for the weaponskill goes over it, then the offense
	-- mode's set (sets.WS.ACC, sets.WS.DT and so on).
	sets.WS = {
		ammo = "Coiste Bodhar",
		head = "Flam. Zucchetto +2",
		neck = "Asperity Necklace",
		left_ear = "Mache Earring",
		right_ear = "Ishvara Earring",
		body = "Sakpata's Plate",
		hands = "Sakpata's Gauntlets",
		left_ring = "Petrov Ring",
		right_ring = "Begrudging Ring",
		back = "Rudianos's Mantle",
		waist = "Sailfi Belt +1",
		legs = "Sakpata's Cuisses",
		feet = "Sulev. Leggings +2",
	}

	sets.WS.ACC = {
		legs = "Flamma Dirs +2",
	}

	-- Worn on weaponskills in DT mode.
	sets.WS.DT = {
		head = "Souv. Schaller +1",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Souv. Handsch. +1",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Souveran Schuhs +1",
	}
	sets.WS.PDT = {
		head = "Souv. Schaller +1",
		neck = "Loricate Torque +1",
		left_ear = "Thureous Earring",
		right_ear = "Eabani Earring",
		body = "Sakpata's Plate",
		hands = "Souv. Handsch. +1",
		left_ring = "Purity Ring",
		right_ring = "Chirich Ring",
		back = "Moonbeam Cape",
		waist = "Flume Belt",
		legs = "Souv. Diechlings +1",
		feet = "Souveran Schuhs +1",
	}

	sets.WS.WSD = {}

	-- Worn over every weaponskill while Buff Level (Alt+F12) is HighBuff, for physical damage
	-- limit gear. Empty until Rhicter has some.
	sets.WS.HighBuff = {}

	-- Sword weaponskills.
	sets.WS["Fast Blade"] = {}
	sets.WS["Burning Blade"] = {}
	sets.WS["Red Lotus Blade"] = {}
	sets.WS["Shining Blade"] = {}
	sets.WS["Seraph Blade"] = {}
	sets.WS["Circle Blade"] = {}
	sets.WS["Spirits Within"] = {}
	sets.WS["Swift Blade"] = {}
	sets.WS["Vorpal Blade"] = {}
	sets.WS["Requiescat"] = {}
	sets.WS["Chant du Cygne"] = {}
	sets.WS["Savage Blade"] = {}

	sets.WS["Flat Blade"] = {
		head = "Flam. Zucchetto +2",
		body = "Flamma Korazin +2",
		hands = "Flam. Manopolas +2",
		legs = "Flamma Dirs +2",
		feet = "Flam. Gambieras +2",
	}

	sets.WS["Sanguine Blade"] = {
		head = "Pixie Hairpin +1",
		body = "Nyame Mail",
		hands = "Nyame Gauntlets",
		legs = "Nyame Flanchard",
		feet = "Nyame Sollerets",
	}

	sets.WS["Atonement"] = {
		head = "Souv. Schaller +1",
		body = "Souveran Cuirass +1",
		hands = "Sakpata's Gauntlets",
		legs = "Souv. Diechlings +1",
		feet = "Sulev. Leggings +2",
	}

	-- A place for sets of your own. The engine never reads sets.Custom.
	sets.Custom = {}

	-- Idle Block and Kiting sets from the old file. Nothing selects them, call them from a hook.
	sets.Custom.Block = set_combine(sets.Idle, {
		hands = "Souv. Handsch. +1",
		right_ring = "Chirich Ring",
		back = "Rudianos's Mantle",
	})
	sets.Custom.Kiting = set_combine(sets.Idle, {})

end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

-- Called when the subjob changes.
function sub_job_change_custom(new, old)
	-- Typically used to change the macro book or set.
end

-- Called before each action, after the engine's own checks. Call cancel_spell() here to stop the
-- action.
function pretarget_custom(spell, action)

end

-- Called as each action starts. The table it returns is merged over the engine's precast set.
function precast_custom(spell)
	local equipSet = {}
	-- In DT and PDT mode an ability wears its DT enmity set when one exists.
	if spell.type == 'JobAbility' then
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'PDT' then
			if sets.JA[spell.name .. "_DT"] then
				equipSet = sets.JA[spell.name .. "_DT"]
			end
		end
	end
	return equipSet
end

-- Called while each action is in progress. The table it returns is merged over the engine's
-- midcast set. (MEVA mode is now handled by sets.Midcast.MEVA, so nothing is needed here.)
function midcast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Called when each action ends.
function aftercast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Called when a buff is gained or lost.
function buff_change_custom(name, gain)
	local equipSet = {}

	-- Tell the party when Rampart, Sentinel or Invincible wears off.
	if name == "Rampart" and not gain then
		send_command('input /p Rampart [OFF]')
	elseif name == "Sentinel" and not gain then
		send_command('input /p Sentinel [OFF]')
	elseif name == "Invincible" and not gain then
		send_command('input /p Invincible [OFF]')
	end

	return equipSet
end

-- Called whenever the engine rebuilds the idle or engaged set.
function choose_set_custom()
	local equipSet = {}

	return equipSet
end

-- Called when the player's status changes, such as engaging, disengaging or resting.
function status_change_custom(new, old)
	local equipSet = {}

	return equipSet
end

-- Called with any "gs c" command the engine does not handle itself, in lowercase.
function self_command_custom(command)

end

-- Called when the job file unloads, after the engine releases its keybinds and slot holds.
function user_file_unload()
	send_command('unbind ^backspace')
	send_command('unbind @backspace')
	send_command('unbind !backspace')
	send_command('unbind @=')
	send_command('unbind !=')
	send_command('unbind ^delete')
	send_command('unbind !delete')
	send_command('unbind @delete')
end

-- Called when a pet is summoned or lost.
function pet_change_custom(pet, gain)
	local equipSet = {}

	return equipSet
end

-- Called when a pet's action ends.
function pet_aftercast_custom(spell)
	local equipSet = {}

	return equipSet
end

-- Called while a pet's action is in progress.
function pet_midcast_custom(spell)
	local equipSet = {}

	return equipSet
end
