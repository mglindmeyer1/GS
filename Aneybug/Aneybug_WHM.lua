
--Yavanna

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "1"
MacroBook = "1"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Miso Ramen"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA')
state.OffenseMode:set('DT')

-- Set to true to run organizer on job changes
Organizer = false

--Weapons options
state.WeaponMode:options('None','Dual','Melee')
state.WeaponMode:set('None')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Balance 2100 HP / 1500 MP
function get_sets()
	gear = {}
		gear.obi_cure_waist = "Austerity Belt"
		gear.obi_cure_back = "Twilight Cape"
		gear.obi_nuke_waist = "Sekhmet Corset"
		gear.obi_high_nuke_waist = "Yamabuki-no-Obi"
		gear.obi_nuke_back = "Toro Cape"
	sets.precast = sets.Precast
	sets.midcast = sets.Midcast
	sets.engaged = sets.OffenseMode
	sets.idle = sets.Idle
	sets.weapons = sets.Weapons
	sets.buff = {}
	sets.Precast.FC = sets.Precast.FastCast
	sets.Midcast['Enfeebling Magic'] = sets.Midcast.Enfeebling
	sets.Midcast['Dark Magic'] = sets.Midcast.Dark


	-- Weapon setup
		sets.Weapons = {}
	sets.Weapons['Melee'] = {main="Sindri",sub="Culminus"}
	sets.Weapons['Dual'] = {main="Izcalli",sub="Nehushtan"}
	sets.Weapons['Shield'] = {
		sub="Genmei Shield",
	}
	sets.Weapons['Sleep'] = {
		main="Lorg Mor",
	}
	sets.Weapons['None'] = {}

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {main="Queller Rod",sub="Archduke's Shield",ammo="Homiliary",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Infused Earring",
		body="Ebers Bliaut +3",hands="Chironic Gloves",left_ring = "Stikini Ring +1",right_ring = "Shneddick Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Hippomenes Socks"}

	-- 'TP','PDL','ACC','DT','PDT','MEVA'
	sets.Idle.TP = {main="Queller Rod",sub="Archduke's Shield",ammo="Homiliary",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Infused Earring",
		body="Ebers Bliaut +3",hands="Chironic Gloves",left_ring = "Stikini Ring +1",right_ring = "Shneddick Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Hippomenes Socks"}
	sets.Idle.ACC = {main="Queller Rod",sub="Archduke's Shield",ammo="Homiliary",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Infused Earring",
		body="Ebers Bliaut +3",hands="Chironic Gloves",left_ring = "Stikini Ring +1",right_ring = "Shneddick Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Hippomenes Socks"}
	sets.Idle.DT = {main="Mpaca's Staff",sub="Mensch Strap",ammo="Homiliary",
		head="Bunzi's Hat",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Ethereal Earring",
		body="Ebers Bliaut +3",hands="Bunzi's Gloves",left_ring = "Fortified Ring",right_ring = "Gelatinous Ring",
		back="Solemnity Cape",waist="Slipor Sash",legs="Ebers Pantaloons +3",feet="Bunzi's Sabots"}
	sets.Idle.PDT = {main="Mpaca's Staff",sub="Mensch Strap",ammo="Homiliary",
		head="Bunzi's Hat",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Ethereal Earring",
		body="Ebers Bliaut +3",hands="Bunzi's Gloves",left_ring = "Fortified Ring",right_ring = "Gelatinous Ring",
		back="Solemnity Cape",waist="Slipor Sash",legs="Ebers Pantaloons +3",feet="Bunzi's Sabots"}
	sets.Idle.MEVA = {main="Daybreak",sub="Ammurapi Shield",ammo="Staunch Tathlum +1",
		head="Nyame Helm",neck="Warder's Charm +1",left_ear = "Etiolation Earring",right_ear = "Ethereal Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring = "Purity Ring",right_ring = "Vengeful Ring",
		back="Aurist's Cape +1",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	-- Set is only applied when sublimation is charging
	sets.Idle.Sublimation = {
	    waist="Embla Sash", -- +3 Submlimation when active
	}
	-- Set to swap out when MP is low
	sets.Idle.Refresh = {main="Queller Rod",sub="Archduke's Shield",ammo="Homiliary",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Infused Earring",
		body="Ebers Bliaut +3",hands="Chironic Gloves",left_ring = "Stikini Ring +1",right_ring = "Shneddick Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Hippomenes Socks"}
	sets.Idle.Resting = {main="Chatoyant Staff",sub="Oneiros Grip",ammo="Homiliary",
		head="Befouled Crown",neck="Chrys. Torque",left_ear = "Etiolation Earring",right_ear = "Ethereal Earring",
		body="Ebers Bliaut +3",hands="Chironic Gloves",left_ring = "Defending Ring",right_ring = "Dark Ring",
		back="Umbra Cape",waist="Fucho-no-Obi",legs="Assid. Pants +1",feet=gear.chironic_refresh_feet}

	-- Movement Gear
	sets.Movement = {right_ring = "Shneddick Ring"}

	-- Set to be used if you get 
	sets.Cursna_Received = {neck="Phalaina Locket",left_ring = "Kunaji Ring",right_ring = "Asklepian Ring",waist="Gishdubar Sash"}

	sets.OffenseMode = {ammo="Staunch Tathlum",
        head="Aya. Zucchetto +2",neck="Asperity Necklace",left_ear = "Bladeborn Earring",right_ear = "Steelflash Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Ilabrat Ring",
        back="Moonlight Cape",waist="",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}

	sets.OffenseMode.TP = {ammo="Staunch Tathlum",
        head="Aya. Zucchetto +2",neck="Asperity Necklace",left_ear = "Bladeborn Earring",right_ear = "Steelflash Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Ilabrat Ring",
        back="Moonlight Cape",waist="",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}
	sets.OffenseMode.DT = {ammo="Staunch Tathlum",
        head="Aya. Zucchetto +2",neck="Asperity Necklace",left_ear = "Bladeborn Earring",right_ear = "Steelflash Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Ilabrat Ring",
        back="Moonlight Cape",waist="",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}
	sets.OffenseMode.ACC = {ammo="Hasty Pinion +1",
        head="Aya. Zucchetto +2",neck="Combatant's Torque",left_ear = "Telos Earring",right_ear = "Brutal Earring",
		body="Ayanmo Corazza +2",hands="Aya. Manopolas +2",left_ring = "Petrov Ring",Ring2="Ilabrat Ring",
        back="Moonlight Cape",waist="Olseni Belt",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}
	sets.OffenseMode.PDT = {ammo="Staunch Tathlum",
        head="Aya. Zucchetto +2",neck="Asperity Necklace",left_ear = "Bladeborn Earring",right_ear = "Steelflash Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Ilabrat Ring",
        back="Moonlight Cape",waist="",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}
	sets.OffenseMode.MEVA = {ammo="Staunch Tathlum",
        head="Aya. Zucchetto +2",neck="Asperity Necklace",left_ear = "Bladeborn Earring",right_ear = "Steelflash Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Ilabrat Ring",
        back="Moonlight Cape",waist="",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}

	-- ===================================================================================================================
	--		sets.Precast
	-- ===================================================================================================================

	sets.Precast = {}

	-- Used for Magic Spells (Cap 80%)
	sets.Precast.FastCast = {main="Grioavolr",sub="Clerisy Strap",ammo="Incantor Stone",
		head="Vanya Hood",neck="Voltsurge Torque",left_ear = "Etiolation Earring",right_ear = "Loquacious Earring",
		body="Inyanga Jubbah +2",hands="Gendewitha Gages",left_ring = "Prolix Ring",right_ring = "Lebeche Ring",
		back="Swith Cape",waist="Witful Belt",legs="Kaykaus Tights",feet="Regal Pumps +1"} -- 78% FC 26% 2800 HP

	-- Used for Cure cast
	-- 3k HP, 80% Cast Speed, 25% gear haste
	sets.Precast.Cure = set_combine(sets.precast.FC['Healing Magic'], {feet="Vanya Clogs"})

	-- Used for Enhancing cast
	sets.Precast.Enhancing = set_combine(sets.precast.FC, {waist="Siegel Sash"})

	sets.Precast.Healing = set_combine(sets.precast.FC, {legs="Ebers Pantaloons +3"})

	-- ===================================================================================================================
	--		sets.Midcast
	-- ===================================================================================================================

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {main="Grioavolr",sub="Clerisy Strap",ammo="Incantor Stone",
		head="Vanya Hood",neck="Voltsurge Torque",left_ear = "Etiolation Earring",right_ear = "Loquacious Earring",
		body="Inyanga Jubbah +2",hands="Gendewitha Gages",left_ring = "Prolix Ring",right_ring = "Lebeche Ring",
		back="Swith Cape",waist="Witful Belt",legs="Kaykaus Tights",feet="Regal Pumps"}

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {}

	-- Cure Set
	sets.Midcast.Cure = {main="Queller Rod",sub="Sors Shield",ammo="Incantor Stone",
		head="Gende. Caubeen",neck="Voltsurge Torque",left_ear = "Mendicant's Earring",right_ear = "Glorious Earring",
		body="Kaykaus Bliaut",hands="Theophany Mitts",left_ring = "Janniston Ring",right_ring = "Lebeche Ring",
		back="Tempered Cape +1",waist="Austerity Belt",legs="Ebers Pantaloons +3",feet="Kaykaus Boots"}

	-- For AoE cure
	sets.Midcast.Curaga = {main="Queller Rod",sub="Sors Shield",ammo="Pemphredo Tathlum",
		head = "Gende. Caubeen",neck = "Incanter's Torque",left_ear = "Nourish. Earring +1",right_ear = "Glorious Earring",
		body = "Kaykaus Bliaut",hands = "Theophany Mitts",left_ring = "Janniston Ring",right_ring = "Lebeche Ring",
		back = "Twilight Cape",waist = "Hachirin-no-Obi",legs = "Ebers Pantaloons +3",feet = "Kaykaus Boots"}

	-- For Cura - foucs on DT
	sets.Midcast.Cura = {main="Queller Rod",sub="Sors Shield",ammo="Incantor Stone",
		head="Gende. Caubeen",neck="Voltsurge Torque",left_ear = "Mendicant's Earring",right_ear = "Glorious Earring",
		body="Kaykaus Bliaut",hands="Theophany Mitts",left_ring = "Janniston Ring",right_ring = "Lebeche Ring",
		back="Tempered Cape +1",waist="Austerity Belt",legs="Ebers Pantaloons +3",feet="Kaykaus Boots"}

	-- Enhancing Skill

	-- Used for base duration
	sets.Midcast.Enhancing = {main="Gada",sub="Ammurapi Shield",ammo="Hasty Pinion +1",
		head="Telchine Cap",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Telchine Chas.",hands="Telchine Gloves",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Perimede Cape",waist="Embla Sash",legs="Telchine Braconi",feet="Theo. Duckbills +3"}
	sets.Midcast.Enhancing.Others = {};

	-- Caps at 500 for bar spells
	--'Barsleepra','Barpoisonra','Barparalyzra','Barblindra','Barvira','Barpetra','Baramnesra','Barsilencera','Barsleep','Barpoison','Barparalyze','Barblind','Barvirus','Barpetrify','Baramnesia','Barsilence'
	sets.Midcast.Enhancing.Status = {main="Beneficus",sub="Ammurapi Shield",ammo="Staunch Tathlum +1",
		head="Orison Cap +2",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Ebers Bliaut +3",hands="Ebers Mitts +1",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Alaunus's Cape",waist="Olympus Sash",legs="Piety Pantaln. +1",feet="Ebers Duckbills +1"}

	--'Barfire','Barblizzard','Baraero','Barstone','Barthunder','Barwater','Barfira','Barblizzara','Baraera','Barstonra','Barthundra','Barwatera'
	sets.Midcast.Enhancing.Elemental = {main="Beneficus",sub="Ammurapi Shield",ammo="Staunch Tathlum +1",
		head="Orison Cap +2",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Ebers Bliaut +3",hands="Ebers Mitts +1",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Alaunus's Cape",waist="Olympus Sash",legs="Piety Pantaln. +1",feet="Ebers Duckbills +1"}

	-- This caps at 500 for Gain spells
	--'Temper','Temper II','Enaero','Enstone','Enthunder','Enwater','Enfire','Enblizzard','Boost-STR','Boost-DEX','Boost-VIT','Boost-AGI','Boost-INT','Boost-MND','Boost-CHR'
	sets.Midcast.Enhancing.Skill = {main="Gada",sub="Ammurapi Shield",ammo="Hasty Pinion +1",
		head="Telchine Cap",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Telchine Chas.",hands="Telchine Gloves",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Perimede Cape",waist="Embla Sash",legs="Telchine Braconi",feet="Theo. Duckbills +3"}

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {main="Daybreak",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
		head="Befouled Crown",neck="Erra Pendant",left_ear = "Regal Earring",right_ear = "Digni. Earring",
		body="Theophany Bliaut +2",hands="Regal Cuffs",left_ring = "Kishar Ring",right_ring = "Stikini Ring +1",
		back="Aurist's Cape +1",waist="Obstin. Sash",legs="Chironic Hose",feet="Uk'uxkaj Boots"}

	-- Skill Based ('Dispel','Aspir','Aspir II','Aspir III','Drain','Drain II','Drain III','Frazzle','Frazzle II','Stun','Poison','Poison II','Poisonga')
	sets.Midcast.Enfeebling.MACC = {main="Daybreak",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
		head="Befouled Crown",neck="Erra Pendant",left_ear = "Regal Earring",right_ear = "Digni. Earring",
		body="Theophany Bliaut +2",hands="Theophany Mitts +3",left_ring = "Metamor. Ring +1",right_ring = "Stikini Ring +1",
		back="Aurist's Cape +1",waist="Luminary Sash",legs="Chironic Hose",feet="Theo. Duckbills +3"}

	 -- Potency Basted ('Paralyze','Paralyze II','Slow','Slow II','Addle','Addle II','Distract','Distract II','Distract III','Frazzle III','Blind','Blind II')
	sets.Midcast.Enfeebling.Potency = set_combine(sets.midcast['Enfeebling Magic'], {back="Alaunus's Cape"})

	-- Duration Based ('Sleep','Sleep II','Sleepga','Sleepga II','Diaga','Dia','Dia II','Dia III','Bio','Bio II','Bio III','Silence','Gravity','Gravity II','Inundation','Break','Breakaga', 'Bind', 'Bind II')
	sets.Midcast.Enfeebling.Duration = set_combine(sets.midcast['Enfeebling Magic'], {waist="Acuity Belt +1"})

	sets.Midcast.Phalanx = {main="Gada",sub="Ammurapi Shield",ammo="Hasty Pinion +1",
		head="Telchine Cap",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Telchine Chas.",hands="Telchine Gloves",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Perimede Cape",waist="Embla Sash",legs="Telchine Braconi",feet="Theo. Duckbills +3"}
	sets.Midcast.Dark = {main="Daybreak",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",neck="Erra Pendant",left_ear = "Regal Earring",right_ear = "Digni. Earring",
		body="Inyanga Jubbah +2",hands=gear.chironic_enfeeble_hands,left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Aurist's Cape +1",waist="Acuity Belt +1",legs="Chironic Hose",feet=gear.chironic_nuke_feet}
	sets.Midcast.Dark.MACC = {main="Daybreak",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",neck="Erra Pendant",left_ear = "Regal Earring",right_ear = "Digni. Earring",
		body="Inyanga Jubbah +2",hands=gear.chironic_enfeeble_hands,left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Aurist's Cape +1",waist="Acuity Belt +1",legs="Chironic Hose",feet=gear.chironic_nuke_feet}
	sets.Midcast.Dark.Absorb = {main="Rubicundity",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head="Pixie Hairpin +1",neck="Erra Pendant",left_ear = "Regal Earring",right_ear = "Digni. Earring",
        body="Inyanga Jubbah +2",hands=gear.chironic_enfeeble_hands,left_ring = "Evanescence Ring",right_ring = "Archon Ring",
        back="Aurist's Cape +1",waist="Fucho-no-Obi",legs="Chironic Hose",feet=gear.chironic_nuke_feet}

	sets.Midcast["Cursna"] = {main="Grioavolr",sub="Clemency Grip",ammo="Incantor Stone",
		head="Orison Cap +2",neck="Debilis Medallion",left_ear = "Meili Earring",right_ear = "Malignance Earring",
		body="Ebers Bliaut +3",hands="Fanatic Gloves",left_ring = "Haoma's Ring",right_ring = "Menelaus's Ring",
		back="Alaunus's Cape",waist="Witful Belt",legs="Th. Pant. +3",feet="Vanya Clogs"}

	sets.Midcast["Erase"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Esuna"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Silena"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Poisona"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Paralyna"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Stona"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Blindna"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Viruna"] = {
		main = "Grioavolr",sub = "Clemency Grip",ammo = "Incantor Stone",
		head="Orison Cap +2",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Malignance Earring",
		body="Inyanga Jubbah +2",hands="Fanatic Gloves",left_ring = "Kishar Ring",right_ring = "Prolix Ring",
		back="Swith Cape",waist="Witful Belt",legs="Ebers Pantaloons +3",feet="Regal Pumps"}

	sets.Midcast["Auspice"] = set_combine(sets.Midcast, {
		feet="Ebers Duckbills +3",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		main="Vadose Rod",
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum +1",
		head="Chironic Hat",
		body="Adamantite Armor",
		hands="Regal Cuffs",
		legs="Shedir Seraweels",
		feet="Theo. Duckbills +3",
		neck={ name="Unmoving Collar +1", augments={'Path: A',}, priority=2},
		waist={ name="Plat. Mog. Belt", priority=1 },
		left_ear="Mimir Earring",
		right_ear="Andoaa Earring",
		left_ring="Stikini Ring +1",
		right_ring="Defending Ring",
		back={ name="Alaunus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10','Damage taken-5%',}},
	})

	-- Regen Set
	sets.Midcast.Regen = set_combine(sets.midcast['Enhancing Magic'], {hands="Ebers Mitts +1",legs="Th. Pant. +3",})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.midcast['Enhancing Magic'], {neck="Nodens Gorget",right_ear = "Earthcry Earring",waist="Siegel Sash",legs="Shedir Seraweels"})

	sets.Midcast.Refresh = {main="Gada",sub="Ammurapi Shield",ammo="Hasty Pinion +1",
		head="Telchine Cap",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Telchine Chas.",hands="Telchine Gloves",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Perimede Cape",waist="Embla Sash",legs="Telchine Braconi",feet="Theo. Duckbills +3"}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Benediction"] = {body="Piety Bliaut"}
	sets.JA["Divine Seal"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Devotion"] = {
		head={ name="Piety Cap +3", augments={'Enhances "Devotion" effect',}},
	}
	sets.JA["Afflatus Solace"] = {}
	sets.JA["Afflatus Misery"] = {}
	sets.JA["Sacrosanctity"] = {}
	sets.JA["Asylum"] = {}

	-- ===================================================================================================================
	--		sets.aftercast
	-- ===================================================================================================================

	sets.WS = {ammo="Hasty Pinion +1",
        head="Chironic Hat",neck="Asperity Necklace",left_ear = "Steelflash Earring",right_ear = "Bladeborn Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Rajas Ring",
        back="Moonlight Cape",waist="Olseni Belt",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}

	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {ammo="Hasty Pinion +1",
        head="Chironic Hat",neck="Asperity Necklace",left_ear = "Steelflash Earring",right_ear = "Bladeborn Earring",
		body="Ayanmo Corazza +2",hands="Bunzi's Gloves",left_ring = "Petrov Ring",Ring2="Rajas Ring",
        back="Moonlight Cape",waist="Olseni Belt",legs="Aya. Cosciales +2",feet="Aya. Gambieras +2"}

	-- Note that the Mote library will unlock these gear spots when used.
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.chironic_treasure_feet})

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
	local equipSet = {}

	return equipSet
end
-- Augment basic equipment sets
function midcast_custom(spell)
	local equipSet = {}

	return equipSet
end
-- Augment basic equipment sets
function aftercast_custom(spell)
	local equipSet = {}
	if not buffactive['Afflatus Solace'] and not buffactive['Afflatus Misery'] then
		add_to_chat(8,'You are not in a stance')
	end
	return equipSet
end
--Function is called when the player gains or loses a buff
function buff_change_custom(name,gain)
	local equipSet = {}

	return equipSet
end
--This function is called when a update request the correct equipment set
function choose_set_custom()
	local equipSet = {}

	return equipSet
end
--Function is called when the player changes states
function status_change_custom(new,old)
	local equipSet = {}

	return equipSet
end
--Function is called when a self command is issued
function self_command_custom(command)

end
-- Function is called when the job lua is unloaded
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