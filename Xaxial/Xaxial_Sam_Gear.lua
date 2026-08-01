-- Setup vars that are user-dependent.
function user_setup()
    state.OffenseMode:options('Normal','Hybrid','HybridAcc')
    state.HybridMode:options('Normal')
    state.WeaponskillMode:options('Normal','Hybrid')
    state.RangedMode:options('Normal')
    state.PhysicalDefenseMode:options('PDT')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal','PDT')
	state.Weapons:options('None','Masamune','Amanomurakumo','Norifusa','ShiningOne')

    state.ExtraMeleeMode = M{['description']='Extra Melee Mode', 'None','STPMax'}

    -- Additional local binds
--    send_command('bind ^` input /ja "Hasso" <me>')
--    send_command('bind !` input /ja "Seigan" <me>')
--	send_command('bind !backspace input /ja "Third Eye" <me>')
	send_command('bind ^` gs c cycle Weapons')
	send_command('bind ^f7 gs c cycleback Weapons')	
	send_command('bind @` gs c cycle AutoShadowMode')	
	send_command('bind ` gs c cycle ExtraMeleeMode')	
	send_command('bind !` gs c cycle Stance')
--	send_command('bind !` gs c cycle SkillchainMode')
--	send_command('bind !r gs c weapons ProcWeapon;gs c set WeaponskillMode Proc;gs c update')
--	send_command('bind ^r gs c weapons Default;gs c set WeaponskillMode Normal;gs c update')
--	send_command('bind ^q gs c weapons Bow;gs c update')

    select_default_macro_book()
	set_lockstyle()

end

