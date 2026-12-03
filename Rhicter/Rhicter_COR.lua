-- Maedhros
-- Rhicter COR (Rahvin GearSwap 2.2 layout, converted from the 2.1-style file)

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

-- The in-game lockstyle set, macro book and macro set this file applies on load.
LockStylePallet = "2"
MacroBook = "2" -- Sub Job macro pallets can be defined in the sub_job_change_custom function below
MacroSet = "1"

-- The food "gs c food" uses.
Food = "Grape Daifuku +1"

-- Use a Remedy for paralysis or silence, and a Holy Water for doom, automatically.
AutoItem = false

-- Pick a random lockstyle from Lockstyle_List each time the file loads, instead of LockStylePallet.
Random_Lockstyle = false

-- The lockstyle sets the random pick chooses from.
Lockstyle_List = { 1, 2, 6, 12 }

-- Offense modes, and the one the file starts in. CRIT is added for Aftermath Lv.3 critical-hit
-- builds. Each mode needs a sets.OffenseMode.<Mode> and a sets.Idle.<Mode>.
-- (The old PDL mode is gone in 2.2: its gear is in the HighBuff weaponskill sets, worn at Buff Level HighBuff.)
state.OffenseMode:options('TP', 'ACC', 'DT', 'CRIT', 'MEVA', 'SB')
state.OffenseMode:set('TP')

-- Weapon modes. Each name needs a matching sets.Weapons entry.
state.WeaponMode:options('Savage Blade', 'Evisceration', 'Fomalhaut', 'Death Penalty', 'Aeolian Edge', 'Trial')
state.WeaponMode:set('Savage Blade')

-- The weapon lock (F10), and the one to start in. Locked+R also keeps your ranged weapon.
state.WeaponLock:options('Unlocked', 'Locked', 'Locked+R')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff', 'HighBuff')
state.BuffLevel:set('MidBuff')

-- Naming JobMode shows it in chat and on the status box.
UI_Name = 'TP Mode'

-- Job mode, and the one to start in. The hooks below add the sets.Weapons entry named for the
-- current value, through Job_Mode_Check. Ranged also merges the idle set for the current offense
-- mode into the engaged set.
state.JobMode:options('Standard', 'Melee', 'Ranged', 'Subtle Blow')
state.JobMode:set('Standard')

-- Apply the macro book, macro set and lockstyle, bind the mode keys, and print the key list.
jobsetup(LockStylePallet, MacroBook, MacroSet)

-- Warn at precast when your ammunition falls below this count.
Ammo_Warning_Limit = 99

-- Pouches used by the old auto-pouch logic when out of / low on ammo (in-game item names)
Ammo_Pouches = {
	['Decimating Bullet'] = { pouches = { 'Dec. Bul. Pouch', 'Decimating Bullet Pouch' } },
	['Bronze Bullet'] = { pouches = { 'Brz. Bull. Pouch', 'Bronze Bullet Pouch' } },
}

