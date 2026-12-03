-- Turin

--Turin

-- Load and initialize the include file.
include('Mirdain-Include')
include('Lazural-Items')

-- Use "gs c food" to use the specified food item 
Food = "Miso Ramen"

BlueNuke = S{'Spectral Floe','Entomb', 'Magic Hammer', 'Tenebral Crush'}
BlueHealing = S{'Magic Fruit'}
BlueSkill = S{'Occultation','Erratic Flutter','Nature\'s Meditation','Cocoon','Barrier Tusk','Metallic Body','Mighty Guard'}
BlueTank = S{'Jettatura','Geist Wall','Blank Gaze','Sheep Song','Sandspin','Healing Breeze'}

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them
state.OffenseMode:options('TP','ACC','Hybrid','DT','HP','MEVA') -- ACC effects WS and TP modes
state.Kiting = M(false, 'Kiting')

-- Function used to change pallets based off sub job and modes
function Macro_Sub_Job()
	local macro = 1
	if player.sub_job == "BLU" then
		state.OffenseMode:set('DT')
		--Set you macro pallet for when you are /BLU
		macro = 1
		send_command('wait 2;aset set tanking')
	else
		state.OffenseMode:set('TP')
		--Set you macro pallet for when you are NOT /BLU
		macro = 1
	end
	return macro
end


Buff_Delay = 5 -- Used this to slow down auto buffing
Tank_Delay = 5 -- delays between tanking actions (only used when auto-buffing enabled and target locked on)

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "20"
MacroBook = "7"
MacroSet = Macro_Sub_Job()

--Modes for specific to Paladin.  These are defined below in "Weapons".
state.WeaponMode:options('Epeolatry','Lionheart','Naegling','Club','Great Axe','Axe')
state.WeaponMode:set('Epeolatry')

--Enable JobMode for UI.
UI_Name = 'Runes'
UI_Name2 = 'Auto Tank'

--Modes for specific to RUN
state.JobMode:options('None','Fire','Ice','Wind','Earth','Lightning','Water','Light','Dark') -- Modes used to use Rune Enhancement
state.JobMode:set('None')

Runes = {
	Fire = {Name = "Ignis", Description = "[ICE RESISTANCE] and deals [FIRE DAMAGE]"},
	Ice = {Name = "Gelus", Description = "[WIND RESISTANCE] and deals [ICE DAMAGE]"},
	Wind = {Name = "Flabra", Description = "[EARTH RESISTANCE] and deals [WIND DAMAGE]"},
	Earth = {Name = "Tellus", Description = "[LIGHTNING RESISTANCE] and deals [EARTH DAMAGE]"},
	Lightning = {Name = "Sulpor", Description = "[WATER RESISTANCE] and deals [LIGHTNING DAMAGE]"},
	Water = {Name = "Unda", Description = "[FIRE RESISTANCE] and deals [WATER DAMAGE]"},
	Light = {Name = "Lux", Description = "[DARK RESISTANCE] and deals [LIGHT DAMAGE]"},
	Dark = {Name = "Tenebrae", Description = "[LIGHT RESISTANCE] and deals [DARKNESS DAMAGE]"},
	None = {Name = 'None', Description = "None"}
}

jobsetup (LockStylePallet,MacroBook,MacroSet)

