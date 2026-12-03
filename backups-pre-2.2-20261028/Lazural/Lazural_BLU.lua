
--Luthien

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "1"
MacroBook = "1"
MacroSet = "3"

-- Use "gs c food" to use the specified food item 
Food = "Sublime Sushi"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDL','SB','MEVA') -- ACC effects WS and TP modes

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

--Set default mode (TP,ACC,DT)
state.OffenseMode:set('DT')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

BlueNuke = S{'Spectral Floe','Entomb', 'Magic Hammer', 'Tenebral Crush','Embalming Earth'}
BlueACC = S{'Cruel Joke','Dream Flower','Subduction'}
BlueHealing = S{'Magic Fruit','Healing Breeze','Wild Carrot','Plenilune Embrace'}
BlueSkill = S{'Occultation','Erratic Flutter','Nature\'s Meditation','Cocoon','Barrier Tusk','Matellic Body','Mighty Guard','Diamondhide'}
BlueTank = S{}
BluePhysical = S{
    'Footkick','Sprout Smack','Wild Oats','Power Attack','Queasyshroom',
    'Battle Dance','Feather Storm','Helldive','Screwdriver','Claw Cyclone',
    'Grand Slam','Smite of Rage','Pinecone Bomb','Jet Stream','Upper Cut',
    'Terror Touch','Mandibular Bite','Sickle Slash','Dimensional Death',
    'Spiral Spin','Spinal Cleave','Benthic Typhoon','Sweeping Gouge',
    'Saurian Slide','Sinker Drill','Thrashing Assault','Windbreaker',
    'Amorphic Spikes','Asuran Claws','Barbed Crescent','Body Slam',
    'Borderback','Death Scissors','Decuplement','Empty Thrash',
    'Frenetic Rip','Glutinous Dart','Goblin Rush','Heavy Strike',
    'Hysteric Barrage','Seedspray','Tail Slap','Vanity Dive','Quadrastrike'
}

--Weapons specific to Blue Mage
state.WeaponMode:options('Naegska','Naegbron','MeleeClubs','MagicClubs','HybridWeapons') --,'Naegmace'
state.WeaponMode:set('Naegska')

--Enable JobMode for UI
UI_Name = 'Mode'

--Modes for specific to Blue Mage
state.JobMode:options('AoE','Melee')
state.JobMode:set('Melee')

