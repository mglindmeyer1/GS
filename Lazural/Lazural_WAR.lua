--Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "17"
MacroBook = "21"
MacroSet = "2"

-- Use "gs c food" to use the specified food item 
Food = "Grape Daifuku +1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA','CRIT','SB')

--Set default mode (TP,ACC,DT,PDL)
state.OffenseMode:set('TP')

--Weapons options
state.WeaponMode:options('Savage Blade','Chango','Shining One','Decimation','Greatsword','Club','DualWeapons','Unlocked') --'Aeolian Edge', 'Ukonvasara','Labraunda',
state.WeaponMode:set('Savage Blade')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

function get_sets()

	-- Define gear variables (translated from Lazural_War_Gear.lua)
	gear = gear or {}
	gear.tp_jse_back = {name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Phys. dmg. taken-10%',}}
	gear.da_jse_back = {name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
	gear.crit_jse_back = {name="Cichol's Mantle",augments={'STR+20','Accuracy+20 Attack+20','Crit.hit rate+10'}}
	gear.wsd_jse_back = {name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}

	
	-- Fallback for global valorous gear if not defined globally
	gear.valorous_wsd_body = gear.valorous_wsd_body or { name="Valorous Mail" }
	gear.valorous_acc_hands = gear.valorous_acc_hands or { name="Valorous Mitts" }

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
		sub="Blurred Shield +1",
	}
	sets.Weapons['Decimation'] = {
		main="Dolichenus",
	}
	sets.Weapons['Axe'] = {
		main= gear.dolichenus,
		sub="Blurred Shield +1",
	}
	sets.Weapons['Aeolian Edge'] = {
		main= { name="Malevolence", augments={"INT+10","Mag. Acc.+10","\"Mag.Atk.Bns.\"+8","\"Fast Cast\"+5",} },
		sub="Naegling",
	}
	sets.Weapons['Ukonvasara'] = {
		main="Chango",
		sub="Utu Grip",
	}
	sets.Weapons['Greatsword'] = {
		main="Agwu's Claymore",
		sub="Utu Grip",
	}
	sets.Weapons['DualWeapons'] = {
		main="Naegling",
		sub="Reikiko",
	}
	sets.Weapons['Club'] = {
		main="Loxotic Mace +1",
		sub="Blurred Shield +1",
	}
	-- This stops GS from chaning weapons (Abyssea Proc etc)
	sets.Weapons['Unlocked'] ={}

	-- This is used when you do not have dual wield and is not a two handed weapon
	sets.Weapons.Shield = {
		sub="Blurred Shield +1",
	}
	sets.Weapons.Sleep = {}

	-- Base set for when the player is not engaged or casting.  Other sets build off this set
	sets.Idle = {
		ammo="Staunch Tathlum",
		head="Hjarrandi Helm",
		neck="Loricate Torque +1",
		left_ear="Tuisto Earring",
		right_ear="Odnowa Earring +1",
		body="Hjarrandi Breast.",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Shneddick Ring",
		back="Shadow Mantle",
		waist="Flume Belt +1",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
	}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.PDT = {
		ammo="Staunch Tathlum",
		head="Sakpata's Helm",
		neck="Loricate Torque +1",
		left_ear="Tuisto Earring",
		right_ear="Odnowa Earring +1",
		body="Sakpata's Breastplate",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Shneddick Ring",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
	}
	sets.Idle.DT = set_combine(sets.Idle.PDT, {})
	sets.Idle.MEVA = {
		ammo="Staunch Tathlum",
		head= { name="Sakpata's Helm", augments={"Path: A",} },
		neck="Warder's Charm +1",
		left_ear= { name="Alabaster Earring", augments={"Path: A",} },
		right_ear= { name="Odnowa Earring +1", augments={"Path: A",} },
		body= gear.sakpataBody,
		hands= { name="Sakpata's Gauntlets", augments={"Path: A",} },
		left_ring="Moonlight Ring",
		right_ring= gear.purityRing,
		back="Moonbeam Cape",
		waist= gear.carriers,
		legs= { name="Sakpata's Cuisses", augments={"Path: A",} },
		feet= gear.sakpataFeet,
	}

	-- Worn over the idle set while a Phantom Roll on you stands at 11 (e.g. left_ring="Roller's Ring"). Idle only.
	sets.Idle.XIRoll = {}
	-- TP mode form of sets.Idle.XIRoll, merged after it.
	sets.Idle.TP.XIRoll = {}

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = {
		right_ring="Shneddick Ring",
	}

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	-- Worn when another character on this machine running this engine casts it on you (Spell Received mode ON).
	sets.Cure_Received = {body="Sakpata's Plate", legs="Souv. Diechlings +1"}
	sets.Phalanx_Received = {hands="Souv. Handsch. +1", legs="Sakpata's Cuisses", feet="Souveran Schuhs +1"}
	sets.Protect_Shell_Received = {}
	sets.Regen_Received = {}
	sets.Refresh_Received = {}
	sets.Waltz_Received = {}

	-- Worn when you use a Holy Water or Hallowed Water.
	sets.Holy_Water = {
		neck="Nicander's Necklace",
	}

	-- 10 + 19 for Auspice
	sets.Subtle_Blow = {
		body="Dagon Breast.", -- 10 SB II
		feet={ name="Sakpata's Leggings", augments={'Path: A',}}, -- 15 SB I
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',}}, -- 8 SB I
		left_ring="Niqmaddu Ring", -- 5 SB II
	}

	--WAR Double attack
	--28% Job Trait
	--5% Merits

	-- Sets the base equipset for OffenseMode (Maximized Single-Wield / 1H TP Base Set)
	sets.OffenseMode = {
		ammo="Coiste Bodhar",
		head="Boii Mask +2",
		body="Boii Lorica +2",
		hands="Sakpata's Gauntlets",
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Dedition Earring",
		right_ear="Boii Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Phys. dmg. taken-10%',}},
	}





	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.ACC = {
		ammo="Aurgelmir Orb",
		head="Boii Mask +2",
		body="Boii Lorica +2",
		hands="Boii Mufflers +2",
		legs="Boii Cuisses +2",
		feet="Flam. Gambieras +2",
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Boii Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Phys. dmg. taken-10%',}},
	}


	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		ammo="Staunch Tathlum",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ring="Moonlight Ring",
	})

	

	sets.OffenseMode.PDT = set_combine(sets.OffenseMode.DT, {})


		sets.OffenseMode.MEVA = {
		ammo="Staunch Tathlum",
		head="Nyame Helm",
		body="Nyame Mail",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Schere Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Moonlight Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Phys. dmg. taken-10%',}},
	}



	sets.OffenseMode.SB = sets.Subtle_Blow

	-- Weapon-specific engaged sets
	sets.engaged = {}
	sets.engaged['Chango'] = {
		sub="Utu Grip",
	}

	sets.engaged['Chango'].DT = {
		ammo="Staunch Tathlum",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ring="Moonlight Ring",
	}

	sets.engaged['Shining One'] = {
		sub="Utu Grip",
	}
	sets.engaged['Shining One'].DT = set_combine(sets.engaged['Chango'].DT, {})

	sets.engaged['Greatsword'] = {
		sub="Utu Grip",
	}
	sets.engaged['Greatsword'].DT = set_combine(sets.engaged['Chango'].DT, {})

	sets.engaged['DualWeapons'] = {
		waist="Reiki Yotai",
		left_ear="Eabani Earring",
	}

	sets.engaged['DualWeapons'].DT = set_combine(sets.engaged['DualWeapons'], {
		ammo="Staunch Tathlum",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ring="Moonlight Ring",
	})

	-- Single-Wield (1H + Shield) Weapon Engaged Sets
	sets.engaged['Savage'] = {}
	sets.engaged['Savage'].DT = set_combine(sets.engaged['Chango'].DT, {})

	sets.engaged['Axe'] = {}
	sets.engaged['Axe'].DT = set_combine(sets.engaged['Chango'].DT, {})

	sets.engaged['Club'] = {}
	sets.engaged['Club'].DT = set_combine(sets.engaged['Chango'].DT, {})

	-- Kept empty so Mirdain-Include does not force DW gear on single-wield/2H sets when subbing /NIN or /DNC
	sets.DualWield = {
    left_ear = gear.eabani,
    waist = gear.reiki,}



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


	sets.Precast = set_combine(sets.Idle, {})

	-- For Cure Cast Time reduction
	sets.Precast.Cure = {}

	-- For Enhancing Cast Time reduction
	sets.Precast.Enhancing = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {
		ammo="Impatiens",
		head="Sakpata's Helm",
		neck="Voltsurge Torque",
		left_ear="Etiolation Earring",
		body="Odyss. Chestplate",
		hands="Leyline Gloves",
		left_ring= gear.rahabRing,
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Eschite Cuisses",
		feet="Odyssean Greaves",
	} --44%

	-- For instant casts (Like Raises/Reraise)
	sets.Precast.QuickMagic = {}

	sets.Enmity = {
		head="Souv. Schaller +1",
		neck="Unmoving Collar +1",
		body="Souveran Cuirass +1",
		hands="Souv. Handsch. +1",
		legs="Souv. Diechlings +1",
		feet="Souveran Schuhs +1",
	}

	sets.Precast['Utsusemi: Ichi'] = {}
	sets.Precast['Utsusemi: Ni'] = {}

	-- Ranged Attack
	sets.Precast.RA = {}
	sets.Precast.RA.Flurry = {}
	sets.Precast.RA.Flurry_II = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {
	    ammo="Staunch Tathlum", --11
		--feet={ name="Odyssean Greaves", augments={'Attack+1','"Fast Cast"+6',}}, --20
		neck="Moonbeam Necklace", --15
 --8
		waist="Audumbla Sash", --10
	}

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

	-- Ranged Attack Gear (Normal Midshot)
    sets.Midcast.RA = {}
    sets.Midcast.RA.ACC = {}
	sets.Midcast.RA.CRIT = {}
	sets.Midcast.RA.AM3 = {}

	-- Healing
	sets.Midcast.Cure = {
		neck="Phalaina Locket",
		body="Souveran Cuirass +1",
		feet="Odyssean Greaves",
		back="Solemnity Cape",
	}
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
	sets.JA["Berserk"] = {
		back="Cichol's Mantle",
		body="Pumm. Lorica +4",
		feet="Agoge Calligae +3",
	}
	sets.JA["Warcry"] = set_combine(sets.Enmity, {head="Agoge Mask +4",})

	sets.JA["Defender"] = set_combine(sets.Enmity, {})
	sets.JA["Aggressor"] = {
		body="Agoge Lorica +3",
	}
	sets.JA["Provoke"] = set_combine(sets.Enmity, {})
	sets.JA["Tomahawk"] = {
		ammo="Thr. Tomahawk",
		feet="Agoge Calligae +3",
	}
	sets.JA["Retaliation"] = set_combine(sets.Enmity, {})
	sets.JA["Restraint"] = {}
	sets.JA["Blood Rage"] = {
		body="Boii Lorica +2",
	}
	sets.JA["Brazen Rush"] = {}

	-- Default WS set base (Savage Blade, Upheaval, Judgment, Steel Cyclone, Impulse Drive)
	sets.WS = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +4", augments={'Enhances "Savagery" effect',}},
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		legs="Boii Cuisses +2",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
	}

	sets.WS.RA = {}
	sets.WS.RA.CRIT = {}
	sets.WS.RA.ACC = {}
	sets.WS.RA.SB = {}
	sets.WS.RA.HighBuff = {}
	sets.WS.RA.AM = {}
	sets.WS.RA.AM1 = {}
	sets.WS.RA.AM2 = {}
	sets.WS.RA.AM3 = {}

	sets.WS.WSD = {}

	sets.WS.MEVA = {
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
	}

	-- Critical Hit WS Mode Base
	sets.WS.CRIT = {
		ammo="Yetshila",
		head="Flam. Zucchetto +2",
		body="Pumm. Lorica +4",
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',}},
		legs="Boii Cuisses +2",
		feet="Pumm. Calligae +3",
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Schere Earring",
		right_ear={ name="Boii Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
		left_ring="Niqmaddu Ring",
		right_ring="Begrudging Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}

	sets.WS.ACC = {}

	sets.WS.SB = sets.Subtle_Blow


	-- Physical Damage Limit (PDL) High-Buff WS Set
	sets.WS.HighBuff = {
		ammo="Knobkierrie",
		head={ name="Sakpata's Helm", augments={'Path: A',}},
		body="Sakpata's Plate",
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',}},
		legs="Boii Cuisses +2",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Sroda Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
	}



	-- Aftermath WS Sets
	sets.WS.AM = {}
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}

	sets.WS.AM1['Ukonvasara'] = {}
	sets.WS.AM2['Ukonvasara'] = {}
	sets.WS.AM3['Ukonvasara'] = {}


	-- Great Axe WS
	sets.WS["Ukko's Fury"] = set_combine(sets.WS.CRIT, {})
	sets.WS["Upheaval"] = set_combine(sets.WS, {})
	sets.WS["Full Break"] = set_combine(sets.WS, {
		head="Flam. Zucchetto +2",
		body="Flamma Korazin +2",
		legs="Flamma Dirs +2",
		feet="Flam. Gambieras +2",
	})
	sets.WS["Steel Cyclone"] = set_combine(sets.WS, {})
	sets.WS["King's Justice"] = set_combine(sets.WS, {})

	-- Axe WS
	sets.WS["Raging Axe"] = set_combine(sets.WS, {})
	sets.WS["Smash Axe"] = set_combine(sets.WS, {})
	sets.WS["Gale Axe"] = set_combine(sets.WS, {})
	sets.WS["Avalanche Axe"] = set_combine(sets.WS, {})
	sets.WS["Spinning Axe"] = set_combine(sets.WS, {})
	sets.WS["Rampage"] = set_combine(sets.WS.CRIT, {})
	sets.WS["Calamity"] = set_combine(sets.WS, {})
	sets.WS["Mistral Axe"] = set_combine(sets.WS, {})
	sets.WS["Decimation"] = {
		ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		legs="Boii Cuisses +2",
		feet="Pumm. Calligae +3",
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Schere Earring",
		right_ear={ name="Boii Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}
	sets.WS["Bora Axe"] = set_combine(sets.WS, {})
	sets.WS["Cloudsplitter"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +4", augments={'Enhances "Savagery" effect',}},
		body="Nyame Mail",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Sanctity Necklace",
		waist="Orpheus's Sash",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
	}


	-- Sword WS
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

	sets.WS["Sanguine Blade"] = {
		ammo="Aurgelmir Orb",
		head="Pixie Hairpin +1",
		body="Nyame Mail",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Sanctity Necklace",
		waist="Orpheus's Sash",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
	}
	sets.WS["Requiescat"] = set_combine(sets.WS, {})

	-- Club / Staff WS
	sets.WS["Judgment"] = set_combine(sets.WS, {})
	sets.WS["Judgement"] = sets.WS["Judgment"]

	-- Polearm WS
	sets.WS["Impulse Drive"] = set_combine(sets.WS, {})

	-- Great Sword WS
	sets.WS["Resolution"] = {
		ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		legs="Boii Cuisses +2",
		feet="Pumm. Calligae +3",
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Schere Earring",
		right_ear={ name="Boii Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	}

	sets.WS["Leg Sweep"] = {
		head="Nyame Helm",
		body="Nyame Mail",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		right_ear={ name="Boii Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
		left_ring="Niqmaddu Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
	}

	sets.TreasureHunter = {
    head = gear.volteHead,
		waist="Chaac Belt",
		legs="Volte Hose",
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
	local equipSet = {}

	-- Check if engaged and if there is a weapon-specific engaged set
	if player.status == 'Engaged' then
		local weapon = state.WeaponMode.value
		local offense = state.OffenseMode.value

		-- Overlay weapon-specific slot overrides (e.g. Utu Grip or Dual Wield gear for DualWeapons mode)
		if weapon and sets.engaged[weapon] then
			equipSet = set_combine(equipSet, sets.engaged[weapon])
			
			-- Handle defense modes if DT or PDT is selected
			if (offense == 'DT' or offense == 'PDT') then
				if sets.engaged[weapon].DT then
					equipSet = set_combine(equipSet, sets.engaged[weapon].DT)
				elseif sets.engaged[weapon].PDT then
					equipSet = set_combine(equipSet, sets.engaged[weapon].PDT)
				end
			end
		end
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

end

function user_file_unload()
	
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