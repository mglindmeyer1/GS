-- Turin

-- Load and initialize the include file.
include('Mirdain-Include')
include('Lazural-Items')

-- Use "gs c food" to use the specified food item 
Food = "Miso Ramen"

-- 'TP','ACC','DT' are standard Default modes.  You may add more and assigne equipsets for them ( Idle.X and OffenseMode.X )
state.OffenseMode:options('TP','ACC','DT','HP','MEVA') -- ACC effects WS and TP modes
state.Kiting = M(false, 'Kiting')

--Enable JobMode for UI - Once locked-on and auto buff enabled it will do enmity actions
UI_Name = 'Auto Tank'
UI_Name2 = 'Runes'

Buff_Delay = 2 -- Used this to slow down auto buffing
Tank_Delay = 1 -- delays between tanking actions (only used when auto-buffing enabled and target locked on)

--Modes for specific to Paladin.  These are defined below in "Weapons".
state.WeaponMode:options('SakpataAegis','SakpataPriwen','SakpataOchain','MagAegis','MagPriwen','NaeglingBlurred','None')
state.WeaponMode:set('SakpataAegis')

-- Function used to change pallets based off sub job and modes
function Macro_Sub_Job()
	local macro = 1
	if player.sub_job == 'NIN' then
		macro = 1
	elseif player.sub_job == 'RUN' then
		macro = 1
	elseif player.sub_job == 'RDM' then
		macro = 1
	elseif player.sub_job == 'BLU' then
		macro = 1
		send_command('wait 2;aset set tank')
	elseif player.sub_job == 'DNC' then
		macro = 1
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
LockStylePallet = "33"
MacroBook = "10"
MacroSet = Macro_Sub_Job()

--Command to Lock Style and Set the correct macros
jobsetup (LockStylePallet,MacroBook,MacroSet)

