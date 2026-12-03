-- Turin

-- Load and initialize the include file.
include('Mirdain-Include')
include('Rhicter-Items')

-- Use "gs c food" to use the specified food item 
Food = "Miso Ramen"

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','PDT','MEVA','AoE') -- ACC effects WS and TP modes

--Enable JobMode for UI - Once locked-on and auto buff enabled it will do enmity actions
UI_Name = 'Auto Tank'
UI_Name2 = 'Runes'

Buff_Delay = 2 -- Used this to slow down auto buffing
Tank_Delay = 1 -- delays between tanking actions (only used when auto-buffing enabled and target locked on)

--Modes for specific to Paladin.  These are defined below in "Weapons".
state.WeaponMode:options('SakpataPriwen','SakpataAegis','MagPriwen','NaeglingBlurred','None')
state.WeaponMode:set('SakpataPriwen')

-- Function used to change pallets based off sub job and modes
function Macro_Sub_Job()
	local macro = 1
	if player.sub_job == 'NIN' then
		macro = 2
	elseif player.sub_job == 'RUN' then
		macro = 9
	elseif player.sub_job == 'RDM' then
		macro = 6
	elseif player.sub_job == 'BLU' then
		macro = 8
		send_command('wait 2;aset set tanking')
	elseif player.sub_job == 'DNC' then
		macro = 4
	else
		macro = 1 --War/Etc
	end
	return macro
end

-- Blue spells used for tanking (Azureset)
BlueNuke = S{'Spectral Floe','Entomb', 'Magic Hammer', 'Tenebral Crush'}
BlueHealing = S{'Magic Fruit', 'Healing Breeze','Pollen', 'Wild Carrot'}
BlueSkill = S{'Occultation','Erratic Flutter','Nature\'s Meditation','Cocoon','Barrier Tusk','Matellic Body','Mighty Guard'}
BlueTank = S{'Jettatura','Blank Gaze','Sheep Song','Geist Wall'}

-- Modes for specific to /RUN
state.JobMode2:options('None','Fire','Ice','Wind','Earth','Lightning','Water','Light','Dark') -- Modes used to use Rune Enhancement
state.JobMode2:set('None')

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

--Set to ingame lockstyle and Macro Book/Set
LockStylePallet = "13"
MacroBook = "10"
MacroSet = Macro_Sub_Job()

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- Additional local binds from old file
send_command('bind !` gs c SubJobEnmity')
send_command('bind ^backspace input /ja "Shield Bash" <t>')
send_command('bind @backspace input /ja "Cover" <stpt>')
send_command('bind !backspace input /ja "Sentinel" <me>')
send_command('bind @= input /ja "Chivalry" <me>')
send_command('bind != input /ja "Palisade" <me>')
send_command('bind ^delete input /ja "Provoke" <stnpc>')
send_command('bind !delete input /ma "Cure IV" <stal>')
send_command('bind @delete input /ma "Flash" <stnpc>')
send_command('bind !f11 gs c cycle ExtraDefenseMode')
send_command('bind @` gs c cycle RuneElement')
send_command('bind ^pause gs c toggle AutoRuneMode')
send_command('bind ^q gs c set IdleMode Kiting')
send_command('bind !q gs c set IdleMode PDT')
send_command('bind @f8 gs c toggle AutoTankMode')
send_command('bind @f10 gs c toggle TankAutoDefense')
send_command('bind ^@!` gs c cycle SkillchainMode')
send_command('bind @f11 gs c cycle Castingmode')

