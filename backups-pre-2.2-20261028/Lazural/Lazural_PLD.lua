-- Turin

-- Load and initialize the include file.
include('RahvinGS/GearSets-Include')
include('RahvinGS/Rahvin-Engine')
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
-- HP PRIORITY & STABILITY ENGINE (rebuilt 2026-10-06)
-- HP values below are generated from Windower's item data (res\item_descriptions.lua), keyed by
-- lower-case name. Augment HP (e.g. Ogma's Cape "HP+60") is added automatically from the set.
-- On every equip, each slot gets priority = 1000 + (new item HP - currently worn item HP):
--   slots that GAIN HP are swapped first, slots that LOSE HP are swapped last,
-- so max HP never dips below the target set's value partway through a swap.
-- =================================================================================================
local item_hp = {
	["cab. leggings +2"] = 53,
	["cab. gauntlets +2"] = 114,
	["souveran handschuhs"] = 134, -- base 84 + augment HP+50
	["souveran diechlings +1"] = 162, -- base 57 + augment HP+105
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
	["carmine cuisses +1"] = 130, -- HP+80 augment pair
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
	["eschite greaves"] = 98, -- base 18 + augment HP+80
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
	["jumalik mail"] = 116, -- base 66 + augment HP+50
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
	["priwen"] = 80, -- base 30 + augment HP+50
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
	["souv. cuirass +1"] = 171, -- base 66 + augment HP+105
	["souv. diechlings +1"] = 162, -- base 57 + augment HP+105
	["souv. handsch. +1"] = 199, -- base 134 + augment HP+65
	["souv. handschuhs"] = 134, -- base 84 + augment HP+50
	["souv. schaller +1"] = 280, -- base 175 + augment HP+105
	["souveran cuirass"] = 146, -- base 66 + augment HP+80
	["souveran cuirass +1"] = 171, -- base 66 + augment HP+105
	["souveran diechlings"] = 137, -- base 57 + augment HP+80
	["souveran handschuhs +1"] = 199, -- base 134 + augment HP+65
	["souveran schaller"] = 205, -- base 125 + augment HP+80
	["souveran schaller +1"] = 280, -- base 175 + augment HP+105
	["souveran schuhs"] = 152, -- base 72 + augment HP+80
	["souveran schuhs +1"] = 187, -- base 122 + augment HP+65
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

	gear = gear or {}
	-- TODO Ambuscade: gear.fastcast_jse_back = {name="Rudianos's Mantle",augments={'INT+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Fast Cast"+10',}, priority=0}
	gear.fastcast_jse_back = "Reiki Cloak" -- stand-in: HP+130 Enmity+6 MDT-8%
	-- TODO Ambuscade: gear.enmity_jse_back = {name="Rudianos's Mantle",augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10',}, priority=80}
	gear.enmity_jse_back = "Reiki Cloak" -- stand-in: HP+130 Enmity+6 MDT-8%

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
		body="Sakpata's Plate",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Chev. Cuisses +2",feet="Souveran Schuhs +1"}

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
		back="Moonbeam Cape",waist="Flume Belt +1",legs="Chev. Cuisses +2",feet="Souveran Schuhs +1"}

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
		body="Souv. Cuirass +1",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Souv. Diechlings +1",feet="Eschite Greaves"}

	sets.Enmity.SIRD = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Founder's Hose",feet="Odyssean Greaves"}

	sets.Enmity.DT = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Souv. Cuirass +1",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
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

	-- Base SIRD + Enmity set: gear SIRD 95 + merits 10 = 105% (cap 102). Values checked against Windower item data
	sets.Midcast.SIRD = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Chev. Cuirass +2",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back=gear.enmity_jse_back,waist="Creed Baudrier",legs="Founder's Hose",feet="Odyssean Greaves"}

	-- Default midcast when in DT/HP mode: uses full SIRD + Enmity + HP anchor
	sets.Midcast.DT = set_combine(sets.Midcast.SIRD, {})

	-- SIRD: gear 95 + merits 10 = 105% (cap 102). Unmoving Collar +1 HP anchor
	sets.Midcast.Cure = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Chev. Earring +1",
		body="Chev. Cuirass +2",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Audumbla Sash",legs="Founder's Hose",feet="Odyssean Greaves"}

	sets.Midcast.Cure.SIRD = set_combine(sets.Midcast.Cure, {})

	sets.Midcast.Cure.DT = set_combine(sets.Midcast.Cure.SIRD, {})

	sets.Midcast.Enhancing = {ammo="Staunch Tathlum",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Knightly Earring",right_ear="Tuisto Earring",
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
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Knightly Earring",right_ear="Tuisto Earring",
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
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Knightly Earring",right_ear="Tuisto Earring",
		body="Souv. Cuirass +1",hands="Macabre Gaunt. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Audumbla Sash",legs="Souv. Diechlings +1",feet="Odyssean Greaves"}

	sets.Self_Healing.SIRD = set_combine(sets.Self_Healing, {})

	sets.Self_Healing.DT = set_combine(sets.Self_Healing, {})

	sets.Cure_Received = {body="Souv. Cuirass +1",legs="Souv. Diechlings +1"}
	sets.Protect_Shell_Received = {}
	sets.Regen_Received = {}
	sets.Refresh_Received = {}
	sets.Waltz_Received = {}
	sets.Self_Refresh = {waist="Gishdubar Sash"}

	sets.Cover = {body="Cab. Surcoat +1"}

	sets.JA = {}
	sets.JA["Invincible"] = set_combine(sets.Enmity,{legs="Cab. Breeches +1"})
	sets.JA["Holy Circle"] = set_combine(sets.Enmity,{feet="Rev. Leggings +2"})
	sets.JA["Sentinel"] = set_combine(sets.Enmity,{feet="Cab. Leggings +2"})
	sets.JA["Rampart"] = set_combine(sets.Enmity,{head="Cab. Coronet +1"})
	sets.JA["Fealty"] = set_combine(sets.Enmity,{body="Cab. Surcoat +1"})
	sets.JA["Divine Emblem"] = set_combine(sets.Enmity,{feet="Chev. Sabatons +2"})
	sets.JA["Cover"] = set_combine(sets.Enmity, {body="Cab. Surcoat +1"})
	sets.JA["Shield Bash"] = set_combine(sets.Enmity, {hands="Cab. Gauntlets +2"})
	sets.JA["Provoke"] = set_combine(sets.Enmity, {})
	sets.JA["Warcry"] = set_combine(sets.Enmity, {})
	sets.JA["Palisade"] = set_combine(sets.Enmity, {})
	sets.JA["Intervene"] = set_combine(sets.Enmity, {})
	sets.JA["Defender"] = set_combine(sets.Enmity, {})
	sets.JA["Berserk"] = set_combine(sets.Enmity, {})
	sets.JA["Aggressor"] = set_combine(sets.Enmity, {})
	sets.JA["Chivalry"] = {ammo="Paeapua",
		head="Nyame Helm",neck="Unmoving Collar +1",left_ear="Nourish. Earring",right_ear="Nourish. Earring +1",
		body="Rev. Surcoat +2",hands="Cab. Gauntlets +2",left_ring="Stikini Ring",right_ring="Rufescent Ring",
		back=gear.enmity_jse_back,waist="Luminary Sash",legs="Nyame Flanchard",feet="Carmine Greaves"}

	-- DT JA Sets (equipped when in DT mode)
	sets.JA["Invincible_DT"] = set_combine(sets.Enmity.DT,{legs="Cab. Breeches +1"})
	sets.JA["Holy Circle_DT"] = set_combine(sets.Enmity.DT,{feet="Rev. Leggings +2"})
	sets.JA["Sentinel_DT"] = set_combine(sets.Enmity.DT,{feet="Cab. Leggings +2"})
	sets.JA["Rampart_DT"] = set_combine(sets.Enmity.DT,{head="Cab. Coronet +1"})
	sets.JA["Fealty_DT"] = set_combine(sets.Enmity.DT,{body="Cab. Surcoat +1"})
	sets.JA["Divine Emblem_DT"] = set_combine(sets.Enmity.DT,{feet="Chev. Sabatons +2"})
	sets.JA["Cover_DT"] = set_combine(sets.Enmity.DT, {body="Cab. Surcoat +1"})
	sets.JA["Chivalry_DT"] = {ammo="Paeapua",
		head="Nyame Helm",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Rev. Surcoat +2",hands="Cab. Gauntlets +2",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
		back="Moonbeam Cape",waist="Luminary Sash",legs="Nyame Flanchard",feet="Carmine Greaves"}
	sets.JA["Shield Bash_DT"] = set_combine(sets.Enmity.DT, {hands="Cab. Gauntlets +2"})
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
		body="Flamma Korazin +2",hands="Flam. Manopolas +2",left_ring="Murky Ring",right_ring="Stikini Ring",
		back="Ground. Mantle +1",waist="Olseni Belt",legs="Flamma Dirs +2",feet="Flam. Gambieras +2"}

	sets.WS['Sanguine Blade'] = {ammo="Ghastly Tathlum +1",
		head="Pixie Hairpin +1",neck="Fotia Gorget",left_ear="Friomisi Earring",right_ear="Crematio Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",left_ring="Archon Ring",right_ring="Metamor. Ring +1",
		back="Toro Cape",waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	-- Max HP (+1,924 HP) & Max Enmity (+83 Enmity) Atonement set: zero HP drop guaranteed
	sets.WS['Atonement'] = {ammo="Paeapua",
		head="Souv. Schaller +1",neck="Unmoving Collar +1",left_ear="Odnowa Earring +1",right_ear="Tuisto Earring",
		body="Souv. Cuirass +1",hands="Souv. Handsch. +1",left_ring="Gelatinous Ring +1",right_ring="Moonlight Ring",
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
		body="Jumalik Mail",hands="Souv. Handsch. +1",left_ring="Murky Ring",right_ring="Dark Ring",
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
