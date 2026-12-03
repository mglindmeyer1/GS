-- Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
include('Lazural-Items')

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "14"
MacroBook = "7"
MacroSet = "1"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

--Lockstyle sets to randomly equip
Lockstyle_List = {1,2,6,12}

-- Use "gs c food" to use the specified food item 
Food = "Tropical Crepe"

--Set default mode (TP,ACC,DT)
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA')
state.OffenseMode:set('DT')

--Weapon Modes
state.WeaponMode:options('Nuke','Unlocked')
state.WeaponMode:set('Nuke')

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

send_command('bind ^` gs c cycle ElementalMode')
send_command('bind ~^` gs c cycleback ElementalMode')
send_command('bind ^q gs c weapons Khatvanga;gs c set CastingMode OccultAcumen')
send_command('bind !q gs c weapons Default;gs c reset CastingMode;gs c reset DeathMode;gs c reset MagicBurstMode')
send_command('bind !r gs c set DeathMode Single;gs c set MagicBurstMode Single')
send_command('bind !\\\\ input /ja "Manawell" <me>')
send_command('bind !` input /ma "Aspir III" <t>')
send_command('bind @` gs c cycle MagicBurstMode')
send_command('bind @f10 gs c cycle RecoverMode')
send_command('bind @f9 gs c cycle DeathMode')
send_command('bind @^` input /ja "Parsimony" <me>')
send_command('bind !pause gs c toggle AutoSubMode')
send_command('bind ^backspace input /ma "Stun" <t>')
send_command('bind !backspace input /ja "Enmity Douse" <t>')
send_command('bind @backspace input /ja "Alacrity" <me>')
send_command('bind != input /ja "Light Arts" <me>')
send_command('bind @= input /ja "Addendum: White" <me>')
send_command('bind ^delete input /ja "Dark Arts" <me>')
send_command('bind !delete input /ja "Addendum: Black" <me>')
send_command('bind @delete input /ja "Manifestation" <me>')