function get_sets()
	gear.da_jse_back = {}
	gear.stp_jse_back = {name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+1','"Store TP"+10',}}
	gear.crit_jse_back = {name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Crit.hit rate+10',}}
	gear.wsd_jse_back = {name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
	gear.nuke_jse_back = {name="Cornflower Cape"}


	--Set the weapon options.  This is set below in job customization section

	-- Weapon setup
		sets.Weapons = {}
	sets.Weapons['Naegska'] = {main="Naegling",sub="Sakpata's Sword"}
	sets.Weapons['Tizbron'] = {main="Tizona",sub="Thibron"}
	sets.Weapons['MagicClubs'] = {main="Bunzi's Rod",sub="Maxentius"}
	sets.Weapons['MeleeClubs'] = {main="Maxentius",sub="Thibron"}
	sets.Weapons['Almace'] = {main="Almace",sub="Sequence"}
	sets.Weapons['Naegbron'] = {main="Naegling",sub="Thibron"}
	sets.Weapons['Naegmace'] = {main="Naegling",sub="Nibiru Cudgel"}
	sets.Weapons['MaccWeapons'] = {main="Iris",sub="Iris"}
	sets.Weapons['HybridWeapons'] = {main=gear.Vampirism_1,sub=gear.Vampirism_2}

	sets.Weapons.Shield = {Culminus=true}

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {main="Bolelabunga",sub="Genmei Shield",ammo="Staunch Tathlum",
			      head=gear.herc_head_Ref,neck="Loricate Torque +1",left_ear = "Alabaster Earring", right_ear = "Etiolation Earring",
			      body="Hashishin Mintan +2",hands=gear.herc_hands_Ref,left_ring = "Murky Ring",right_ring = "Shneddick Ring",
			      back="Moonbeam Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet=gear.herc_feet_Ref}
	sets.Idle.TP = {main="Bolelabunga",sub="Genmei Shield",ammo="Staunch Tathlum",
			      head=gear.herc_head_Ref,neck="Loricate Torque +1",left_ear = "Alabaster Earring", right_ear = "Etiolation Earring",
			      body="Hashishin Mintan +2",hands=gear.herc_hands_Ref,left_ring = "Murky Ring",right_ring = "Shneddick Ring",
			      back="Moonbeam Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet=gear.herc_feet_Ref}
	sets.Idle.ACC = {main="Bolelabunga",sub="Genmei Shield",ammo="Staunch Tathlum",
			      head=gear.herc_head_Ref,neck="Loricate Torque +1",left_ear = "Alabaster Earring", right_ear = "Etiolation Earring",
			      body="Hashishin Mintan +2",hands=gear.herc_hands_Ref,left_ring = "Murky Ring",right_ring = "Shneddick Ring",
			      back="Moonbeam Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet=gear.herc_feet_Ref}
	sets.Idle.DT = {main="Sakpata's Sword",sub="Genmei Shield",ammo="Staunch Tathlum",
				head=gear.herc_head_Ref,neck="Loricate Torque +1",left_ear = "Alabaster Earring", right_ear = "Odnowa Earring +1",
		        body="Hashishin Mintan +2",hands="Nyame Gauntlets",left_ring = "Murky Ring",right_ring = "Shneddick Ring",
				back="Moonbeam Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet=gear.herc_feet_Ref}
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.Resting = {main="Bolelabunga",sub="Genmei Shield",ammo="Falcon Eye",
			      head=gear.herc_head_Ref,neck="Loricate Torque +1",left_ear = "Etiolation Earring", right_ear = "Ethereal Earring",
			      body="Hashishin Mintan +2",hands=gear.herc_hands_Ref,left_ring = "Defending Ring",right_ring = "Sheltered Ring",
			      back="Moonbeam Cape",waist="Flume Belt +1",legs="Rawhide Trousers",feet=gear.herc_feet_Ref}
	sets.Idle.MEVA = {main="Bolelabunga",sub="Genmei Shield",ammo="Staunch Tathlum",
        head="Malignance Chapeau",neck="Warder's Charm +1",left_ear = "Etiolation Earring",right_ear = "Sanare Earring",
		body="Hashishin Mintan +2",hands="Leyline Gloves",left_ring = "Vengeful Ring",right_ring = "Purity Ring",
        back=gear.nuke_jse_back,waist="Carrier's Sash",legs="Telchine Braconi",feet="Malignance Boots"}

	sets.Movement = {right_ring = "Shneddick Ring"}

	-- Set to be used if you get cursna casted on you
	sets.Cursna_Received = {neck="Phalaina Locket",hands="Buremte Gloves",right_ring = "Kunaji Ring",waist="Gishdubar Sash"}

	sets.Subtle_Blow = {
		neck="Bathy Choker +1",
		left_ring= "Chirich Ring +1",right_ring= "Chirich Ring +1",
	}

	sets.OffenseMode = {main="Tizona",sub="Almace",ammo="Coiste Bodhar",
			    head="Adhemar Bonnet +1",neck="Mirage Stole +1",left_ear = "Dedition Earring",right_ear = "Telos Earring",
			    body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",left_ring = "Chirich Ring +1",right_ring = "Chirich Ring +1",
			    back=gear.stp_jse_back,waist="Sailfi Belt +1",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	sets.OffenseMode.TP = {main="Tizona",sub="Almace",ammo="Coiste Bodhar",
			    head="Adhemar Bonnet +1",neck="Mirage Stole +1",left_ear = "Dedition Earring",right_ear = "Telos Earring",
			    body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",left_ring = "Chirich Ring +1",right_ring = "Chirich Ring +1",
			    back=gear.stp_jse_back,waist="Sailfi Belt +1",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	sets.OffenseMode.DT = {main="Tizona",sub="Almace",ammo="Aurgelmir Orb",
			    head="Malignance Chapeau",neck="Loricate Torque +1",left_ear = "Dedition Earring",right_ear = "Telos Earring",
			    body="Ayanmo Corazza +2",hands=gear.herc_hands_DT,left_ring = "Murky Ring",right_ring = "Petrov Ring",
			    back=gear.da_jse_back,waist="Sailfi Belt +1",legs="Carmine Cuisses +1",feet="Carmine Greaves"}

	sets.OffenseMode.ACC = {main="Tizona",sub="Almace",ammo="Falcon Eye",
				head="Dampening Tam",neck="Mirage Stole +1",left_ear = "Cessance Earring",right_ear = "Telos Earring",
				body="Malignance Tabard",hands="Adhemar Wristbands",left_ring = "Chirich Ring +1",right_ring = "Chirich Ring +1",
				back=gear.stp_jse_back,waist="Windbuffet Belt",legs="Carmine Cuisses +1",feet=gear.herc_feet_TA}

	sets.OffenseMode.PDL = {main="Tizona",sub="Almace",ammo="Coiste Bodhar",
			    head="Dampening Tam",neck="Mirage Stole +1",left_ear = "Dedition Earring",right_ear = "Telos Earring",
			    body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",left_ring = "Chirich Ring +1",right_ring = "Chirich Ring +1",
			    back=gear.stp_jse_back,waist="Sailfi Belt +1",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	sets.OffenseMode.MEVA = {main="Tizona",sub="Almace",ammo="Aurgelmir Orb",
			    head="Dampening Tam",neck="Loricate Torque +1",left_ear = "Dedition Earring",right_ear = "Suppanomimi",
			    body="Ayanmo Corazza +2",hands=gear.herc_hands_DT,left_ring = "Defending Ring",right_ring = "Petrov Ring",
			    back=gear.da_jse_back,waist="Windbuffet Belt",legs="Ayanmo Cosciales +2",feet="Carmine Greaves"}

	sets.OffenseMode.SB = set_combine ( sets.OffenseMode,{
		left_ring = "Chirich Ring +1",right_ring = "Chirich Ring +1"
	})

	sets.DualWield = {waist="Reiki Yotai"}

	sets.Precast = {}

	-- Used for Magic Spells
	-- 10% FC from sword
	sets.Precast.FastCast = {main=gear.Vampirism_1,sub=gear.Vampirism_2,ammo="Impatiens",
		head="Carmine Mask",neck="Voltsurge Torque",left_ear = "Enchntr. Earring +1",right_ear = "Loquac. Earring",
		body="Pinga Tunic",hands="Leyline Gloves",left_ring = "Weatherspoon Ring",right_ring = "Lebeche Ring",
		back="Swith Cape",waist="Witful Belt",legs="Psycloth Lappas",feet="Carmine Greaves"} -- 79 and 10% Quick Magic

	sets.Precast.BlueMagic = set_combine(sets.Precast.FastCast, {body="Hashishin Mintan +2"})

	-- Job Abilities
	sets.JA = {}
	sets.JA["Azure Lore"] = {hands="Luh. Bazubands +1"}
	sets.JA["Chain Affinity"] = {head ="Hashishin Kavuk +2"}
	sets.JA["Burst Affinity"] = {feet="Hashi. Basmak +2"}
	sets.JA["Diffusion"] = {feet="Luhlaza Charuqs"}
	sets.JA["Efflux"] = {back=gear.da_jse_back,legs="Hashishin Tayt +1"}
	sets.JA["Unbridled Learning"] = {}
	sets.JA["Unbridled Wisdom"] = {}

	-- Dancer JA Section

	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, { })
	sets.Step = {ammo="Falcon Eye",
					head="Carmine Mask",neck="Mirage Stole +1",left_ear = "Regal Earring",right_ear = "Telos Earring",
					body="Assim. Jubbah +2",hands="Assim. Bazu. +3",left_ring = "Ramuh Ring +1",right_ring = "Ramuh Ring +1",
					back=gear.da_jse_back,waist="Olseni Belt",legs="Carmine Cuisses +1",feet="Malignance Boots"}
	sets.Samba = set_combine(sets.Idle.DT, {})
	sets.Waltz = {ammo="Staunch Tathlum",
        head="Carmine Mask",neck="Unmoving Collar +1",left_ear = "Enchntr. Earring +1",right_ear = "Handler's Earring +1",
        body=gear.herculean_waltz_body,hands=gear.herculean_waltz_hands,left_ring = "Defending Ring",right_ring = "Valseur's Ring",
        back="Moonbeam Cape",waist="Chaac Belt",legs="Dashing Subligar",feet=gear.herculean_waltz_feet} -- 30% Potency


	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Staunch Tathlum",
		 head="Hashishin Kavuk +2",neck="Loricate Torque +1",left_ear = "Regal Earring",right_ear = "Halasz Earring",
		 body="Hashishin Mintan +2",hands="Rawhide Gloves",left_ring = "Murky Ring",right_ring = "Metamor. Ring +1",
		 back=gear.nuke_jse_back,waist="Emphatikos Rope",legs="Carmine Cuisses +1",feet="Amalric Nails"}

	-- Cure Set
	sets.Midcast.Cure = {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Staunch Tathlum",
		head="Pinga Crown",neck="Phalaina Locket",left_ear = "Loquac. Earring",right_ear = "Mendi. Earring",
		body="Pinga Tunic",hands="Telchine Gloves",left_ring = "Sirona's Ring",right_ring = "Lebeche Ring",
		back="Moonbeam Cape",waist="Bishop's Sash",legs="Gyve Trousers",feet="Medium's Sabots"} --35 %

	-- Enhancing Skill
	sets.Midcast.Enhancing = {main="Vampirism", sub="Sakpata's Sword",ammo="Hasty Pinion +1",
		head="Telchine Cap",neck="Incanter's Torque",left_ear = "Andoaa Earring",right_ear = "Gifted Earring",
		body="Telchine Chas.",hands="Telchine Gloves",left_ring = "Stikini Ring +1",right_ring = "Stikini Ring +1",
		back="Perimede Cape",waist="Olympus Sash",legs="Telchine Braconi",feet="Telchine Pigaches"}

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {main="Tizona",sub="Sakpata's Sword",ammo="Pemphredo Tathlum",
		head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Regal Earring",right_ear = "Digni. Earring",
		body="Jhakri Robe +2",hands="Regal Cuffs",left_ring = "Metamor. Ring +1",right_ring = "Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Psycloth Lappas",feet="Skaoi Boots"}

	sets.Midcast.Nuke = {main="Maxentius",sub="Sakpata's Sword",ammo="Ghastly Tathlum +1",
		head="Hashishin Kavuk +2",neck="Baetyl Pendant",left_ear = "Crematio Earring",right_ear = "Friomisi Earring",
		body="Hashishin Mintan +2",hands="Amalric Gages",left_ring = "Shiva Ring",right_ring = "Acumen Ring",
		back=gear.nuke_jse_back,waist=gear.ElementalObi,legs="Luhlaza Shalwar +3",feet="Hashi. Basmak +2"}

	-- Blue Magic
	sets.Midcast.BlueMagic = {}
	sets.Midcast.BlueMagic.Skill = {main="Iris",sub="Iris",ammo="Mavi Tathlum",
		head="Luh. Keffiyeh +1",neck="Mirage Stole +1",left_ear = "Gifted Earring",right_ear = "Hashishin Earring +1",
		body="Assim. Jubbah +2",hands="Rawhide Gloves",left_ring = "Stikini Ring",right_ring = "Stikini Ring",
		back="Cornflower Cape",waist="Witful Belt",legs="Hashishin Tayt +2",feet="Luhlaza Charuqs"}
	sets.Midcast.BlueMagic.Nuke = {main="Bunzi's Rod",sub="Maxentius",ammo="Ghastly Tathlum +1",
		head="Hashishin Kavuk +2",neck="Baetyl Pendant",left_ear = "Crematio Earring",right_ear = "Regal Earring",
		body="Hashishin Mintan +2",hands="Hashi. Bazu. +2",left_ring = "Metamorph Ring +1",right_ring = "Shiva Ring +1",
		back=gear.nuke_jse_back,waist="Skrymir Cord",legs="Luhlaza Shalwar +3",feet="Hashi. Basmak +2"}
	sets.Midcast.BlueMagic.Healing = {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Staunch Tathlum",
		head="Pinga Crown",neck="Phalaina Locket",left_ear="Odnowa Earring +1",right_ear="Mendi. Earring",
		body="Pinga Tunic",hands="Telchine Gloves",left_ring="Eihwaz Ring",right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",waist="Oneiros Belt",legs="Nyame Flanchard",feet="Medium's Sabots"}
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Enmity, {})
	sets.Midcast.BlueMagic.ACC = {main="Tizona",sub="Sakpata's Sword",ammo="Pemphredo Tathlum",
		head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Digni. Earring",right_ear = "Hashishin Earring +1",
		body="Hashishin Mintan +2",hands="Hashi. Bazu. +2",left_ring = "Stikini Ring",right_ring = "Sangoma Ring",
		back="Cornflower Cape",waist="Acuity Belt +1",legs="Luhlaza Shalwar +3",feet="Hashi. Basmak +2"}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {right_ear = "Earthcry Earring",waist="Siegel Sash",legs="Shedir Seraweels"})

    sets.Midcast["Refresh"] = set_combine(sets.Midcast.Enhancing, {head="Amalric Coif"})

    sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {head="Amalric Coif",hands="Regal Cuffs",waist="Emphatikos Rope",legs="Shedir Seraweels"})

	sets.Midcast["Feather Tickle"] = set_combine(sets.Midcast.BlueMagic.ACC, {
		ammo="Pemphredo Tathlum",
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body="Hashishin Mintan +3",
		hands="Hashi. Bazu. +3",
		legs="Hashishin Tayt +3",
		feet="Hashi. Basmak +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Crep. Earring",
		right_ear="Hashi. Earring +1",
		left_ring={name="Stikini Ring +1", bag="wardrobe1"},
		right_ring="Weather. Ring",
		back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Spell interruption rate down-10%',}},
	})

	sets.Midcast["Reaving Wind"] = set_combine(sets.Midcast.BlueMagic.ACC, {
		ammo="Pemphredo Tathlum",
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body="Hashishin Mintan +3",
		hands="Hashi. Bazu. +3",
		legs="Hashishin Tayt +3",
		feet="Hashi. Basmak +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Crep. Earring",
		right_ear="Hashi. Earring +1",
		left_ring={name="Stikini Ring +1", bag="wardrobe1"},
		right_ring="Weather. Ring",
		back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Spell interruption rate down-10%',}},
	})

	sets.Midcast["Cruel Joke"] = set_combine(sets.Midcast.BlueMagic.ACC, {
		ammo="Pemphredo Tathlum",
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body="Hashishin Mintan +3",
		hands="Hashi. Bazu. +3",
		legs="Hashishin Tayt +3",
		feet="Hashi. Basmak +3",
		neck="Null Loop",
		waist="Null Belt",
		left_ear="Crep. Earring",
		right_ear="Hashi. Earring +1",
		left_ring={name="Stikini Ring +1", bag="wardrobe1"},
		right_ring="Weather. Ring",
		back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Spell interruption rate down-10%',}},
	})

	sets.Midcast['Entomb'] = {main="Bunzi's Rod",sub="Maxentius",ammo="Ghastly Tathlum +1",
		 head="Hashishin Kavuk +2",neck="Baetyl Pendant",left_ear = "Crematio Earring",right_ear = "Friomisi Earring",
		 body="Hashishin Mintan +2",hands="Hashi Bazu. +2",left_ring = "Metamporh Ring +1",right_ring = "Shiva Ring +1",
		 back=gear.nuke_jse_back,waist="Skrymir Cord",legs="Luhlaza Shalwar +3",feet="Hashi. Basmak +2"}

	sets.WS = {ammo="Aurgelmir Orb",
				  head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Cessance Earring",right_ear = "Brutal Earring",
                  body="Adhemar Jacket +1",hands="Jhakri Cuffs +2",left_ring = "Epona's Ring",right_ring = "Ifrit Ring +1",
				  back=gear.wsd_jse_back,waist="Fotia Belt",legs="Samnuha Tights",feet=gear.herc_feet_TA}

	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {ammo="Falcon Eye",
				  head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Mache Earring",right_ear = "Telos Earring",
				  body="Assim. Jubbah +2",hands=gear.herc_hands_AA,left_ring = "Epona's Ring",right_ring = "Rufescent Ring",
			      back=gear.wsd_jse_back,waist="Fotia Belt",legs="Carmine Cuisses +1",feet=gear.herc_feet_TA}

	-- This will augement the WS sets when in the Subtle Blow statnce
	sets.WS.SB = sets.Subtle_Blow

	sets.WS['Black Halo'] = set_combine(sets.WS,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Hashishin Kavuk +2",left_ear = "Moonshade Earring",right_ear = "Ishvara Earring",
		body="Gleti's Cuirass",hands="Jhakri Cuffs +2",left_ring = "Sroda Ring",right_ring = "Epaminondas's Ring",
		back=gear.wsd_jse_back,waist="Sailfi Belt +1",legs="Luhlaza Shalwar +3",feet="Gleti's Boots"
	})

	sets.WS['Expiacion'] = set_combine(sets.WS, {head="Hashishin Kavuk +2",left_ear = "Moonshade Earring",right_ear = "Ishvara Earring",body="Assim. Jubbah +2",hands="Jhakri Cuffs +2",left_ring = "Sroda Ring",right_ring = "Epaminondas's Ring",back=gear.wsd_jse_back,waist="Grunfeld Rope",legs="Luhlaza Shalwar +3",feet=gear.herc_feet_TA})

	sets.WS['Chant du Cygne'] = set_combine(sets.WS, {ammo="Falcon Eye",head="Adhemar Bonnet +1",neck="Caro Necklace",left_ear = "Moonshade Earring",right_ear = "Odr Earring",body="Sayadio's Kaftan",hands="Adhemar Wristbands",right_ring = "Begrudging Ring",back=gear.crit_jse_back,feet="Thereoid Greaves"})

	-- Note that the Mote library will unlock these gear spots when used.
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {waist="Chaac Belt", Legs="Volte Hose"})

	sets.Diffusion = {feet="Luhlaza Charuqs"}
    
	-- Custom added sets not in template
	sets.WS['Savage Blade'] = set_combine(sets.WS, {head="Hashishin Kavuk +2",left_ear = "Moonshade Earring",right_ear = "Ishvara Earring",body="Gleti's Cuirass",hands="Jhakri Cuffs +2",left_ring = "Sroda Ring",right_ring = "Epaminondas's Ring",back=gear.wsd_jse_back,waist="Sailfi Belt +1",legs="Luhlaza Shalwar +3",feet="Gleti's Boots"})

	sets.Midcast.BlueMagic.Physical = {main="Vampirism",sub="Vampirism",ammo="Mavi Tathlum",
		head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Suppanomimi",right_ear = "Telos Earring",
		body="Hashishin Mintan +2",hands="Jhakri Cuffs +2",left_ring = "Ifrit Ring",right_ring = "Apate Ring",
		back=gear.wsd_jse_back,waist="Grunfeld Rope",legs="Luhlaza Shalwar +3",feet="Jhakri Pigaches +1"}
	sets.Midcast.BlueMagic.Physical.ACC = {main="Sequence",sub="Almace",ammo="Falcon Eye",
		head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Regal Earring",right_ear = "Telos Earring",
	    body="Assim. Jubbah +2",hands="Jhakri Cuffs +2",left_ring = "Ramuh Ring +1",right_ring = "Ilabrat Ring",
	    back=gear.da_jse_back,waist="Grunfeld Rope",legs="Luhlaza Shalwar +3",feet=gear.herc_feet_TA}
	sets.Midcast.BlueMagic.Physical.DT = {main="Sequence",sub="Almace",ammo="Falcon Eye",
		head="Hashishin Kavuk +2",neck="Mirage Stole +1",left_ear = "Regal Earring",right_ear = "Telos Earring",
	    body="Assim. Jubbah +2",hands="Malignance Gloves",left_ring = "Ramuh Ring +1",right_ring = "Ramuh Ring +1",
	    back=gear.da_jse_back,waist="Grunfeld Rope",legs="Luhlaza Shalwar +3",feet="Jhakri Pigaches +1"}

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
	if spell.type == 'WeaponSkill' then
		if state.OffenseMode.value == "MEVA" then
			equipSet = set_combine(equipSet, { neck="Warder's Charm +1", })
		end
	end
	return equipSet
end
-- Augment basic equipment sets
function midcast_custom(spell)
	equipSet = {}
	if spell.type == 'BlueMagic' and BluePhysical:contains(spell.name) then
		if state.OffenseMode.value == 'ACC' then
			equipSet = sets.Midcast.BlueMagic.Physical.ACC
		elseif state.OffenseMode.value == 'DT' then
			equipSet = sets.Midcast.BlueMagic.Physical.DT
		else
			equipSet = sets.Midcast.BlueMagic.Physical
		end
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

	return equipSet
end
--Function is called when the player changes states
function status_change_custom(new,old)
	equipSet = {}

	return equipSet
end
--Function is called when a self command is issued
function self_command_custom(command)
	if command == 'jobmode' then
		if state.JobMode.value == 'AoE' then
			send_command('input //aset set aoe2;input /macro book 1;wait .1; input /macro set 4')
		else
			send_command('input //aset set ddmax;input /macro book 1;wait .1; input /macro set 3')
		end
	end
end

-- Function is called when the job lua is unloaded
function user_file_unload()

end

function check_buff_JA()
	buff = 'None'
	--local ja_recasts = windower.ffxi.get_ability_recasts()
	return buff
end

function check_buff_SP()
	buff = 'None'
	local sp_recasts = windower.ffxi.get_spell_recasts()
	if not buffactive['Phalanx'] and sp_recasts[517] == 0 and player.mp >= 19 then
		buff = "Metallic Body"
	elseif not buffactive['Aquaveil'] and sp_recasts[55] == 0 and player.mp > 12 then
		buff = "Aquaveil"
	elseif not buffactive['Defense Boost'] and sp_recasts[547] == 0 and player.mp > 10 then
		buff = "Cocoon"
	end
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