-- =================================================================================================
-- HP PRIORITY & STABILITY ENGINE
-- Automatically assigns priority = Max HP to every piece equipped so GearSwap always equips
-- high-HP pieces first, eliminating mid-packet and mid-swap HP dips.
-- =================================================================================================
local item_hp = {
	-- Head
	["Souv. Schaller +1"] = 280,
	["Souv. Schaller"] = 250,
	["Chev. Armet +3"] = 125,
	["Chev. Armet +2"] = 115,
	["Chev. Armet +1"] = 105,
	["Sakpata's Helm"] = 91,
	["Nyame Helm"] = 91,
	["Cab. Coronet +1"] = 96,
	["Flam. Zucchetto +2"] = 56,
	["Jumalik Helm"] = 45,
	["Ynglinga Sallet"] = 45,
	["Carmine Mask"] = 38,

	-- Body
	["Souveran Cuirass +1"] = 191,
	["Chev. Cuirass +3"] = 146,
	["Chev. Cuirass +2"] = 136,
	["Sakpata's Plate"] = 136,
	["Sakpata's Breastplate"] = 136,
	["Nyame Mail"] = 136,
	["Cab. Surcoat +1"] = 118,
	["Jumalik Mail"] = 116,
	["Dagon Breast."] = 95,
	["Rev. Surcoat +3"] = 85,
	["Reverence Surcoat +3"] = 85,
	["Flamma Korazin +2"] = 75,
	["Shab. Cuirass +1"] = 75,
	["Rev. Surcoat +2"] = 65,
	["Reverence Surcoat +2"] = 65,
	["Volte Jupon"] = 45,

	-- Hands
	["Souv. Handsch. +1"] = 239,
	["Souveran Handschuhs +1"] = 239,
	["Cab. Gauntlets +1"] = 104,
	["Chev. Gauntlets +3"] = 101,
	["Chev. Gauntlets +2"] = 91,
	["Sakpata's Gauntlets"] = 91,
	["Nyame Gauntlets"] = 91,
	["Flam. Manopolas +2"] = 45,
	["Macabre Gaunt. +1"] = 38,
	["Leyline Gloves"] = 25,

	-- Legs
	["Souv. Diechlings +1"] = 162,
	["Chev. Cuisses +3"] = 124,
	["Chev. Cuisses +2"] = 114,
	["Sakpata's Cuisses"] = 114,
	["Nyame Flanchard"] = 114,
	["Sulev. Cuisses +2"] = 85,
	["Flamma Dirs +2"] = 55,
	["Founder's Hose"] = 54,
	["Cab. Breeches +1"] = 52,
	["Carmine Cuisses +1"] = 50,

	-- Feet
	["Souveran Schuhs +1"] = 227,
	["Souveran Schuhs +1"] = 227,
	["Eschite Greaves"] = 98,
	["Chev. Sabatons +3"] = 87,
	["Chev. Sabatons +2"] = 77,
	["Chev. Sabatons +1"] = 67,
	["Sakpata's Leggings"] = 68,
	["Nyame Sollerets"] = 68,
	["Rev. Leggings +3"] = 68,
	["Rev. Leggings +2"] = 58,
	["Carmine Greaves"] = 50,
	["Flam. Gambieras +2"] = 45,
	["Cab. Leggings +1"] = 43,
	["Sulev. Leggings +2"] = 35,
	["Odyssean Greaves"] = 20,

	-- Neck
	["Unmoving Collar +1"] = 200,
	["Unmoving Collar"] = 150,
	["Moonbeam Necklace"] = 100,

	-- Earrings
	["Tuisto Earring"] = 150,
	["Odnowa Earring +1"] = 110,
	["Odnowa Earring"] = 100,
	["Etiolation Earring"] = 50,
	["Chev. Earring"] = 30,

	-- Rings
	["Gelatinous Ring +1"] = 135,
	["Gelatinous Ring"] = 120,
	["Moonlight Ring"] = 110,
	["Meridian Ring"] = 90,
	["Eihwaz Ring"] = 70,

	-- Back
	["Moonbeam Cape"] = 250,
	["Rudianos's Mantle"] = 80,
	["Weard Mantle"] = 40,

	-- Waist
	["Plat. Mog. Belt"] = 100,
	["Creed Baudrier"] = 40,

	-- Shields
	["Sacro Bulwark"] = 150,
	["Srivatsa"] = 150,
	["Priwen"] = 80,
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

	gear = gear or {}
	gear.fastcast_jse_back = {name="Rudianos's Mantle",augments={'INT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Fast Cast"+10',}, priority=0}
	gear.enmity_jse_back = {name="Rudianos's Mantle",augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10',}, priority=80}

	sets.Weapons = {}
	sets.Weapons['SakpataAegis'] = {main="Sakpata's Sword",sub="Aegis"}
	sets.Weapons['SakpataPriwen'] = {main="Sakpata's Sword",sub="Priwen"}
	sets.Weapons['SakpataOchain'] = {main="Sakpata's Sword",sub="Ochain"}
	sets.Weapons['MagAegis'] = {main="Malignance Sword",sub="Aegis"}
	sets.Weapons['MagPriwen'] = {main="Malignance Sword",sub="Priwen"}
	sets.Weapons['NaeglingBlurred'] = {main="Naegling",sub="Blurred Shield +1"}
	sets.Weapons['None'] = {}

	--Default Shield
	sets.Weapons.Shield = {}

	-- Baseline Idle Set (High-HP anchored, Carmine Cuisses +1 for instant movement)
	sets.Idle = {ammo="Staunch Tathlum",
		head="Sakpata's Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Souveran Schuhs +1"}

	sets.Idle.TP = set_combine(sets.Idle, {})
	sets.Idle.ACC = set_combine(sets.Idle, {})
	sets.Idle.DT = {ammo="Staunch Tathlum",
		head="Sakpata's Helm",neck="Warder's Charm +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Sakpata's Breastplate",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Souveran Schuhs +1"}

	sets.Idle.HP = {ammo="Staunch Tathlum",
		head="Chev. Armet +2",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Carmine Cuisses +1",feet="Chev. Sabatons +2"}
	sets.Idle.PDT = sets.Idle.HP

	sets.Idle.MEVA = {ammo="Staunch Tathlum",
		head="Nyame Helm",neck="Warder's Charm +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.fastcast_jse_back,waist="Carrier's Sash",legs="Carmine Cuisses +1",feet="Nyame Sollerets"}
	sets.Movement = {
		legs="Carmine Cuisses +1",
	}

	sets.Cursna_Received = {
		neck="Nicander's Necklace",
		left_ring={ name="Eshmun's Ring", bag="wardrobe1", priority=2},
		right_ring={ name="Eshmun's Ring", bag="wardrobe2", priority=1},
		waist="Gishdubar Sash",
	}

	sets.Subtle_Blow = {
		body="Dagon Breast.",
		feet="Sakpata's Leggings",
		hands="Sakpata's Gauntlets",
		right_ring="Niqmaddu Ring",
	}

	sets.OffenseMode = {ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Cessance Earring",right_ear="Brutal Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Petrov Ring",right_ring="Moonlight Ring",
		back="Rudianos's Mantle",waist="Kentarch Belt",legs="Sulev. Cuisses +2",feet="Flam. Gambieras +2"}

	sets.OffenseMode.TP = set_combine(sets.OffenseMode, {})

	sets.OffenseMode.ACC = {ammo="Hasty Pinion +1",
		head="Flam. Zucchetto +2",neck="Combatant's Torque",left_ear="Mache Earring +1",right_ear="Telos Earring",
		body=gear.valorous_wsd_body,hands="Sakpata's Gauntlets",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back="Ground. Mantle +1",waist="Tempus Fugit",legs="Carmine Cuisses +1",feet="Sulev. Leggings +2"}

	sets.OffenseMode.DT = {ammo="Staunch Tathlum",
		head="Sakpata's Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.OffenseMode.HP = {ammo="Staunch Tathlum",
		head="Chev. Armet +2",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Souv. Handsch. +1",left_ring="Moonlight Ring",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Chev. Cuisses +2",feet="Chev. Sabatons +2"}
	sets.OffenseMode.PDT = sets.OffenseMode.HP

	sets.OffenseMode.PDL = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.MEVA = set_combine(sets.Idle.MEVA, {})
	sets.OffenseMode.AoE = set_combine(sets.OffenseMode, {})
	sets.OffenseMode.SB = set_combine(sets.OffenseMode, sets.Subtle_Blow)

	sets.DualWield = {}

	sets.Enmity = {ammo="Paeapua",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Souveran Cuirass +1",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Eschite Greaves"}

	sets.Enmity.SIRD = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Founder's Hose",feet="Odyssean Greaves"}

	sets.Enmity.DT = {ammo="Staunch Tathlum",
		head="Souveran Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Souveran Cuirass +1",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Eschite Greaves"}

	sets.Precast = {}

	sets.Precast.FastCast = {ammo="Impatiens",
		head="Chev. Armet +2",neck="Voltsurge Torque",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Kishar Ring",
		back="Moonbeam Cape",waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.Precast.FastCast.DT = {ammo="Impatiens",
		head="Souv. Schaller +1",neck="Voltsurge Torque",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.Precast.FastCast['Enhancing Magic'] = set_combine(sets.Precast.FastCast, {waist="Siegel Sash"})
	sets.Precast.FastCast['Enhancing Magic'].DT = set_combine(sets.Precast.FastCast.DT, {waist="Siegel Sash"})
	sets.Precast.Cure = set_combine(sets.Precast.FastCast.DT, {
		neck="Unmoving Collar +1",
		left_ear="Odnowa Earring +1",
		right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",
	})
	sets.Precast.QuickMagic = {}
	sets.Precast.BlueMagic = {}

	sets.Midcast = {ammo="Hasty Pinion +1",
		head="Chev. Armet +2",neck="Voltsurge Torque",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Kishar Ring",
		back=gear.fastcast_jse_back,waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	-- Base SIRD + Enmity set: 92% SIRD from gear (102% capped with 5/5 merits), +54 Enmity, +1,353 HP
	sets.Midcast.SIRD = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Founder's Hose",feet="Odyssean Greaves"}

	-- Default midcast when in DT/HP mode: uses full SIRD + Enmity + HP anchor
	sets.Midcast.DT = set_combine(sets.Midcast.SIRD, {})

	-- 102% SIRD Capped (with 5/5 merits), +200 HP Unmoving Collar +1 anchor (zero HP drop)
	sets.Midcast.Cure = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Jumalik Mail",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Audumbla Sash",legs="Founder's Hose",feet="Odyssean Greaves"}

	sets.Midcast.Cure.SIRD = set_combine(sets.Midcast.Cure, {})

	sets.Midcast.Cure.DT = set_combine(sets.Midcast.Cure.SIRD, {})

	sets.Midcast.Enhancing = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Creed Baudrier",legs="Carmine Cuisses +1",feet="Odyssean Greaves"}

	sets.Midcast.Enhancing.SIRD = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Audumbla Sash",legs="Founder's Hose",feet="Odyssean Greaves"}

	sets.Midcast.Divine = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.Enfeebling = {}

	sets.Midcast["Stoneskin"] = set_combine(sets.Midcast.Enhancing, {waist="Siegel Sash"})
	sets.Midcast.Protect = set_combine(sets.Midcast.Enhancing, {right_ring="Sheltered Ring"})
	sets.Midcast.Shell = set_combine(sets.Midcast.Enhancing, {right_ring="Sheltered Ring"})

	-- High-HP Anchored Phalanx sets: maintains max Phalanx potency (+18~20) without dropping HP
	sets.Midcast["Phalanx"] = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Weard Mantle",waist="Creed Baudrier",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.Midcast["Phalanx"].SIRD = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Weard Mantle",waist="Audumbla Sash",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.Midcast["Phalanx"].DT = set_combine(sets.Midcast["Phalanx"], {})
	sets.Phalanx_Received = {hands="Souv. Handsch. +1",back="Weard Mantle",legs="Sakpata's Cuisses",feet="Souveran Schuhs +1"}

	sets.Midcast["Reprisal"] = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast["Reprisal"].DT = set_combine(sets.Midcast.SIRD, {})

	sets.Midcast.Crusade = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.Crusade.DT = set_combine(sets.Midcast.SIRD, {})

	sets.Midcast["Flash"] = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.Flash.SIRD = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast["Flash"].DT = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.Stun = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.Stun.SIRD = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast["Stun"] = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast["Foil"] = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast["Foil"].DT = set_combine(sets.Midcast.SIRD, {})

	-- Blue Magic sets mapped for Mirdain-Include
	sets.Midcast.BlueMagic = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.BlueMagic.Enmity = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.BlueMagic.Skill = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.BlueMagic.Healing = set_combine(sets.Midcast.Cure.SIRD, {})
	sets.Midcast['Blue Magic'] = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast['Blue Magic'].SIRD = set_combine(sets.Midcast.SIRD, {})
	sets.Midcast.Cocoon = set_combine(sets.Midcast.SIRD, {})

	sets.Self_Healing = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Souveran Cuirass +1",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Audumbla Sash",legs="Souv. Diechlings +1",feet="Odyssean Greaves"}

	sets.Self_Healing.SIRD = set_combine(sets.Self_Healing, {})

	sets.Self_Healing.DT = set_combine(sets.Self_Healing, {})

	sets.Cure_Received = {body="Souveran Cuirass +1",legs="Souv. Diechlings +1"}
	sets.Self_Refresh = {waist="Gishdubar Sash"}

	sets.Cover = {body="Cab. Surcoat +1"}

	sets.JA = {}
	sets.JA["Invincible"] = set_combine(sets.Enmity,{legs="Cab. Breeches +1"})
	sets.JA["Holy Circle"] = set_combine(sets.Enmity,{feet="Rev. Leggings +2"})
	sets.JA["Sentinel"] = set_combine(sets.Enmity,{feet="Cab. Leggings +1"})
	sets.JA["Rampart"] = set_combine(sets.Enmity,{})
	sets.JA["Fealty"] = set_combine(sets.Enmity,{body="Cab. Surcoat +1"})
	sets.JA["Divine Emblem"] = set_combine(sets.Enmity,{feet="Chev. Sabatons +1"})
	sets.JA["Cover"] = set_combine(sets.Enmity, {body="Cab. Surcoat +1"})
	sets.JA["Shield Bash"] = set_combine(sets.Enmity, {hands="Cab. Gauntlets +1"})
	sets.JA["Provoke"] = set_combine(sets.Enmity, {})
	sets.JA["Warcry"] = set_combine(sets.Enmity, {})
	sets.JA["Palisade"] = set_combine(sets.Enmity, {})
	sets.JA["Intervene"] = set_combine(sets.Enmity, {})
	sets.JA["Defender"] = set_combine(sets.Enmity, {})
	sets.JA["Berserk"] = set_combine(sets.Enmity, {})
	sets.JA["Aggressor"] = set_combine(sets.Enmity, {})
	sets.JA["Chivalry"] = {ammo="Paeapua",
		head="Nyame Helm",neck="Unmoving Collar +1",left_ear="Nourish. Earring",right_ear="Nourish. Earring +1",
		body="Rev. Surcoat +2",hands="Cab. Gauntlets +1",left_ring="Stikini Ring",right_ring="Rufescent Ring",
		back=gear.enmity_jse_back,waist="Luminary Sash",legs="Nyame Flanchard",feet="Carmine Greaves"}

	-- DT JA Sets (equipped when in DT mode)
	sets.JA["Invincible_DT"] = set_combine(sets.Enmity.DT,{legs="Cab. Breeches +1"})
	sets.JA["Holy Circle_DT"] = set_combine(sets.Enmity.DT,{feet="Rev. Leggings +2"})
	sets.JA["Sentinel_DT"] = set_combine(sets.Enmity.DT,{feet="Cab. Leggings +1"})
	sets.JA["Rampart_DT"] = set_combine(sets.Enmity.DT,{})
	sets.JA["Fealty_DT"] = set_combine(sets.Enmity.DT,{body="Cab. Surcoat +1"})
	sets.JA["Divine Emblem_DT"] = set_combine(sets.Enmity.DT,{feet="Chev. Sabatons +1"})
	sets.JA["Cover_DT"] = set_combine(sets.Enmity.DT, {body="Cab. Surcoat +1"})
	sets.JA["Chivalry_DT"] = {ammo="Paeapua",
		head="Nyame Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",hands="Cab. Gauntlets +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Luminary Sash",legs="Nyame Flanchard",feet="Carmine Greaves"}
	sets.JA["Shield Bash_DT"] = set_combine(sets.Enmity.DT, {hands="Cab. Gauntlets +1"})
	sets.JA["Provoke_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Warcry_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Palisade_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Intervene_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Defender_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Berserk_DT"] = set_combine(sets.Enmity.DT, {})
	sets.JA["Aggressor_DT"] = set_combine(sets.Enmity.DT, {})

	sets.WS = {ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",neck="Asperity Necklace",left_ear="Cessance Earring",right_ear="Brutal Earring",
		body="Sakpata's Plate",hands="Sakpata's Gauntlets",left_ring="Apate Ring",right_ring="Rufescent Ring",
		back="Bleating Mantle",waist="Fotia Belt",legs="Sakpata's Cuisses",feet="Sulev. Leggings +2"}

	sets.WS.ACC = {ammo="Hasty Pinion +1",
		head="Ynglinga Sallet",neck="Combatant's Torque",left_ear="Mache Earring +1",right_ear="Telos Earring",
		body=gear.valorous_wsd_body,hands="Sakpata's Gauntlets",left_ring="Ramuh Ring +1",right_ring="Ramuh Ring +1",
		back="Ground. Mantle +1",waist="Olseni Belt",legs="Carmine Cuisses +1",feet="Sulev. Leggings +2"}

	sets.WS.DT = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Loricate Torque +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}

	sets.WS.WSD = {}
	sets.WS.CRIT = {}

	sets.WS['Requiescat'] = set_combine(sets.WS, {left_ear="Brutal Earring",right_ear="Moonshade Earring"})
	sets.WS['Requiescat'].ACC = set_combine(sets.WS.ACC, {left_ear="Mache Earring +1",right_ear="Moonshade Earring"})

	sets.WS['Chant du Cygne'] = set_combine(sets.WS, {left_ear="Brutal Earring",right_ear="Moonshade Earring"})
	sets.WS['Chant du Cygne'].ACC = set_combine(sets.WS.ACC, {left_ear="Mache Earring",right_ear="Moonshade Earring"})

	sets.WS['Savage Blade'] = set_combine(sets.WS, {left_ear="Thrud Earring",right_ear="Moonshade Earring"})
	sets.WS['Savage Blade'].ACC = set_combine(sets.WS.ACC, {left_ear="Mache Earring +1",right_ear="Telos Earring"})

	sets.WS['Flat Blade'] = {ammo="Aurgelmir Orb",
		head="Flam. Zucchetto +2",neck="Erra Pendant",left_ear="Gwati Earring",right_ear="Digni. Earring",
		body="Flamma Korazin +2",hands="Flam. Manopolas +2",left_ring="Defending Ring",right_ring="Stikini Ring",
		back="Ground. Mantle +1",waist="Olseni Belt",legs="Flamma Dirs +2",feet="Flam. Gambieras +2"}

	sets.WS['Sanguine Blade'] = {ammo="Ghastly Tathlum +1",
		head="Pixie Hairpin +1",neck="Fotia Gorget",left_ear="Friomisi Earring",right_ear="Crematio Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Archon Ring",right_ring="Metamor. Ring +1",
		back="Toro Cape",waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	-- Max HP (+1,924 HP) & Max Enmity (+83 Enmity) Atonement set: zero HP drop guaranteed
	sets.WS['Atonement'] = {ammo="Paeapua",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Souveran Cuirass +1",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Souveran Schuhs +1"}
	sets.WS['Atonement'].DT = sets.WS['Atonement']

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

	sets.MaxTP = {left_ear="Cessance Earring",right_ear="Brutal Earring",}
	sets.AccMaxTP = {left_ear="Mache Earring +1",right_ear="Telos Earring"}

	sets.TreasureHunter = {
		ammo="Per. Lucky Egg",
		body="Volte Jupon",
		waist="Chaac Belt",
	}

	sets.resting = {ammo="Homiliary",
		head="Jumalik Helm",neck="Coatl Gorget +1",left_ear="Etiolation Earring",right_ear="Ethereal Earring",
		body="Jumalik Mail",hands="Souv. Handsch. +1",left_ring="Defending Ring",right_ring="Dark Ring",
		back="Moonbeam Cape",waist="Fucho-no-Obi",legs="Sulev. Cuisses +2",feet="Souveran Schuhs +1"}

	sets.Custom = {}
	sets.buff = {}
	sets.buff.Doom = {}
	sets.buff.Sleep = {neck="Vim Torque +1"}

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
	if spell.action_type == 'Magic' then
		if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT' then
			if spell.skill == 'Enhancing Magic' and sets.Precast.FastCast['Enhancing Magic'].DT then
				equipSet = sets.Precast.FastCast['Enhancing Magic'].DT
			elseif sets.Precast.FastCast.DT then
				equipSet = sets.Precast.FastCast.DT
			end
		end
	elseif spell.type == 'WeaponSkill' then
		-- Moonshade Earring swap at 3000 TP
		if player.tp >= 3000 then
			if state.OffenseMode.value == 'ACC' and sets.AccMaxTP then
				equipSet = set_combine(equipSet, sets.AccMaxTP)
			elseif sets.MaxTP then
				equipSet = set_combine(equipSet, sets.MaxTP)
			end
		end
		-- Check if DT mode (Atonement is already built for max HP & enmity)
		if (state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT') and spell.english ~= 'Atonement' then
			equipSet = set_combine(equipSet, sets.WS.DT)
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
	if state.OffenseMode.value == 'DT' or state.OffenseMode.value == 'HP' or state.OffenseMode.value == 'PDT' then
		if spell.name:contains('Cure') and sets.Midcast.Cure.DT then
			equipSet = sets.Midcast.Cure.DT
		elseif sets.Midcast[spell.english] and sets.Midcast[spell.english].DT then
			equipSet = sets.Midcast[spell.english].DT
		elseif sets.Midcast.DT then
			equipSet = sets.Midcast.DT
		end
	end
	if buffactive['Rampart'] and (spell.type == 'WhiteMagic' or spell.type == 'BlueMagic') then
		equipSet = set_combine(equipSet, sets.Midcast.Rampart)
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
	if state.Kiting.value then
		equipSet = set_combine(equipSet, sets.Movement)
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
	if command == 'toggle kiting' or command == 'kiting' then
		state.Kiting:toggle()
		windower.add_to_chat(122, '[Kiting Mode] ' .. (state.Kiting.value and 'ON (Movement Speed Locked)' or 'OFF (Standard)'))
		equip_set_command()
	end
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
