-- Rhicter WAR (Rahvin GearSwap 2.2 layout; gear from export 2026-10-15 18-17-21, built from the Aneybug_WAR template)

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

-- The in-game equip set used for lockstyle, and the macro book and set to switch to on load.
LockStylePallet = "4"
MacroBook = "1"
MacroSet = "1"

-- The food item "gs c food" uses.
Food = "Grape Daifuku +1"

-- Use a Remedy on paralysis or silence, and a Holy Water on doom, automatically.
AutoItem = false

-- Pick a random lockstyle from Lockstyle_List each time this file loads.
Random_Lockstyle = false

-- The equip sets the random lockstyle picks from.
Lockstyle_List = {1,2,6,12}

-- The offense modes this file offers. Every mode needs a sets.OffenseMode.<Mode> and a sets.Idle.<Mode>.
-- (The old PDL mode is gone in 2.2: its gear is in sets.WS.HighBuff, worn at Buff Level HighBuff.)
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA','CRIT','SB')

-- The offense mode to start in.
state.OffenseMode:set('DT')

-- The weapon modes, each naming a sets.Weapons entry below (no Great Axe / Axe owned yet).
state.WeaponMode:options('Savage Blade','Shining One','Unlocked')
state.WeaponMode:set('Savage Blade')

-- The weapon lock (F10), and the one to start in.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

-- Apply the macro book, macro set and lockstyle, bind the mode keys, and print the key list.
jobsetup (LockStylePallet,MacroBook,MacroSet)

