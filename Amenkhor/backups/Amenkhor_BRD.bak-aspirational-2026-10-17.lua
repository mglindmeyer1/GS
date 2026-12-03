-- Amenkhor

--Luthien

-- Load and initialize the include file.
include('Mirdain-Include')


--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "9"
MacroBook = "10"
MacroSet = "1"

-- Use "gs c food" to use the specified food item 
Food = "Tropical Crepe"

--Modes for specific to bard
state.WeaponMode:options('Mordant Rime','Savage Blade','Evisceration','Rudra\'s Storm') --'Aeolian Edge','Shining Strike','Shining Blade','Staff'
state.WeaponMode:set('Mordant Rime')

--Default to DT Mode
state.OffenseMode:set('TP')

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDL','SB','MEVA','CRIT') -- ACC effects WS and TP modes

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)


function get_sets()
	gear = gear or {}


	--Set the weapon options.  This is set below in job customization section
	sets.Weapons = {}

	sets.Weapons['Mordant Rime'] = {
		main= "Tauret",
		sub="Crepuscular Knife",
	}

	sets.Weapons['Aeolian Edge'] = {
		main="Malevolence",
		sub="Malevolence",
	}

	sets.Weapons['Shining Strike'] = {
		main="Daybreak",
		sub="Crepuscular Knife",
	}

	sets.Weapons['Shining Blade'] = {
		main="Naegling",
		sub="Daybreak",
	}

	sets.Weapons['Savage Blade'] = {
		main="Naegling",
		sub="Ternion Dagger +1",
	}

	sets.Weapons['Staff'] = {
		main="Xoanon",
		sub="Alber Strap",
	}

	sets.Weapons['Evisceration'] = {
		main='Tauret',
		sub={ name="Gleti's Knife", augments={'Path: A',}},
	}

	sets.Weapons['Rudra\'s Storm'] = {
		main="Crepuscular Knife",
		sub="Ternion Dagger +1",
	}

	sets.Weapons.Songs = {
		main="Kali",
		sub="Kali",
	}

	sets.Weapons.Shield = { sub="Genmei Shield",}

	sets.Weapons.Sleep = { range="Loughnashade",}

	sets.Weapons.Songs.Precast = {}
	sets.Weapons.Songs.Midcast = {}

	-- Instruments to use
	Instrument = {}
	Instrument.Count = { name="Blurred Harp" }
	Instrument.Potency = { name="Gjallarhorn" }
	Instrument.Enfeebling = { name="Gjallarhorn" }
	Instrument.Pianissimo = { name="Gjallarhorn" }
	-- Note all song types that can be Pianissimo'd can be defined
	Instrument.Pianissimo.Ballad = { name="Gjallarhorn" } -- Possible swap to Miracle Cheer
	Instrument.Pianissimo.Minne = { name="Gjallarhorn" }
	Instrument.AOE_Sleep = { name="Gjallarhorn" }

	Instrument.Idle = { name="Linos", augments={'Mag. Evasion+15','"Waltz" potency +4%','HP+20',} }
	Instrument.TP = { name="Linos", augments={'Accuracy+20','"Store TP"+4','Quadruple Attack +3',} }
	Instrument.Mordant = { name="Linos", augments={'Accuracy+15 Attack+15','Weapon skill damage +3%','CHR+8',} }
	Instrument.QuickMagic = { name="Linos", augments={'Mag. Evasion+15','Occ. quickens spellcasting +4%','HP+20',} }
	Instrument.FastCast = { name="Linos", augments={'Mag. Evasion+15','"Fast Cast"+6','HP+20',} }
	Instrument.WS = {  name="Linos", augments={'Accuracy+15 Attack+15','Weapon skill damage +3%','STR+8',} }
	Instrument.MAB = {  name="Linos", augments={'Mag.Atk.Bns."+15','Weapon skill damage +3%','INT+8',} }

	-- HP/MP Balancing Goal
	-- HP: 2200 MP: 550 

	-- Standard Idle set
	sets.Idle = {main="Mpaca's Staff",sub="Oneiros Grip",ammo="Staunch Tathlum",
		head="Bunzi's Hat",neck="Loricate Torque +1",left_ear="Domin. Earring +1",right_ear="Fili Earring",
		body="Bunzi's Robe",hands="Bunzi's Gloves",left_ring="Warp Ring",right_ring="Murky Ring",
		back="Solemnity Cape",waist="Plat. Mog. Belt",legs="Bunzi's Pants",feet="Fili Cothurnes +2"} 

	sets.Idle.Resting = set_combine(sets.Idle, {})

	-- These are used based off your OffenseMode
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {main="Mpaca's Staff",sub="Oneiros Grip",ammo="Staunch Tathlum",
		head="Bunzi's Hat",neck="Loricate Torque +1",left_ear="Domin. Earring +1",right_ear="Fili Earring",
		body="Bunzi's Robe",hands="Bunzi's Gloves",left_ring="Warp Ring",right_ring="Murky Ring",
		back="Solemnity Cape",waist="Plat. Mog. Belt",legs="Bunzi's Pants",feet="Fili Cothurnes +2"} 
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.PDL = set_combine(sets.Idle, {})
	sets.Idle.MEVA = set_combine(sets.Idle, {})
	sets.Idle.CRIT = set_combine(sets.Idle, {})

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = { feet="Fili Cothurnes +3"}

	-- Set to be used if you get cursna casted on you
	sets.Cursna_Received = {
	    neck="Nicander's Necklace",
	    left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	--The following sets augment the base TP set 
	--Only 9 is needed with haste samba and /DNC.  /NIN needs 11 without samba and none with samba
	sets.DualWield = {
		waist="Reiki Yotai",
		--left_ear="Eabani Earring",
	}

	sets.OffenseMode = {ranged="Linos",
	head="Telchine Cap",
    body="Ayanmo Corazza +2",
    hands="Bunzi's Gloves",
    legs="Perfection Brais",
    feet="Perfection Sab.",
    neck={ name="Bard's Charm +1", augments={'Path: A',}},
    waist="Sailfi Belt +1",
    left_ear="Cessance Earring",
    right_ear="Telos Earring",
    left_ring="Rajas Ring",
    right_ring="Petrov Ring",
    back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},}
	--Base TP set to build off
	sets.OffenseMode.TP = {
		rranged="Linos",
		head="Telchine Cap",
		body="Ayanmo Corazza +2",
		hands="Bunzi's Gloves",
		legs="Perfection Brais",
		feet="Perfection Sab.",
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Sailfi Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Rajas Ring",
		right_ring="Petrov Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},}

	--This set is used when OffenseMode is DT and Enaged (Augments the TP base set)
	sets.OffenseMode.DT = set_combine(sets.OffenseMode.TP, {
		legs="Fili Rhingrave +3",
		right_ring={ name="Moonlight Ring", bag="wardrobe2", priority=1},
	})

	--This set is used when OffenseMode is ACC and Enaged (Augments the TP base set)
	sets.OffenseMode.ACC = {main="Aeneas",sub="Genmei Shield",ammo="Ginsen",
		head="Aya. Zucchetto +2",neck="Combatant's Torque",left_ear="Digni. Earring",right_ear="Telos Earring",
		body="Ayanmo Corazza +2",hands="Aya. Manopolas +2",left_ring="Ramuh Ring +1",right_ring="Ilabrat Ring",
		back="Letalis Mantle",waist="Olseni Belt",legs="Aya. Cosciales +2",feet="Aya. Gambieras +1"}
	--This set is used when OffenseMode is PDL and Enaged
	sets.OffenseMode.PDL = set_combine(sets.OffenseMode.TP, {
		left_ring="Sroda Ring",
	})

	--This set is used when OffenseMode is PDL and Enaged
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {
		waist="Carrier's Sash",
	})

	--This set is used when OffenseMode is SB and Enaged (Augments the TP base set)
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, {
		left_ring={ name="Chirich Ring +1", bag="wardrobe1", priority=1},
		right_ring={ name="Chirich Ring +1", bag="wardrobe2", priority=2},
	})

	sets.OffenseMode.CRIT = set_combine(sets.OffenseMode, {
		body="Adamantite Armor",
		right_ring="Moonlight Ring",
	})

	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {main="Kali",ammo="Kali",
		head="Bunzi's Hat",neck="Voltsurge Torque",left_ear="Enchntr. Earring +1",right_ear="Loquacious Earring",
		body="Inyanga Jubbah +2",hands="Leyline Gloves",left_ring="Naji's Loop",right_ring="Lebeche Ring",
		back="Intarabus's Cape",waist="Witful Belt",legs="Lengo Pants",feet="Fili Cothurnes +2"}
	-- Used for Songs (now easy to max Fast Cast so not needed)
	sets.Precast.Songs = {}
	-- Used for "-Cure casting time"
	sets.Precast.Cure = {}
	-- Used for "-Enhancing casting time"
	sets.Precast.Enhancing = {}
	-- Used for "Utsusemi casting time"
	sets.Precast.Utsusemi = {}
	-- Used for "Blue Magic casting time"
	sets.Precast.Blue_Magic = {}

	-- Default song duration / strength
	sets.Midcast = {main="Kali",sub="Kali",range="Gjallarhorn",ammo=empty,
		head="Fili Calot +2",neck="Moonbow Whistle +1",ear1="Dellingr Earring",ear2="Fili Earring",
		body="Fili Hongreline +3",hands="Fili Manchettes +3",ring1="Carbuncle Ring",ring2="Dawnsoul Ring",
		back="Kumbira Cape",waist="Harfner's Sash",legs="Inyanga Shalwar +2",feet="Brioso Slippers +4"}
	-- Reduce Durations for Dummy songs (Ballad is lowest duration)
	sets.Midcast.DummySongs = set_combine(sets.Idle, {})

	-- Cure Set
	sets.Midcast.Cure = {main="Serenity",sub="Curatio Grip",ammo="Pemphredo Tathlum",
        head="Gende. Caubeen +1",neck="Incanter's Torque",left_ear="Gifted Earring",right_ear="Mendi. Earring",
        body="Bunzi's Robe",hands="Telchine Gloves",left_ring="Lebeche Ring",right_ring="Sirona's Ring",
        back="Solemnity Cape",waist="Luminary Sash",legs="Vanya Slops",feet="Kaykaus Boots"}

	sets.Midcast.Regen = {}
	sets.Midcast.Refresh = {}

	-- Base set for duration
	sets.Midcast.Enhancing = {
		sub="Ammurapi Shield",
		range=Instrument.FastCast,
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +10',}},
		neck="Incanter's Torque",
		waist="Embla Sash",
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ear="Etiolation Earring",
		left_ring={ name="Stikini Ring +1",  bag="wardrobe1"},
		right_ring={ name="Stikini Ring +1",  bag="wardrobe2"},
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
	}

	--Used for elemental Bar Magic Spells
	sets.Midcast.Enhancing.Elemental = {}
	sets.Midcast.Enhancing.Status = {}
	sets.Midcast.Enhancing.Skill = {}
	sets.Midcast.Enhancing.Gain = {}

	-- Curaga Set (different rules than cure)
	sets.Midcast.Curaga = sets.Midcast.Cure

	-- Cursna Set
	sets.Midcast.Cursna = set_combine (sets.Midcast.Cure, {
	    hands="Inyan. Dastanas +2",
	    left_ring="Menelaus's Ring",
		right_ring="Haoma's Ring",
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		waist="Bishop's Sash",
	})

	sets.Midcast.Divine = {}
	sets.Midcast.Phalanx = {}

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {
		sub="Ammurapi Shield",
		range=Instrument.Potency,
		head="Brioso Roundlet +3",
		body="Brioso Justau. +3",
		hands="Inyan. Dastanas +2",
		legs="Brioso Cannions +3",
		feet="Brioso Slippers +4",
		neck="Mnbw. Whistle +1",
		waist={ name="Obstin. Sash", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Crep. Earring",
		left_ring={ name="Stikini Ring +1",  bag="wardrobe1"},
		right_ring={ name="Stikini Ring +1",  bag="wardrobe2"},
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
	}

	sets.Midcast.Enfeebling.MACC = {}
	sets.Midcast.Enfeebling.Potency = {}
	sets.Midcast.Enfeebling.Duration = {}

	-- Bard Specific Sets

	-- Max duration
	sets.Midcast.Lullaby = set_combine(sets.Midcast.Enfeebling, {
		body="Fili Hongreline +3",
		hands="Brioso Cuffs +4",
		legs="Inyanga Shalwar +2",
	})

	sets.Midcast.Finale = {}
	sets.Midcast.Requiem = {}
	sets.Midcast.Elegy = {}
	sets.Midcast.Prelude = {}
	sets.Midcast.Madrigal = {head="Fili Calot +3"}
    sets.Midcast.Minuet = {body="Fili Hongreline +3"}
    sets.Midcast.March = {hands="Fili Manchettes +3"}
    sets.Midcast.Ballad = {legs="Fili Rhingrave +3"}
    sets.Midcast.Scherzo = {feet="Fili Cothurnes +3"}
    sets.Midcast.Mazurka = {}
    sets.Midcast.Paeon = {head="Brioso Roundlet +3"}
    sets.Midcast.Threnody = {body="Mou. Manteel +1"}
    sets.Midcast.Minne = {legs="Mou. Seraweels +1"}
    sets.Midcast.Mambo = {}
    sets.Midcast.Carol = {hands="Mousai Gages +1"}
    sets.Midcast.Etude = {head="Mousai Turban +1"}
	sets.Midcast.Dirge = {}
	sets.Midcast.Sirvente = {}
	sets.Midcast.Aria = {}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = {
		waist="Siegel Sash",
	}

	-- Job Abilities
	sets.JA = {}
	sets.JA["Nightingale"] = {feet={ name="Bihu Slippers", augments={'Enhances "Nightingale" effect',}}}
	sets.JA["Troubadour"] = {body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},}
	sets.JA["Soul Voice"] = {legs={ name="Bihu Cannions", augments={'Enhances "Soul Voice" effect',}}}
	sets.JA["Tenuto"] = {}
	sets.JA["Marcato"] = {}
	sets.JA["Clarion"] = {}
	sets.JA["Pianissimo"] = {}

	-- Dancer JA Section

	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, { })
	sets.Step = set_combine(sets.Idle.DT, {})
	sets.Samba = set_combine(sets.Idle.DT, {})
	sets.Waltz = {}
	--Default WS set base
	sets.WS = {ranged="Linos",
	head="Telchine Cap",
    body="Bihu Jstcorps. +3",
    hands={ name="Lustr. Mittens +1", augments={'Accuracy+20','DEX+8','Crit. hit rate+3%',}},
    legs={ name="Lustr. Subligar +1", augments={'Accuracy+20','DEX+8','Crit. hit rate+3%',}},
    feet={ name="Lustra. Leggings +1", augments={'Accuracy+20','DEX+8','Crit. hit rate+3%',}},
    neck={ name="Bard's Charm +1", augments={'Path: A',}},
    waist="Shadow Belt",
    left_ear="Cessance Earring",
    right_ear="Brutal Earring",
    left_ring="Cacoethic Ring +1",
    right_ring="Cornelia's Ring",
    back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Damage taken-5%',}},}
	-- Equipment to augment the Melee WS for Physical Damage Limit (Capped Attack)
	sets.WS.PDL = set_combine(sets.WS, {
		right_ring="Sroda Ring",
	})

	--The following sets augment the WS base set
	sets.WS.WSD = set_combine(sets.WS, {
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
	})

	sets.WS.MAB = set_combine(sets.WS, {
		range=Instrument.MAB,
		neck="Sanctity Necklace",
		waist="Eschan Stone",
		body={ name="Nyame Mail", augments={'Path: B',}},
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		back={ name="Intarabus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','Weapon skill damage +10%','Damage taken-5%',}},
	})

	sets.WS.ACC = set_combine(sets.WS, {})

	sets.WS.MEVA = set_combine(sets.WS, {
	    neck="Warder's Charm +1",
		waist="Carrier's Sash",
	})

	sets.WS.CRIT = set_combine(sets.WS, {
		neck="Fotia Gorget",
		waist="Fotia Belt",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Hetairoi Ring",
		right_ring="Ilabrat Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
	})

	sets.WS.SB = {
		left_ring={ name="Chirich Ring +1", bag="wardrobe1", priority=1},
		right_ring={ name="Chirich Ring +1", bag="wardrobe2", priority=2},
	}

	sets.WS["Savage Blade"] =  set_combine(sets.WS.WSD, {
		right_ring="Sroda Ring",
	})

	sets.WS["Mordant Rime"] = set_combine(sets.WS, {
		range=Instrument.Mordant,
	})

	sets.WS["Eviceration"] = sets.WS.CRIT

	sets.WS["Aeolian Edge"] = set_combine(sets.WS.MAB, {
	})

	sets.WS["Burning Blade"] = sets.WS.MAB
	sets.WS["Shining Blade"] = set_combine( sets.WS.MAB, {
		right_ring="Weather. Ring",
	})
	sets.WS["Shining Strike"] = set_combine( sets.WS.MAB, {
		right_ring="Weather. Ring",
	})

	sets.WS["Shell Crusher"] = set_combine( sets.WS.WSD, {
		right_ring="Sroda Ring",
	})

	sets.TreasureHunter = {
		body="Volte Jupon",
		legs="Volte Hose",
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

function check_buff_SP()
	buff = 'None'
	--local sp_recasts = windower.ffxi.get_spell_recasts()
	return buff
end

function check_buff_JA()
	buff = 'None'
	--local ja_recasts = windower.ffxi.get_ability_recasts()
	return buff
end

-- Function is called when the job lua is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind !`')
	send_command('unbind @`')
	send_command('unbind @f10')
	send_command('unbind @f8')
	send_command('unbind !q')
	send_command('unbind ^q')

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