function get_sets()

	gear = gear or {}
	gear.fastcast_jse_back = {name="Rudianos's Mantle",augments={'INT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Fast Cast"+10',}}
	gear.enmity_jse_back = {name="Rudianos's Mantle",augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10',}}

	sets.Weapons = {}
	sets.Weapons['SakpataPriwen'] = {main="Sakpata's Sword",sub="Priwen"}
	sets.Weapons['SakpataAegis'] = {main="Sakpata's Sword",sub="Aegis"}
	sets.Weapons['MagPriwen'] = {main="Malignance Sword",sub="Priwen"}
	sets.Weapons['NaeglingBlurred'] = {main="Naegling",sub="Blurred Shield +1"}
	sets.Weapons['None'] = {}

	--Default Shield
	sets.Weapons.Shield = {}

	sets.Idle = {main="Malignance Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {main="Sakpata's Sword",sub="Priwen",
		-- Caps DT: 61% with Priwen / 55% with Aegis (cap 50). Also PDT -5% from Souveran Schuhs +1
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="K'ayres Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.Idle.PDT = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	-- MDT set (best with Priwen): DT ~53% + Magic Damage Taken ~14% (Terminal Helm, Souv. Handsch. +1, Purity Ring)
	sets.Idle.MDT = {main="Sakpata's Sword",sub="Priwen",
		-- Ongo / magic-heavy set: DT ~53% (capped 50) + Magic Damage Taken ~14% (Terminal Helm, Souv. Handsch. +1, Purity Ring)
		head="Terminal Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="K'ayres Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Nyame Sollerets"}

	sets.Idle.MEVA = {main="Sakpata's Sword",sub="Priwen",
		-- Max magic evasion; DT still capped: 63% with Priwen / 57% with Aegis
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="K'ayres Ring",
		back="Rudianos's Mantle",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Nyame Sollerets"}

	-- MEVA mode casts in the same gear (referenced by the midcast hook)
	sets.MEVA = set_combine(sets.Idle.MEVA, {})

	sets.Idle.Block = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Rudianos's Mantle",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Idle.Kiting = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Movement = {}

	sets.Cursna_Received = {
		neck="Loricate Torque +1",
		left_ring="Purity Ring",
		right_ring="Chirich Ring",
		waist="Flume Belt",
	}

	sets.Subtle_Blow = {
		body="Sakpata's Plate",
		feet="Sakpata's Leggings",
		hands="Sakpata's Gauntlets",
		right_ring="Chirich Ring",
	}

	sets.OffenseMode = {main="Sakpata's Sword",sub="Priwen",ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Flamma Dirs +2",feet="Flam. Gambieras +2"}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.ACC = {main="Sakpata's Sword",sub="Priwen",ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Flamma Dirs +2",feet="Sulev. Leggings +2"}

	sets.OffenseMode.DT = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Thureous Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.OffenseMode.PDT = {ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",neck="Loricate Torque +1",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.MEVA = set_combine(sets.Idle.MEVA, {})
	sets.OffenseMode.AoE = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow)

	sets.DualWield = {}

	sets.Enmity = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Rudianos's Mantle",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Sakpata's Leggings"}

	sets.Enmity.SIRD = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Rudianos's Mantle",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Enmity.DT = {
		head="Souveran Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Sakpata's Leggings"}

	sets.Precast = {}

	sets.Precast.FastCast = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Sakpata's Leggings"}

	sets.Precast.FastCast.DT = {main="Sakpata's Sword",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.Precast.FastCast['Enhancing Magic'] = set_combine(sets.Precast.FastCast, {waist="Flume Belt"})
	sets.Precast.FastCast['Enhancing Magic'].DT = set_combine(sets.Precast.FastCast.DT, {waist="Flume Belt"})
	sets.Precast.FastCast.Cure = set_combine(sets.Precast.FastCast, {neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",body="Sakpata's Plate"})
	sets.Precast.QuickMagic = {}

	sets.Midcast = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Rudianos's Mantle",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Midcast.DT = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.Midcast.SIRD = {
		
		head="Souv. Schaller +1",
		neck="Loricate Torque +1",
		left_ear="Thureous Earring",
		right_ear="Eabani Earring",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		left_ring="Purity Ring",
		right_ring="Chirich Ring",
		back="Rudianos's Mantle",
		waist="Flume Belt",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings"
	}

	sets.Midcast.Cure = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Midcast.Cure.SIRD = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Midcast.Cure.DT = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.Midcast.Enhancing = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Olympus Sash",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Midcast.Enhancing.SIRD = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Olympus Sash",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Midcast.Divine = set_combine(sets.Idle, sets.Enmity, sets.Midcast.SIRD, {})
	sets.Midcast.Enfeebling = {}

	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {waist="Flume Belt"})
	sets.Midcast.Protect = set_combine(sets.Midcast.Enhancing, {right_ring="Chirich Ring"})
	sets.Midcast.Shell = set_combine(sets.Midcast.Enhancing, {right_ring="Chirich Ring"})

	sets.Midcast["Phalanx"] = set_combine(sets.Midcast.Enhancing, {main="Sakpata's Sword",sub="Priwen",hands="Souv. Handsch. +1",back="Moonbeam Cape",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"})
	sets.Midcast["Phalanx"].SIRD = set_combine(sets.Midcast.Enhancing.SIRD, {main="Sakpata's Sword",sub="Priwen",hands="Souv. Handsch. +1",back="Moonbeam Cape",feet="Souveran Schuhs +1"})
	sets.Midcast["Phalanx"].DT = set_combine(sets.Midcast["Phalanx"].SIRD, {})
	sets.Phalanx_Received = {main="Sakpata's Sword",hands="Souv. Handsch. +1",back="Moonbeam Cape",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.Midcast["Reprisal"] = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Sakpata's Leggings"}

	sets.Midcast.Crusade = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Sakpata's Leggings"}

	sets.Midcast["Flash"] = set_combine(sets.Idle, sets.Enmity, sets.Midcast.SIRD, {})
	sets.Midcast.Flash.SIRD = set_combine(sets.Enmity.SIRD, {})
	sets.Midcast.Stun = set_combine(sets.Enmity, {})
	sets.Midcast.Stun.SIRD = set_combine(sets.Enmity.SIRD, {})
	sets.Midcast['Blue Magic'] = set_combine(sets.Enmity, {})
	sets.Midcast['Blue Magic'].SIRD = set_combine(sets.Enmity.SIRD, {})
	sets.Midcast.Cocoon = set_combine(sets.Enmity.SIRD, {})

	sets.Self_Healing = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Sakpata's Leggings"}

	sets.Self_Healing.SIRD = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.Self_Healing.DT = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.Cure_Received = {body="Souveran Cuirass +1",legs="Souv. Diechlings +1"}
	sets.Self_Refresh = {waist="Flume Belt"}

	sets.Cover = {body="Sakpata's Plate"}

	sets.JA = {}
	sets.JA["Invincible"] = set_combine(sets.Enmity,{legs="Sakpata's Cuisses"})
	sets.JA["Holy Circle"] = set_combine(sets.Enmity,{feet="Sakpata's Leggings"})
	sets.JA["Sentinel"] = set_combine(sets.Enmity,{feet="Sakpata's Leggings"})
	sets.JA["Rampart"] = set_combine(sets.Enmity,{})
	sets.JA["Fealty"] = set_combine(sets.Enmity,{body="Sakpata's Plate"})
	sets.JA["Divine Emblem"] = set_combine(sets.Enmity,{feet="Sakpata's Leggings"})
	sets.JA["Cover"] = set_combine(sets.Enmity, {body="Sakpata's Plate"})
	sets.JA["Shield Bash"] = set_combine(sets.Enmity, {hands="Sakpata's Gauntlets"})
	sets.JA["Provoke"] = set_combine(sets.Enmity, {})
	sets.JA["Warcry"] = set_combine(sets.Enmity, {})
	sets.JA["Palisade"] = set_combine(sets.Enmity, {})
	sets.JA["Intervene"] = set_combine(sets.Enmity, {})
	sets.JA["Defender"] = set_combine(sets.Enmity, {})
	sets.JA["Berserk"] = set_combine(sets.Enmity, {})
	sets.JA["Aggressor"] = set_combine(sets.Enmity, {})
	sets.JA["Chivalry"] = {
		head="Nyame Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Rudianos's Mantle",waist="Flume Belt",legs="Nyame Flanchard",feet="Sakpata's Leggings"}

	-- DT JA Sets (equipped when in DT mode)
	sets.JA["Invincible_DT"] = set_combine(sets.Enmity.DT,{legs="Sakpata's Cuisses"})
	sets.JA["Holy Circle_DT"] = set_combine(sets.Enmity.DT,{feet="Sakpata's Leggings"})
	sets.JA["Sentinel_DT"] = set_combine(sets.Enmity.DT,{feet="Sakpata's Leggings"})
	sets.JA["Rampart_DT"] = set_combine(sets.Enmity.DT,{})
	sets.JA["Fealty_DT"] = set_combine(sets.Enmity.DT,{body="Sakpata's Plate"})
	sets.JA["Divine Emblem_DT"] = set_combine(sets.Enmity.DT,{feet="Sakpata's Leggings"})
	sets.JA["Cover_DT"] = set_combine(sets.Enmity.DT, {body="Sakpata's Plate"})
	sets.JA["Chivalry_DT"] = {
		head="Nyame Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Nyame Flanchard",feet="Sakpata's Leggings"}
	sets.JA["Shield Bash_DT"] = set_combine(sets.Enmity.DT, {hands="Sakpata's Gauntlets"})
	sets.JA["Provoke_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Warcry_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Palisade_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Intervene_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Defender_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Berserk_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Aggressor_DT"] = set_combine(sets.Enmity.DT, {})

	sets.WS = {ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Sakpata's Cuisses",feet="Sulev. Leggings +2"}

	sets.WS.ACC = {ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Flamma Dirs +2",feet="Sulev. Leggings +2"}

	sets.WS.DT = {
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.WS.WSD = {}
	sets.WS.CRIT = {}

	sets.WS['Requiescat'] = set_combine(sets.WS, {left_ear="Mache Earring",right_ear="Ishvara Earring"})
	sets.WS['Requiescat'].ACC = set_combine(sets.WS.ACC, {left_ear="Mache Earring",right_ear="Ishvara Earring"})

	sets.WS['Chant du Cygne'] = set_combine(sets.WS, {left_ear="Mache Earring",right_ear="Ishvara Earring"})
	sets.WS['Chant du Cygne'].ACC = set_combine(sets.WS.ACC, {left_ear="Mache Earring",right_ear="Ishvara Earring"})

	sets.WS['Savage Blade'] = set_combine(sets.WS, {left_ear="Mache Earring",right_ear="Ishvara Earring"})
	sets.WS['Savage Blade'].ACC = set_combine(sets.WS.ACC, {left_ear="Mache Earring",right_ear="Ishvara Earring"})

	sets.WS['Flat Blade'] = {ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Flamma Korazin +2",hands="Flam. Manopolas +2",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Flamma Dirs +2",feet="Flam. Gambieras +2"}

	sets.WS['Sanguine Blade'] = {ammo="Coiste Bodhar",
		head="Pixie Hairpin +1",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	sets.WS['Atonement'] = {ammo="Coiste Bodhar",
		head="Souv. Schaller +1",neck="Asperity Necklace",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Souveran Cuirass +1",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Souv. Diechlings +1",feet="Sulev. Leggings +2"}

	-- Custom / Extra WS sets
	sets.WS["Fast Blade"] = {}
	sets.WS["Burning Blade"] = {}
	sets.WS["Red Lotus Blade"] = {}
	sets.WS["Shining Blade"] = {}
	sets.WS["Seraph Blade"] = {}
	sets.WS["Circle Blade"] = {}
	sets.WS["Spirits Within"] = {}
	sets.WS["Swift Blade"] = {}
	sets.WS["Vorpal Blade"] = {}

	sets.MaxTP = {left_ear="Mache Earring",right_ear="Ishvara Earring",}
	sets.AccMaxTP = {left_ear="Mache Earring",right_ear="Ishvara Earring"}

	sets.TreasureHunter = {
		
		body="Sakpata's Plate",
		waist="Flume Belt",
	}

	sets.resting = {
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.Knockback = {}
	sets.MP = {head="Sakpata's Helm",neck="Loricate Torque +1",right_ear="Eabani Earring",waist="Flume Belt",feet="Sakpata's Leggings"}
	sets.passive.AbsorbMP = {head="Sakpata's Helm",right_ear="Eabani Earring",waist="Flume Belt",feet="Sakpata's Leggings",back="Rudianos's Mantle"}
	sets.passive.MP = {head="Sakpata's Helm",neck="Loricate Torque +1",body="Sakpata's Plate",}
	sets.passive.Twilight = {head="Sakpata's Helm", body="Sakpata's Plate"}
	sets.MP_Knockback = {}
	sets.Twilight = {head="Sakpata's Helm", body="Sakpata's Plate"}

	sets.engaged.DW = {}
	sets.engaged.DW.Acc = {}

	sets.engaged.Acc.DDTank = {ammo="Coiste Bodhar",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Mache Earring",right_ear="Ishvara Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Begrudging Ring",
		back="Rudianos's Mantle",waist="Sailfi Belt +1",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.engaged.NoShellTank = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.defense = {}
	sets.defense.Block = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}
		
	sets.defense.PDT = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}
		
	sets.defense.PDT_HP = {main="Sakpata's Sword",sub="Priwen",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Souveran Cuirass +1",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}
	
	sets.defense.PDT_Absorb = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}
		
	sets.defense.MDT = set_combine(sets.Idle.MDT, {})
		
	sets.defense.MDT_HP = {main="Sakpata's Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}

	sets.defense.MEVA = set_combine(sets.Idle.MEVA, {})
		
	sets.defense.MEVA_HP = {main="Malignance Sword",sub="Priwen",
		head="Sakpata's Helm",neck="Loricate Torque +1",left_ear="Thureous Earring",right_ear="Eabani Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Purity Ring",right_ring="Chirich Ring",
		back="Moonbeam Cape",waist="Flume Belt",legs="Sakpata's Cuisses",feet="Sakpata's Leggings"}
		
	sets.defense.PDT_Reraise = set_combine(sets.defense.PDT_HP,{head="Sakpata's Helm",body="Sakpata's Plate"})
	sets.defense.MDT_Reraise = set_combine(sets.defense.MDT_HP,{head="Sakpata's Helm",body="Sakpata's Plate"})

	sets.latent_refresh = {waist="Flume Belt"}
	sets.latent_refresh_grip = {sub="Priwen"}
	sets.latent_regen = {left_ring="Purity Ring",right_ring="Chirich Ring"}
	sets.DayIdle = {}
	sets.NightIdle = {}

	sets.Custom = {}
	sets.buff = {}
	sets.buff.Doom = {}
	sets.buff.Sleep = {neck="Loricate Torque +1"}

end

-------------------------------------------------------------------------------------------------------------------
-- DO NOT EDIT BELOW THIS LINE UNLESS YOU NEED TO MAKE JOB SPECIFIC RULES
-------------------------------------------------------------------------------------------------------------------

buff_time = os.clock()
tank_time = os.clock()
JA_Delay = os.clock()

-- Called when the player's subjob changes.
function sub_job_change_custom(new, old)

end

--Adjust custom precast actions
function pretarget_custom(spell,action)

end

-- Augment basic equipment sets
function precast_custom(spell)
	local equipSet = {}
	if spell.type == 'WeaponSkill' then
		-- Moonshade Earring swap at 3000 TP
		if player.tp >= 3000 then
			if state.OffenseMode.value == 'ACC' and sets.AccMaxTP then
				equipSet = set_combine(equipSet, sets.AccMaxTP)
			elseif sets.MaxTP then
				equipSet = set_combine(equipSet, sets.MaxTP)
			end
		end
		-- Check if DT mode
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'PDT' then
			equipSet = set_combine(equipSet, sets.WS.DT)
		end
	elseif spell.type == 'JobAbility' then
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'PDT' then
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
	if buffactive['Rampart'] and (spell.type == 'WhiteMagic' or spell.type == 'BlueMagic') then
		equipSet = sets.Midcast.Rampart
	end
	if state.OffenseMode.value == 'MEVA' and not spell.name:contains('Cure') then
		equipSet = set_combine(equipSet, sets.MEVA)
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

	if buffactive['Cover'] and gain then
		equipSet = sets.Cover
	end

	if name == "Rampart" and not gain then
		send_command('input /ap Rampart [OFF]')
	elseif name == "Sentinel" and not gain then
		send_command('input /p Sentinel [OFF]')
	elseif name == "Invincible" and not gain then
		send_command('input /p Invincible [OFF]')
	end

	return equipSet
end

--This function is called when a update request the correct equipment set
function choose_set_custom()
	local equipSet = {}
	if buffactive['Cover'] then
		equipSet = sets.Cover
	end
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

--Function is called when a job lua is unloaded
function user_file_unload()
	send_command('unbind !`')
	send_command('unbind ^backspace')
	send_command('unbind @backspace')
	send_command('unbind !backspace')
	send_command('unbind @=')
	send_command('unbind !=')
	send_command('unbind ^delete')
	send_command('unbind !delete')
	send_command('unbind @delete')
	send_command('unbind !f11')
	send_command('unbind @`')
	send_command('unbind ^pause')
	send_command('unbind ^q')
	send_command('unbind !q')
	send_command('unbind @f8')
	send_command('unbind @f10')
	send_command('unbind ^@!`')
	send_command('unbind @f11')
end

--Function used to automate Job Ability use
function check_buff_JA()
	local buff = 'None'
	if os.clock() - buff_time > Buff_Delay then
		local ja_recasts = windower.ffxi.get_ability_recasts()

		if player.sub_job == 'SAM' and player.sub_job_level > 24 then
			if not buffactive['Hasso'] and not buffactive['Seigan'] and ja_recasts[138] == 0 then
				buff = "Hasso"
			end
		end

		if player.sub_job == 'WAR' then
			if not buffactive['Berserk'] and ja_recasts[1] == 0 and player.sub_job_level > 14 then
				buff = "Berserk"
			end
			if not buffactive['Aggressor'] and ja_recasts[4] == 0 and player.sub_job_level > 44 then
				buff = "Aggressor"
			end
			if not buffactive['Warcry'] and ja_recasts[2] == 0 and player.sub_job_level > 34 then
				buff = "Warcry"
			end
		end

		if player.sub_job == 'RUN' then
			if Runes[state.JobMode2.value].Name ~= "None" and player.sub_job_level > 4 then
				if ja_recasts[92] == 0 and buffactive[Runes[state.JobMode2.value].Name] ~= 2 then
					buff = Runes[state.JobMode2.value].Name
					info(Runes[state.JobMode2.value].Description)
				end
			end
		end

		if not buffactive['Majesty'] and ja_recasts[150] == 0 and player.main_job_level > 69 then
			buff = "Majesty"
		end

		if buff ~= 'None' then
			buff_time = os.clock()
		end
	end
	return buff
end

--Function used to automate Spell use
function check_buff_SP()
	local buff = 'None'
	if os.clock() - buff_time > Buff_Delay then
		local sp_recasts = windower.ffxi.get_spell_recasts()
		if not buffactive['Enmity Boost'] and sp_recasts[476] == 0 and player.mp > 18 and player.main_job_level > 87 then
			buff = "Crusade"
		elseif not buffactive['Phalanx'] and sp_recasts[106] == 0 and player.mp > 21 and player.main_job_level > 76 then
			buff = "Phalanx"
		elseif not buffactive['Reprisal'] and sp_recasts[97] == 0 and player.mp > 25 and player.main_job_level > 60 then
			buff = "Reprisal"
		elseif not buffactive['Enlight'] and sp_recasts[274] == 0 and player.mp > 25 and player.main_job_level > 84 then
			buff = "Enlight II"
		end
		if player.sub_job == "BLU" then
			if not buffactive['Defense Boost'] and sp_recasts[547] == 0 and player.mp > 10 and player.sub_job_level > 8 then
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
	local buff = 'None'
	if os.clock() - tank_time > Tank_Delay then
		if (player.status == "Engaged" or windower.ffxi.get_player().target_locked) and state.JobMode.value == "ON" then
			local sp_recasts = windower.ffxi.get_spell_recasts()
			local ja_recasts = windower.ffxi.get_ability_recasts()
			if sp_recasts[112] == 0 and player.mp > 25 and player.main_job_level > 36 then
				buff = "Flash"
			elseif ja_recasts[46] == 0 and state.JobMode.value == "ON" and player.main_job_level > 14 then
				buff = "Shield Bash"
			elseif ja_recasts[159] == 0 and player.mp < 150 and player.tp > 2000 and state.JobMode.value == "ON" and player.main_job_level > 14 then
				buff = "Chivalry"
			elseif sp_recasts[840] == 0 and player.mp > 48 and player.sub_job == "RUN" and player.sub_job_level > 57 then
				buff = "Foil"
			end
		end
	end

	if buff ~= 'None' then
		tank_time = os.clock()
	end
	return buff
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