function get_sets()

	-- Augmented Ambuscade capes (from export 2026-11-07 15-52-07).
	gear = gear or {}
	gear.tp_back = { name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
	gear.ws_back = { name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}

	-- ===================================================================================================================
	--		sets.Weapons
	-- ===================================================================================================================

	sets.Weapons = {}

	-- Dual wield (/NIN or /DNC) uses Blurred Knife +1 in the off hand
	sets.Weapons['Savage Blade'] = {
		main="Naegling",
		sub="Blurred Knife +1",
	}
	sets.Weapons['Shining One'] = {
		main="Shining One",
		sub="Kaja Grip",
	}
	-- This stops GS from changing weapons (Abyssea Proc etc)
	sets.Weapons['Unlocked'] = {}

	-- Worn in the offhand whenever the main is one-handed and no dual-wield trait is active.
	sets.Weapons.Shield = {
		sub="Blurred Shield +1",
	}
	-- Worn over the idle set when you are put to sleep, and held until the sleep ends.
	sets.Weapons.Sleep = {}

	-- ===================================================================================================================
	--		sets.Idle
	-- ===================================================================================================================

	-- Base set for when the player is not engaged or casting.  Max DT.
	sets.Idle = {
		ammo="Staunch Tathlum",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Alabaster Earring", -- DT-5, HP+100 (was Eabani Earring)
		right_ear="Infused Earring",
		left_ring="Murky Ring", -- DT-10, SIRD 3 (was Warp Ring)
		right_ring="Moonbeam Ring", -- HP, DT-4 (was Shneddick Ring; sets.Movement still wears Shneddick while moving)
		back="Moonbeam Cape",
	}

	-- Idle sets per offense mode, merged over sets.Idle in the matching mode.
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}
	sets.Idle.PDT = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {
		head="Sakpata's Helm",
	})

	-- Merged over the idle set while you are moving and not engaged.
	sets.Movement = {
		right_ring="Shneddick Ring",
	}

	-- Worn when another character on this machine, also running this engine, casts on you.
	-- sets.Cursna_Received is also the doom set. (No Cursna gear owned.)
	sets.Cure_Received = {}
	sets.Cursna_Received = {}

	-- Subtle Blow I from owned gear
	sets.Subtle_Blow = {
		body="Flamma Korazin +2",
		hands="Sakpata's Gauntlets",
		neck="Subtlety Spec.",
		left_ear="Schere Earring",
		left_ring="Chirich Ring",
		right_ring="Chirich Ring",
	}

	-- ===================================================================================================================
	--		sets.OffenseMode
	-- ===================================================================================================================

	-- Max offense (TP)
	sets.OffenseMode = {
		ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
		neck="War. Beads +1",
		waist="Ioskeha Belt",
		left_ear="Schere Earring",
		right_ear= gear.telos,
		left_ring="Petrov Ring",
		right_ring="Moonbeam Ring", -- HP, DT, ACC, TP (was Chirich Ring)
		back=gear.tp_back,
	}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {
		feet="Sakpata's Leggings",
		left_ring="Chirich Ring",
		right_ring="Chirich Ring",
	})

	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		hands="Flam. Manopolas +2",
		left_ring="Begrudging Ring",
	})

	-- Hybrid (default): full Sakpata's + Loricate + TP cape (Cichol's Dbl.Atk)
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		ammo="Staunch Tathlum",
		head="Sakpata's Helm",
		feet="Sakpata's Leggings",
		left_ear="Alabaster Earring", -- DT-5, HP+100 (was Schere Earring)
		left_ring="Murky Ring", -- DT-10, SIRD 3 (was Petrov Ring); Moonbeam Ring stays in the right slot
		back=gear.tp_back,
	})

	-- DT plus Flume Belt for extra PDT
	sets.OffenseMode.PDT = set_combine(sets.OffenseMode.DT, {
		waist="Flume Belt",
	})

	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {
		left_ear="Eabani Earring",
	})

	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow, {
		feet="Sakpata's Leggings",
	})

	-- Aftermath sets, merged over the engaged set while the matching Aftermath is up.
	sets.OffenseMode.AM = {}  -- This is for Relic AM only
	sets.OffenseMode.AM1 = {} -- All AM1 Types
	sets.OffenseMode.AM2 = {} -- All AM2 Types
	sets.OffenseMode.AM3 = {} -- All AM3 Types

	-- Merged over the engaged set while the Dual Wield trait is active and the main weapon is
	-- one-handed (/NIN or /DNC).
	sets.DualWield = {
    waist = gear.reiki,
		right_ear="Eabani Earring",
	}

	-- Treasure Hunter gear. Rhicter has none, so the set is empty.
	sets.TreasureHunter = {}

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	sets.Precast = set_combine(sets.Idle, {})

	-- Worn at the start of every spell. Fast cast gear goes here (none owned yet).
	sets.Precast.FastCast = {}
	sets.Precast.Cure = {}
	sets.Precast.Enhancing = {}

	-- Enmity gear for Provoke (was sets.Precast.Enmity). The engine does not merge this set into others.
	sets.Enmity = {
		head="Pummeler's Mask +3",
		body="Souv. Cuirass +1",
		hands="Pumm. Mufflers +3",
		feet="Souveran Schuhs +1",
		left_ring="Petrov Ring",
	}

	-- Merged over the fast cast set when you cast Utsusemi.
	sets.Precast.Utsusemi = {}

	-- Ranged attack precast, where snapshot gear goes. Flurry and Flurry_II are the only child sets.
	sets.Precast.RA = {}
	sets.Precast.RA.Flurry = {}
	sets.Precast.RA.Flurry_II = {}

	-- ===================================================================================================================
	--		sets.Midcast
	-- ===================================================================================================================

	-- Base set for midcast - uses idle for survivability
	sets.Midcast = set_combine(sets.Idle, {})
	sets.Midcast.SIRD = {}

	sets.Midcast.Utsusemi = {}

	sets.Midcast.Enhancing = {}
	sets.Midcast.Enhancing.Others = {}
	sets.Midcast.Enfeebling = {}
	sets.Midcast.Enfeebling.MACC = {}
	sets.Midcast.Enfeebling.Potency = {}
	sets.Midcast.Enfeebling.Duration = {}

	sets.Midcast.Cure = {}
	sets.Midcast.Regen = {}

	-- Ranged attack midcast. In every offense mode but TP, the set named for the mode is merged over it.
	sets.Midcast.RA = {}
	sets.Midcast.RA.ACC = {}
	sets.Midcast.RA.CRIT = {}
	sets.Midcast.RA.AM3 = {}

	-- Dancer abilities from your dancer subjob. Each of these sets is merged over sets.Idle for its
	-- kind of ability (they do not use sets.JA).
	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, {})
	sets.Step = set_combine(sets.OffenseMode.DT, {})
	sets.Waltz = set_combine(sets.OffenseMode.DT, {})

	-- ===================================================================================================================
	--		sets.JA
	-- ===================================================================================================================

	sets.JA = {}
	sets.JA["Mighty Strikes"] = {}
	sets.JA["Berserk"] = {
		body="Pumm. Lorica +3",
		feet="Pumm. Calligae +3",
	}
	sets.JA["Warcry"] = {}
	sets.JA["Defender"] = {}
	sets.JA["Aggressor"] = {head="Pummeler's Mask +3"}
	sets.JA["Provoke"] = sets.Enmity
	sets.JA["Tomahawk"] = {}
	sets.JA["Retaliation"] = {hands="Pumm. Mufflers +3"}
	sets.JA["Restraint"] = {}
	sets.JA["Blood Rage"] = {}
	sets.JA["Brazen Rush"] = {}
	sets.JA["Warrior's Charge"] = {}

	-- ===================================================================================================================
	--		sets.WS
	-- ===================================================================================================================

	-- Default WS set base (STR / WSD)
	sets.WS = {
		ammo="Coiste Bodhar",
		head="Sakpata's Helm",
		body="Pumm. Lorica +3",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sulev. Leggings +2",
		neck="War. Beads +1",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Ishvara Earring",
		right_ear="Schere Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring",
		back=gear.ws_back,
	}

	-- Merged over sets.WS on every ranged weaponskill. Name the round you shoot here.
	sets.WS.RA = {}

	-- A building block for weaponskill damage sets.
	sets.WS.WSD = {}

	-- Weaponskill sets for each offense mode, merged after the set named for the weaponskill so
	-- their gear wins. Never merged in TP mode. Only the slots the mode changes are listed.
	sets.WS.MEVA = {
		head="Sakpata's Helm",
	}

	-- In CRIT mode, lays these crit pieces over each weaponskill's own set. Vorpal Blade below uses
	-- it as its own set.
	sets.WS.CRIT = {
		hands="Flam. Manopolas +2",
		right_ring="Begrudging Ring",
	}
	sets.WS.RA.CRIT = {}

	sets.WS.ACC = {
		waist="Ioskeha Belt",
		right_ring="Chirich Ring",
	}
	sets.WS.RA.ACC = {}

	sets.WS.SB = sets.Subtle_Blow
	sets.WS.RA.SB = {}

	-- Aftermath sets for weaponskills, merged after the weaponskill's own sets.
	sets.WS.AM = {}
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}
	sets.WS.RA.AM = {}
	sets.WS.RA.AM1 = {}
	sets.WS.RA.AM2 = {}
	sets.WS.RA.AM3 = {}

	-- Merged over every weaponskill while Buff Level (Alt+F12) is HighBuff, for physical damage
	-- limit gear (the old PDL set: Sakpata's head). A ranged weaponskill uses sets.WS.RA.HighBuff.
	sets.WS.HighBuff = {
		head="Sakpata's Helm",
	}
	sets.WS.ACC.HighBuff = {}
	sets.WS.RA.HighBuff = {}
	sets.WS.RA.ACC.HighBuff = {}

	-- Sets named for one weaponskill, merged over sets.WS (empty ones just use sets.WS).
	-- Sword
	sets.WS["Fast Blade"] = {}
	sets.WS["Burning Blade"] = {}
	sets.WS["Red Lotus Blade"] = {}
	sets.WS["Flat Blade"] = {}
	sets.WS["Shining Blade"] = {}
	sets.WS["Seraph Blade"] = {}
	sets.WS["Circle Blade"] = {}
	sets.WS["Spirits Within"] = {}
	sets.WS["Vorpal Blade"] = sets.WS.CRIT
	sets.WS["Savage Blade"] = {}
	sets.WS["Sanguine Blade"] = {}
	sets.WS["Requiescat"] = {}

	-- Polearm (Impulse Drive likes crit)
	sets.WS["Impulse Drive"] = {
		hands="Flam. Manopolas +2",
	}
	-- Leg Sweep (stun): AF+3 + magic accuracy elsewhere
	sets.WS["Leg Sweep"] = {
		head="Pummeler's Mask +3",
		body="Pumm. Lorica +3",
		hands="Pumm. Mufflers +3",
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
		left_ear="Lifestorm Earring",
		right_ear="Eabani Earring",
	}
	sets.WS["Stardiver"] = {}
	sets.WS["Sonic Thrust"] = {}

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

-- Called when a buff is gained or lost.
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
