-- Rhicter WAR (built from Aneybug_WAR.lua template, gear from export 2026-10-15 18-17-21)

-- Load and initialize the include file.
include('Mirdain-Include')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "4"
MacroBook = "1"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Grape Daifuku +1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','PDL','ACC','DT','PDT','MEVA','CRIT','SB')

--Set default mode (TP,ACC,DT,PDL)
state.OffenseMode:set('DT')

--Weapons options (no Great Axe / Axe owned yet)
state.WeaponMode:options('Savage Blade','Shining One','Unlocked')
state.WeaponMode:set('Savage Blade')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

function get_sets()

	-- TODO: Cichol's Mantle is unaugmented (no stats). Moonbeam Cape is used until it's augmented.
	-- Suggested: DEX+20/Acc+20 Atk+20/"Dbl.Atk."+10 (TP) and STR+20/Acc+20 Atk+20/WSD+10 (WS)
	gear = gear or {}
	gear.tp_back = "Moonbeam Cape"
	gear.ws_back = "Moonbeam Cape"

	-- Weapon setup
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
	sets.Weapons['Unlocked'] ={}

	-- Used when you do not have dual wield and is not a two handed weapon
	sets.Weapons.Shield = {
		sub="Blurred Shield +1",
	}
	sets.Weapons.Sleep = {}

	-- Base set for when the player is not engaged or casting.  Max DT.
	sets.Idle = {
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Eabani Earring",
		right_ear="Infused Earring",
		left_ring="Warp Ring",
		right_ring="Shneddick Ring",
		back="Moonbeam Cape",
	}
	-- 'TP','PDL','ACC','DT','PDT','MEVA','CRIT','SB'
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.Resting = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.PDT = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {
		head="Sakpata's Helm",
	})

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = {
		right_ring="Shneddick Ring",
	}

	-- Set to be used if you get cursed (no Cursna gear owned)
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
		right_ear="Mache Earring",
		left_ring="Petrov Ring",
		right_ring="Chirich Ring",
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

	-- Hybrid (default): full Sakpata's + Loricate + Moonbeam
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		head="Sakpata's Helm",
		feet="Sakpata's Leggings",
		back="Moonbeam Cape",
	})

	-- DT plus Flume Belt for extra PDT
	sets.OffenseMode.PDT = set_combine(sets.OffenseMode.DT, {
		waist="Flume Belt",
	})

	-- Physical damage limit+: Sakpata's head
	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {
		head="Sakpata's Helm",
		feet="Sakpata's Leggings",
	})

	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {
		left_ear="Eabani Earring",
	})

	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow, {
		feet="Sakpata's Leggings",
	})

	-- Aftermath sets (augment current OffenseMode)
	sets.OffenseMode.AM = {}
	sets.OffenseMode.AM1 = {}
	sets.OffenseMode.AM2 = {}
	sets.OffenseMode.AM3 = {}

	-- Dual Wield gear (/NIN or /DNC)
	sets.DualWield = {
		right_ear="Eabani Earring",
	}

	sets.Precast = set_combine(sets.Idle, {})
	sets.Precast.Cure = {}
	sets.Precast.Enhancing = {}
	sets.Precast.FastCast = {}
	sets.Precast.QuickMagic = {}

	sets.Precast.Enmity = {
		head="Pummeler's Mask +3",
		hands="Pumm. Mufflers +3",
		left_ring="Petrov Ring",
	}

	sets.Precast['Utsusemi: Ichi'] = {}
	sets.Precast['Utsusemi: Ni'] = {}

	-- Ranged Attack
	sets.Precast.RA = {}
	sets.Precast.RA.ACC = {}
	sets.Precast.RA.Flurry = {}
	sets.Precast.RA.Flurry_II = {}

	--Base set for midcast - uses idle for survivability
	sets.Midcast = set_combine(sets.Idle, {})
	sets.Midcast.SIRD = {}

	sets.Midcast.Enhancing = {}
	sets.Midcast.Enhancing.Others = {}
	sets.Midcast.Enfeebling = {}
	sets.Midcast.Enfeebling.MACC = {}
	sets.Midcast.Enfeebling.Potency = {}
	sets.Midcast.Enfeebling.Duration = {}

	sets.Midcast.RA = {}
	sets.Midcast.RA.ACC = {}
	sets.Midcast.RA.PDL = {}
	sets.Midcast.RA.CRIT = {}
	sets.Midcast.RA.AM3 = {}

	sets.Midcast.Cure = {}
	sets.Midcast.Curaga = set_combine(sets.Midcast.Cure, {})
	sets.Midcast.Regen = {}

	-- Dancer JA (/DNC)
	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, {})
	sets.Step = set_combine(sets.OffenseMode.DT, {})
	sets.Waltz = set_combine(sets.OffenseMode.DT, {})

	sets.Midcast['Utsusemi: Ichi'] = {}
	sets.Midcast['Utsusemi: Ni'] = {}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Mighty Strikes"] = {}
	sets.JA["Berserk"] = {
		body="Pumm. Lorica +3",
		feet="Pumm. Calligae +3",
	}
	sets.JA["Warcry"] = {}
	sets.JA["Defender"] = {}
	sets.JA["Aggressor"] = {head="Pummeler's Mask +3"}
	sets.JA["Provoke"] = sets.Precast.Enmity
	sets.JA["Tomahawk"] = {}
	sets.JA["Retaliation"] = {hands="Pumm. Mufflers +3"}
	sets.JA["Restraint"] = {}
	sets.JA["Blood Rage"] = {}
	sets.JA["Brazen Rush"] = {}
	sets.JA["Warrior's Charge"] = {}

	--Default WS set base (STR / WSD)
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
	sets.WS.RA = {}

	sets.WS.WSD = {}
	sets.WS.WSD.RA = {}

	sets.WS.MEVA = set_combine(sets.WS, {
		head="Sakpata's Helm",
	})

	sets.WS.CRIT = set_combine(sets.WS, {
		hands="Flam. Manopolas +2",
		right_ring="Begrudging Ring",
	})
	sets.WS.CRIT.RA = {}

	sets.WS.ACC = set_combine(sets.WS, {
		waist="Ioskeha Belt",
		right_ring="Chirich Ring",
	})
	sets.WS.ACC.RA = {}

	sets.WS.SB = set_combine(sets.WS, sets.Subtle_Blow)
	sets.WS.SB.RA = {}

	sets.WS.PDL = set_combine(sets.WS, {
		head="Sakpata's Helm",
	})
	sets.WS.PDL.RA = {}

	sets.WS.AM = {}
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}
	sets.WS.AM.RA = {}
	sets.WS.AM1.RA = {}
	sets.WS.AM2.RA = {}
	sets.WS.AM3.RA = {}

	--Sword WS
	sets.WS["Fast Blade"] = set_combine(sets.WS, {})
	sets.WS["Burning Blade"] = set_combine(sets.WS, {})
	sets.WS["Red Lotus Blade"] = set_combine(sets.WS, {})
	sets.WS["Flat Blade"] = set_combine(sets.WS, {})
	sets.WS["Shining Blade"] = set_combine(sets.WS, {})
	sets.WS["Seraph Blade"] = set_combine(sets.WS, {})
	sets.WS["Circle Blade"] = set_combine(sets.WS, {})
	sets.WS["Spirits Within"] = set_combine(sets.WS, {})
	sets.WS["Vorpal Blade"] = set_combine(sets.WS.CRIT, {})
	sets.WS["Savage Blade"] = set_combine(sets.WS, {})
	sets.WS["Savage Blade"]['PDL'] = set_combine(sets.WS.PDL, {})
	sets.WS["Sanguine Blade"] = set_combine(sets.WS, {})
	sets.WS["Requiescat"] = set_combine(sets.WS, {})

	--Polearm (Impulse Drive likes crit)
	sets.WS["Impulse Drive"] = set_combine(sets.WS, {
		hands="Flam. Manopolas +2",
	})
	sets.WS["Leg Sweep"] = set_combine(sets.WS, {})
	sets.WS["Stardiver"] = set_combine(sets.WS, {})
	sets.WS["Sonic Thrust"] = set_combine(sets.WS, {})

	sets.TreasureHunter = {}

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

function user_file_unload()
	
end

function check_buff_JA()
	buff = 'None'
	local ja_recasts = windower.ffxi.get_ability_recasts()
	if not buffactive['Berserk'] and ja_recasts[1] == 0 then
		buff = "Berserk"
	elseif not buffactive['Aggressor'] and ja_recasts[4] == 0 then
		buff = "Aggressor"
	elseif not buffactive['Warcry'] and ja_recasts[2] == 0 then
		buff = "Warcry"
	end
	if player.sub_job == 'SAM' then
		if not buffactive['Hasso'] and not buffactive['Seigan'] and ja_recasts[138] == 0 then
			buff = "Hasso"
		end
	end
	return buff
end

function check_buff_SP()
	buff = 'None'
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
