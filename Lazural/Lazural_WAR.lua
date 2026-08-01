--Turin

-- Load and initialize the include file.
include('Mirdain-Include')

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
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA','CRIT','SB','PDL')

--Set default mode (TP,ACC,DT,PDL)
state.OffenseMode:set('TP')

--Weapons options
state.WeaponMode:options('Savage','Chango','Shining One','Axe','Greatsword','Club','DualWeapons','Unlocked') --'Decimation','Aeolian Edge', 'Ukonvasara','Labraunda',
state.WeaponMode:set('Savage')

-- Initialize Player
jobsetup (LockStylePallet,MacroBook,MacroSet)

function get_sets()

	-- Define gear variables (translated from Lazural_War_Gear.lua)
	gear = gear or {}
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
	sets.Weapons['Savage'] = {
		main="Naegling",
		sub="Blurred Shield +1",
	}
	sets.Weapons['Decimation'] = {
		main="Dolichenus",
		sub="Zantetsuken",
	}
	sets.Weapons['Axe'] = {
		main="Kaja Axe",
		sub="Blurred Shield +1",
	}
	sets.Weapons['Aeolian Edge'] = {
		main="Ternion Dagger +1",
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
	sets.Idle.Resting = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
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
		head="Nyame Helm",
		neck="Warder's Charm +1",
		left_ear="Genmei Earring",
		right_ear="Ethereal Earring",
		body="Tartarus Platemail",
		hands="Sulev. Gauntlets +2",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Volte Hose",
		feet="Amm Greaves",
	}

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

	-- Sets the base equipset for OffenseMode
	sets.OffenseMode = {
		ammo="Coiste Bodhar",
		head="Boii Mask +2",
		neck="War. Beads +1",
		left_ear="Schere Earring",
		right_ear="Boii Earring",
		body="Boii Lorica +2",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Niqmaddu Ring",
		back=gear.da_jse_back,
		waist="Sailfi Belt +1",
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
	}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.ACC = {
		ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",
		neck="War. Beads +1",
		left_ear="Digni. Earring",
		right_ear="Telos Earring",
		body=gear.valorous_wsd_body,
		hands=gear.valorous_acc_hands,
		left_ring="Flamma Ring",
		right_ring="Niqmaddu Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
	}
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		head="Hjarrandi Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
	})

	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {
		ammo="Crepuscular Pebble",
		right_ring="Sroda Ring",
	})

	sets.OffenseMode.MEVA = {
		ammo="Staunch Tathlum",
		head="Nyame Helm",
		neck="Warder's Charm +1",
		left_ear="Genmei Earring",
		right_ear="Ethereal Earring",
		body="Tartarus Platemail",
		hands="Sulev. Gauntlets +2",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Volte Hose",
		feet="Amm Greaves",
	}

	sets.OffenseMode.SB = sets.Subtle_Blow

	-- Weapon-specific engaged sets copied from Lazural_War_Gear.lua
	sets.engaged = {}
	sets.engaged['Chango'] = {
		ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",
		neck="War. Beads +1",
		left_ear="Schere Earring",
		right_ear="Boii Earring",
		body="Boii Lorica +2",
		hands="Sakpata's Gauntlets",
		left_ring="Petrov Ring",
		right_ring="Niqmaddu Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Pumm. Cuisses +3",
		feet="Flam. Gambieras +2",
	}
	sets.engaged['Chango'].PDT = set_combine(sets.OffenseMode, {
		head="Hjarrandi Helm",
		body="Sakpata's Plate",
		left_ear="Dedition Earring",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
	})
	sets.engaged['Greatsword'] = {
		ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",
		neck="War. Beads +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		body="Agoge Lorica +3",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Niqmaddu Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Pumm. Cuisses +3",
		feet="Flam. Gambieras +2",
	}
	sets.engaged['Greatsword'].PDT = set_combine(sets.OffenseMode, {
		head="Hjarrandi Helm",
		body="Sakpata's Plate",
		left_ear="Dedition Earring",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
	})
	sets.engaged['DualWeapons'] = {
		ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",
		neck="War. Beads +1",
		left_ear="Eabani earring",
		right_ear="Suppanomimi",
		body="Boii Lorica +2",
		hands="Sakpata's Gauntlets",
		left_ring="Moonlight Ring",
		right_ring="Niqmaddu Ring",
		back=gear.da_jse_back,
		waist="Ioskeha Belt +1",
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
	}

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
		waist="Reiki Yotai",
		right_ear="Eabani Earring",
	}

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
		right_ear="Loquac. Earring",
		body="Odyss. Chestplate",
		hands="Leyline Gloves",
		left_ring="",
		right_ring="Rahab Ring",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Eschite Cuisses",
		feet="Odyssean Greaves",
	} --44%

	-- For instant casts (Like Raises/Reraise)
	sets.Precast.QuickMagic = {}

	sets.Precast.Enmity = {
		head="Souv. Schaller +1",
		neck="Unmoving Collar +1",
		body="Souveran Cuirass +1",
		hands="Souv. Handsch. +1",
		legs="Souv. Diechlings +1",
		feet="Souveran schuhs +1",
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
	sets.Midcast.SIRD = {
	    ammo="Staunch Tathlum", --11
		--feet={ name="Odyssean Greaves", augments={'Attack+1','"Fast Cast"+6',}}, --20
		neck="Moonbeam Necklace", --15
		left_ear="Magnetic Earring", --8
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
    sets.Midcast.RA.PDL = {}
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
	sets.JA["Warcry"] = set_combine(sets.Precast.Enmity, {head="Agoge Mask +4",})

	sets.JA["Defender"] = set_combine(sets.Precast.Enmity, {})
	sets.JA["Aggressor"] = {
		body="Agoge Lorica +3",
	}
	sets.JA["Provoke"] = set_combine(sets.Precast.Enmity, {})
	sets.JA["Tomahawk"] = {
		ammo="Thr. Tomahawk",
		feet="Agoge Calligae +3",
	}
	sets.JA["Retaliation"] = set_combine(sets.Precast.Enmity, {})
	sets.JA["Restraint"] = {}
	sets.JA["Blood Rage"] = {
		body="Boii Lorica +2",
	}
	sets.JA["Brazen Rush"] = {}

	--Default WS set base
	sets.WS = {
		ammo="Knobkierrie",
		head="Agoge Mask +4",
		neck="War. Beads +1",
		left_ear="Schere Earring",
		right_ear="Moonshade Earring",
		body="Sakpata's Breastplate",
		hands="Boii Mufflers +2",
		left_ring="Sroda Ring",
		right_ring="Niqmaddu Ring",
		back=gear.wsd_jse_back,
		waist="Fotia Belt",
		legs="Boii Cuisses +2",
		feet="Sakpata's Leggings",
	}
	sets.WS.RA = {}

	sets.WS.WSD = {}
	sets.WS.WSD.RA = {}

	sets.WS.MEVA = set_combine(sets.WS, {
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})

	-- Modes
	sets.WS.CRIT = {
		ammo="Yetshila",
		head="Sakpata's Helm",
		body="Hjarrandi Breast.",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck="War. Beads +1",
		waist="Sailfi Belt +1",
		left_ear="Schere Earring",
		right_ear="Boii Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Begrudging Ring",
		back=gear.da_jse_back,
	}
	sets.WS.CRIT.RA = {}

	sets.WS.ACC = {}
	sets.WS.ACC.RA = {}

	sets.WS.SB = sets.Subtle_Blow

	sets.WS.SB.RA = {
		}

	sets.WS.PDL = {
		ammo="Knobkierrie",
		head="Sakpata's Helm",
		neck="War. Beads +1",
		left_ear="Schere Earring",
		right_ear="Moonshade Earring",
		body="Sakpata's Breastplate",
		hands="Sakpata's Gauntlets",
		left_ring="Sroda Ring",
		right_ring="Niqmaddu Ring",
		back=gear.wsd_jse_back,
		waist="Fotia Belt",
		legs="Boii Cuisses +2",
		feet="Nyame Sollerets",
	}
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
	sets.WS["Ukko's Fury"] = set_combine(sets.WS, {
		body="Hjarrandi Breast.",
		left_ring="Begrudging Ring",
	})
	sets.WS["Upheaval"] = set_combine(sets.WS, {})
	sets.WS["Full Break"] = set_combine(sets.WS, {
		head="Flam. Zucchetto +2",
		body="Flamma Korazin +2",
		legs="Flamma Dirs +2",
		feet="Flam. Gambieras +2",
	})
	sets.WS["Steel Cyclone"] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		feet="Sulev. Leggings +2",
	})
	sets.WS["King's Justice"] = set_combine(sets.WS, {})

	--Axe WS
	sets.WS["Raging Axe"] = set_combine(sets.WS, {})
	sets.WS["Smash Axe"] = set_combine(sets.WS, {})
	sets.WS["Gale Axe"] = set_combine(sets.WS, {})
	sets.WS["Avalanche Axe"] = set_combine(sets.WS, {})
	sets.WS["Spinning Axe"] = set_combine(sets.WS, {})
	sets.WS["Rampage"] = set_combine(sets.WS, {})
	sets.WS["Calamity"] = set_combine(sets.WS, {})
	sets.WS["Mistral Axe"] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		feet="Sulev. Leggings +2",
	})
	sets.WS["Decimation"] = set_combine(sets.WS, {})
	sets.WS["Bora Axe"] = set_combine(sets.WS, {})
	sets.WS["Cloudsplitter"] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		head="Agoge Mask +4",
		neck="Sanctity Necklace",
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		left_ring="Epaminondas's Ring",
		right_ring="Acumen Ring",
		waist="Orpheus's Sash",
		feet="Nyame Sollerets",
	})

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
	sets.WS["Savage Blade"] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		head="Agoge Mask +4",
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		left_ring="Epaminondas's Ring",
		waist="Sailfi Belt +1",
		feet="Nyame Sollerets",
	})
	sets.WS["Savage Blade"]['PDL'] = set_combine(sets.WS["Savage Blade"], {
		head="Sakpata's Helm",
	})

	sets.WS["Sanguine Blade"] = set_combine(sets.WS, {
		head="Nyame Helm",
		left_ear="Thrud Earring",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
	})
	sets.WS["Requiescat"] = set_combine(sets.WS, {})

	-- Club / Staff WS
	sets.WS["Judgment"] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		head="Agoge Mask +4",
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		left_ring="Epaminondas's Ring",
		waist="Sailfi Belt +1",
		feet="Nyame Sollerets",
	})
	sets.WS["Judgement"] = sets.WS["Judgment"]

	--Polearm
	sets.WS["Impulse Drive"] = set_combine(sets.WS, {
		left_ear="Thrud Earring",
		head="Agoge Mask +4",
		body="Pumm. Lorica +4",
		hands="Boii Mufflers +2",
		left_ring="Epaminondas's Ring",
		waist="Sailfi Belt +1",
		feet="Nyame Sollerets",	
	})

	sets.WS["Impulse Drive"].PDL = set_combine(sets.WS.PDL, {})

	sets.WS["Leg Sweep"] = {
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="War. Beads +1",
		waist="Sailfi Belt +1",
		left_ear="Moonshade Earring",
		right_ear="Boii Earring",
		left_ring="Karieyh Ring +1",
		right_ring="Regal Ring",
		back=gear.wsd_jse_back,
	}

	sets.TreasureHunter = {
		ammo="Per. Lucky Egg",
		waist="Chaac Belt",
		body="Volte Jupon",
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
	equipSet = {}

	-- Check if engaged and if there is a weapon-specific engaged set
	if player.status == 'Engaged' then
		local weapon = state.WeaponMode.value
		if weapon and sets.engaged[weapon] then
			equipSet = set_combine(equipSet, sets.engaged[weapon])
			
			-- Handle defense modes if engaged and weapon-specific defense set exists
			if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'PDT' then
				if sets.engaged[weapon].PDT then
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