function get_sets()
	-- Bullets by purpose. A set uses one by naming it, as sets.Idle does with Ammo.Bullet.RA. These
	-- sit above sets.Weapons because the Aeolian Edge and Trial weapon sets use them.
	Ammo.Bullet.RA = "Decimating Bullet"  -- TP Ammo
	Ammo.Bullet.WS = "Decimating Bullet"  -- Physical Weaponskills
	Ammo.Bullet.CRIT = "Chrono Bullet"    -- Critical Hit Mode
	Ammo.Bullet.PDL = "Chrono Bullet"     -- Physical damage limit (HighBuff weaponskills)
	Ammo.Bullet.SB = "Chrono Bullet"      -- Subtle Blow Mode
	Ammo.Bullet.MAB = "Decimating Bullet" -- Magical Weaponskills
	Ammo.Bullet.MACC = "Chrono Bullet"    -- Magic Accuracy
	Ammo.Bullet.QD = "Decimating Bullet"  -- Quick Draw

	Ammo.Bullet.MAG_WS = "Decimating Bullet" -- Magic Weapon Skills
	Ammo.Bullet.Trial = "Bronze Bullet"   -- Trial Weapon Ammo

	-- ===================================================================================================================
	--		sets.Weapons
	-- ===================================================================================================================

	sets.Weapons = {}

	sets.Weapons['Savage Blade'] = {
    ammo = "Bronze Bullet",
		main = "Naegling",
		sub = "Gleti's Knife",
		range = "Anarchy +2",
	}

	sets.Weapons['Evisceration'] = {
		main = "Tauret",
		sub = gear.gleti,
		range = "Holliday",
	}

	sets.Weapons['Fomalhaut'] = {
		main = "Lanun Knife",
		sub = "Tauret",
		range = "Holliday",
	}

	sets.Weapons['Death Penalty'] = {
		main = "Lanun Knife",
		sub = "Tauret",
		range = "Anarchy +2",
	}

	sets.Weapons['Aeolian Edge'] = {
		ammo = Ammo.Bullet.MAG_WS,
		main = "Lanun Knife",
		sub = "Tauret",
		range = { name = "Anarchy +2", augments = { 'Delay:+60', 'TP Bonus +1000', } },
	}

	sets.Weapons['Trial'] = {
		ammo = Ammo.Bullet.Trial,
		main = "Naegling",
		sub = "Blurred Knife +1",
		range = "Anarchy +2",
	}

	-- Offhand weapons for the Melee, Subtle Blow and Ranged job modes, added by Job_Mode_Check in
	-- the hooks below.
	sets.Weapons.Melee = {
		sub = "Gleti's Knife",
	}

	sets.Weapons['Subtle Blow'] = {
		sub = gear.gleti, -- Used for SB II
	}

	sets.Weapons.Ranged = {
		sub = "Lanun Knife",
	}

	-- Worn in the offhand whenever the main is one-handed and no dual-wield trait is active.
	sets.Weapons.Shield = {
		-- sub="Nusku Shield" (not owned)
	}

	-- Merged over the idle set when you are put to sleep, and held until you wake.
	sets.Weapons.Sleep = {
		range = "Compensator",
	}

	-- Merged whole over a Cure, Curaga or Cura cast on Lightsday or in Light weather. Left empty,
	-- the engine puts Chatoyant Staff in main alone if you carry one.
	sets.Weapons['Light Bonus'] = {}

	-- ===================================================================================================================
	--		sets.Idle
	-- ===================================================================================================================

	-- Standard Idle set with -DT,Refresh,Regen with NO movement gear
	sets.Idle = {
		ammo = Ammo.Bullet.RA,
		head = "Nyame Helm",
		body = "Nyame Mail",
		hands = "Nyame Gauntlets",
		legs = "Nyame Flanchard",
		feet = "Nyame Sollerets",
		neck = "Loricate Torque +1",
		waist = "Flume Belt",
		left_ear = "Eabani Earring",
		right_ear = "Infused Earring",
		left_ring = "Shneddick Ring",
		right_ring = "Meghanada Ring",
		back = "Moonbeam Cape"
	}
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}

	-- Merged over the idle set while you are moving and not engaged.
	sets.Movement = {
		right_ring = "Shneddick Ring",
	}

	-- Worn when another character on this machine, running this engine, casts on you.
	-- sets.Cursna_Received is also the Doom set.
	sets.Cure_Received = {}
	sets.Cursna_Received = {
		neck = "Loricate Torque +1",
		left_ring = "Purity Ring",
		right_ring = "Griffon Ring",
		waist = "Breeze Belt",
	}

	-- Not read by the engine. The SB weaponskill set below is this same table.
	sets.Subtle_Blow = {
		neck = "Subtlety Spec.",
		left_ring = "Chirich Ring",
		right_ring = "Chirich Ring"
	}

	-- ===================================================================================================================
	--		sets.OffenseMode
	-- ===================================================================================================================

	-- Engaged sets. sets.OffenseMode is worn in every offense mode, and the current mode's set
	-- merges over it.
	sets.OffenseMode = {
		ammo = Ammo.Bullet.RA,
		head = "Adhemar Bonnet +1",
		body = "Adhemar Jacket +1",
		hands = "Adhemar Wristbands +1",
		legs = "Meg. Chausses +2",
		feet = "Herculean Boots",
		neck = "Lissome Necklace",
		waist = "Sailfi Belt +1",
		left_ear = gear.telos,
		right_ear = "Chasseur's Earring +1",
		left_ring = "Chirich Ring",
		right_ring = "Chirich Ring",
		back = { name = "Camulus's Mantle", augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'Store TP +10' } }
	}

	-- Base TP set to build off when melee'n
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	-- DT mode
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		head = "Meghanada Visor +2",
		body = "Meghanada Cuirie +2",
		hands = "Meghanada Gloves +2",
		neck = "Loricate Torque +1",
	})

	-- CRIT mode
	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.CRIT,
		head = "Mummu Bonnet +2",
		body = "Mummu Jacket +2",
		hands = "Mummu Wrists +2",
		legs = "Mummu Kecks +2",
	})

	-- ACC mode
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {})

	-- Subtle Blow mode
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, {
		ammo = Ammo.Bullet.SB,
	})

	-- MEVA mode
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {})

	-- Merged over the engaged set while you have the Dual Wield trait and your main weapon is
	-- one-handed.
	sets.DualWield = {
    waist = gear.reiki,
		--waist="Reiki Yotai",
		right_ear = "Eabani Earring",
	}

	-- Treasure Hunter gear. None owned, so the set is empty.
	sets.TreasureHunter = {
		-- waist="Chaac Belt" (not owned)
	}

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	sets.Precast = {}

	-- 70 snapshot is Cap.  Need 60 due to 10 from gifts
	-- Rapid shot is like quick magic
	-- Snapshot is like Fast Cast
	-- Flurry is 15% Snapshot
	-- Flurry II 30% Snapshot

	-- No flurry - 60 Snapshot needed
	sets.Precast.RA = {
		range = "Holliday",
		head = "Meghanada Visor +2",
		neck = "Dampener's Torque",
		body = "Meg. Cuirie +2",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = "Meg. Jambeaux",
		waist = "Eschan Stone",
	} -- Totals 59/43

	-- Flurry - 45 Snapshot Needed
	sets.Precast.RA.Flurry = set_combine(sets.Precast.RA, {
		body = "Navarch's Frac", -- 0/20
	})                   -- Totals 45/63

	-- Flurry II - 30 Snapshot Needed
	sets.Precast.RA.Flurry_II = set_combine(sets.Precast.RA.Flurry, {
		feet = "Meg. Jambeaux" -- 0/10
	})                 -- Totals 35/73

	-- Fast Cast for Magic (empty pieces of the old set removed)
	sets.Precast.FastCast = {
		head = "Lanun Tricorne +1",
		neck = "Loricate Torque +1",
		left_ear = "Eabani Earring",
		left_ring = "Purity Ring",
		right_ring = "Griffon Ring",
	} -- 65 FC

	-- Merged over the fast cast set when you cast Cure, Curaga or Cura.
	sets.Precast.Cure = {}
	sets.Precast.Healing = {}
	sets.Precast.Enhancing = {}
	sets.Precast.Utsusemi = {}

	-- ===================================================================================================================
	--		sets.Midcast
	-- ===================================================================================================================

	-- Base set for midcast - uses idle for survivability
	sets.Midcast = set_combine(sets.Idle, {})
	sets.Midcast.SIRD = {}

	-- Ranged Attack Gear (Normal Midshot)
	sets.Midcast.RA = {
		ammo = Ammo.Bullet.RA,

		range = "Holliday",
		head = "Meghanada Visor +2",
		neck = "Dampener's Torque",
		body = "Meghanada Cuirie +2",
		hands = "Meghanada Gloves +2",
		legs = "Meghanada Chausses +2",
		feet = "Meg. Jambeaux",
		left_ring = "Meghanada Ring",
		right_ring = "Petrov Ring",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		waist = "Eschan Stone",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } },
	}

	-- High accuracy midshot
	sets.Midcast.RA.ACC = {
		ammo = Ammo.Bullet.RA,

		range = "Holliday",
		head = "Meghanada Visor +2",
		neck = "Dampener's Torque",
		body = "Meghanada Cuirie +2",
		hands = "Meghanada Gloves +2",
		legs = "Meghanada Chausses +2",
		feet = "Meg. Jambeaux",
		left_ring = "Meghanada Ring",
		right_ring = "Petrov Ring",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		waist = "Eschan Stone",
	}

	-- Ranged Subtle Blow
	sets.Midcast.RA.SB = {
		ammo = Ammo.Bullet.SB,

		range = "Holliday",
		head = "Meghanada Visor +2",
		neck = "Dampener's Torque",
		body = "Meg. Cuirie +2",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = "Meg. Jambeaux",
		left_ring = "Meghanada Ring",
		right_ring = "Petrov Ring",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		waist = "Eschan Stone",
	}

	-- Ranged CRIT
	sets.Midcast.RA.CRIT = {
		ammo = Ammo.Bullet.CRIT,

		range = "Holliday",
		head = "Meghanada Visor +2",
		neck = "Dampener's Torque",
		body = "Meg. Cuirie +2",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = "Meg. Jambeaux",
		left_ring = "Meghanada Ring",
		right_ring = "Petrov Ring",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		waist = "Eschan Stone",
	}

	-- Aftermath sets for shots, merged over the shooting set while that level of Aftermath is up.
	sets.Midcast.RA.AM1 = {}
	sets.Midcast.RA.AM2 = {}
	sets.Midcast.RA.AM3 = {}
	sets.Midcast.RA.AM1['Death Penalty'] = {}
	sets.Midcast.RA.AM2['Death Penalty'] = {}
	sets.Midcast.RA.AM3['Death Penalty'] = {}

	-- Worn for every shot while Triple Shot is up, in any offense mode. It goes on after the mode's
	-- shooting set, so every slot it names wins.
	sets.Midcast.RA.TripleShot = {
		range = "Holliday",
		head = "Meghanada Visor +2",
		neck = "Dampener's Torque",
		body = "Meg. Cuirie +2",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = "Meg. Jambeaux",
		left_ring = "Meghanada Ring",
		right_ring = "Petrov Ring",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		waist = "Eschan Stone",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } },
	} --28

	-- Worn when you cast Utsusemi.
	sets.Midcast.Utsusemi = {}

	sets.Midcast.Cure = {}
	sets.Midcast.Cure.Self = {}
	sets.Midcast.Cure.Others = {}
	sets.Midcast.Curaga = {}
	sets.Midcast.Cura = {}
	sets.Midcast.Enhancing = {}
	sets.Midcast.Enhancing.Others = {}

	-- ===================================================================================================================
	--		sets.JA
	-- ===================================================================================================================

	-- Quick Draw. sets.QuickDraw is merged over sets.Idle, then the set named for the shot. ACC, DMG
	-- and STP are building blocks that the shot sets below copy.
	sets.QuickDraw = {}

	sets.QuickDraw.ACC = {
		ammo = Ammo.Bullet.QD,
		head = "Nyame Helm",
		body = "Nyame Mail",
		hands = "Nyame Gauntlets",
		legs = "Nyame Flanchard",
		feet = "Nyame Sollerets",
		neck = "Dampener's Torque",
		waist = "Eschan Stone",
		left_ear = "Lifestorm Earring",
		right_ear = "Eabani Earring",
		left_ring = "Beeline Ring",
		right_ring = "Meghanada Ring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'Rng.Acc.+10', '"Store TP"+10', 'Phys. dmg. taken-10%', } },
	}

	sets.QuickDraw.DMG = {
		ammo = Ammo.Bullet.QD,
		head = { name = "Nyame Helm", augments = { 'Path: B', } },
		body = { name = "Lanun Frac +3", augments = { 'Enhances "Loaded Deck" effect', } },
		hands = "Nyame Gauntlets",
		legs = "Nyame Flanchard",
		feet = "Lanun Bottes +3",
		neck = "Dampener's Torque",
		waist = "Sailfi Belt +1",
		left_ear = "Hecate's Earring",
		right_ear = "Ishvara Earring",
		left_ring = "Begrudging Ring",
		right_ring = "Beeline Ring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'AGI+10', 'Weapon skill damage +10%', 'Damage taken-5%', } },
	}

	sets.QuickDraw.STP = {
		ammo = Ammo.Bullet.QD,
		head = "Nyame Helm",
		body = "Nyame Mail",
		hands = "Nyame Gauntlets",
		legs = "Meg. Chausses +2",
		feet = "Nyame Sollerets",
		neck = "Dampener's Torque",
		waist = "Windbuffet Belt",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		left_ring = "Meghanada Ring",
		right_ring = "Beeline Ring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'Rng.Acc.+10', '"Store TP"+10', 'Phys. dmg. taken-10%', } },
	}

	-- One set per shot.
	sets.QuickDraw["Fire Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Ice Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Wind Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Earth Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Thunder Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Water Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Light Shot"] = set_combine(sets.QuickDraw.DMG, {})
	sets.QuickDraw["Dark Shot"] = set_combine(sets.QuickDraw.DMG, {
		right_ring = "Petrov Ring",
		head = "Pixie Hairpin +1",
	})

	-- Job abilities. (The old empty body="" lines of Wild Card and Random Deal were removed.)
	sets.JA = {}
	sets.JA["Wild Card"] = {}
	sets.JA["Phantom Roll"] = {
		main = "Lanun Knife",
		range = "Compensator",
		head = "Lanun Tricorne +1",
		hands = "Chasseur's Gants +2",
		back = "Camulus's Mantle"
	}
	sets.JA["Random Deal"] = {}
	sets.JA["Snake Eye"] = {
		legs = "Meg. Chausses +2",
	}
	sets.JA["Fold"] = {}     -- Use gloves for bust
	sets.JA["Triple Shot"] = {} -- Worn when Triple Shot is used. The shots wear sets.Midcast.RA.TripleShot.
	sets.JA["Cutting Cards"] = {}
	sets.JA["Crooked Cards"] = {}
	-- Merged over sets.JA when you use Double-Up, instead of sets.PhantomRoll.
	sets.JA["Double-Up"] = {
		right_ring = "Barataria Ring", -- 16 yalm range
	}

	-- Waltzes from your dancer subjob, merged over sets.Idle.
	sets.Waltz = set_combine(sets.OffenseMode.DT, {
		-- ammo="Yamarang" (not wearable on COR) -- 5
		hands = "Meg. Gloves +2", -- 5
		legs = "Meg. Chausses +2", -- 10
	})                     -- 20% Potency

	-- Not read by the engine. The hooks below add it on Fold while two busts stand.
	sets.Fold = { hands = "Chasseur's Gants +2" }

	-- Merged over sets.Idle for every Phantom Roll, with the set named for the roll merged over it.
	sets.PhantomRoll = { right_ring = "Barataria Ring", -- 16 yalm range
	}

	sets.PhantomRoll["Fighter's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Monk's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Healer's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Wizard's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Warlock's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Rogue's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Gallant's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Chaos Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Beast Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Choral Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Hunter's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Samurai Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Ninja Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Drachen Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Evoker's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Magus's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Corsair's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Puppet Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Dancer's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Scholar's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Bolter's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Caster's Roll"] = set_combine(sets.JA["Phantom Roll"], { legs = "Meg. Chausses +2", })
	sets.PhantomRoll["Tactician's Roll"] = set_combine(sets.JA["Phantom Roll"], { body = "Meg. Cuirie +2" })
	sets.PhantomRoll["Allies' Roll"] = set_combine(sets.JA["Phantom Roll"], { hands = "Chasseur's Gants +2" })
	sets.PhantomRoll["Miser's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Companion's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Avenger's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Naturalist's Roll"] = sets.JA["Phantom Roll"]
	sets.PhantomRoll["Courser's Roll"] = set_combine(sets.JA["Phantom Roll"], { feet = "Lanun Bottes +3" })
	sets.PhantomRoll["Blitzer's Roll"] = set_combine(sets.JA["Phantom Roll"], { head = "Lanun Tricorne +1" })

	-- ===================================================================================================================
	--		sets.WS
	-- ===================================================================================================================

	-- Melee weaponskill base, merged over sets.Idle for every weaponskill. The set named for the
	-- weaponskill is merged over it.
	sets.WS = {
		ammo = Ammo.Bullet.WS,
		head = "Adhemar Bonnet +1",
		body = "Adhemar Jacket +1",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		neck = "Caro Necklace",
		waist = "Grunfeld Rope",
		left_ear = "Ishvara Earring",
		right_ear = "Mache Earring",
		left_ring = "Petrov Ring",
		right_ring = "Rajas Ring",
		back = { name = "Camulus's Mantle", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'Weapon skill damage +10%', } },
	}

	-- Critical Hit mode: only the bullet differs from sets.WS.
	sets.WS.CRIT = { ammo = Ammo.Bullet.CRIT }

	-- Accuracy mode: same gear as sets.WS, so nothing to change.
	sets.WS.ACC = {}

	sets.WS.SB = sets.Subtle_Blow

	sets.WS.MAB = set_combine(sets.WS, {
		ammo = Ammo.Bullet.MAB,
		neck = "Commodore Charm +1",
		body = { name = "Lanun Frac +3", augments = { 'Enhances "Loaded Deck" effect', } },
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		waist = "Eschan Stone",
		right_ring = "Arvina Ringlet +1",
		left_ring = "Epaminondas's Ring",
		left_ear = "Friomisi Earring",
		right_ear = "Hecate's Earring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } },
	})

	sets.WS.MEVA = {
		neck = "Loricate Torque +1",
		waist = "Flume Belt",
	}

	-- Ranged weaponskill base, merged over sets.WS for Marksmanship weaponskills.
	sets.WS.RA = {
		ammo = Ammo.Bullet.RA,

		head = "Lanun Tricorne +1",
		body = "Meg. Cuirie +2",
		hands = "Chasseur's Gants +2",
		legs = "Meg. Chausses +2",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		neck = "Caro Necklace",
		waist = "Breeze Belt",
		left_ear = "Mache Earring",
		right_ear = "Ishvara Earring",
		left_ring = "Meghanada Ring",
		right_ring = "Begrudging Ring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } },
	}

	sets.WS.RA.ACC = {}

	sets.WS.RA.CRIT = {
		ammo = Ammo.Bullet.CRIT,
	}

	-- Aftermath sets, merged over the weaponskill sets while that Aftermath level is up.
	sets.WS.AM = {}
	sets.WS.AM1 = {}
	sets.WS.AM2 = {}
	sets.WS.AM3 = {}

	sets.WS.RA.AM = {}
	sets.WS.RA.AM1 = {}
	sets.WS.RA.AM2 = {}
	sets.WS.RA.AM3 = {}
	sets.WS.RA.AM1['Armageddon'] = {}
	sets.WS.RA.AM2['Armageddon'] = {}
	sets.WS.RA.AM3['Armageddon'] = {}

	-- Merged over every weaponskill while Buff Level (Alt+F12) is HighBuff, for physical damage
	-- limit gear (the old PDL set). A ranged weaponskill uses sets.WS.RA.HighBuff instead.
	sets.WS.HighBuff = {
		ammo = Ammo.Bullet.PDL,
	}
	sets.WS.ACC.HighBuff = {}
	sets.WS.RA.HighBuff = {
		ammo = Ammo.Bullet.PDL,
		left_ring = "Sroda Ring",
		head = "Meghanada Visor +2",
	}
	sets.WS.RA.ACC.HighBuff = {}

	-- Sets named for one weaponskill.
	sets.WS['Aeolian Edge'] = set_combine(sets.WS.MAB, {
		right_ear = "Ishvara Earring",
	})

	sets.WS["Savage Blade"] = {
		head = "Herculean Helm",
		body = "Adhemar Jacket +1",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		neck = "Caro Necklace",
		waist = "Grunfeld Rope",
		left_ear = "Ishvara Earring",
		right_ear = "Mache Earring",
		left_ring = "Epaminondas's Ring",
		right_ring = "Sroda Ring",
		back = { name = "Camulus's Mantle", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'Weapon skill damage +10%', } },
	}

	sets.WS["Fast Blade"] = {}
	sets.WS["Burning Blade"] = {}
	sets.WS["Flat Blade"] = {}
	sets.WS["Shining Blade"] = {}
	sets.WS["Circle Blade"] = {}
	sets.WS["Spirits Within"] = {}
	sets.WS["Requiescat"] = {}

	-- Marksmanship weaponskills.
	sets.WS["Hot Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Split Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Sniper Shot"] = set_combine(sets.WS, sets.WS.RA, { -- MAX ACC for skillchaining
		head = "Lanun Tricorne +1",
		body = "Meg. Cuirie +2",
		hands = "Chasseur's Gants +2",
		legs = "Meg. Chausses +2",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		neck = "Dampener's Torque",
		waist = "Grunfeld Rope",
		left_ear = "Mache Earring",
		right_ear = "Eabani Earring",
		left_ring = "Meghanada Ring",
		right_ring = "Begrudging Ring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } },
	})
	sets.WS["Numbing Shot"] = set_combine(sets.WS, sets.WS.RA, {})
	sets.WS["Slug Shot"] = set_combine(sets.WS, sets.WS.RA, {

	})

	sets.WS["Last Stand"] = {
		head = "Meghanada Visor +2",
		body = "Meg. Cuirie +2",
		hands = "Meg. Gloves +2",
		legs = "Meg. Chausses +2",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		neck = "Dampener's Torque",
		waist = "Eschan Stone",
		left_ear = "Ishvara Earring",
		right_ear = "Mache Earring",
		left_ring = "Petrov Ring",
		right_ring = "Epaminondas's Ring",
		back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } },
	}

	sets.WS["Wildfire"] = {
		head = "Nyame Helm",
		body = { name = "Lanun Frac +3", augments = { 'Enhances "Loaded Deck" effect', } },
		hands = "Nyame Gauntlets",
		legs = "Nyame Flanchard",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } },
		neck = "Caro Necklace",
		waist = "Eschan Stone",
		left_ear = gear.hermetic,
		right_ear = "Hecate's Earring",
		left_ring = "Epaminondas's Ring",
		right_ring = "Beeline Ring",
		back = "Camulus's Mantle",
	}

	sets.WS["Leaden Salute"] = set_combine(sets.WS.MAB, {
    right_ear = gear.hermetic,
		head = "Pixie Hairpin +1",
		body = { name = "Lanun Frac +3", augments = { 'Enhances "Loaded Deck" effect', } },
		hands = "Nyame Gauntlets",
		legs = "Nyame Flanchard",
		feet = { name = "Lanun Bottes +3", augments = { 'Enhances "Wild Card" effect', } }, -- Changes based off elemental function
	})