-- Define sets and vars used by this job file.
function init_gear_sets()

	-- Weapons sets

	sets.weapons.Amanomurakumo = {main="Amanomurakumo",sub="Utu Grip"}
	sets.weapons.Norifusa = {main="Norifusa +1",sub="Utu Grip"}
	sets.weapons.Masamune = {main="Masamune",sub="Utu Grip"}
	sets.weapons.ShiningOne = {main="Shining One",sub="Utu Grip"}
	
	sets.STPMax = {
    }

	-- Buff sets
    sets.Enmity = {
		ammo="Sapience Orb",
		head="Halitus Helm",
		body="Emet Harness +1",
		hands="Kurys Gloves",
		legs="Kendatsuba Hakama +1",
		feet="Ahosi Leggings",
		neck="Loricate Torque +1",
		waist="Goading Belt",
		ear1="Friomisi Earring",
		ear2="Cryptic Earring",
		ring1="Supershear Ring",
		ring2="Begrudging Ring",
		back="Phalangite Mantle"
        }

	sets.midcast.Flash = set_combine(sets.Enmity,{})
	
	sets.Cure_Received = {}
	sets.buff.Doom = set_combine(sets.buff.Doom, {ring1="Saida Ring",ring2="Purity Ring",neck="Nicander's Necklace",waist="Gishdubar Sash"})
	sets.buff.Sleep = {neck="Dualism Collar +1",waist="Oneiros Belt",ear1="Odnowa Earring",ear2="Odnowa Earring +1",back="Moonlight Cape"}
	sets.buff.Hasso = {hands="Wakido Kote +3"}
	sets.buff.Seigan = {}


    sets.buff.Sekkanoki = {hands="Kasuga Kote +2"}
    sets.buff.Sengikori = {feet="Kas. Sune-Ate +1"}
    sets.buff['Meikyo Shisui'] = {}

    --------------------------------------
    -- Start defining the sets
    --------------------------------------
    
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {Ammo="Perfect Lucky Egg",feet="Volte Boots",belt="Chaac Belt",head="White Rarab Cap +1"})
	
    -- Precast Sets
    -- Precast sets to enhance JAs
    sets.precast.JA['Meditate'] = {head="Wakido Kabuto +3",hands="Sakonji Kote +3",back="Smertrios's Mantle"}
    sets.precast.JA['Warding Circle'] = {head="Wakido Kabuto +3"}
    sets.precast.JA['Blade Bash'] = {hands="Sakonji Kote +3"}
	sets.precast.JA['Sekkanoki'] = {hands="Kasuga Kote +2"}
	sets.precast.JA['Sengikori'] = {feet="Kas. Sune-Ate +1"}
	sets.precast.JA['Shikikoyo'] = {legs="Sakonji Haidate +3"}
	sets.precast.JA['Jump'] = set_combine(sets.precast.WS['Tachi: Jinpu'], {})
	sets.precast.JA['High Jump'] = set_combine(sets.precast.WS['Tachi: Jinpu'], {})


    sets.precast.Step = {}
    sets.precast.JA['Violent Flourish'] = {}
    sets.precast.Waltz = {}        
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Fast cast sets for spells
    sets.precast.FC = {
		ammo="Sapience Orb",
		legs="Arjuna Breeches",
		waist="Goading Belt",
		neck="Voltsurge Torque",
		ear1="Enchntr. Earring +1",
		ear2="Loquacious Earring",
		ring1="Prolix Ring",
		ring2="Kishar Ring",
	}
	   
    -- Ranged snapshot gear
    sets.precast.RA = {}
	   

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {ear2="Brutal Earring"}
	sets.AccMaxTP = {ear2="Brutal Earring"}
	sets.AccDayMaxTPWSEars = {ear2="Brutal Earring"}
	sets.DayMaxTPWSEars = {ear2="Brutal Earring"}
	sets.AccDayWSEars = {ear2="Brutal Earring"}
	sets.DayWSEars = {ear2="Brutal Earring"}
	
    -- Midcast Sets
    sets.midcast.FastRecast = set_combine(sets.precast.FC,{})
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})

    -- Ranged gear
    sets.midcast.RA = {
		}

    sets.midcast.RA.Acc = set_combine(sets.midcast.RA,{})
    
    -- Resting sets
	
    sets.idle = {
		ammo="Ginsen",
		head="Wakido Kabuto +3", --Wakido Kabuto +1
		body="Hizamaru Haramaki +2",
		hands="Tatenashi Gote +1",
		legs="Kasuga Haidate +2",
		feet="Mpaca's Boots",
		neck="Sanctity Necklace",
		waist="Ioskeha Belt +1",
		ear1="Brutal Earring",
		ear2="Cessance Earring",
		ring1="Shneddick Ring",
		ring2="Warp Ring",
        back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
		}
	
	sets.idle.PDT = {
		ammo="Staunch Tathlum",
		head="Kendatsuba Jinpachi +1",
		body="Wakido Domaru +3",
		hands="Sakonji Kote +2",
		legs="Kendatsuba Hakama +1",
		feet="Kendatsuba Sune-ate +1",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		ear1="Genmei earring",
		ear2="Etiolation Earring",
		ring1="Defending Ring",
		ring2="Gelatinous Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},	
	}
	
    sets.idle.Reraise = set_combine(sets.idle, {})
    sets.idle.Weak = set_combine(sets.idle, {body="Twilight Helm",head="Twilight Mail"})	
    sets.idle.Weak.Reraise = set_combine(sets.idle.Weak, sets.Reraise)	
	sets.DayIdle = {}
	sets.NightIdle = {}
    sets.resting = set_combine(sets.idle,{})
    

    -- Idle sets (default idle set not needed since the other three are defined, but leaving for testing purposes)
	
	sets.Kiting = {feet="Danzo Sune-Ate"}
	sets.Town = set_combine(sets.idle,{})
		
    sets.Reraise = {}
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {Ammo="Perfect Lucky Egg",feet="Volte Boots",waist="Chaac Belt",head="White Rarab Cap +1"})
	sets.Skillchain = {}

    
    -- Defense sets
    sets.defense.PDT = set_combine(sets.idle.PDT,{
		ammo="Staunch Tathlum",
		head="Kendatsuba Jinpachi +1",
		body="Wakido Domaru +3",
		hands="Sakonji Kote +2",
		legs="Kendatsuba Hakama +1",
		feet="Kendatsuba Sune-ate +1",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		ear1="Odnowa Earring +1",
		ear2="Odnowa Earring",
		ring1="Defending Ring",
		ring2="Gelatinous Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},	
	})

    sets.defense.PDTReraise = set_combine(sets.defense.PDT, {})
		
    sets.defense.MDT = set_combine(sets.defense.PDT,{
		head="Kendatsuba Jinpachi +1",
		body="Kendatsuba Samue +1",
		hands="Kendatsuba Tekko +1",
		legs="Kendatsuba Hakama +1",
		--legs="Sakonji Haidate +3",
		feet="Kendatsuba Sune-ate +1",
		ear1="Odnowa Earring +1",
		ear2="Etiolation Earring",
		ring2="Fortified Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Mag. Evasion+15',}},
	})
	
	sets.defense.MDTReraise = set_combine(sets.defense.MDT, {})
    
	sets.defense.MEVA = set_combine(sets.defense.PDT,{
		head="Kendatsuba Jinpachi +1",
		body="Kendatsuba Samue +1",
		hands="Kendatsuba Tekko +1",
		legs="Kendatsuba Hakama +1",
		feet="Kendatsuba Sune-ate +1",	
	})
	
    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion
    
    -- Normal melee group
    -- Delay 450 GK, 25 Save TP => 65 Store TP for a 5-hit (25 Store TP in gear)
    sets.engaged = {
		ammo="Coiste Bodhar",
		head="Flamma Zucchetto +2",
		body="Kasuga Domaru +2",
		hands="Wakido Kote +3",
		legs="Tatenashi Haidate +1", --Kendatsuba Hakama +1
		feet="Flamma Gambieras +2",
		neck="Samurai's Nodowa +1",
		waist="Ioskeha Belt +1",
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Chirich Ring +1",
		ring2="Flamma Ring",
        back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},		
	}
	
    sets.engaged.HybridAcc = set_combine(sets.Hybrid,{ammo="Amar Cluster",neck="Samurai's Nodowa +1",hands="Tatenashi Gote +1",feet="Tatenashi sune-ate +1"})

	sets.engaged.Hybrid = {
		ammo="Staunch Tathlum",		
		head="Kasuga Kabuto +2",		--9%DT 51ACC
		body="Kasuga Domaru +2",		--13%DT 54ACC
		hands="Wakido Kote +3",			--48ACC
		legs="Kasuga Haidate +2",		--10%DT 53ACC
		feet="Tatenashi Sune-ate +1",	--60ACC
		neck="Loricate Torque +1",		--6%DT
		waist="Ioskeha Belt +1",		--17ACC
		ear1="Telos Earring",		--10ACC
		ear2="Kasuga Earring +1",		--11ACC
		ring1="Defending Ring",			--5ACC 4DT
		ring2="Niqmaddu Ring",			--5ACC 4DT
        back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},		
	}

	sets.engaged.Ambus = set_combine(sets.engaged,{
		ammo="Focal Orb", --ammo="Staunch Tathlum", or Ginsen
		head="Flamma Zucchetto +2", --head="Kendatsuba Jinpachi +1",
		body="Kendatsuba Samue +1",
		hands="Wakido Kote +3", --hands="Kendatsuba Tekko +1",
		legs="Kendatsuba Hakama +1",
		feet="Kendatsuba Sune-ate +1",
		neck="Samurai's Nodowa +2",
		waist="Ioskeha Belt +1",
		ear1="Cessance Earring", --Telos Earring
		ear2="Brutal Earring", --Cessance Earring
		ring1="Niqmaddu Ring",
		ring2="Hetairoi Ring", --ring2={ name="Chirich Ring +1", bag="wardrobe2"},
        back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},	
	})
		
    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {
		ammo="Knobkierrie",
		head="Valorous Mask",
		body="Sakonji Domaru +3",
		hands="Kasuga Kote +3",
		legs="Wakido Haidate +3",
		feet="Valorous Greaves",
		neck="Samurai's Nodowa +1",
		waist="Fotia Belt",
		ear1="Thrud Earring", --Thrud Earring
		ear2="Moonshade Earring",
		ring1="Niqmaddu Ring",
		ring2="Cornelia's Ring",
        back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
	}
	
	sets.precast.WS.Acc = set_combine(sets.precast.WS, {})
	sets.precast.WS.Hybrid = set_combine(sets.precast.WS, {})
	
	
    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
    sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Impulse Drive'].Acc = set_combine(sets.precast.WS.Acc, {})

    sets.precast.WS['Tachi: Fudo'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Fudo'].Acc = set_combine(sets.precast.WS.Acc, {})
	
    sets.precast.WS['Tachi: Shoha'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Shoha'].Acc = set_combine(sets.precast.WS.Acc, {})

    sets.precast.WS['Tachi: Rana'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Rana'].Acc = set_combine(sets.precast.WS.Acc, {})

    sets.precast.WS['Tachi: Kasha'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Kasha'].Acc = set_combine(sets.precast.WS.Acc, {})

    sets.precast.WS['Tachi: Gekko'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Gekko'].Acc = set_combine(sets.precast.WS.Acc, {})

    sets.precast.WS['Tachi: Yukikaze'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Yukikaze'].Acc = set_combine(sets.precast.WS.Acc, {})

    sets.precast.WS['Tachi: Ageha'] = set_combine(sets.precast.WS, {
		head="Flamma Zucchetto +2",
		body="Flamma Korazin +2",
		hands="Flam. Manopolas +2",
		legs="Flamma Dirs +2",
		feet="Flamma Gambieras +2",
	})
	
    sets.precast.WS['Tachi: Hobaku'] = set_combine(sets.precast.WS, {})		
    
	sets.precast.WS['Tachi: Jinpu'] = set_combine(sets.precast.WS, {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Samurai's Nodowa +1",
		waist="Orpheus's Sash",
		left_ear="Friomisi Earring",
		right_ear="Kasuga Earring +1",
		ring1="Chirich Ring +1",
		ring2="Carnelia's Ring",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+30 Attack+20','"Store TP+10"','Phys. dmg. taken-10%',}},
	})

    sets.precast.WS['Apex Arrow'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Apex Arrow'].Acc = set_combine(sets.precast.WS['Apex Arrow'], {})

	
    sets.engaged.Reraise = set_combine(sets.engaged, {})		
    		


end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    
	if player.sub_job == 'WAR' then
		set_macro_page(1, 5)
	elseif player.sub_job == 'DRG' then
		set_macro_page(6, 5)
	end
end

function set_lockstyle()
    send_command('wait 6; input /lockstyleset 22')
end