-- =================================================================================================
-- HP PRIORITY & STABILITY ENGINE
-- Automatically assigns priority = Max HP to every piece equipped so GearSwap always equips
-- high-HP pieces first, eliminating mid-packet and mid-swap HP dips.
-- =================================================================================================
local item_hp = {
	-- Head
	["Erilaz Galea +3"] = 121,
	["Erilaz Galea +2"] = 111,
	["Erilaz Galea +1"] = 101,
	["Erilaz Galea"] = 91,
	["Rune. Bandeau +3"] = 119,
	["Rune. Bandeau +2"] = 109,
	["Rune. Bandeau +1"] = 99,
	["Runeist Bandeau +3"] = 119,
	["Runeist Bandeau +2"] = 109,
	["Runeist Bandeau +1"] = 99,
	["Turms Cap +1"] = 91,
	["Turms Cap"] = 81,
	["Nyame Helm"] = 91,
	["Halitus Helm"] = 88,
	["Fu. Bandeau +3"] = 66,
	["Fu. Bandeau +1"] = 56,
	["Futhark Bandeau +3"] = 66,
	["Futhark Bandeau +1"] = 56,
	["Futhark Bandeau"] = 56,
	["Carmine Mask +1"] = 38,
	["Carmine Mask"] = 38,
	["Adhemar Bonnet +1"] = 36,
	["Adhemar Bonnet"] = 36,
	["Lilitu Headpiece"] = 36,

	-- Body
	["Runeist Coat +3"] = 218,
	["Runeist Coat +2"] = 188,
	["Runeist Coat +1"] = 158,
	["Runeist Coat"] = 128,
	["Nyame Mail"] = 136,
	["Erilaz Surcoat +3"] = 130,
	["Erilaz Surcoat +2"] = 120,
	["Erilaz Surcoat +1"] = 110,
	["Futhark Coat +3"] = 119,
	["Futhark Coat +1"] = 109,
	["Futhark Coat"] = 109,
	["Turms Harness +1"] = 90,
	["Turms Harness"] = 80,
	["Ayanmo Corazza +2"] = 75,
	["Adhemar Jacket +1"] = 65,
	["Emet Harness +1"] = 61,
	["Meg. Cuirie +2"] = 57,
	["Adhemar Jacket"] = 55,
	["Samnuha Coat"] = 41,
	["Adamantite Armor"] = 10,

	-- Hands
	["Regal Gauntlets"] = 205,
	["Erilaz Gauntlets +3"] = 112,
	["Erilaz Gauntlets +2"] = 102,
	["Erilaz Gauntlets +1"] = 92,
	["Erilaz Gauntlets"] = 82,
	["Runeist Mitons +3"] = 95,
	["Runeist Mitons +2"] = 85,
	["Nyame Gauntlets"] = 91,
	["Turms Mittens +1"] = 75,
	["Turms Mittens"] = 65,
	["Futhark Mitons +3"] = 45,
	["Futhark Mitons +1"] = 35,
	["Meg. Gloves +2"] = 40,
	["Rawhide Gloves"] = 35,
	["Kurys Gloves"] = 25,
	["Leyline Gloves"] = 25,
	["Adhemar Wristbands +1"] = 20,

	-- Legs
	["Eri. Leg Guards +3"] = 140,
	["Eri. Leg Guards +2"] = 130,
	["Eri. Leg Guards +1"] = 120,
	["Erilaz Leg Guards +3"] = 140,
	["Erilaz Leg Guards +2"] = 130,
	["Erilaz Leg Guards +1"] = 120,
	["Erilaz Leg Guards"] = 110,
	["Carmine Cuisses +1"] = 130,
	["Nyame Flanchard"] = 114,
	["Futhark Trousers +3"] = 107,
	["Futhark Trousers +1"] = 97,
	["Runeist Trousers +3"] = 90,
	["Carmine Cuisses"] = 50,
	["Aya. Cosciales +2"] = 45,
	["Meg. Chausses +2"] = 45,
	["Samnuha Tights"] = 41,

	-- Feet
	["Erilaz Greaves +3"] = 95,
	["Erilaz Greaves +2"] = 85,
	["Erilaz Greaves +1"] = 75,
	["Erilaz Greaves"] = 65,
	["Runeist Bottes +3"] = 75,
	["Runeist Bottes +1"] = 65,
	["Turms Leggings +1"] = 70,
	["Turms Leggings"] = 60,
	["Nyame Sollerets"] = 68,
	["Carmine Greaves"] = 50,
	["Futhark Boots +3"] = 40,
	["Futhark Boots +1"] = 30,
	["Ahosi Leggings"] = 18,

	-- Neck
	["Unmoving Collar +1"] = 200,
	["Unmoving Collar"] = 150,
	["Moonbeam Necklace"] = 100,
	["Moonlight Necklace"] = 100,
	["Futhark Torque +2"] = 60,
	["Futhark Torque +1"] = 45,

	-- Earrings
	["Tuisto Earring"] = 150,
	["Odnowa Earring +1"] = 110,
	["Odnowa Earring"] = 100,
	["Etiolation Earring"] = 50,
	["Cryptic Earring"] = 40,

	-- Rings
	["Gelatinous Ring +1"] = 135,
	["Gelatinous Ring"] = 120,
	["Moonlight Ring"] = 110,
	["Meridian Ring"] = 90,
	["Eihwaz Ring"] = 70,

	-- Back
	["Moonbeam Cape"] = 250,
	["Ogma's Cape"] = 80,
	["Ogma's Cape"] = 80,

	-- Waist
	["Plat. Mog. Belt"] = 100,
	["Flume Belt +1"] = 0,
	["Flume Belt"] = 0,

	-- Weapons / Grips
	["Utu Grip"] = 70,
}