end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

-- Called when the subjob changes.
function sub_job_change_custom(new, old)
	-- A common use is switching the macro book or set.
end

-- Called before each action, after the engine's own checks. Call cancel_spell() here to stop the action.
function pretarget_custom(spell, action)
end

-- Called as each action starts. The table it returns is merged over the engine's precast set.
function precast_custom(spell)
	local equipSet = {}
	if spell.english == 'Fold' and buffactive['Bust'] == 2 then
		equipSet = set_combine(equipSet, sets.Fold)
	end
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end

-- Called while each action is in progress.
function midcast_custom(spell)
	local equipSet = {}
	if spell.english == 'Fold' and buffactive['Bust'] == 2 then
		equipSet = set_combine(equipSet, sets.Fold)
	end
	equipSet = Job_Mode_Check(equipSet)
	return equipSet
end

-- Called when each action ends.
function aftercast_custom(spell)
	local equipSet = Job_Mode_Check({})
	return equipSet
end

-- Called when a buff is gained or lost.
function buff_change_custom(name, gain)
	local equipSet = Job_Mode_Check({})
	return equipSet
end

-- Called whenever the engine rebuilds the idle or engaged set.
function choose_set_custom()
	local equipSet = Job_Mode_Check({})
	return equipSet
end

-- Called when the player's status changes.
function status_change_custom(new, old)
	local equipSet = Job_Mode_Check({})
	return equipSet
end

-- Called with any "gs c" command the engine does not handle itself, in lowercase.
function self_command_custom(command)
end

-- Called when the job file unloads, after the engine releases its keybinds and slot holds.
function user_file_unload()
	--send_command('lua u autocor')
end

-- Adds the job mode's weapons (and the Trial ammo) to a set.
function Job_Mode_Check(equipSet)
	if state.WeaponMode.value == 'Trial' then
		equipSet = set_combine(equipSet, { ammo = Ammo.Bullet.Trial })
	end
	if state.JobMode.value == 'Melee' then
		equipSet = set_combine(equipSet, sets.Weapons.Melee)
	elseif state.JobMode.value == 'Ranged' then
		equipSet = set_combine(equipSet, sets.Weapons.Ranged)
	elseif state.JobMode.value == 'Subtle Blow' then
		equipSet = set_combine(equipSet, sets.Weapons['Subtle Blow'])
	end
	if DualWield == false then
		if TwoHand == false then
			equipSet = set_combine(equipSet, sets.Weapons.Shield)
		end
	end
	return equipSet
end

function pet_change_custom(pet, gain)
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
