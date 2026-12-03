-- Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "10"
MacroBook = "4"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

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

--Weapons options
state.WeaponMode:options('Savage Blade','Unlocked') --'Chango','Shining One','Decimation','Axe','Aeolian Edge', 'Ukonvasara','Labraunda',
state.WeaponMode:set('Savage Blade')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

function get_sets()

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Chango'] = {
		main="Chango",
		sub="Utu Grip",
	}
	sets.Weapons['Labraunda'] = {
		main={ name="Labraunda", augments={'Path: C',}},
		sub="Utu Grip",
	}
	sets.Weapons['Shining One'] = {
		main="Shining One",
		sub="Utu Grip",
	}
	sets.Weapons['Savage Blade'] = {
		main="Naegling",
		sub="Zantetsuken",
	}
	sets.Weapons['Decimation'] = {
		main="Dolichenus",
		sub="Zantetsuken",
	}
	sets.Weapons['Axe'] = {
		main="Ikenga's Axe",
		sub="Zantetsuken",
	}
	sets.Weapons['Aeolian Edge'] = {
		main="Ternion Dagger +1",
		sub="Naegling",
	}
	sets.Weapons['Ukonvasara'] = {
		main="Chango",
		sub="Utu Grip",
	}
	-- This stops GS from changing weapons (Abyssea Proc etc)
	sets.Weapons['Unlocked'] ={}

	-- This is used when you do not have dual wield and is not a two handed weapon
	sets.Weapons.Shield = {
		sub="Blurred Shield +1",
	}
	sets.Weapons.Sleep = {}

	-- Base set for when the player is not engaged or casting.  Other sets build off this set
	sets.Idle = {
		head="Hjarrandi Helm", -- DT-10
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		waist="Flume Belt",
		feet="Sakpata's Leggings",
		neck="Loricate Torque +1",
		left_ring="Murky Ring",
		right_ring="Shneddick Ring",
		left_ear="Alabaster Earring",
		right_ear="Eabani Earring",
		back="Moonbeam Cape"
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
		neck="Warder's Charm",
		waist="Carrier's Sash",
	})

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = {
		feet="Hermes' Sandals",
	}

	-- Set to be used if you get cursed
	sets.Cursna_Received = {
		waist="Gishdubar Sash",
	}

	-- Worn when another character on this machine running this engine casts it on you (Spell Received mode ON).
	sets.Cure_Received = {body="Sakpata's Plate", legs="Souv. Diechlings +1"}
	sets.Phalanx_Received = {hands="Souv. Handsch. +1", legs="Sakpata's Cuisses", feet="Souveran Schuhs +1"}

	-- Subtle Blow I only (no SB II gear owned): 17 + 8 + 3 + 5 + 7 + 7 = 47
	sets.Subtle_Blow = {
		body="Flamma Korazin +2", -- 17
		hands="Sakpata's Gauntlets", -- 8
		left_ear="Schere Earring", -- 3
		right_ear="Boii Earring", -- 5
		left_ring="Chirich Ring", -- 7
		right_ring="Chirich Ring", -- 7
	}

	-- Sets the base equipset for OffenseMode
	-- Max offense (TP): Flamma Zucchetto +2 (TA+5 STP+6 Haste+4) caps gear haste at 25, Sakpata's DA/Haste, Pumm. Calligae +2 DA+6/STP+2
	sets.OffenseMode = {
		ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Pumm. Calligae +2",
		neck="Asperity Necklace",
		left_ear="Schere Earring",
		right_ear="Boii Earring",
		left_ring="Petrov Ring",
		right_ring="Rajas Ring",
		waist="Ioskeha Belt",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}}
	}

	sets.OffenseMode.TP = set_combine( sets.OffenseMode, {})
	--This set is used when OffenseMode is ACC and Enaged
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {
		feet="Sakpata's Leggings",
		neck="Sanctity Necklace",
		left_ring="Chirich Ring",
		right_ring="Chirich Ring",
	})
	--This set is used when OffenseMode is CRIT and Engaged (Flamma Manopolas +2 Crit.hit rate +8%)
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		hands="Flam. Manopolas +2",
	})

	-- Hybrid: full Sakpata's feet, Hjarrandi head (DT-10), Murky Ring (DT-10), Alabaster (DT-5)
	sets.OffenseMode.DT = set_combine( sets.OffenseMode, {
		head="Hjarrandi Helm",
		feet="Sakpata's Leggings",
		neck="Loricate Torque +1",
		left_ear="Alabaster Earring",
		left_ring="Murky Ring",
		right_ring="Gelatinous Ring",
	})

	-- Same as DT with Flume Belt and Moonbeam Cape for max physical DT
	sets.OffenseMode.PDT = set_combine( sets.OffenseMode.DT, {
		waist="Flume Belt",
		back="Moonbeam Cape",
	})

	-- Physical damage limit+: Sakpata's head (PDL+5) in place of Hjarrandi
	sets.OffenseMode.PDL = set_combine( sets.OffenseMode, {
		head="Sakpata's Helm",
		feet="Sakpata's Leggings",
	})

	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {
		head="Sakpata's Helm",
		feet="Sakpata's Leggings",
		neck="Warder's Charm",
		waist="Carrier's Sash",
		left_ear="Alabaster Earring",
		left_ring="Murky Ring",
		right_ring="Petrov Ring",
	})

	-- Max SB set (SB I 47 from owned gear)
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow, {
		feet="Sakpata's Leggings",
	})

	--These base set are used when an aftermath is active and player is enaged and correct weapon type set (Augments the current OffenseMode)
	--If you don't specify a weapon mode it will use it regardless of Mythic,Empy,Relic,Aeonic

	sets.OffenseMode.AM = {}  -- This is for Relic AM only
	sets.OffenseMode.AM1 = {} -- All AM1 Types
	sets.OffenseMode.AM2 = {} -- All AM2 Types
	sets.OffenseMode.AM3 = {} -- All AM3 Types

	-- This is how you specify a Weapon Mode AM set by Weapon Mode (examples)
	sets.OffenseMode.AM['Bravura'] = {}
	sets.OffenseMode.AM1['Ukonvasara'] = {}
	sets.OffenseMode.AM2['Ukonvasara'] = {}
	sets.OffenseMode.AM3['Ukonvasara'] = {}
	sets.OffenseMode.AM3['Farsha'] = {}
	sets.OffenseMode.AM1['Conqueror'] = {}
	sets.OffenseMode.AM2['Laphria'] = {}

	sets.DualWield = {
		right_ear="Eabani Earring",
	}

	sets.Precast = set_combine(sets.Idle, {})

	-- For Cure Cast Time reduction
	sets.Precast.Cure = {}

	-- For Enhancing Cast Time reduction
	sets.Precast.Enhancing = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {
		head="Sakpata's Helm", -- FC+8
		neck="Voltsurge Torque",
		left_ear="Loquac. Earring",
		left_ring="Prolix Ring",
	}

	-- For instant casts (Like Raises/Reraise)
	sets.Precast.QuickMagic = {}

	sets.Precast.Enmity = {
		head="Pumm. Mask +1", -- 6
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, -- 9+
		hands="Pumm. Mufflers +1", -- 5
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}}, -- 9+
		waist="Sulla Belt", -- 3
		left_ring="Petrov Ring", -- 4
	}

	sets.Precast['Utsusemi: Ichi'] = {}
	sets.Precast['Utsusemi: Ni'] = {}

	-- Ranged Attack
	sets.Precast.RA = {}
	sets.Precast.RA.ACC = {}
	sets.Precast.RA.Flurry = {}
	sets.Precast.RA.Flurry_II = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Enhancing
	sets.Midcast.Enhancing = {}
	sets.Midcast.Enhancing.Others = {}
	
	-- Enfeebling
	sets.Midcast.Enfeebling = {}
	-- Skill Based ('Dispel','Aspir','Aspir II','Aspir III','Drain','Drain II','Drain III','Frazzle','Frazzle II','Stun','Poison','Poison II','Poisonga')
	sets.Midcast.Enfeebling.MACC = {}
	-- Potency Basted ('Paralyze','Paralyze II','Slow','Slow II','Addle','Addle II','Distract','Distract II','Distract III','Frazzle III','Blind','Blind II')
	sets.Midcast.Enfeebling.Potency = {}
	-- Duration Based ('Sleep','Sleep II','Sleepga','Sleepga II','Diaga','Dia','Dia II','Dia III','Bio','Bio II','Bio III','Silence','Gravity','Gravity II','Inundation','Break','Breakaga', 'Bind', 'Bind II')
	sets.Midcast.Enfeebling.Duration = {}

	-- Ranged Attack Gear (Normal Melee/Ranged Hybrid or Pure Ranged)
	sets.Midcast.RA = {}
	sets.Midcast.RA.ACC = {}
	sets.Midcast.RA.PDL = {}
	sets.Midcast.RA.CRIT = {}
	sets.Midcast.RA.AM3 = {}

	-- Healing
	sets.Midcast.Cure = {}
	sets.Midcast.Curaga = set_combine(sets.Midcast.Cure, {})
	sets.Midcast.Regen = {}

	-- Dancer JA
	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, {})
	sets.Step = set_combine(sets.OffenseMode.DT, {})
	sets.Waltz = set_combine(sets.OffenseMode.DT, {})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = {
		waist="Siegel Sash",
	}
	sets.Midcast['Utsusemi: Ichi'] = {}
	sets.Midcast['Utsusemi: Ni'] = {}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Mighty Strikes"] = {}
	sets.JA["Berserk"] = {back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}}} -- Berserk duration +15
	sets.JA["Warcry"] = {}
	sets.JA["Defender"] = {}
	sets.JA["Aggressor"] = {head="Pumm. Mask +1"} -- Aggressor duration +14
	sets.JA["Provoke"] = sets.Precast.Enmity
	sets.JA["Tomahawk"] = {}
	sets.JA["Retaliation"] = {hands="Pumm. Mufflers +1"} -- Retaliation +15
	sets.JA["Restraint"] = {}
	sets.JA["Blood Rage"] = {}
	sets.JA["Brazen Rush"] = {}
	sets.JA["Warrior's Charge"] = {}

	--Default WS set base
	sets.WS = {
		ammo="Coiste Bodhar",
		head="Hjarrandi Helm", -- STR+32 Atk+45
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sulev. Leggings +2", -- WSD+7
		neck="Sanctity Necklace",
		waist="Grunfeld Rope",
		left_ear="Thrud Earring", -- WSD+3
		right_ear="Ishvara Earring", -- WSD+2
		left_ring="Epaminondas's Ring", -- WSD+5
		right_ring="Beithir Ring", -- WSD+2
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
	}
	sets.WS.RA = {}

	sets.WS.WSD = {}
	sets.WS.WSD.RA = {}

	sets.WS.MEVA = set_combine(sets.WS, {
		head="Sakpata's Helm",
		neck="Warder's Charm",
		left_ring="Murky Ring",
	})

	-- Modes
	sets.WS.CRIT = set_combine(sets.WS, {})
	sets.WS.CRIT.RA = {}

	sets.WS.ACC = set_combine(sets.WS, {
		waist="Ioskeha Belt",
		left_ring="Chirich Ring",
	})
	sets.WS.ACC.RA = {}

	sets.WS.SB = set_combine(sets.WS, sets.Subtle_Blow)

	sets.WS.SB.RA = {}

	-- Sakpata's head for PDL+5
	sets.WS.PDL = set_combine(sets.WS, {
		head="Sakpata's Helm",
	})
	sets.WS.PDL.RA = {}

	--These set are used when a weaponskill is used with that level of aftermath with the correct weapon
	--They Augment any built weaponskill set - Same formatting as the OffenseModes
	sets.WS.AM = {}
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}

	sets.WS.AM1['Ukonvasara'] = {}
	sets.WS.AM2['Ukonvasara'] = {}
	sets.WS.AM3['Ukonvasara'] = {}

	sets.WS.AM.RA = {}
	sets.WS.AM1.RA = {}
	sets.WS.AM2.RA = {}
	sets.WS.AM3.RA = {}

	-- Great Axe WS
	sets.WS["Ukko's Fury"] = set_combine(sets.WS, {})
	sets.WS["Upheaval"] = set_combine(sets.WS, {})
	sets.WS["Full Break"] = set_combine(sets.WS, {})

	--Axe WS
	sets.WS["Raging Axe"] = set_combine(sets.WS, {})
	sets.WS["Smash Axe"] = set_combine(sets.WS, {})
	sets.WS["Gale Axe"] = set_combine(sets.WS, {})
	sets.WS["Avalanche Axe"] = set_combine(sets.WS, {})
	sets.WS["Spinning Axe"] = set_combine(sets.WS, {})
	sets.WS["Rampage"] = set_combine(sets.WS, {})
	sets.WS["Calamity"] = set_combine(sets.WS, {})
	sets.WS["Mistral Axe"] = set_combine(sets.WS, {})
	sets.WS["Decimation"] = set_combine(sets.WS, {})
	sets.WS["Bora Axe"] = set_combine(sets.WS, {})
	sets.WS["Cloudsplitter"] = set_combine(sets.WS, {})

	--Sword WS
	sets.WS["Fast Blade"] = set_combine(sets.WS, {})
	sets.WS["Burning Blade"] = set_combine(sets.WS, {})
	sets.WS["Red Lotus Blade"] = set_combine(sets.WS, {})
	sets.WS["Flat Blade"] = set_combine(sets.WS, {})
	sets.WS["Shining Blade"] = set_combine(sets.WS, {})
	sets.WS["Seraph Blade"] = set_combine(sets.WS, {})
	sets.WS["Circle Blade"] = set_combine(sets.WS, {})
	sets.WS["Spirits Within"] = set_combine(sets.WS, {})
	sets.WS["Vorpal Blade"] = set_combine(sets.WS, {})
	sets.WS["Savage Blade"] = set_combine(sets.WS, {})
	sets.WS["Savage Blade"]['PDL'] = set_combine(sets.WS.PDL, {})

	sets.WS["Sanguine Blade"] = set_combine(sets.WS, {})
	sets.WS["Requiescat"] = set_combine(sets.WS, {})

	--Polearm
	sets.WS["Impulse Drive"] = set_combine(sets.WS, {})
	sets.WS["Leg Sweep"] = set_combine(sets.WS, {})

	sets.TreasureHunter = {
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