function get_sets()

	-- Nuke/burst/enfeeble/FC/idle sets remapped to gear Lazural owns (export 2026-10-16). Weapons left as-is.
	local nuke_back = { name="Bane Cape", augments={'Elem. magic skill +9','Dark magic skill +9','"Mag.Atk.Bns."+1',}}
	gear.gada_healing_club = { name="Gada", augments={'Enh. Mag. eff. dur. +4','Mag. Acc.+11','"Mag.Atk.Bns."+8','DMG:+7',}}

	sets.Weapons = {}

	sets.Weapons['Nuke'] ={
		main={ name="Mpaca's Staff", augments={'Path: A',}},
		sub="Enki Strap",
	}

	sets.Weapons.Shield ={}

	sets.Weapons['Unlocked'] ={
		main={ name="Mpaca's Staff", augments={'Path: A',}},
		sub="Enki Strap",
	}

	--Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {main="Mpaca's Staff",sub="Enki Strap",ammo="Staunch Tathlum",
		head="Befouled Crown",neck="Loricate Torque +1",left_ear="Ethereal Earring",right_ear="Etiolation Earring",
		body="Witching Robe",hands="Nyame Gauntlets",left_ring="Stikini Ring",right_ring="Stikini Ring",
		back="Shadow Mantle",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Nyame Sollerets"}
	-- 'TP','ACC','DT','PDT','MEVA'
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {main="Malignance Pole",sub="Enki Strap",ammo="Staunch Tathlum",
        head="Nyame Helm",neck="Loricate Torque +1",left_ear="Ethereal Earring",right_ear="Etiolation Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Gelatinous Ring +1",right_ring="Dark Ring",
        back="Shadow Mantle",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	sets.Idle.PDT = set_combine(sets.Idle, {})
	sets.Idle.MEVA = {main="Daybreak",sub="Enki Strap",ammo="Staunch Tathlum",
		head="Nyame Helm",neck="Warder's Charm +1",left_ear="Etiolation Earring",right_ear="Ethereal Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Purity Ring",right_ring="Shadow Ring",
		back="Shadow Mantle",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Nyame Sollerets"}	-- Set is only applied when sublimation is charging
	sets.Idle.Sublimation = set_combine(sets.Idle, {
	    waist="Embla Sash", -- +3 Submlimation when active
	})
	sets.Idle.Resting = set_combine(sets.Idle, {})

	--Used to swap into movement gear when the player is detected movement when not engaged
	sets.Movement = {
		feet="Herald's Gaiters",
	}

	-- Set to be used if you get Cursna
	sets.Cursna_Received = {
		waist="Gishdubar Sash",
	}

	sets.OffenseMode = {ammo="Staunch Tathlum",
        head="Nyame Helm",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Telos Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back=gear.stp_jse_back,waist="Olseni Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	sets.OffenseMode.TP = set_combine(sets.OffenseMode,{ })
	sets.OffenseMode.DT = {ammo="Staunch Tathlum",
        head="Nyame Helm",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Telos Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back=gear.stp_jse_back,waist="Olseni Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode,{ })
	sets.OffenseMode.PDT = set_combine(sets.OffenseMode, { })
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode, { })

	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {main=gear.grioavolr_fc_staff,sub="Clerisy Strap",ammo="Impatiens",
		head="Amalric Coif",neck="Voltsurge Torque",left_ear="Etiolation Earring",right_ear="Malignance Earring",
		body="Zendik Robe",left_ring="Kishar Ring",right_ring="Lebeche Ring",
		back="Swith Cape",waist="Witful Belt",legs="Psycloth Lappas",feet="Regal Pumps +1"}
	-- Used for Enhancing Magic
	sets.Precast.Enhancing = set_combine(sets.Precast.FastCast, {})

	sets.Precast["Impact"] = set_combine(sets.Precast.FastCast,{
	    ammo="Sapience Orb",
		neck="Voltsurge Torque",
		body="Twilight Cloak",
	})

	-- Job Abilities
	sets.JA = {}
	sets.JA["Collimated Fervor"] = {}
	sets.JA["Convert"] = {}
	sets.JA["Bolster"] = {}
	sets.JA["Full Circle"] = {}
	sets.JA["Lasting Emanation"] = {}
	sets.JA["Ecliptic Attrition"] = {}
	sets.JA["Life Cycle"] = {}
	sets.JA["Blaze of Glory"] = {}
	sets.JA["Dematerialzie"] = {}
	sets.JA["Theurgic Focus"] = {}
	sets.JA["Concentric Pulse"] = {}
	sets.JA["Mending Halation"] = {}
	sets.JA["Radial Arcana"] = {}
	sets.JA["Widened Compass"] = {}
	sets.JA["Entrust"] = {}

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = {main=gear.grioavolr_fc_staff,sub="Clerisy Strap",ammo="Hasty Pinion +1",
		head="Amalric Coif",neck="Voltsurge Torque",left_ear="Etiolation Earring",right_ear="Malignance Earring",
		body="Zendik Robe",left_ring="Kishar Ring",right_ring="Lebeche Ring",
		back="Swith Cape",waist="Witful Belt",legs="Psycloth Lappas",feet="Regal Pumps +1"}
	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {

	}

	-- Cure Set
	sets.Midcast.Cure = {main=gear.gada_healing_club,sub="Genbu's Shield",ammo="Hasty Pinion +1",
        head="Nyame Helm",neck="Incanter's Torque",left_ear="Gifted Earring",right_ear="Etiolation Earring",
        body="Zendik Robe",hands="Telchine Gloves",left_ring="Sirona's Ring",right_ring="Lebeche Ring",
        back="Tempered Cape",waist="Witful Belt",legs="Psycloth Lappas",feet="Vanya Clogs"}
	-- Enhancing Skill
	sets.Midcast.Enhancing = {
		main="Daybreak",
		sub="Enki Strap",
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Mag. Evasion+24','"Regen"+2','Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +10',}},
		neck="Incanter's Torque",
		waist="Embla Sash",
		left_ear="Andoaa Earring",
		right_ear="Etiolation Earring",
		left_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		right_ring="Stikini Ring",
		back="Swith Cape",
	}
	sets.Midcast.Enhancing.Others = set_combine(sets.Midcast.Enhancing, {});
	sets.Midcast.Enhancing.Status = set_combine(sets.Midcast.Enhancing, {});
	sets.Midcast.Enhancing.Skill = set_combine(sets.Midcast.Enhancing, {});

	-- High MACC for landing spells (Wicce +3 not owned: Agwu's set)
	sets.Midcast.Enfeebling = {
	    main="Daybreak",
		sub="Enki Strap",
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Agwu's Cap",
		body="Agwu's Robe",
		hands="Agwu's Gages",
		legs="Agwu's Slops",
		feet="Agwu's Pigaches",
		neck="Incanter's Torque",
		waist="Luminary Sash",
		left_ear="Malignance Earring",
		right_ear="Regal Earring",
		left_ring="Stikini Ring",
		right_ring="Stikini Ring",
		back=nuke_back,
	}

	sets.Midcast.Enfeebling.MACC = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Potency = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Duration = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Drain = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Enfeebling.Aspir = set_combine(sets.Midcast.Enfeebling, {})

	sets.Midcast.Dark = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.MACC = set_combine(sets.Midcast.Enfeebling.MACC, {})
	sets.Midcast.Dark.Absorb = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.Dark.Enhancing = set_combine(sets.Midcast.Enhancing, {})

	-- Nuke: Agwu's set, Saevus Pendant +1, Acuity Belt +1, Metamor. Ring +1 / Shiva Ring +1, Bane Cape
	sets.Midcast.Nuke = {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Agwu's Cap", augments={'Path: A',}},
		body={ name="Agwu's Robe", augments={'Path: A',}},
		hands={ name="Agwu's Gages", augments={'Path: A',}},
		legs={ name="Agwu's Slops", augments={'Path: A',}},
		feet={ name="Agwu's Pigaches", augments={'Path: A',}},
		neck="Saevus Pendant +1",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Malignance Earring",
		right_ear="Regal Earring",
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		right_ring="Shiva Ring +1",
		back=nuke_back,
	}

	-- Magic Burst: Ea Hat / Ea Pigaches / Merlinic Shalwar (MBD +10%) / Mujin Band over the nuke base
	sets.Midcast.Burst = set_combine(sets.Midcast.Nuke, {
		head="Ea Hat",
		legs="Merlinic Shalwar",
		feet="Ea Pigaches",
		right_ring="Mujin Band",
	})

	sets.Midcast.Nuke.Earth = {}

	sets.Midcast['Impact'] = set_combine(sets.Midcast.Nuke, {
		left_ring="Stikini Ring",
		right_ring="Stikini Ring",
	})

	-- Misc Sets
	sets.Midcast.CuragaSet = sets.Midcast.Cure

	sets.Midcast.Cursna = {}

	sets.MP_Recover = {
	    body="Witching Robe",
	}

	--Used for elemental Bar Magic Spells
	sets.Midcast.Enhancing.Elemental = {}

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {
		right_ring="Stikini Ring",
		waist="Siegel Sash",
		neck="Nodens Gorget",
	})

	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {
		head="Amalric Coif"
	})

	sets.Midcast.Refresh = set_combine(sets.Midcast.Enhancing, {
		head="Amalric Coif"
	})

	-- Aspir Set
	sets.Midcast.Aspir = {}

	sets.WS = {ammo="Ghastly Tathlum +1",
		head="Nyame Helm",neck="Saevus Pendant +1",left_ear="Friomisi Earring",right_ear="Crematio Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},right_ring="Shiva Ring +1",
		back=nuke_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {}

	-- Myrkr: only slots Lazural owns MP gear for
	sets.WS["Myrkr"] = {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Amalric Coif",
		legs="Psycloth Lappas",
		feet="Vanya Clogs",
		neck="Sanctity Necklace",
		waist="Luminary Sash",
		left_ear="Moonshade Earring",
		right_ear="Etiolation Earring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	}

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.merlinic_treasure_feet})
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
	if spell.skill == 'Elemental Magic' and not Elemental_Enfeeble:contains(spell.name) and player.MPP < 30 then
		windower.add_to_chat(8,'Player Less than 30% MP - Recover MP!')
		equipSet = sets.MP_Recover
	end
	return equipSet
end
-- Augment basic equipment sets
function aftercast_custom(spell)
	local equipSet = {}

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

--Function is called when a self command is issued
function self_command_custom(command)

end

-- Function is called when the job lua is unloaded
function user_file_unload()
	send_command('unbind ^`')
	send_command('unbind ~^`')
	send_command('unbind ^q')
	send_command('unbind !q')
	send_command('unbind !r')
	send_command('unbind !\\\\')
	send_command('unbind !`')
	send_command('unbind @`')
	send_command('unbind @f10')
	send_command('unbind @f9')
	send_command('unbind @^`')
	send_command('unbind !pause')
	send_command('unbind ^backspace')
	send_command('unbind !backspace')
	send_command('unbind @backspace')
	send_command('unbind !=')
	send_command('unbind @=')
	send_command('unbind ^delete')
	send_command('unbind !delete')
	send_command('unbind @delete')

end

--Function used to automate Job Ability use - Checked first
function check_buff_JA()
	local buff = 'None'
	--local ja_recasts = windower.ffxi.get_ability_recasts()
	return buff
end

--Function used to automate Spell use
function check_buff_SP()
	local buff = 'None'
	--local sp_recasts = windower.ffxi.get_spell_recasts()
	return buff
end
