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
-- HP PRIORITY & STABILITY ENGINE (rebuilt 2026-10-06)
-- HP values below are generated from Windower's item data (res\item_descriptions.lua), keyed by
-- lower-case name. Augment HP (e.g. Ogma's Cape "HP+60") is added automatically from the set.
-- On every equip, each slot gets priority = 1000 + (new item HP - currently worn item HP):
--   slots that GAIN HP are swapped first, slots that LOSE HP are swapped last,
-- so max HP never dips below the target set's value partway through a swap.
-- =================================================================================================
local item_hp = {
	["abnoba kaftan"] = 63,
	["adad amulet"] = 25,
	["adamantite armor"] = 182,
	["adhemar bonnet"] = 41,
	["adhemar bonnet +1"] = 41,
	["adhemar gamashes"] = 11,
	["adhemar jacket"] = 63,
	["adhemar jacket +1"] = 63,
	["adhemar kecks"] = 41,
	["adhemar wrist. +1"] = 22,
	["adhemar wristbands +1"] = 22,
	["agoge mask +4"] = 68,
	["agwu's cap"] = 38,
	["agwu's claymore"] = 150,
	["agwu's gages"] = 38,
	["agwu's pigaches"] = 27,
	["agwu's robe"] = 61,
	["agwu's slops"] = 50,
	["ahosi leggings"] = 18,
	["alabaster earring"] = 100,
	["amalric coif"] = 27,
	["amalric gages"] = 13,
	["amalric nails"] = 4,
	["anch. cyclas +2"] = 118,
	["anch. gaiters +3"] = 36,
	["anchoret's mantle"] = 80,
	["antitail +1"] = 40,
	["argosy breeches"] = 57,
	["argosy sollerets"] = 22,
	["assid. pants +1"] = 43,
	["assim. jubbah +2"] = 103,
	["aya. cosciales +2"] = 45,
	["ayanmo corazza +2"] = 57,
	["balarama grip"] = 50,
	["bastokan ring"] = 3,
	["bathy choker"] = 30,
	["battlecast gaiters"] = 13,
	["befouled crown"] = 36,
	["bendis's hairpin"] = -40,
	["bhikku crown +2"] = 56,
	["bhikku cyclas +2"] = 79,
	["bhikku gaiters +2"] = 33,
	["bhikku gloves +2"] = 45,
	["bhikku hose +2"] = 67,
	["boii cuisses +2"] = 70,
	["boii lorica +2"] = 86,
	["boii mask +2"] = 63,
	["boii mufflers +2"] = 47,
	["buffoon's collar"] = 3,
	["bunzi's gloves"] = 50,
	["bunzi's hat"] = 50,
	["bunzi's pants"] = 61,
	["bunzi's robe"] = 72,
	["bunzi's sabots"] = 38,
	["buremte gloves"] = 19,
	["cab. breeches +1"] = 52,
	["cab. coronet +1"] = 96,
	["cab. gauntlets +1"] = 104,
	["cab. leggings +1"] = 43,
	["cab. surcoat +1"] = 118,
	["calamitous earring"] = 15,
	["carm. scale mail"] = 91,
	["carmine cuisses"] = 50,
	["carmine cuisses +1"] = 50,
	["carmine fin. ga."] = 27,
	["carmine greaves"] = 15,
	["carmine mask"] = 38,
	["carmine mask +1"] = 38,
	["carrier's sash"] = 20,
	["charitoni sling"] = 25,
	["chev. armet +1"] = 125,
	["chev. armet +2"] = 135,
	["chev. armet +3"] = 145,
	["chev. cuirass +2"] = 141,
	["chev. cuirass +3"] = 151,
	["chev. cuisses +2"] = 117,
	["chev. cuisses +3"] = 127,
	["chev. gauntlets +2"] = 54,
	["chev. gauntlets +3"] = 64,
	["chev. sabatons +1"] = 22,
	["chev. sabatons +2"] = 42,
	["chev. sabatons +3"] = 52,
	["chironic doublet"] = 43,
	["chironic gloves"] = 11,
	["chironic hat"] = 25,
	["chironic hose"] = 31,
	["clr. pantaln. +2"] = 24,
	["creed baudrier"] = 40,
	["crusher gauntlets"] = 29,
	["cryptic earring"] = 40,
	["culminus"] = 57,
	["dagon breast."] = 136,
	["dampening tam"] = 36,
	["dark ring"] = -20,
	["doyen pants"] = 43,
	["dread jupon"] = 59,
	["dualism collar +1"] = 60,
	["dynasty mitts"] = 22,
	["ea cuffs"] = 6,
	["ea hat"] = 34,
	["ea pigaches"] = 15,
	["ea slops"] = 61,
	["eabani earring"] = 45,
	["egoist's tathlum"] = 45,
	["eihwaz ring"] = 70,
	["emet harness +1"] = 61,
	["emicho coronet"] = 45,
	["emicho gauntlets"] = 34,
	["emicho hose"] = 50,
	["enforcer's harness"] = 63,
	["enticer's pants"] = 38,
	["eri. leg guards +1"] = 80,
	["eri. leg guards +2"] = 90,
	["eri. leg guards +3"] = 100,
	["erilaz galea"] = 69,
	["erilaz galea +1"] = 91,
	["erilaz galea +2"] = 101,
	["erilaz galea +3"] = 111,
	["erilaz gauntlets"] = 14,
	["erilaz gauntlets +1"] = 29,
	["erilaz gauntlets +2"] = 49,
	["erilaz gauntlets +3"] = 59,
	["erilaz greaves"] = 8,
	["erilaz greaves +1"] = 18,
	["erilaz greaves +2"] = 38,
	["erilaz greaves +3"] = 48,
	["erilaz leg guards"] = 53,
	["erilaz leg guards +1"] = 80,
	["erilaz leg guards +2"] = 90,
	["erilaz leg guards +3"] = 100,
	["erilaz surcoat +1"] = 123,
	["erilaz surcoat +2"] = 133,
	["erilaz surcoat +3"] = 143,
	["erudit. necklace"] = 20,
	["eschan stone"] = 20,
	["eschite cuisses"] = 52,
	["eschite greaves"] = 18,
	["ethereal earring"] = 15,
	["etiolation earring"] = 50,
	["fall. flanchard +4"] = 107,
	["fanatic gloves"] = 22,
	["feast hose"] = 43,
	["flam. gambieras +2"] = 40,
	["flam. manopolas +2"] = 60,
	["flam. zucchetto +2"] = 80,
	["flamma dirs +2"] = 100,
	["flamma korazin +2"] = 140,
	["floral gauntlets"] = 25,
	["forefathers' grip"] = 20,
	["found. breastplate"] = 70,
	["founder's corona"] = 47,
	["founder's greaves"] = 20,
	["founder's hose"] = 54,
	["fu. bandeau +1"] = 36,
	["fu. bandeau +3"] = 56,
	["futhark bandeau"] = 17,
	["futhark bandeau +1"] = 36,
	["futhark bandeau +3"] = 56,
	["futhark boots +1"] = 13,
	["futhark boots +3"] = 33,
	["futhark coat"] = 68,
	["futhark coat +1"] = 99,
	["futhark coat +3"] = 119,
	["futhark mitons +1"] = 25,
	["futhark mitons +3"] = 45,
	["futhark torque +2"] = 60,
	["futhark trousers +1"] = 87,
	["futhark trousers +3"] = 107,
	["gavialis helm"] = 115,
	["gelatinous ring +1"] = 135,
	["gende. caubeen"] = 24,
	["gende. galoshes"] = 22,
	["gendewitha bliaut"] = 37,
	["gleti's boots"] = 57,
	["gleti's breeches"] = 79,
	["gleti's cuirass"] = 91,
	["gleti's gauntlets"] = 68,
	["gleti's mask"] = 68,
	["grape daifuku +1"] = 30,
	["gyve doublet"] = 100,
	["gyve trousers"] = 22,
	["hagondes cuffs"] = 23,
	["halitus helm"] = 88,
	["hammerfists"] = 150,
	["hashi. basmak +2"] = 35,
	["hashi. bazu. +2"] = 45,
	["hashishin kavuk +2"] = 56,
	["hashishin mintan +2"] = 77,
	["hashishin tayt +2"] = 65,
	["hct. mittens +1"] = 10,
	["heimdall's doom"] = 150,
	["herculean boots"] = 9,
	["herculean gloves"] = 20,
	["herculean helm"] = 38,
	["herculean trousers"] = 38,
	["herculean vest"] = 61,
	["hes. cyclas"] = 79,
	["hes. gloves"] = 46,
	["hes. hose +1"] = 96,
	["hippo. socks +1"] = 13,
	["hirudinea earring"] = -5,
	["hiza. haramaki +2"] = 100,
	["hjarrandi breast."] = 228,
	["hjarrandi helm"] = 114,
	["ig. cuirass +4"] = 174,
	["ikenga's clogs"] = 45,
	["ikenga's gloves"] = 57,
	["ikenga's hat"] = 57,
	["ikenga's trousers"] = 68,
	["ikenga's vest"] = 79,
	["iktomi dastanas"] = 27,
	["inq. bead necklace"] = 55,
	["inspirited boots"] = 9,
	["jumalik helm"] = 45,
	["jumalik mail"] = 66,
	["jute boots +1"] = 13,
	["kasiri belt"] = 30,
	["kaykaus bliaut"] = 52,
	["k'ayres ring"] = 70,
	["ken. jinpachi +1"] = 88,
	["ken. samue +1"] = 122,
	["kobo kote"] = 29,
	["kunaji ring"] = 40,
	["kurys gloves"] = 25,
	["kyujutsugi"] = 59,
	["lanun knife"] = 140,
	["leyline gloves"] = 25,
	["lifestream cape"] = 50,
	["lilitu headpiece"] = 36,
	["loyalist sabatons"] = 78,
	["luhlaza charuqs"] = 6,
	["luhlaza shalwar +3"] = 87,
	["lustratio harness"] = 34,
	["lutian cape"] = 50,
	["macabre gaunt. +1"] = 29,
	["malignance chapeau"] = 45,
	["malignance pole"] = 150,
	["medium's sabots"] = 11,
	["meg. chausses +2"] = 35,
	["meg. cuirie +2"] = 40,
	["meg. gloves +2"] = 30,
	["meridian ring"] = 90,
	["merlinic crackows"] = 4,
	["merlinic hood"] = 22,
	["merlinic jubbah"] = 41,
	["merlinic shalwar"] = 29,
	["mg gauntlets +1"] = 22,
	["mg jerkin +1"] = 131,
	["mgm chausses +1"] = 83,
	["mgm ledelsens +1"] = 45,
	["miasmic pants"] = 43,
	["miso ramen"] = 100,
	["miso ramen +1"] = 105,
	["moonbeam cape"] = 250,
	["moonlight ring"] = 110,
	["mpaca's boots"] = 50,
	["mpaca's cap"] = 61,
	["mpaca's doublet"] = 84,
	["mpaca's gloves"] = 61,
	["mpaca's hose"] = 72,
	["mst. gloves +2"] = 28,
	["nahtirah hat"] = 70,
	["nguruve ring"] = 40,
	["nodens gorget"] = 25,
	["nusku shield"] = 22,
	["nyame flanchard"] = 114,
	["nyame gauntlets"] = 91,
	["nyame helm"] = 91,
	["nyame mail"] = 136,
	["nyame sollerets"] = 68,
	["odnowa earring"] = 100,
	["odnowa earring +1"] = 110,
	["odyss. chestplate"] = 66,
	["odyssean greaves"] = 20,
	["odyssean helm"] = 112,
	["onca suit"] = 164,
	["oneiros belt"] = 55,
	["oshosi gloves"] = 29,
	["oshosi leggings"] = 38,
	["oshosi mask"] = 57,
	["oshosi trousers"] = 84,
	["pedagogy staff"] = 120,
	["perdition slops"] = 73,
	["pinga crown"] = 54,
	["pinga mittens"] = 33,
	["pinga pumps"] = 64,
	["pinga tunic"] = 81,
	["pixie hairpin +1"] = -35,
	["plat. mog. belt"] = 300,
	["priwen"] = 30,
	["psycloth lappas"] = 43,
	["pumm. calligae +3"] = 55,
	["pumm. cuisses +3"] = 85,
	["pumm. lorica +4"] = 111,
	["punchinellos"] = 13,
	["ratri cuisses"] = 421,
	["ratri gadlings"] = 399,
	["ratri plate"] = 433,
	["ratri sallet"] = 410,
	["ratri sollerets"] = 387,
	["rawhide gloves"] = 25,
	["rawhide trousers"] = 47,
	["regal gauntlets"] = 205,
	["regal pumps +1"] = 13,
	["reiki cloak"] = 130,
	["rev. leggings +2"] = 72,
	["rev. leggings +3"] = 82,
	["rev. surcoat +2"] = 244,
	["rev. surcoat +3"] = 254,
	["reverence surcoat +2"] = 244,
	["reverence surcoat +3"] = 254,
	["rune. bandeau +1"] = 66,
	["rune. bandeau +2"] = 99,
	["rune. bandeau +3"] = 109,
	["runeist bandeau +1"] = 66,
	["runeist bandeau +2"] = 99,
	["runeist bandeau +3"] = 109,
	["runeist bottes +1"] = 43,
	["runeist bottes +3"] = 74,
	["runeist coat"] = 108,
	["runeist coat +1"] = 139,
	["runeist coat +2"] = 208,
	["runeist coat +3"] = 218,
	["runeist mitons +2"] = 75,
	["runeist mitons +3"] = 85,
	["runeist trousers +3"] = 80,
	["ryuo hakama"] = 50,
	["ryuo somen"] = 41,
	["ryuo sune-ate"] = 18,
	["ryuo tekko"] = 29,
	["sakpata's breastplate"] = 136,
	["sakpata's cuisses"] = 114,
	["sakpata's fists"] = 75,
	["sakpata's gauntlets"] = 91,
	["sakpata's helm"] = 91,
	["sakpata's leggings"] = 68,
	["sakpata's plate"] = 136,
	["sakpata's sword"] = 100,
	["samnuha coat"] = 63,
	["samnuha tights"] = 41,
	["sanctity necklace"] = 35,
	["sao. kote +2"] = 28,
	["sayadio's kaftan"] = 57,
	["scorpion harness"] = 15,
	["sct. braccae +2"] = 25,
	["sct. socks +2"] = 17,
	["shab. cuirass +1"] = 115,
	["shango robe"] = 54,
	["shomonjijoe +1"] = 50,
	["shukuyu sune-ate"] = 18,
	["souv. cuirass +1"] = 66,
	["souv. diechlings +1"] = 57,
	["souv. handsch. +1"] = 134,
	["souv. handschuhs"] = 84,
	["souv. schaller +1"] = 175,
	["souveran cuirass"] = 66,
	["souveran cuirass +1"] = 66,
	["souveran diechlings"] = 57,
	["souveran handschuhs +1"] = 134,
	["souveran schaller"] = 125,
	["souveran schaller +1"] = 175,
	["souveran schuhs"] = 72,
	["souveran schuhs +1"] = 122,
	["squid sushi"] = 30,
	["srivatsa"] = 150,
	["sublime sushi"] = 40,
	["sulev. cuisses +2"] = 50,
	["sulev. gauntlets +2"] = 30,
	["sulev. leggings +2"] = 20,
	["sweller's harness"] = 59,
	["swith cape"] = -20,
	["taeon boots"] = 13,
	["taeon gloves"] = 25,
	["taeon tights"] = 47,
	["tatena. gote"] = 27,
	["tatena. sune."] = 15,
	["tavnazian taco"] = 20,
	["telchine braconi"] = 43,
	["telchine cap"] = 36,
	["telchine chas."] = 54,
	["telchine gloves"] = 52,
	["telchine pigaches"] = 13,
	["thereoid greaves"] = 13,
	["thureous earring"] = 30,
	["trepidity mantle"] = 100,
	["tuisto earring"] = 150,
	["turms cap"] = 79,
	["turms cap +1"] = 94,
	["turms harness"] = 114,
	["turms harness +1"] = 129,
	["turms leggings"] = 61,
	["turms leggings +1"] = 76,
	["turms mittens"] = 59,
	["turms mittens +1"] = 74,
	["twilight cape"] = 25,
	["uk'uxkaj boots"] = 10,
	["uk'uxkaj cap"] = 28,
	["umuthi hat"] = 36,
	["unmoving collar +1"] = 200,
	["utu grip"] = 70,
	["valorous hose"] = 95,
	["valorous mail"] = 61,
	["vanya clogs"] = 13,
	["vitiation sword"] = 120,
	["volte beret"] = 27,
	["volte cap"] = 57,
	["volte hose"] = 57,
	["volte jupon"] = 57,
	["volte sollerets"] = 50,
	["weard mantle"] = 40,
	["witching robe"] = 50,
	["wivre hairpin"] = -20,
	["ynglinga sallet"] = 43,
	["yokaze mantle"] = 50,
	["yorium barbuta"] = 41,
	["zendik robe"] = 57,
}

local slot_alias = { ear1='left_ear', lear='left_ear', ear2='right_ear', rear='right_ear',
	ring1='left_ring', lring='left_ring', ring2='right_ring', rring='right_ring' }

local function hp_of(item)
	if type(item) == 'string' then return item_hp[item:lower()] or 0 end
	if type(item) == 'table' and type(item.name) == 'string' then
		local hp = item_hp[item.name:lower()] or 0
		if type(item.augments) == 'table' then
			for _, a in ipairs(item.augments) do
				if type(a) == 'string' and not a:find('Pet:') then
					for n in a:gmatch('HP%+(%d+)') do hp = hp + tonumber(n) end
				end
			end
		end
		return hp
	end
	return 0
end

-- Wrap global equip(): merge the sets (later ones win, like GearSwap) and attach HP-delta priority.
-- Copies items instead of editing your sets in place.
local raw_equip = equip
function equip(...)
	local merged = {}
	for _, s in ipairs({...}) do
		if type(s) == 'table' then
			for slot, item in pairs(s) do merged[slot] = item end
		end
	end
	local worn = (player and player.equipment) or {}
	for slot, item in pairs(merged) do
		local is_named = type(item) == 'string' or (type(item) == 'table' and type(item.name) == 'string')
		if is_named and item ~= 'empty' then
			local entry = {}
			if type(item) == 'table' then for k, v in pairs(item) do entry[k] = v end else entry.name = item end
			local cur = worn[slot_alias[slot] or slot]
			entry.priority = 1000 + hp_of(item) - hp_of(cur)
			merged[slot] = entry
		end
	end
	raw_equip(merged)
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