-- Wrap global equip() so every swap automatically attaches priority based on item HP
local raw_equip = equip
function equip(...)
	local sets_to_equip = {...}
	for _, s in ipairs(sets_to_equip) do
		if type(s) == 'table' then
			for slot, item in pairs(s) do
				if type(item) == 'string' then
					local hp = item_hp[item] or 0
					s[slot] = { name = item, priority = hp }
				elseif type(item) == 'table' and item.name then
					local hp = item_hp[item.name] or 0
					if hp > 0 then
						item.priority = hp
					else
						item.priority = item.priority or 0
					end
				end
			end
		end
	end
	raw_equip(unpack(sets_to_equip))
end

function get_sets()

	gear.enmity_jse_back = { name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Damage taken-5%',}, priority=80}
	gear.fc_jse_back = { name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10','Spell interruption rate down-10%',}, priority=80}
	gear.da_jse_back = { name="Ogma's Cape", augments={'STR+20','Accuracy+20 Attack+20','"Double Attack"+10',}, priority=0}
	gear.stp_jse_back = { name="Ogma's Cape", augments={'STR+20','Accuracy+20 Attack+20','"Double Attack"+10',}, priority=0}

	sets.Weapons = {}

	sets.Weapons['Epeolatry'] = {
		main="Epeolatry",
		sub="Utu Grip",
	}

	sets.Weapons['Lionheart'] = {
		main="Lionheart",
		sub="Utu Grip",
	}

	sets.Weapons['Naegling'] = {
		main="Naegling",
		sub="Dolichenus",
	}

	sets.Weapons['Axe'] = {
		main="Dolichenus",
		sub="Naegling",
	}

	sets.Weapons['Great Axe'] = {
		main="Lycurgos",
		sub="Utu Grip",
	}

	sets.Weapons['Club'] = {
		main={ name="Loxotic Mace +1", augments={'Path: A',}},
	}

	sets.Weapons.Shield = {}
	sets.Weapons.Sleep = {}

	-- Standard Idle set (High-HP anchored)
	sets.Idle = {ammo="Homiliary",
		head="Nyame Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Runeist Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Erilaz Greaves +2"}

	sets.Idle.HP = {ammo="Staunch Tathlum",
		head="Erilaz Galea +2",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Runeist Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Erilaz Greaves +2"}
	sets.Idle.PDT = sets.Idle.HP

	sets.Idle.MEVA = set_combine( sets.Idle, {
		ammo="Staunch Tathlum",
		neck={ name="Warder's Charm +1", augments={'Path: A',}},
		head="Erilaz Galea +2",
		body="Runeist Coat +3",
		waist="Plat. Mog. Belt",
		left_ear="Odnowa Earring +1",
		right_ear="Sanare Earring",
	})

	sets.Idle.DT = {ammo="Staunch Tathlum",
        head="Turms Cap +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
        body="Runeist Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
        back=gear.enmity_jse_back,waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Erilaz Greaves +2"}
	-- Set is used for midcast during MEVA OffenseMode
	sets.MEVA = {
		ammo="Staunch Tathlum",
		neck={ name="Warder's Charm +1", augments={'Path: A',}},
		body="Runeist Coat +3",
		hands="Erilaz Gauntlets +2", -- 11/11
		legs="Eri. Leg Guards +2", -- 13/13
		feet="Erilaz Greaves +2", -- 11/11
		waist="Plat. Mog. Belt",
		left_ring={name="Moonlight Ring", bag="wardrobe1", priority=4},
		right_ring={name="Moonlight Ring", bag="wardrobe2", priority=5},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}, priority=1}, -- 3/5
	}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.Hybrid = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.Resting = set_combine(sets.Idle, {})

	-- This gear will be equiped when the player is moving and not engaged
	sets.Movement = {
		left_ring={name="Moonlight Ring", bag="wardrobe1"},
		right_ring={name="Moonlight Ring", bag="wardrobe2"},
		legs="Carmine Cuisses +1",
    } -- 73 PDT / 33 MDT		3028 HP / 963 MP

	-- Set to be used if you get 
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.Embolden = {back="Evasionist's Cape"}

	sets.OffenseMode = {
		ammo="Yamarang",
		head="Erilaz Galea +2",
		body="Turms Harness",
		hands="Erilaz Gauntlets +2",
		legs="Eri. Leg Guards +2",
		feet="Erilaz Greaves +2",
		neck={ name="Futhark Torque +2", augments={'Path: A',}, priority=1},
		waist="Windbuffet Belt +1",
		left_ear="Sherida Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Epona's Ring",
		back={ name="Ogma's Cape", augments={'STR+20','Accuracy+20 Attack+20','"Double Attack"+10',}},
	}
	--DPS set for tanking
	sets.OffenseMode.TP = {
		head="Adhemar Bonnet +1",
		neck= "Anu Torque",
		body= "Adhemar Jacket +1",
		hands="Adhemar Wristbands +1",
		legs="Samnuha Tights",
	} -- No fucks given

	-- Gear to swap in for ACC when TP
	sets.OffenseMode.ACC = {
		ammo="C. Palug Stone",
        head="Carmine Mask +1",neck="Combatant's Torque",left_ear="Telos Earring",right_ear="Mache Earring +1",
        body="Ayanmo Corazza +2",hands="Meg. Gloves +2",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
        back=gear.stp_jse_back,waist="Olseni Belt",legs="Carmine Cuisses +1",feet=gear.herculean_acc_feet}
	--Physical Damage Taken / Max HP set for tanking
	sets.OffenseMode.HP = set_combine(sets.OffenseMode, {
		head="Nyame Helm",
		body="Runeist Coat +3",
		hands="Turms Mittens +1",
		neck="Unmoving Collar +1",
		left_ear="Odnowa Earring +1",
		right_ear="Tuisto Earring",
		left_ring="Gelatinous Ring +1",
		right_ring="Moonlight Ring",
		back="Moonbeam Cape",
		waist="Flume Belt +1",
		legs="Eri. Leg Guards +2",
		feet="Erilaz Greaves +2",
	})
	sets.OffenseMode.PDT = sets.OffenseMode.HP

	--Magic Evasion set for tanking
	sets.OffenseMode.MEVA = set_combine(sets.Idle.MEVA, {

	}) -- Focus on Magic Evasion with some DPS mixed in

	-- Balanced Hybrid TP / DT set for engaging (Verified from latest export)
	sets.OffenseMode.Hybrid = {
		ammo="Yamarang",
		head="Turms Cap +1",
		body="Turms Harness",
		hands="Turms Mittens +1",
		legs="Nyame Flanchard",
		feet="Turms Leggings +1",
		neck="Anu Torque",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Sherida Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Moonlight Ring",
		back={ name="Ogma's Cape", augments={'STR+20','Accuracy+20 Attack+20','"Double Attack"+10',}},
	}

	-- Standard Tanking TP set
	sets.OffenseMode.DT = {ammo="Staunch Tathlum",
            head="Turms Cap +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
            body="Futhark Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
            back=gear.enmity_jse_back,waist="Carrier's Sash",legs="Eri. Leg Guards +2",feet="Turms Leggings +1"}

	-- Set used for hate generation on Job abilities
	sets.Enmity = {ammo="Staunch Tathlum",
	     head="Halitus Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
	     body="Runeist Coat +3",hands="Kurys Gloves",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		 back=gear.enmity_jse_back,waist="Kasiri Belt",legs="Eri. Leg Guards +2",feet="Ahosi Leggings"}

	sets.Enmity.DT = {ammo="Staunch Tathlum",
	     head="Halitus Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
	     body="Runeist Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		 back=gear.enmity_jse_back,waist="Kasiri Belt",legs="Eri. Leg Guards +2",feet="Erilaz Greaves +2"}

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.SIRD = set_combine(sets.Idle.DT, {
		ammo="Staunch Tathlum", -- 11
		head="Erilaz Galea +2", -- 20
		hands="Regal Gauntlets", -- 10
		legs={ name="Carmine Cuisses +1", augments={'HP+80','STR+12','INT+12',}}, -- 20
		neck="Moonlight Necklace", -- 15
		waist="Audumbla Sash", -- 10
		back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10','Spell interruption rate down-10%',}}, -- 10
	})	-- 104 With Merits

	sets.Precast = {}
	-- Used for Magic Spells

	sets.Precast.FastCast = {ammo="Sapience Orb",
            head="Rune. Bandeau +2",neck="Voltsurge Torque",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
            body="Samnuha Coat",hands="Leyline Gloves",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
            back=gear.fc_jse_back,waist="Carrier's Sash",legs="Aya. Cosciales +2",feet="Carmine Greaves"}

	sets.Precast.FastCast.DT = {ammo="Sapience Orb",
            head="Rune. Bandeau +2",neck="Voltsurge Torque",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
            body="Runeist Coat +3",hands="Leyline Gloves",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
            back=gear.fc_jse_back,waist="Carrier's Sash",legs="Aya. Cosciales +2",feet="Carmine Greaves"}

	sets.Precast.Enhancing = set_combine(sets.Precast.FastCast, {
		legs={ name="Futhark Trousers +3", augments={'Enhances "Inspire" effect',}}, -- 7  (15 - 8) 
		waist="Siegel Sash", -- 8
	}) -- 80+ FC

	sets.Precast.BlueMagic = set_combine (sets.Precast.FastCast, {})

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {ammo="Staunch Tathlum",
		head="Rune. Bandeau +2",neck="Voltsurge Torque",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Runeist Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Carrier's Sash",legs="Eri. Leg Guards +2",feet="Erilaz Greaves +2"}

	sets.Midcast.DT = set_combine(sets.Idle.DT, {})
	-- Enhancing Skill
	sets.Midcast.Enhancing = {
		ammo="Staunch Tathlum",
	    head="Erilaz Galea +2",
		body="Runeist Coat +3",
		hands={ name="Regal Gauntlets", priority=2},
		legs={ name="Futhark Trousers +3", augments={'Enhances "Inspire" effect',}},
		feet="Erilaz Greaves +3",
		neck={ name="Warder's Charm +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		right_ear="Mimir Earring",
		left_ring={name="Moonlight Ring", bag="wardrobe1", priority=4},
		right_ring={name="Moonlight Ring", bag="wardrobe2", priority=5},
		back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Damage taken-5%',}}, -- 5/5
	}

	-- Elemental
	sets.Midcast.Enhancing.Elemental = set_combine(sets.Midcast.Enhancing, {})

	-- Enhancing Duration on OTHERS
	sets.Midcast.Enhancing.Others = set_combine(sets.Midcast.Enhancing, {})

	-- Status
	sets.Midcast.Enhancing.Status = set_combine(sets.Midcast.Enhancing, {})

	-- Skill
	sets.Midcast.Enhancing.Skill = set_combine(sets.Midcast.Enhancing, {})

	-- Regen Sets
	sets.Midcast.Regen = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast.Refresh = set_combine(sets.Midcast.Enhancing, {})

	sets.Midcast.Cure = {ammo="Staunch Tathlum",
        head="Turms Cap +1",neck="Moonbeam Necklace",left_ear="Mendi. Earring",right_ear={name="Tuisto Earring",priority=1},
        body="Runeist Coat +3",hands="Rawhide Gloves",left_ring="Moonlight Ring",right_ring="Moonlight Ring",
        back="Moonbeam Cape",waist="Sroda Belt",legs="Carmine Cuisses +1",feet="Turms Leggings"}
	-- Blue Magic
	sets.Midcast.BlueMagic = {}
	sets.Midcast.BlueMagic.Skill = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Nuke = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Healing = set_combine(sets.Midcast.Cure, {})
	sets.Midcast.BlueMagic.ACC = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Enmity, {})

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		waist="Siegel Sash",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, sets.SIRD, {
		body="Runeist Coat +3",
	})

	sets.Midcast["Phalanx"] = set_combine(sets.Midcast.Enhancing, {
		head={ name="Fu. Bandeau +3", augments={'Enhances "Battuta" effect',}}, --7
		neck={ name="Warder's Charm +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		right_ear={ name="Etiolation Earring", priority=1},
		body="Runeist Coat +3",
		left_ring={name="Moonlight Ring", bag="wardrobe1", priority=4},
		right_ring={name="Moonlight Ring", bag="wardrobe2", priority=5},
	})

	sets.Midcast["Flash"] = set_combine(sets.Enmity, {
		neck={ name="Warder's Charm +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		hands="Erilaz Gauntlets +2",
		body="Runeist Coat +3",
		right_ear={ name="Etiolation Earring", priority=1},
		left_ring={name="Moonlight Ring", bag="wardrobe1", priority=4},
		right_ring={name="Moonlight Ring", bag="wardrobe2", priority=5},
	})

	sets.Midcast["Foil"] = set_combine(sets.Enmity, {
		neck={ name="Warder's Charm +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		hands="Erilaz Gauntlets +2",
		body="Runeist Coat +3",
		right_ear={ name="Etiolation Earring", priority=1},
		left_ring={name="Moonlight Ring", bag="wardrobe1", priority=4},
		right_ring={name="Moonlight Ring", bag="wardrobe2", priority=5},
	})

	-- JOB ABILITIES --
	sets.JA = {}
    sets.JA["Elemental Sforzo"] = set_combine(sets.Enmity, { body="Futhark Coat +3" })
    sets.JA["Gambit"] = set_combine(sets.Enmity, { hands="Runeist Mitons +3",})
    sets.JA["Rayke"] = set_combine(sets.Enmity, { feet="Futhark Boots +3" })
    sets.JA["Liement"] = set_combine(sets.Enmity, { body="Futhark Coat +3" })
    sets.JA["One For All"] = sets.Idle
    sets.JA["Valiance"] = set_combine(sets.Enmity, {
        body="Runeist Coat +3",
		back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Damage taken-5%',}}, -- 5/5
        legs="Futhark Trousers +3"
    })
    sets.JA["Vallation"] = set_combine(sets.Enmity, {
        body="Runeist Coat +3",
		back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Damage taken-5%',}}, -- 5/5
        legs="Futhark Trousers +3"
    })
    sets.JA["Pflug"] = set_combine(sets.Enmity, { feet="Runeist Bottes +3" })
    sets.JA["Battuta"] = set_combine(sets.Enmity, { head="Futhark Bandeau +3" })
    sets.JA["Vivacious Pulse"] = set_combine(sets.Precast.Divine, { head="Erilaz Galea +2" })
    sets.JA["Embolden"] = set_combine(sets.Enmity, sets.Embolden)
    sets.JA["Swordplay"] = set_combine(sets.Enmity, { hands="Futhark Mitons +3" })
	sets.JA["Provoke"] = sets.Enmity


	--Default WS set base
	sets.WS = {ammo="Knobkierrie",
            head="Lilitu Headpiece",neck="Caro Necklace",left_ear="Moonshade Earring",right_ear="Mache Earring",
            body="Adhemar Jacket",hands="Meg. Gloves +2",left_ring="Niqmaddu Ring",right_ring="Apate Ring",
            back=gear.da_jse_back,waist="Fotia Belt",legs="Meg. Chausses +2",feet=gear.herc_feet_TA}	
			--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {ammo="C. Palug Stone",
            head="Carmine Mask +1",neck="Combatant's Torque",left_ear="Telos Earring",right_ear="Mache Earring +1",
            body="Meg. Cuirie +2",hands="Meg. Gloves +2",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
            back=gear.stp_jse_back,waist="Fotia Belt",legs="Meg. Chausses +2",feet=gear.herculean_acc_feet}
	sets.WS.WSD = {}
	sets.WS.CRIT = {}
	sets.WS.DT = {ammo="Staunch Tathlum",
		head="Nyame Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Runeist Coat +3",hands="Turms Mittens +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Flume Belt +1",legs="Eri. Leg Guards +2",feet="Erilaz Greaves +2"}

	--Great Sword WS
	sets.WS["Hard Slash"] = {}
	sets.WS["Frostbite"] = {}
	sets.WS["Freezebite"] = {}
	sets.WS["Shockwave"] = {}
	sets.WS["Crescent Moon"] = {}
	sets.WS["Sickle Moon"] = {}
	sets.WS["Spinning Slash"] = {}
	sets.WS["Herculean Slash"] = {}
	sets.WS["Resolution"] = {}
	sets.WS["Dimidiation"] = {}

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------


buff_time = os.clock()
tank_time = os.clock()

JA_Delay = os.clock()


-- Called when the player's subjob changes.
function sub_job_change_custom(new, old)
	-- Typically used for Macro pallet changing
end

--Adjust custom precast actions
function pretarget_custom(spell,action)

end
-- Augment basic equipment sets
function precast_custom(spell)
	local equipSet = {}
	if spell.action_type == 'Magic' then
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT' then
			if spell.skill == 'Enhancing Magic' and sets.Precast.Enhancing then
				equipSet = sets.Precast.Enhancing
			elseif sets.Precast.FastCast.DT then
				equipSet = sets.Precast.FastCast.DT
			end
		end
	elseif spell.type == 'WeaponSkill' then
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT' then
			if sets.WS.DT then
				equipSet = set_combine(equipSet, sets.WS.DT)
			end
		end
	elseif spell.type == 'JobAbility' then
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT' then
			if sets.JA[spell.name .. "_DT"] then
				equipSet = sets.JA[spell.name .. "_DT"]
			end
		end
	end
	return equipSet
end

-- Augment basic equipment sets
function midcast_custom(spell)
	local equipSet = {}
	equipSet = set_combine(equipSet, Embolden_Check(spell))

	if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT' then
		if spell.name:contains('Cure') and sets.Midcast.Cure then
			equipSet = set_combine(equipSet, sets.Midcast.Cure)
		elseif sets.Midcast[spell.english] and sets.Midcast[spell.english].DT then
			equipSet = set_combine(equipSet, sets.Midcast[spell.english].DT)
		elseif sets.Midcast.DT then
			equipSet = set_combine(equipSet, sets.Midcast.DT)
		end
	end

	if state.OffenseMode.value == 'MEVA' then
		equipSet = set_combine(equipSet, sets.MEVA)
	end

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
	if state.Kiting.value then
		equipSet = set_combine(equipSet, sets.Movement)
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
	if command == 'toggle kiting' or command == 'kiting' then
		state.Kiting:toggle()
		windower.add_to_chat(122, '[Kiting Mode] ' .. (state.Kiting.value and 'ON (Movement Speed Locked)' or 'OFF (Standard)'))
		equip_set_command()
	end
end

--Function used to automate Job Ability use - Checked first
function check_buff_JA()
	buff = 'None'
	if os.clock() - buff_time > Buff_Delay then
		local ja_recasts = windower.ffxi.get_ability_recasts()
		local delay = os.clock() - JA_Delay

		if player.sub_job == 'SAM' then
			if not buffactive['Hasso'] and not buffactive['Seigan'] and ja_recasts[138] == 0 then
				buff = "Hasso"
			end
		end

		if player.sub_job == 'WAR' then
			if not buffactive['Berserk'] and ja_recasts[1] == 0 then
				buff = "Berserk"
			elseif not buffactive['Aggressor'] and ja_recasts[4] == 0 then
				buff = "Aggressor"
			elseif not buffactive['Warcry'] and ja_recasts[2] == 0 then
				buff = "Warcry"
			end
		end

		if buffactive[Runes[state.JobMode.value].Name] == 3 and windower.ffxi.get_player().target_locked then
			if not buffactive['Valiance'] and not buffactive['Vallation'] and not buffactive['Liement'] and ja_recasts[23] == 0 and delay > 3 then
				buff = "Vallation" -- Next Single Target DT and FC
			end
			if not buffactive['Valiance'] and not buffactive['Vallation'] and not buffactive['Liement'] and ja_recasts[113] == 0 then
				buff = "Valiance" -- AoE DT and FC
				JA_Delay = os.clock() -- Need to give Valiance a chance to register before Vallation is used
			end
		end

		--Rune sets
		if Runes[state.JobMode.value].Name ~= "None" then
			if ja_recasts[92] == 0 and buffactive[Runes[state.JobMode.value].Name] ~= 3 then
				buff = Runes[state.JobMode.value].Name
				info(Runes[state.JobMode.value].Description)
			end

		end

		if buff ~= 'None' then
			buff_time = os.clock()
		end
	end
	return buff
end

--Function used to automate Spell use
function check_buff_SP()
	buff = 'None'
	if os.clock() - buff_time > Buff_Delay then
		local sp_recasts = windower.ffxi.get_spell_recasts()

		if not buffactive['Enmity Boost'] and sp_recasts[476] == 0 and player.mp > 100 then
			buff = "Crusade"
		elseif not buffactive['Phalanx'] and sp_recasts[106] == 0 and player.mp > 100 then
			buff = "Phalanx"
		elseif not buffactive['Aquaveil'] and sp_recasts[55] == 0 and player.mp > 100 then
			buff = "Aquaveil"
		elseif not buffactive['Multi Strikes'] and sp_recasts[493] == 0 and player.mp > 36 then
			buff = "Temper"
		elseif not buffactive['Ice Spikes'] and sp_recasts[250] == 0 and player.mp > 16 then
			buff = "Ice Spikes"
		end

		if player.sub_job == "BLU" and player.sub_job_level > 8 then 
			if not buffactive['Defense Boost'] and sp_recasts[547] == 0 and player.mp > 10 then
				buff = "Cocoon"
			end
		end

		if buff ~= 'None' then
			buff_time = os.clock()
		else
			buff = check_tank()
		end
	end
	return buff
end


function check_tank()
	buff = 'None'
	if os.clock() - tank_time > Tank_Delay then
				log('tank check')
		if (player.status == "Engaged" or windower.ffxi.get_player().target_locked) and state.JobMode2.value == "ON" then
			local sp_recasts = windower.ffxi.get_spell_recasts()
			if sp_recasts[112] == 0 and player.mp > 25 then
				buff = "Flash"
			end
			if sp_recasts[840] == 0 and player.mp > 48 then
				buff = "Foil"
			end
		end
	end

	if buff ~= 'None' then
		tank_time = os.clock()
	end
	return buff
end


-- Swaps back when embolden buff is active to extend duration
function Embolden_Check(spell)
	equipSet = {}
	if spell.target.id == player.id then
		if buffactive['Embolden'] then
			equipSet = sets.Embolden
			info('Embolden Set')
		end
	end
	return equipSet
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