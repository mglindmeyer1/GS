-- Turin
-- 2026-10-15: fixed load errors (sets.precast.WS, sets.Precast.Enmity, TreasureHunter) and swapped
-- gear Laz doesn't own (per export 2026-10-11) for owned equivalents. Original in backups\Lazural_DRG.bak-2026-10-15.lua

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "35"
MacroBook = "22"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- Set to true to run organizer on job changes
Organizer = false

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assign equipsets for them
state.OffenseMode:options('DT','TP','PDL','MEVA','ACC','SB','CRIT') -- ACC effects WS and TP modes
state.OffenseMode:set('DT')

--Modes for specific to Dragoon (Trishula not owned)
state.WeaponMode:options('Shining One','Savage Blade','Unlocked')
state.WeaponMode:set('Shining One')

-- Initialize Player
jobsetup(LockStylePallet,MacroBook,MacroSet)

send_command('bind ^` input /ja "Hasso" <me>')
send_command('bind !` input /ja "Seigan" <me>')
send_command('bind ^f11 gs c cycle MagicalDefenseMode')
send_command('bind @f7 gs c toggle AutoJumpMode')
send_command('bind @` gs c cycle SkillchainMode')

function get_sets()

	-- JSE capes (Laz owns two Brigantia's - augments needed so GS picks the right one)
	gear = gear or {}
	gear.brig_da = { name="Brigantia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+5','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
	gear.brig_ws = { name="Brigantia's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
	gear.valorous_da_body = { name="Valorous Mail", augments={'Accuracy+25','"Dbl.Atk."+4','DEX+13',}}

	-- Weapon setup
	sets.Weapons = {}

	sets.Weapons['Shining One'] = {
		main="Shining One",
		sub="Utu Grip",
	}

	sets.Weapons['Savage Blade'] = {
		main="Naegling",
	}

	-- This stops GS from chaning weapons (Abyssea Proc etc)
	sets.Weapons['Unlocked'] ={}

	-- One-handed weapon with no dual wield (DRG can't use Blurred Shield +1)
	sets.Weapons.Shield = {}

	-- Standard Idle set
	sets.Idle = {ammo="Staunch Tathlum",
		head="Nyame Helm",neck="Loricate Torque +1",left_ear="Alabaster Earring",right_ear="Odnowa Earring +1",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring={ name="Murky Ring", augments={'Path: A',}},right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Nyame Sollerets"}

	sets.Idle.Pet = set_combine(sets.Idle, {})
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})
	sets.Idle.Resting = set_combine(sets.Idle, {})
	
	sets.Movement = {
		legs={ name="Carmine Cuisses +1", augments={'HP+80','STR+12','INT+12',}},
	}

	-- Set to be used if you get cursed
	sets.Cursna_Received = {
		waist="Gishdubar Sash",
	}

	-- TP (Community Dragoon Guide, Standard TP): Peltast's +3, Pteroslaver/Vishap, Vim Torque, Dgn. Collar not owned yet
	sets.OffenseMode = {ammo="Coiste Bodhar",
		head="Hjarrandi Helm",neck="Anu Torque",left_ear="Sroda Earring",right_ear="Sherida Earring",
		body="Pelt. Plackart +2",hands="Pel. Vambraces +2",left_ring="Niqmaddu Ring",right_ring="Petrov Ring",
		back=gear.brig_da,waist="Ioskeha Belt +1",legs="Gleti's Breeches",feet="Flam. Gambieras +2"}
	--Base TP set to build off
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	-- DT swaps from the guide: Hjarrandi head, Loricate, Odnowa, Moonlight, Nyame legs/feet
	sets.OffenseMode.DT = set_combine(sets.OffenseMode, {
		head="Hjarrandi Helm",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		hands="Sulev. Gauntlets +2",
		right_ring="Moonlight Ring",
		legs="Sulev. Cuisses +2",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
	})
		sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {
		head="Gleti's Mask",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
		feet="Gleti's Boots",
	})

	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		head="Gleti's Mask",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
		feet="Gleti's Boots",
	})

	sets.OffenseMode.SB =  set_combine(sets.OffenseMode, {
		left_ear="Sherida Earring", -- SB II 5
		left_ring="Niqmaddu Ring", -- SB II 5
		legs="Gleti's Breeches", -- SB 15
		right_ear="Schere Earring",
	})

	sets.OffenseMode.ACC = {ammo="Aurgelmir Orb",
		head="Peltast's Mezail +2",neck="Shulmanu Collar",left_ear="Mache Earring",right_ear="Telos Earring",
		body="Pelt. Plackart +2",hands="Pel. Vambraces +2",left_ring="Ramuh Ring +1",right_ring="Chirich Ring +1",
		back=gear.brig_da,waist="Ioskeha Belt +1",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}

	-- MEVA (guide): Nyame set, Staunch Tathlum, Warder's Charm, Carrier's Sash
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, {
		ammo="Staunch Tathlum",
		head="Nyame Helm",
		body="Pelt. Plackart +2",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
		left_ear="Eabani Earring",
		right_ear="Genmei Earring",
		left_ring="Moonlight Ring",
		right_ring={ name="Murky Ring", augments={'Path: A',}},
		back=gear.brig_da,
	})
  	sets.DualWield = {}

	sets.Precast = {}

	-- Used for Magic Spells (Fast Cast)
	sets.Precast.FastCast = {ammo="Impatiens",
		head={ name="Carmine Mask", augments={'Accuracy+15','Mag. Acc.+10','"Fast Cast"+3',}},neck="Voltsurge Torque",left_ear="Etiolation Earring",
		hands="Leyline Gloves",left_ring="Lebeche Ring",right_ring="Kishar Ring",
		waist="Flume Belt +1"}
		
	sets.Precast.Enmity = {
		ammo="Sapience Orb",
		left_ear="Cryptic Earring",
		right_ear="Friomisi Earring",
		left_ring="Petrov Ring",
		right_ring="Eihwaz Ring",
		waist="Kasiri Belt",
	}
	sets.Enmity = sets.Precast.Enmity

	--Base set for midcast - idle for survivability
	sets.Midcast = set_combine(sets.Idle, {})
	sets.Midcast.Enhancing = set_combine(sets.Idle, {})
	sets.Midcast.Enfeebling = set_combine(sets.Idle, {})
	
	--Job Abilities
	sets.JA = {}
	sets.JA["Berserk"] = {}
	sets.JA["Warcry"] = {}
	sets.JA["Defender"] = {}
	sets.JA["Aggressor"] = {}
	sets.JA["Provoke"] = sets.Precast.Enmity
	sets.JA["Third Eye"] = {}
	sets.JA["Meditate"] = {}
	sets.JA["Warding Circle"] = {}
	sets.JA["Hasso"] = {}
	sets.JA["Seigan"] = {}
	-- No Pteroslaver / Vishap / Peltast / Dragoon's Collar owned yet
	sets.JA['Call Wyvern'] = {}
	sets.JA['Spirit Surge'] = {}
	sets.JA['Ancient Circle'] = {}
	sets.JA['Spirit Link'] = {}

	sets.Jump = {
		ammo="Coiste Bodhar",
		head="Hjarrandi Helm",
		body="Hjarrandi Breast.",
		hands="Flam. Manopolas +2",
		legs="Gleti's Breeches",
		feet="Flam. Gambieras +2",
		neck="Shulmanu Collar",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Sherida Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Moonlight Ring",
		back=gear.brig_da,
	}

	sets.JA['Jump'] = {ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",neck="Shulmanu Collar",left_ear="Telos Earring",right_ear="Sherida Earring",
		body="Hjarrandi Breast.",hands="Sulev. Gauntlets +2",left_ring="Petrov Ring",right_ring="Niqmaddu Ring",
		back=gear.brig_da,waist="Windbuffet Belt +1",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}

	sets.JA['High Jump'] = set_combine(sets.Jump, {})
	sets.JA['Spirit Jump'] = set_combine(sets.Jump, {})
	sets.JA['Soul Jump'] = set_combine(sets.Jump, {})
	sets.JA['Super Jump'] = set_combine(sets.Jump, {})
	
	-- No Angon ammo owned
	sets.JA['Angon'] = {}

	-- Wyvern Ability Gear Sets Below
	sets.Pet_Midcast = {}

	sets.Pet_Midcast['Steady Wing'] = {}

	sets.Pet_Midcast.Breath = {
		back={ name="Updraft Mantle", augments={'STR+2','Pet: Breath+2','Pet: Damage taken -2%',}},
	}
	sets.Pet_Midcast['Smiting Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Restoring Breath'] = sets.Pet_Midcast.Breath

	sets.Pet_Midcast['Flame Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Frost Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Sand Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Gust Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Hydro Breath'] = sets.Pet_Midcast.Breath
	sets.Pet_Midcast['Lightning Breath'] = sets.Pet_Midcast.Breath
	 
	-- Used to Tag TH on a mob
	sets.TreasureHunter = {
		waist="Chaac Belt",
	}

	--WS Sets (Community Dragoon Guide, adapted to owned gear; Nyame body/hands/legs/feet as in the guide's WS sets, Peltast's Mezail +2 head)
	sets.WS = {ammo="Knobkierrie",
		head="Peltast's Mezail +2",neck="Caro Necklace",left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},right_ear="Thrud Earring",
		body="Nyame Mail",hands={ name="Nyame Gauntlets", augments={'Path: B',}},left_ring="Epaminondas's Ring",right_ring="Sroda Ring",
		back=gear.brig_ws,waist={ name="Sailfi Belt +1", augments={'Path: A',}},legs="Nyame Flanchard",feet={ name="Nyame Sollerets", augments={'Path: B',}}}

	sets.WS.ACC = set_combine(sets.WS, {neck="Shulmanu Collar"})

	sets.WS.PDL = set_combine(sets.WS, {
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
	})

	sets.WS.WSD = set_combine(sets.WS, {})

	sets.WS.CRIT = {
		ammo="Coiste Bodhar",
		head="Gleti's Mask",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
		feet="Gleti's Boots",
		neck="Shulmanu Collar",
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		right_ear="Sherida Earring",
		left_ring="Begrudging Ring",
		right_ring="Niqmaddu Ring",
		back=gear.brig_ws,
	}

	-- Impulse Drive (Shining One)
	sets.WS['Impulse Drive'] = set_combine(sets.WS.CRIT, {
		ammo="Knobkierrie",
		head="Peltast's Mezail +2",
		neck="Caro Necklace",
		right_ear="Thrud Earring",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		left_ring="Niqmaddu Ring",
		right_ring="Sroda Ring",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
	})
	sets.WS['Impulse Drive']['PDL'] = set_combine(sets.WS['Impulse Drive'], {
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
	})

	-- Savage Blade (Naegling)
	sets.WS['Savage Blade'] = set_combine(sets.WS, {})
	sets.WS['Savage Blade']['PDL'] = set_combine(sets.WS.PDL, {
		body="Pelt. Plackart +2", -- guide PDL swap
	})

	-- Geirskogul
	sets.WS['Geirskogul'] = set_combine(sets.WS, {
		right_ear="Sherida Earring",
		waist="Fotia Belt",
	})
	sets.WS['Geirskogul']['PDL'] = set_combine(sets.WS['Geirskogul'], {
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
	})

	-- Drakesbane
	sets.WS['Drakesbane'] = set_combine(sets.WS.CRIT, {
		body="Hjarrandi Breast.",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	})
	sets.WS['Drakesbane']['PDL'] = set_combine(sets.WS['Drakesbane'], {
		ammo="Coiste Bodhar",
		body="Gleti's Cuirass",
		left_ear="Thrud Earring",
	})

	-- Camlann's Torment
	sets.WS["Camlann's Torment"] = set_combine(sets.WS, {
		ammo="Coiste Bodhar",
		head="Peltast's Mezail +2",
		right_ear="Sherida Earring",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		left_ring="Niqmaddu Ring",
		waist="Fotia Belt",
		legs="Gleti's Breeches",
		feet="Flam. Gambieras +2",
	})
	sets.WS["Camlann's Torment"]['PDL'] = set_combine(sets.WS["Camlann's Torment"], {
		left_ear="Thrud Earring",
	})

	-- Stardiver
	sets.WS['Stardiver'] = set_combine(sets.WS, {
		ammo="Coiste Bodhar",
		head="Peltast's Mezail +2",
		right_ear="Sherida Earring",
		body="Gleti's Cuirass",
		hands="Pel. Vambraces +2",
		left_ring="Niqmaddu Ring",
		waist="Fotia Belt",
	})
	sets.WS['Stardiver']['PDL'] = set_combine(sets.WS['Stardiver'], {
		legs="Gleti's Breeches",
	})

	-- Diarmuid
	sets.WS['Diarmuid'] = set_combine(sets.WS, {
		ammo="Coiste Bodhar",
		hands="Pel. Vambraces +2",
		right_ear="Sherida Earring",
		right_ring="Niqmaddu Ring",
	})

	-- Thunder / Raiden Thrust (elemental)
	sets.WS['Raiden Thrust'] = set_combine(sets.WS, {
		head="Nyame Helm",
		body="Nyame Mail",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Nyame Flanchard",
		neck="Baetyl Pendant",
		right_ear="Friomisi Earring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		waist="Skrymir Cord",
	})
	sets.WS['Thunder Thrust'] = sets.WS['Raiden Thrust']

	sets.WS['Sonic Thrust'] = sets.WS.CRIT
	-- Leg Sweep (stun): full accuracy + magic accuracy, damage doesn't matter
	sets.WS['Leg Sweep'] = {ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",neck="Sanctity Necklace",
		left_ear={ name="Peltast's Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},right_ear="Digni. Earring",
		body="Pelt. Plackart +2",hands="Flam. Manopolas +2",left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},right_ring="Stikini Ring",
		back=gear.brig_da,waist="Ioskeha Belt +1",legs="Sulev. Cuisses +2",feet={ name="Nyame Sollerets", augments={'Path: B',}}}
	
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
--Function is called when a lua is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind ^f11')
	send_command('unbind @f7')
	send_command('unbind @`')

end

--Function used to automate Job Ability use
function check_buff_JA()
	buff = 'None'
	local ja_recasts = windower.ffxi.get_ability_recasts()

	if player.sub_job == 'SAM' and player.sub_job_level == 49 then
		if not buffactive['Hasso'] and not buffactive['Seigan'] and ja_recasts[138] == 0 then
			buff = "Hasso"
		elseif not buffactive['Meditate'] and ja_recasts[134] == 0 then
			buff = "Meditate"
		end
	end

	if player.sub_job == 'WAR' and player.sub_job_level == 49 then
		if not buffactive['Berserk'] and ja_recasts[1] == 0 then
			buff = "Berserk"
		elseif not buffactive['Aggressor'] and ja_recasts[4] == 0 then
			buff = "Aggressor"
		elseif not buffactive['Warcry'] and ja_recasts[2] == 0 then
			buff = "Warcry"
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
