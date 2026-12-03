-- Aneybug BLU (built from Lazural_BLU as a template; gear limited to Aney's 2026-10-07 export)

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')

--Set to ingame lockstyle and Macro Book/Set  (PLACEHOLDERS - set these to Aney's real BLU book/set)
LockStylePallet = "1"
MacroBook = "1"
MacroSet = "1"

-- Use "gs c food" to use the specified food item
Food = "Sublime Sushi"

--Uses Items Automatically
AutoItem = false

--Upon Job change will use a random lockstyleset
Random_Lockstyle = false

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assign equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','SB','MEVA') -- ACC effects WS and TP modes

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
state.WeaponMode:options('Naegska','MagicRod')
state.WeaponMode:set('Naegska')

-- The weapon lock (F10), and the one to start in. Locked keeps the weapons your weapon mode names
-- through every action.
state.WeaponLock:options('Unlocked','Locked')
state.WeaponLock:set('Unlocked')

-- The buff level (Alt+F12). Only weaponskills read it: at HighBuff they wear their HighBuff sets.
state.BuffLevel:options('MidBuff','HighBuff')
state.BuffLevel:set('MidBuff')

--Enable JobMode for UI
UI_Name = 'Mode'

--Modes for specific to Blue Mage
state.JobMode:options('AoE','Melee')

state.JobMode:set('Melee')

function get_sets()
	gear.da_jse_back = "Atheling Mantle"
	gear.wsd_jse_back = "Atheling Mantle"
	gear.fc_jse_back = "Swith Cape"
	gear.nuke_jse_back = "Cornflower Cape"
	gear.herc_feet_TA = { name="Herculean Boots", augments={'Accuracy+25 Attack+25','"Triple Atk."+2','STR+4','Accuracy+1','Attack+3',}}

	-- Weapon setup
	sets.Weapons = {}
	sets.Weapons['Naegska'] = {main="Naegling",sub="Sakpata's Sword"}
	sets.Weapons['MagicRod'] = {main="Bunzi's Rod",sub="Sakpata's Sword"}

	sets.Weapons.Shield = {Culminus=true}

	-- Standard Idle set with -DT,Refresh,Regen and movement gear
	sets.Idle = {ammo="Pemphredo Tathlum",
			      head="Nyame Helm",neck="Loricate Torque +1",left_ear = "Alabaster Earring", right_ear = "Etiolation Earring",
			      body="Nyame Mail",hands="Nyame Gauntlets",left_ring = "Murky Ring",right_ring = "Shneddick Ring",
			      back="Moonbeam Cape",waist="Flume Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = set_combine(sets.Idle, {})
	sets.Idle.SB = set_combine(sets.Idle, {})
	sets.Idle.Resting = {}
	sets.Idle.MEVA = set_combine(sets.Idle, {neck="Warder's Charm"})

	sets.Movement = {right_ring = "Shneddick Ring"}

	sets.Subtle_Blow = {
		left_ring= "Chirich Ring",right_ring= "Chirich Ring",
	}

	sets.OffenseMode = {ammo="Coiste Bodhar",
			    head={ name="Adhemar Bonnet", augments={'DEX+10','AGI+10','Accuracy+15',}},neck="Mirage Stole +1",left_ear="Telos Earring",right_ear="Eabani Earring",
			    body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},left_ring = "Chirich Ring",right_ring = "Chirich Ring",
			    back=gear.da_jse_back,waist="Sailfi Belt +1",legs={ name="Samnuha Tights", augments={'STR+10','DEX+10','"Dbl.Atk."+3','"Triple Atk."+3',}},feet=gear.herc_feet_TA}
	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.ACC = set_combine(sets.OffenseMode, {ammo="Falcon Eye",head="Nyame Helm",waist="Olseni Belt"})
	sets.OffenseMode.DT = {ammo="Coiste Bodhar",
			    head="Nyame Helm",neck="Loricate Torque +1",left_ear="Telos Earring",right_ear="Eabani Earring",
			    body="Nyame Mail",hands="Nyame Gauntlets",left_ring = "Murky Ring",right_ring = "Chirich Ring",
			    back=gear.da_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	sets.OffenseMode.MEVA = set_combine(sets.OffenseMode.DT, {neck="Warder's Charm"})
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, {left_ring = "Chirich Ring",right_ring = "Chirich Ring"})

	sets.Precast = {}

	-- Used for Magic Spells
	sets.Precast.FastCast = {ammo="Pemphredo Tathlum",
		head="Nyame Helm",neck="Voltsurge Torque",left_ear = "Loquac. Earring",right_ear = "Etiolation Earring",
		body={ name="Samnuha Coat", augments={'Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+5','"Dual Wield"+5',}},hands="Nyame Gauntlets",left_ring = "Prolix Ring",right_ring = "Lebeche Ring",
		back=gear.fc_jse_back,waist="Witful Belt",legs="Psycloth Lappas",feet="Nyame Sollerets"}

	sets.Precast.BlueMagic = set_combine(sets.Precast.FastCast, {})

	-- Job Abilities (no Hashishin/Luhlaza gear owned yet - left empty on purpose)
	sets.JA = {}
	sets.JA["Azure Lore"] = {}
	sets.JA["Chain Affinity"] = {}
	sets.JA["Burst Affinity"] = {}
	sets.JA["Diffusion"] = {}
	sets.JA["Efflux"] = {back=gear.da_jse_back}
	sets.JA["Unbridled Learning"] = {}
	sets.JA["Unbridled Wisdom"] = {}

	sets.Flourish = set_combine(sets.Idle.DT, {})
	sets.Jig = set_combine(sets.Idle.DT, { })
	sets.Step = set_combine(sets.Idle.DT, {})
	sets.Samba = set_combine(sets.Idle.DT, {})
	sets.Waltz = set_combine(sets.Idle.DT, {})

	--Base set for midcast - if not defined will notify and use your idle set for surviability
	sets.Midcast = set_combine(sets.Idle, {})

	--This set is used as base as is overwrote by specific gear changes (Spell Interruption Rate Down)
	sets.Midcast.SIRD = {ammo="Pemphredo Tathlum",
		 head="Nyame Helm",neck="Loricate Torque +1",left_ear = "Alabaster Earring",right_ear = "Etiolation Earring",
		 body="Nyame Mail",hands="Nyame Gauntlets",left_ring = "Murky Ring",right_ring = "Metamorph Ring",
		 back=gear.nuke_jse_back,waist="Flume Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	-- Cure Set
	sets.Midcast.Cure = {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Pemphredo Tathlum",
		head="Nyame Helm",neck="Loricate Torque +1",left_ear = "Loquac. Earring",right_ear = "Mendi. Earring",
		body="Pinga Tunic",hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +7',}},left_ring = "Sirona's Ring",right_ring = "Lebeche Ring",
		back="Moonbeam Cape",waist="Bishop's Sash",legs="Gyve Trousers",feet="Nyame Sollerets"}

	-- Enhancing Skill
	sets.Midcast.Enhancing = {ammo="Pemphredo Tathlum",
		head="Nyame Helm",neck="Loricate Torque +1",left_ear = "Etiolation Earring",right_ear = "Alabaster Earring",
		body={ name="Telchine Chas.", augments={'Pet: "Regen"+3','Enh. Mag. eff. dur. +8',}},hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +7',}},left_ring = "Stikini Ring +1",right_ring = "Murky Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs={ name="Telchine Braconi", augments={'Pet: "Regen"+2','Enh. Mag. eff. dur. +7',}},feet="Nyame Sollerets"}

	-- High MACC for landing spells
	sets.Midcast.Enfeebling = {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Pemphredo Tathlum",
		head="Nyame Helm",neck="Mirage Stole +1",left_ear = "Digni. Earring",right_ear = "Hecate's Earring",
		body={ name="Samnuha Coat", augments={'Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+5','"Dual Wield"+5',}},hands="Helios Gloves",left_ring = "Metamorph Ring",right_ring = "Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	sets.Midcast.Nuke = {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Ghastly Tathlum",
		head="Nyame Helm",neck="Sanctity Necklace",left_ear = "Friomisi Earring",right_ear = "Hecate's Earring",
		body={ name="Samnuha Coat", augments={'Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+5','"Dual Wield"+5',}},hands="Helios Gloves",left_ring = "Acumen Ring",right_ring = "Metamorph Ring",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	-- Blue Magic
	sets.Midcast.BlueMagic = {}
	-- Blue Magic skill gear (Hashishin/Luhlaza/Assimilator's) is not owned - falls back to the magic ACC set
	sets.Midcast.BlueMagic.Skill = set_combine(sets.Midcast.Enfeebling, {})
	sets.Midcast.BlueMagic.Nuke = set_combine(sets.Midcast.Nuke, {})
	sets.Midcast.BlueMagic.Healing = set_combine(sets.Midcast.Cure, {})
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Enmity, {})
	sets.Midcast.BlueMagic.ACC = set_combine(sets.Midcast.Enfeebling, {})

	-- Specific gear for spells
	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast["Refresh"] = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast["Aquaveil"] = set_combine(sets.Midcast.Enhancing, {})
	sets.Midcast["Feather Tickle"] = set_combine(sets.Midcast.BlueMagic.ACC, {})
	sets.Midcast["Reaving Wind"] = set_combine(sets.Midcast.BlueMagic.ACC, {})
	sets.Midcast["Cruel Joke"] = set_combine(sets.Midcast.BlueMagic.ACC, {})
	sets.Midcast['Entomb'] = set_combine(sets.Midcast.BlueMagic.Nuke, {})

	sets.WS = {ammo="Coiste Bodhar",
				  head="Nyame Helm",neck="Mirage Stole +1",left_ear = "Brutal Earring",right_ear = "Ishvara Earring",
                  body="Nyame Mail",hands="Nyame Gauntlets",left_ring = "Epaminondas's Ring",right_ring = "Beithir Ring",
				  back=gear.wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	--This set is used when OffenseMode is ACC and a WS is used (Augments the WS base set)
	sets.WS.ACC = {ammo="Falcon Eye",waist="Olseni Belt"}

	-- This will augement the WS sets when in the Subtle Blow statnce
	sets.WS.SB = sets.Subtle_Blow

	sets.WS['Savage Blade'] = set_combine(sets.WS, {})
	sets.WS['Black Halo'] = set_combine(sets.WS, {})
	sets.WS['Expiacion'] = set_combine(sets.WS, {})
	sets.WS['Chant du Cygne'] = set_combine(sets.WS, {})

	-- Note that the Mote library will unlock these gear spots when used.
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {waist="Chaac Belt"})

	sets.Diffusion = {}

	-- Physical blue magic uses the TP-style sets
	sets.Midcast.BlueMagic.Physical = set_combine(sets.OffenseMode.TP, {})
	sets.Midcast.BlueMagic.Physical.ACC = set_combine(sets.OffenseMode.ACC, {})
	sets.Midcast.BlueMagic.Physical.DT = set_combine(sets.OffenseMode.DT, {})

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
			equipSet = set_combine(equipSet, { neck="Warder's Charm", })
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

end

-- Function is called when the job lua is unloaded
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
