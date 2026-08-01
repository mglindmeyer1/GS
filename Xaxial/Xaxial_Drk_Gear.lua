function user_setup()
	-- Options: Override default values
    state.OffenseMode:options('Normal','Hybrid','HybridAcc')
    state.WeaponskillMode:options('Normal','Hybrid')
    state.HybridMode:options('Normal')
    state.PhysicalDefenseMode:options('PDT', 'PDTReraise')
    state.MagicalDefenseMode:options('MDT', 'MDTReraise')
	state.ResistDefenseMode:options('MEVA')
	state.IdleMode:options('Normal', 'PDT','Refresh','Reraise')
	state.Weapons:options('None','Apocalypse','ApocalypseACC','Liberator','LiberatorACC','Ragnarok','Caladbolg','CaladbolgACC','Naegling','Loxotic')
    state.ExtraMeleeMode = M{['description']='Extra Melee Mode','None'}
	state.Passive = M{['description'] = 'Passive Mode','None','MP','Twilight'}
	state.DrainSwapWeaponMode = M{'Always','Never','300','1000'}
	state.Stance = M{'Hasso','Seigan','None'}
	
	-- Additional local binds
	send_command('bind ^` input /ja "Hasso" <me>')
	send_command('bind F6` input /ja "Seigan" <me>')
	send_command('bind @` gs c cycle SkillchainMode')
	send_command('bind !` gs c cycle Stance')
	
	select_default_macro_book()
	set_lockstyle()
end

function check_hasso()
	if player.sub_job == 'SAM' and player.status == 'Engaged' and wielding() == 'Two-Handed' and state.Stance.value ~= 'None' and not (state.Buff.Hasso or state.Buff.Seigan or state.Buff['SJ Restriction'] or silent_check_amnesia()) then

		local abil_recasts = windower.ffxi.get_ability_recasts()

		if state.Stance.value == 'Hasso' and abil_recasts[138] < latency then
			windower.chat.input('/ja "Hasso" <me>')
			add_tick_delay()
			return true
		elseif state.Stance.value == 'Seigan' and abil_recasts[139] < latency then
			windower.chat.input('/ja "Seigan" <me>')
			add_tick_delay()
			return true
		else
			return false
		end
	end

	return false
end


function job_check_buff()
	if not data.areas.cities:contains(world.area) then
		if player.status == 'Engaged' then
		
			local abil_recasts = windower.ffxi.get_ability_recasts()

			if not buffactive['Last Resort'] and abil_recasts[87] < latency then
				windower.chat.input('/ja "Last Resort" <me>')
				add_tick_delay()
				return true
			elseif not buffactive['Scarlet Delirium'] and abil_recasts[44] < latency then
				windower.chat.input('/ja "Scarlet Delirium" <me>')
				add_tick_delay()
				return true
			elseif player.sub_job == 'WAR' and not buffactive.Berserk and abil_recasts[1] < latency then
				windower.chat.input('/ja "Berserk" <me>')
				add_tick_delay()
				return true
			elseif player.sub_job == 'WAR' and not buffactive.Aggressor and abil_recasts[4] < latency then
				windower.chat.input('/ja "Aggressor" <me>')
				add_tick_delay()
				return true
			else
				return false
			end
		end
	end
end

function job_precast(spell, spellMap, eventArgs)
	if spell.type == 'WeaponSkill' and player.status == 'Engaged' then
	
		local abil_recasts = windower.ffxi.get_ability_recasts()
		
		if player.sub_job == 'SAM' and not state.Buff['SJ Restriction'] then
			if abil_recasts[134] < latency then
				eventArgs.cancel = true
				windower.chat.input('/ja "Meditate" <me>')
				windower.chat.input:schedule(1.1,'/ws "'..spell.english..'" '..spell.target.raw..'')
				add_tick_delay(2.1)
				return
			end
			if abil_recasts[140] < latency then
				windower.chat.input('/ja "Sekkanoki" <me>')
				add_tick_delay()
			end
		end
	elseif spell.skill == 'Dark Magic' and wants_dark_seal:contains(spell.english) and (state.DrainSwapWeaponMode.value == 'Always' or tonumber(state.DrainSwapWeaponMode.value) > player.tp) then
		internal_enable_set("Weapons")
	end
end

-- Define sets and vars used by this job file.
function init_gear_sets()
	--------------------------------------
	-- Start defining the sets
	--------------------------------------
	-- Precast Sets
	-- Precast sets to enhance JAs
	sets.precast.JA['Diabolic Eye'] = {}
	sets.precast.JA['Arcane Circle'] = {}
	sets.precast.JA['Souleater'] = {}
	sets.precast.JA['Weapon Bash'] = {}
	sets.precast.JA['Nether Void'] = {legs="Heathen's Flanchard +2"}
	sets.precast.JA['Blood Weapon'] = {}
	sets.precast.JA['Dark Seal'] = {Head="Fallen's Burgeonet +3"}
	sets.precast.JA['Last Resort'] = {back="Ankou's Mantle"}
	
		-- Engaged sets
	sets.engaged = {    
	ammo="Coiste Bodhar",
    head="Flamma Zucchetto +2",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Ignominy Flanchard +3",
    feet="Flamma Gambieras +2",
    neck="Abyssal Beads +2",
    waist="Sailfi Belt +1",
    left_ear="Brutal Earring",
    right_ear="Cessance Earring",
    left_ring="Moonbeam Ring",
    right_ring="Chirich Ring +1",
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},}
	
	sets.engaged.Caladbolg = set_combine(sets.engaged, 
	{legs="Sakpata's Cuisses",
	feet="Carmine Greaves +1",
	waist="Ioskeha Belt +1",
	ring1="Moonbeam Ring",
	ring2="Moonbeam Ring",
	neck="Vim Torque +1",
	left_ear="Telos Earring"})
	
	sets.engaged.CaladbolgACC = {ammo="Seething Bomblet +1",
	head="Hjarrandi Helm",
	body="Heathen's Cuirass +3",
	hands="Heathen's Gauntlets +2",
	legs="Heath. Flanchard +2",
	feet="Carmine Greaves +1",
	waist="Ioskeha Belt +1",
	ring1="Chirich Ring +1",
	ring2="Moonbeam Ring",
	left_ear="Cessance Earring",
	neck="Vim Torque +1",
	right_ear="Telos Earring",
	back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}}}
	
	sets.engaged.Liberator = set_combine(sets.engaged, {
	body="Hjarrandi Breastplate",
	waist="Ioskeha Belt +1",
	legs="Heathen's Flanchard +2",
	feet="Carmine Greaves +1",
	ring1="Moonbeam Ring",
	ring2="Moonbeam Ring",
	ammo="Aurgelmir Orb +1"})
	
	sets.engaged.LiberatorACC = {ammo="Seething Bomblet +1",  --13ACC
	head="Hjarrandi Helm",				--10%DT 41ACC 21Dex
    body="Heathen's Cuirass +3",		--12%DT 47ACC 24Dex
	hands="Heathen's Gauntlets +2",		--9%DT 52ACC 38Dex
	legs="Ignominy Flanchard +3",	--49ACC 15Dex
	waist="Kentarch Belt +1",			--14ACC future 21.5acc
	neck="Abyssal Beads +2",		--15ACC
	left_ear="Cessance Earring",	--6ACC
    right_ear="Telos Earring",	--10ACC 8Dex
    left_ring="Moonbeam Ring",		--4%DT 5ACC
    right_ring="Moonbeam Ring",		--4%DT 5ACC
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},	--44DT 353ACC 143Dex(107 acc)
	feet="Carmine Greaves +1",}
	
	sets.engaged.Apocalypse = set_combine(sets.engaged, {left_ear="Schere Earring",right_ear="Telos Earring"})
	
	sets.engaged.ApocalypseACC = {
	ammo="Seething Bomblet +1",  --13ACC
	head="Hjarrandi Helm",				--10%DT 41ACC 21Dex
    body="Heathen's Cuirass +3",		--12%DT 47ACC 24Dex
	hands="Heathen's Gauntlets +2",		--9%DT 52ACC 38Dex
	legs="Ignominy Flanchard +3",	--49ACC 15Dex
	waist="Kentarch Belt +1",			--14ACC future 21.5acc
	neck="Abyssal Beads +2",		--15ACC
	left_ear="Cessance Earring",	--6ACC
    right_ear="Telos Earring",	--10ACC 8Dex
    left_ring="Moonbeam Ring",		--4%DT 5ACC
    right_ring="Moonbeam Ring",		--4%DT 5ACC
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},	--44DT 353ACC 143Dex(107 acc)
	feet="Carmine Greaves +1",}
	
	sets.engaged.Liberator.AM = {
	ammo="Aurgelmir Orb +1",
	head="Flam. Zucchetto +2",				--10%DT 41ACC 21Dex
	hands="Sakpata's Gauntlets",		--9%DT 52ACC 38Dex
	legs="Heathen's Flanchard +2",	--49ACC 15Dex
	neck="Vim Torque +1",		--15ACC
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},	--44DT 353ACC 143Dex(107 acc)
	left_ear="Cessance Earring",
	right_ear="Telos Earring",
	body="Hjarrandi Breastplate",
	waist="Sailifi Belt +1",
	ring1="Moonbeam Ring",
	ring2="Moonbeam Ring",
	feet="Carmine Greaves +1",
	}
	
	sets.engaged.LiberatorACC.AM = {	--50%DT 387ACC 83 DEX from 4pieces 146Dex (109 acc) 675acc from skill scythe
	ammo="Seething Bomblet +1",  --13ACC
	head="Hjarrandi Helm",				--10%DT 41ACC 21Dex
    body="Heathen's Cuirass +3",		--12%DT 47ACC 24Dex
	hands="Heathen's Gauntlets +2",		--9%DT 52ACC 38Dex
	legs="Ignominy Flanchard +3",	--49ACC 15Dex
	feet="Carmine Greaves +1",
	waist="Kentarch Belt +1",			--14ACC future 21.5acc
	neck="Abyssal Beads +2",		--15ACC
	left_ear="Cessance Earring",	--6ACC
    right_ear="Telos Earring",	--10ACC 8Dex
    left_ring="Moonbeam Ring",		--4%DT 5ACC
    right_ring="Moonbeam Ring",		--4%DT 5ACC
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},}	--44DT 353ACC 143Dex(107 acc)

	sets.engaged.Hybrid = {ammo="Seething Bomblet +1",  --13ACC
    head="Sakpata's Helm",  		--7%DT 40ACC 20Dex
    body="Hjarrandi Breastplate",  	--10%DT 40ACC 25Dex
    hands="Sakpata's Gauntlets",	--8%DT 40ACC 35Dex
    legs="Ignominy Flanchard +3",	--49ACC 15Dex
    feet="Sakpata's Leggings",		--6%DT 40ACC 20Dex
    neck="Abyssal Beads +2",		--15ACC 
    waist="Sailfi Belt +1",			--No Acc or DT
    left_ear="Cessance Earring",	--6ACC
    right_ear="Telos Earring",	--10ACC 8Dex
    left_ring="Moonbeam Ring",		--4%DT 5ACC
    right_ring="Moonbeam Ring",		--4%DT 5ACC
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},}	--44DT 353ACC 143Dex(107 acc)
	
	sets.engaged.HybridAcc = {	--50%DT 387ACC 83 DEX from 4pieces 146Dex (109 acc) 675acc from skill scythe
	ammo="Seething Bomblet +1",  --13ACC
	head="Hjarrandi Helm",				--10%DT 41ACC 21Dex
    body="Heathen's Cuirass +3",		--12%DT 47ACC 24Dex
	hands="Heathen's Gauntlets +2",		--9%DT 52ACC 38Dex
	legs="Ignominy Flanchard +3",	--49ACC 15Dex
	feet="Carmine Greaves +1",
	waist="Kentarch Belt +1",			--14ACC future 21.5acc
	neck="Abyssal Beads +2",		--15ACC
	left_ear="Cessance Earring",	--6ACC
    right_ear="Telos Earring",	--10ACC 8Dex
    left_ring="Moonbeam Ring",		--4%DT 5ACC
    right_ring="Moonbeam Ring",		--4%DT 5ACC
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Attack+6','"Dbl.Atk."+10','Damage taken-5%',}},}	--44DT 353ACC 143Dex(107 acc)
	
	-- Waltz set (chr and vit)
	sets.precast.Waltz = {}
                   
	-- Don't need any special gear for Healing Waltz.
	sets.precast.Waltz['Healing Waltz'] = {}
           
	sets.precast.Step = {}
	
	sets.precast.Flourish1 = {}
		   
	-- Fast cast sets for spells

	sets.precast.FC = {ammo="Sapience Orb",
		head="Fallen's Burgeonet +3",neck="Incanter's Torque",ear1="Malignance Earring",ear2="Loquacious Earring",
		body="Odyss. Chestplate",hands="Leyline Gloves",ring1="Rahab Ring",ring2="Kishar Ring",
		back="Moonbeam Cape",waist="Eschan Stone",legs=gear.odyssean_fc_legs,feet="Odyssean Greaves"}

	sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty,body="Twilight Cloak"})
		
	-- Midcast Sets
	sets.midcast.FastRecast = {ammo="Staunch Tathlum",																				--2%
		neck="Incanter's Torque",																			--4%
		ear1="Loquacious Earring",																			--3%
		ear2="Abyssal Earring",																			--4%
		body="Lugra Cloak +1",																			--10%
		hands="Fallen's Finger Gauntlets +3",																				--8%
		ring1="Kishar Ring",																				--4%
		ring2="Stikini Ring",																					--2%
		back={ name="Niht Mantle", augments={'"Dark Magic Skill" +9','"Attack" +11','"Drain and Aspir Potency" +18','"Weapon Skill Damage" +1%',}},										--10%
		waist="Eschan Stone",
		legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',}},	--5%
		feet="Carmine Greaves +1",  																--8%
	}
                   
	-- Specific spells
 
 
	sets.midcast['Elemental Magic'] = {
	ammo="Seething Bomblet +1",
	head="Nyame Helm",
	body="Carm. Sc. Mail +1",
	hands="Fallen's Finger Gauntlets +3",
	legs="Nyame Flanchard",
	feet="Heathen's Sollerets +3",
	neck="Incanter's Torque",
	waist="Orpheus's Sash",
	ear1="Malignance Earring",
	ear2="Friomisi Earring",
	left_ring="Metamorph Ring +1",
	right_ring="Stikini Ring",
	back="Toro Cape",}
	
	sets.midcast['Dark Magic'] = {ammo="Staunch Tathlum",
    head="Ignominy Burgeonet +3",
    body="Carm. Sc. Mail +1",
    hands="Fallen's Finger Gauntlets +3",
    legs="Heathen's Flanchard +2",
    feet="Heathen's Sollerets +3",
    neck="Erra Pendant",
    waist="Orpheus's Sash",
    left_ear="Hecate's Earring",
    right_ear="Abyssal Earring",
    left_ring="Evanescence Ring",
    right_ring="Kishar Ring",
    back={ name="Niht Mantle", augments={'Attack+11','Dark magic skill +9','"Drain" and "Aspir" potency +18','Weapon skill damage +1%',}},}
           
	sets.midcast['Enfeebling Magic'] = {ammo="Staunch Tathlum",
    head="Nyame Helm",
    body="Ignominy Cuirass +3",
    hands="Fallen's Finger Gauntlets +3",
    legs="Heathen's Flanchard +2",
    feet="Heathen's Sollerets +3",
    neck="Incanter's Torque",
    waist="Eschan Stone",
    ear2="Hecate's Earring",
    ear1="Malignance Earring",
    left_ring="Metamorph Ring +1",
    right_ring="Kishar Ring",
    back={ name="Niht Mantle", augments={'Attack+11','Dark magic skill +9','"Drain" and "Aspir" potency +18','Weapon skill damage +1%',}},}
		   
	sets.midcast['Dread Spikes'] = {ammo="Staunch Tathlum",
    head="Ratri Sallet +1",
    body="Heathen's Cuirass +3",
    hands="Ratri Gadlings +1",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Erra Pendant",
    waist="Platinum Moogle Belt",
    left_ear="Odnowa Earring +1",
    right_ear="Truisto Earring",
    left_ring="Moonbeam Ring",
    right_ring="Moonbeam Ring",
    back="Reiki Cloak",}
	
	sets.midcast.Absorb = set_combine(sets.midcast['Dark Magic'], {body="Carm. Sc. Mail +1",hands="Pavor Gauntlets",neck="Erra Pendant",feet="Ratri Sollerets +1",ring1="Kishar Ring",ring2="Stikini Ring",legs="Heath. Flanchard +3",
	back="Chuparrosa Mantle"})
           		
	sets.midcast.Stun = {ammo="Staunch Tathlum",
    head="Heathen's Burgeonet +2",
    body="Carm. Sc. Mail +1",
    hands="Fallen's Finger Gauntlets +3",
    legs="Heathen's Flanchard +2",
    feet="Heathen's Sollerets +3",
    neck="Incanter's Torque",
    waist="Eschan Stone",
    left_ear="Hecate's Earring",
    right_ear="Malignance Earring",
    left_ring="Metamorph Ring +1",
    right_ring="Stikini Ring",
    back={ name="Niht Mantle", augments={'Attack+11','Dark magic skill +9','"Drain" and "Aspir" potency +18','Weapon skill damage +1%',}},}
                   
	sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {left_ear="Hirudinea Earring",right_ear="Malignance Earring"})
	
	sets.DrainWeapon = {}
                   
	sets.midcast.Aspir = sets.midcast.Drain
	
	sets.midcast.Impact = set_combine(sets.midcast['Dark Magic'], {head=empty,body="Twilight Cloak"})
	
	sets.midcast.Cure = {}
	
	sets.Cursna_Received = {waist="Gishdubar Sash",left_ring="Saida Ring",neck="Nicander's Necklace",ring2="Purity Ring"}
	sets.Self_Healing = {}
	sets.Cure_Received = {}
	sets.Self_Refresh = {}
						                   
	-- Weaponskill sets
	-- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {
	ammo="Knobkierrie",
    head="Ratri Sallet +1",
    body="Ignominy Cuirass +3",
    hands="Ratri Gadlings +1",
    legs="Fallen's Flanchard +3",
    feet="Heathen's Sollerets +3",
    neck="Fotia Gorget",
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Thrud Earring",
    left_ring="Cornelia's Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
	}

	sets.precast.WS.SomeAcc = set_combine(sets.precast.WS, {})
	sets.precast.WS.Acc = set_combine(sets.precast.WS, {})
	sets.precast.WS.FullAcc = set_combine(sets.precast.WS, {neck="Combatant's Torque"})
	sets.precast.WS.Fodder = set_combine(sets.precast.WS, {})

    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.	
    sets.precast.WS['Catastrophe'] = set_combine(sets.precast.WS, {    
	ammo="Knobkierrie",
    head="Heathen's Burgeonet +2",
    body="Ignominy Cuirass +3",
    hands="Ratri Gadlings +1",
    legs="Fallen Flanchard +3",
    feet="Heathen's Sollerets +3",
    neck="Abyssal Beads +2",
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Thrud Earring",
    left_ring="Cornelia's Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
	})
	
    sets.precast.WS['Catastrophe'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
    sets.precast.WS['Catastrophe'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Catastrophe'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
    sets.precast.WS['Catastrophe'].Fodder = set_combine(sets.precast.WS.Fodder, {})
	
    sets.precast.WS['Torcleaver'] = set_combine(sets.precast.WS, {    
	ammo="Knobkierrie",
    head="Heathen's Burgeonet +2",
    body="Ignominy Cuirass +3",
    hands="Odyssean Gauntlets",
    legs="Fallen's Flanchard +3",
    feet="Heathen's Sollerets +3",
    neck="Abyssal Beads +2",
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Thrud Earring",
    left_ring="Cornelia's Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Ankou's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%',}},
	})
	
    sets.precast.WS['Torcleaver'].Hybrid = set_combine(sets.precast.WS.SomeAcc, {ammo="Knobkierrie",
    head="Hjarrandi Helm",
    body="Hjarrandi Breast.",
    hands="Odyssean Gauntlets",
    legs="Fallen Flanchard +3",
    feet="Heathen's Sollerets +3",
    neck="Abyssal Beads +2",
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Thrud Earring",
    left_ring="Cornelia's Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Ankou's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%',}},
	})
	
    sets.precast.WS['Torcleaver'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Torcleaver'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
    sets.precast.WS['Torcleaver'].Fodder = set_combine(sets.precast.WS.Fodder, {})

    sets.precast.WS['Entropy'] = set_combine(sets.precast.WS, {
	ammo="Knobkierrie",
    head="Heathen's Burgeonet +2",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Heathen's Sollerets +3",
    neck="Abyssal Beads +2",
    waist="Fotia Belt",
    left_ear="Thrud Earring",
    right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    left_ring="Niqmaddu Ring",
    right_ring="Metamorph Ring +1",
    back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
	})
	
    sets.precast.WS['Entropy'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
    sets.precast.WS['Entropy'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Entropy'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
    sets.precast.WS['Entropy'].Fodder = set_combine(sets.precast.WS.Fodder, {})
     
    sets.precast.WS['Resolution'] = set_combine(sets.precast.WS, {    
	ammo="Seething Bomblet +1",
    head="Heathen's Burgeonet +2",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Abyssal Bead Necklace +2",
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Thrud Earring",
    left_ring="Niqmaddu Ring",
    right_ring="Sroda Ring",
    back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
	})
	
	sets.precast.WS['Quietus'] = set_combine(sets.precast.WS, {waist="Sailfi Belt +1", right_ring="Niqmaddu Ring", left_ring="Cornelia's Ring",neck="Abyssal Beads +2"})
	
    sets.precast.WS['Insurgency'] = set_combine(sets.precast.WS, {
	body="Sakpata's Plate",
	neck="Abyssal Beads +2",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
	waist="Sailfi Belt +1",
	right_ring="Sroda Ring",
	left_ring="Niqmaddu Ring"})
	
    sets.precast.WS['Scourge'] = set_combine(sets.precast.WS, {
	neck="Abyssal Beads +2",
	body="Sakpata's Plate",
	right_ring="Niqmaddu Ring",
	left_ring="Cornelia's Ring"})
	
    sets.precast.WS['Judgment'] = set_combine(sets.precast.WS, {
	neck="Abyssal Beads +2",
	waist="Sailfi Belt +2"})
	
    sets.precast.WS['Resolution'].Fodder = set_combine(sets.precast.WS.Fodder, {})
	
	sets.precast.WS["Cross Reaper"] = set_combine(sets.precast.WS, {    
	ammo="Knobkierrie",
    head="Heathen's Burgeonet +2",
    body="Ignominy Cuirass +3",
    hands="Ratri Gadlings +1",
    legs="Fallen Flanchard +3",
    feet="Heathen's Sollerets +3",
    neck="Abyssal Beads +2",
    waist="Sailfi Belt +1",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Thrud Earring",
    left_ring="Sroda Ring",
    right_ring="Cornelia's Ring",
    back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
	})	
	
	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {
	neck="Abyssal Beads +2",
	waist="Sailfi Belt +1",
	body="Sakpata's Plate"})
           
     -- Sets to return to when not performing an action.
           
     -- Resting sets
     sets.resting = {}
           
	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {ear1="Lugra Earring +1",ear2="Lugra Earring",}
	sets.AccMaxTP = {ear1="Zennaroi Earring",ear2="Telos Earring"}
	sets.AccDayMaxTPWSEars = {ear1="Zennaroi Earring",ear2="Telos Earring"}
	sets.DayMaxTPWSEars = {ear1="Ishvara Earring",ear2="Brutal Earring",}
	sets.AccDayWSEars = {ear1="Zennaroi Earring",ear2="Telos Earring"}
	sets.DayWSEars = {ear1="Brutal Earring",ear2="Moonshade Earring",}
     
    -- Idle sets
           
	sets.idle.PDT = {ammo="Amar Cluster",
    head="Sakpata's Helm",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Nierenschutz",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Brutal Earring",
    left_ring="Moonbeam Ring",
    right_ring="Defending Ring",
    back="Impassive Mantle",}

	sets.idle.Weak = set_combine(sets.idle, {head="Twilight Helm",body="Twilight Mail"})
		
	sets.idle.Reraise = set_combine(sets.idle, {head="Twilight Helm",body="Twilight Mail"})
           
    -- Defense sets
	sets.defense.PDT = {ammo="Amar Cluster",
    head="Sakpaata's Helm",
    body="Sakpata's Breastplate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Nierenschutz",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Brutal Earring",
    left_ring="Moonbeam Ring",
    right_ring="Defending Ring",
    back="Impassive Mantle",}
		
	sets.defense.PDTReraise = set_combine(sets.defense.PDT, {head="Twilight Helm",body="Twilight Mail"})

	sets.defense.MDT = {ammo="Amar Cluster",
    head="Sakpaata's Helm",
    body="Sakpata's Breastplate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Nierenschutz",
    left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    right_ear="Brutal Earring",
    left_ring="Moonbeam Ring",
    right_ring="Defending Ring",
    back="Impassive Mantle",}
		
	sets.defense.MDTReraise = set_combine(sets.defense.MDT, {head="Twilight Helm",body="Twilight Mail"})
		
	sets.defense.MEVA = {ammo="Amar Cluster",
    head="Sakpaata's Helm",
    body="Sakpata's Breastplate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Nierenschutz",
    left_ear="Eabani Earring",
    right_ear="Brutal Earring",
    left_ring="Dusksoul Ring",
    right_ring="Unyielding Ring",
    back="Solemnity Cape",}
     
	sets.Kiting = {legs="Carmine Cuisses +1"}
	sets.passive.Reraise = {head="Twilight Helm",body="Twilight Mail"}
	sets.buff.Doom = set_combine(sets.buff.Doom, {ring1="Saida Ring",ring2="Purity Ring",neck="Nicander's Necklace",waist="Gishdubar Sash"})
	sets.buff.Sleep = {head="Frenzy Sallet"}
     
--[[
    sets.engaged.Adoulin = {}
	sets.engaged.SomeAcc.Adoulin = {}
	sets.engaged.Acc.Adoulin = {}
	sets.engaged.FullAcc.Adoulin = {}
	sets.engaged.Fodder.Adoulin = {}
	
	sets.engaged.PDT = {}
	sets.engaged.SomeAcc.PDT = {}
	sets.engaged.Acc.PDT = {}
	sets.engaged.FullAcc.PDT = {}
	sets.engaged.Fodder.PDT = {}
	
	sets.engaged.PDT.Adoulin = {}
	sets.engaged.SomeAcc.PDT.Adoulin = {}
	sets.engaged.Acc.PDT.Adoulin = {}
	sets.engaged.FullAcc.PDT.Adoulin = {}
	sets.engaged.Fodder.PDT.Adoulin = {}
	
	sets.engaged.MDT = {}
	sets.engaged.SomeAcc.MDT = {}
	sets.engaged.Acc.MDT = {}
	sets.engaged.FullAcc.MDT = {}
	sets.engaged.Fodder.MDT = {}
	
	sets.engaged.MDT.Adoulin = {}
	sets.engaged.SomeAcc.MDT.Adoulin = {}
	sets.engaged.Acc.MDT.Adoulin = {}
	sets.engaged.FullAcc.MDT.Adoulin = {}
	sets.engaged.Fodder.MDT.Adoulin = {}
	
            -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
            -- sets if more refined versions aren't defined.
            -- If you create a set with both offense and defense modes, the offense mode should be first.
            -- EG: sets.engaged.Dagger.Accuracy.Evasion

-- Liberator melee sets
   
	sets.engaged.Liberator.SomeAcc = {}
	sets.engaged.Liberator.Acc = {}
	sets.engaged.Liberator.FullAcc = {}
	sets.engaged.Liberator.Fodder = {}
	
    sets.engaged.Liberator.Adoulin = {}
	sets.engaged.Liberator.SomeAcc.Adoulin = {}
	sets.engaged.Liberator.Acc.Adoulin = {}
	sets.engaged.Liberator.FullAcc.Adoulin = {}
	sets.engaged.Liberator.Fodder.Adoulin = {}
	
    sets.engaged.Liberator.AM = {}
	sets.engaged.Liberator.SomeAcc.AM = {}
	sets.engaged.Liberator.Acc.AM = {}
	sets.engaged.Liberator.FullAcc.AM = {}
	sets.engaged.Liberator.Fodder.AM = {}
	
    sets.engaged.Liberator.Adoulin.AM = {}
	sets.engaged.Liberator.SomeAcc.Adoulin.AM = {}
	sets.engaged.Liberator.Acc.Adoulin.AM = {}
	sets.engaged.Liberator.FullAcc.Adoulin.AM = {}
	sets.engaged.Liberator.Fodder.Adoulin.AM = {}

	sets.engaged.Liberator.PDT = {}
	sets.engaged.Liberator.SomeAcc.PDT = {}
	sets.engaged.Liberator.Acc.PDT = {}
	sets.engaged.Liberator.FullAcc.PDT = {}
	sets.engaged.Liberator.Fodder.PDT = {}
	
	sets.engaged.Liberator.PDT.Adoulin = {}
	sets.engaged.Liberator.SomeAcc.PDT.Adoulin = {}
	sets.engaged.Liberator.Acc.PDT.Adoulin = {}
	sets.engaged.Liberator.FullAcc.PDT.Adoulin = {}
	sets.engaged.Liberator.Fodder.PDT.Adoulin = {}
	
	sets.engaged.Liberator.PDT.AM = {}
	sets.engaged.Liberator.SomeAcc.PDT.AM = {}
	sets.engaged.Liberator.Acc.PDT.AM = {}
	sets.engaged.Liberator.FullAcc.PDT.AM = {}
	sets.engaged.Liberator.Fodder.PDT.AM = {}
	
	sets.engaged.Liberator.PDT.Adoulin.AM = {}
	sets.engaged.Liberator.SomeAcc.PDT.Adoulin.AM = {}
	sets.engaged.Liberator.Acc.PDT.Adoulin.AM = {}
	sets.engaged.Liberator.FullAcc.PDT.Adoulin.AM = {}
	sets.engaged.Liberator.Fodder.PDT.Adoulin.AM = {}
	
	sets.engaged.Liberator.MDT = {}
	sets.engaged.Liberator.SomeAcc.MDT = {}
	sets.engaged.Liberator.Acc.MDT = {}
	sets.engaged.Liberator.FullAcc.MDT = {}
	sets.engaged.Liberator.Fodder.MDT = {}
	
	sets.engaged.Liberator.MDT.Adoulin = {}
	sets.engaged.Liberator.SomeAcc.MDT.Adoulin = {}
	sets.engaged.Liberator.Acc.MDT.Adoulin = {}
	sets.engaged.Liberator.FullAcc.MDT.Adoulin = {}
	sets.engaged.Liberator.Fodder.MDT.Adoulin = {}
	
	sets.engaged.Liberator.MDT.AM = {}
	sets.engaged.Liberator.SomeAcc.MDT.AM = {}
	sets.engaged.Liberator.Acc.MDT.AM = {}
	sets.engaged.Liberator.FullAcc.MDT.AM = {}
	sets.engaged.Liberator.Fodder.MDT.AM = {}
	
	sets.engaged.Liberator.MDT.Adoulin.AM = {}
	sets.engaged.Liberator.SomeAcc.MDT.Adoulin.AM = {}
	sets.engaged.Liberator.Acc.MDT.Adoulin.AM = {}
	sets.engaged.Liberator.FullAcc.MDT.Adoulin.AM = {}
	sets.engaged.Liberator.Fodder.MDT.Adoulin.AM = {}
	
	--Apocalypse melee sets
    sets.engaged.Apocalypse = {}
	sets.engaged.Apocalypse.SomeAcc = {}
	sets.engaged.Apocalypse.Acc = {}
	sets.engaged.Apocalypse.FullAcc = {}
	sets.engaged.Apocalypse.Fodder = {}
	
    sets.engaged.Apocalypse.Adoulin = {}
	sets.engaged.Apocalypse.SomeAcc.Adoulin = {}
	sets.engaged.Apocalypse.Acc.Adoulin = {}
	sets.engaged.Apocalypse.FullAcc.Adoulin = {}
	sets.engaged.Apocalypse.Fodder.Adoulin = {}
	
    sets.engaged.Apocalypse.AM = {}
	sets.engaged.Apocalypse.SomeAcc.AM = {}
	sets.engaged.Apocalypse.Acc.AM = {}
	sets.engaged.Apocalypse.FullAcc.AM = {}
	sets.engaged.Apocalypse.Fodder.AM = {}
	
    sets.engaged.Apocalypse.Adoulin.AM = {}
	sets.engaged.Apocalypse.SomeAcc.Adoulin.AM = {}
	sets.engaged.Apocalypse.Acc.Adoulin.AM = {}
	sets.engaged.Apocalypse.FullAcc.Adoulin.AM = {}
	sets.engaged.Apocalypse.Fodder.Adoulin.AM = {}

	sets.engaged.Apocalypse.PDT = {}
	sets.engaged.Apocalypse.SomeAcc.PDT = {}
	sets.engaged.Apocalypse.Acc.PDT = {}
	sets.engaged.Apocalypse.FullAcc.PDT = {}
	sets.engaged.Apocalypse.Fodder.PDT = {}
	
	sets.engaged.Apocalypse.PDT.Adoulin = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.Adoulin = {}
	sets.engaged.Apocalypse.Acc.PDT.Adoulin = {}
	sets.engaged.Apocalypse.FullAcc.PDT.Adoulin = {}
	sets.engaged.Apocalypse.Fodder.PDT.Adoulin = {}
	
	sets.engaged.Apocalypse.PDT.AM = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.AM = {}
	sets.engaged.Apocalypse.Acc.PDT.AM = {}
	sets.engaged.Apocalypse.FullAcc.PDT.AM = {}
	sets.engaged.Apocalypse.Fodder.PDT.AM = {}
	
	sets.engaged.Apocalypse.PDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.Acc.PDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.FullAcc.PDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.Fodder.PDT.Adoulin.AM = {}
	
	sets.engaged.Apocalypse.PDT.Charge = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.Charge = {}
	sets.engaged.Apocalypse.Acc.PDT.Charge = {}
	sets.engaged.Apocalypse.FullAcc.PDT.Charge = {}
	sets.engaged.Apocalypse.Fodder.PDT.Charge = {}
	
	sets.engaged.Apocalypse.PDT.Adoulin.Charge = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.Adoulin.Charge = {}
	sets.engaged.Apocalypse.Acc.PDT.Adoulin.Charge = {}
	sets.engaged.Apocalypse.FullAcc.PDT.Adoulin.Charge = {}
	sets.engaged.Apocalypse.Fodder.PDT.Adoulin.Charge = {}
	
	sets.engaged.Apocalypse.PDT.Charge.AM = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.Charge.AM = {}
	sets.engaged.Apocalypse.Acc.PDT.Charge.AM = {}
	sets.engaged.Apocalypse.FullAcc.PDT.Charge.AM = {}
	sets.engaged.Apocalypse.Fodder.PDT.Charge.AM = {}
	
	sets.engaged.Apocalypse.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Apocalypse.SomeAcc.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Apocalypse.Acc.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Apocalypse.FullAcc.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Apocalypse.Fodder.PDT.Adoulin.Charge.AM = {}

	sets.engaged.Apocalypse.MDT = {}
	sets.engaged.Apocalypse.SomeAcc.MDT = {}
	sets.engaged.Apocalypse.Acc.MDT = {}
	sets.engaged.Apocalypse.FullAcc.MDT = {}
	sets.engaged.Apocalypse.Fodder.MDT = {}
	
	sets.engaged.Apocalypse.MDT.Adoulin = {}
	sets.engaged.Apocalypse.SomeAcc.MDT.Adoulin = {}
	sets.engaged.Apocalypse.Acc.MDT.Adoulin = {}
	sets.engaged.Apocalypse.FullAcc.MDT.Adoulin = {}
	sets.engaged.Apocalypse.Fodder.MDT.Adoulin = {}
	
	sets.engaged.Apocalypse.MDT.AM = {}
	sets.engaged.Apocalypse.SomeAcc.MDT.AM = {}
	sets.engaged.Apocalypse.Acc.MDT.AM = {}
	sets.engaged.Apocalypse.FullAcc.MDT.AM = {}
	sets.engaged.Apocalypse.Fodder.MDT.AM = {}
	
	sets.engaged.Apocalypse.MDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.SomeAcc.MDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.Acc.MDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.FullAcc.MDT.Adoulin.AM = {}
	sets.engaged.Apocalypse.Fodder.MDT.Adoulin.AM = {}
	
-- Ragnarok melee sets
    sets.engaged.Ragnarok = {}
	sets.engaged.Ragnarok.SomeAcc = {}
	sets.engaged.Ragnarok.Acc = {}
	sets.engaged.Ragnarok.FullAcc = {}
	sets.engaged.Ragnarok.Fodder = {}
	
    sets.engaged.Ragnarok.Adoulin = {}
	sets.engaged.Ragnarok.SomeAcc.Adoulin = {}
	sets.engaged.Ragnarok.Acc.Adoulin = {}
	sets.engaged.Ragnarok.FullAcc.Adoulin = {}
	sets.engaged.Ragnarok.Fodder.Adoulin = {}
	
    sets.engaged.Ragnarok.AM = {}
	sets.engaged.Ragnarok.SomeAcc.AM = {}
	sets.engaged.Ragnarok.Acc.AM = {}
	sets.engaged.Ragnarok.FullAcc.AM = {}
	sets.engaged.Ragnarok.Fodder.AM = {}
	
    sets.engaged.Ragnarok.Adoulin.AM = {}
	sets.engaged.Ragnarok.SomeAcc.Adoulin.AM = {}
	sets.engaged.Ragnarok.Acc.Adoulin.AM = {}
	sets.engaged.Ragnarok.FullAcc.Adoulin.AM = {}
	sets.engaged.Ragnarok.Fodder.Adoulin.AM = {}

	sets.engaged.Ragnarok.PDT = {}
	sets.engaged.Ragnarok.SomeAcc.PDT = {}
	sets.engaged.Ragnarok.Acc.PDT = {}
	sets.engaged.Ragnarok.FullAcc.PDT = {}
	sets.engaged.Ragnarok.Fodder.PDT = {}
	
	sets.engaged.Ragnarok.PDT.Adoulin = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.Adoulin = {}
	sets.engaged.Ragnarok.Acc.PDT.Adoulin = {}
	sets.engaged.Ragnarok.FullAcc.PDT.Adoulin = {}
	sets.engaged.Ragnarok.Fodder.PDT.Adoulin = {}
	
	sets.engaged.Ragnarok.PDT.AM = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.AM = {}
	sets.engaged.Ragnarok.Acc.PDT.AM = {}
	sets.engaged.Ragnarok.FullAcc.PDT.AM = {}
	sets.engaged.Ragnarok.Fodder.PDT.AM = {}
	
	sets.engaged.Ragnarok.PDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.Acc.PDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.FullAcc.PDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.Fodder.PDT.Adoulin.AM = {}
	
	sets.engaged.Ragnarok.PDT.Charge = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.Charge = {}
	sets.engaged.Ragnarok.Acc.PDT.Charge = {}
	sets.engaged.Ragnarok.FullAcc.PDT.Charge = {}
	sets.engaged.Ragnarok.Fodder.PDT.Charge = {}
	
	sets.engaged.Ragnarok.PDT.Adoulin.Charge = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.Adoulin.Charge = {}
	sets.engaged.Ragnarok.Acc.PDT.Adoulin.Charge = {}
	sets.engaged.Ragnarok.FullAcc.PDT.Adoulin.Charge = {}
	sets.engaged.Ragnarok.Fodder.PDT.Adoulin.Charge = {}
	
	sets.engaged.Ragnarok.PDT.Charge.AM = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.Charge.AM = {}
	sets.engaged.Ragnarok.Acc.PDT.Charge.AM = {}
	sets.engaged.Ragnarok.FullAcc.PDT.Charge.AM = {}
	sets.engaged.Ragnarok.Fodder.PDT.Charge.AM = {}
	
	sets.engaged.Ragnarok.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Ragnarok.SomeAcc.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Ragnarok.Acc.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Ragnarok.FullAcc.PDT.Adoulin.Charge.AM = {}
	sets.engaged.Ragnarok.Fodder.PDT.Adoulin.Charge.AM = {}

	sets.engaged.Ragnarok.MDT = {}
	sets.engaged.Ragnarok.SomeAcc.MDT = {}
	sets.engaged.Ragnarok.Acc.MDT = {}
	sets.engaged.Ragnarok.FullAcc.MDT = {}
	sets.engaged.Ragnarok.Fodder.MDT = {}
	
	sets.engaged.Ragnarok.MDT.Adoulin = {}
	sets.engaged.Ragnarok.SomeAcc.MDT.Adoulin = {}
	sets.engaged.Ragnarok.Acc.MDT.Adoulin = {}
	sets.engaged.Ragnarok.FullAcc.MDT.Adoulin = {}
	sets.engaged.Ragnarok.Fodder.MDT.Adoulin = {}
	
	sets.engaged.Ragnarok.MDT.AM = {}
	sets.engaged.Ragnarok.SomeAcc.MDT.AM = {}
	sets.engaged.Ragnarok.Acc.MDT.AM = {}
	sets.engaged.Ragnarok.FullAcc.MDT.AM = {}
	sets.engaged.Ragnarok.Fodder.MDT.AM = {}
	
	sets.engaged.Ragnarok.MDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.SomeAcc.MDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.Acc.MDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.FullAcc.MDT.Adoulin.AM = {}
	sets.engaged.Ragnarok.Fodder.MDT.Adoulin.AM = {}
]]--

	-- Weapons sets
	sets.weapons.None = {}
	sets.weapons.Caladbolg = {main="Caladbolg",sub="Utu Grip"} 
	sets.weapons.CaladbolgACC = {main="Caladbolg",sub="Utu Grip"} 
	sets.weapons.Ragnarok = {main="Ragnarok",sub="Utu Grip"} 
	sets.weapons.Apocalypse = {main="Apocalypse",sub="Utu Grip"} 
	sets.weapons.ApocalypseACC = {main="Apocalypse",sub="Utu Grip"} 
	sets.weapons.Naegling = {main="Naegling",sub="Blurred Shield +1"} 
	sets.weapons.Loxotic = {main="Loxotic Mace +1",sub="Blurred Shield +1"} 
	sets.weapons.Liberator = {main="Liberator",sub="Utu Grip"} 
	sets.weapons.LiberatorACC = {main="Liberator",sub="Utu Grip"}
	
	--Extra Special Sets
	
	sets.buff.Souleater = {}
	sets.buff.Doom = set_combine(sets.buff.Doom, {})
	sets.buff.Sleep = {head="Frenzy Sallet"}
	sets.latent_refresh = {waist="Fucho-no-Obi"}


	sets.idle = {
	ammo="Amar Cluster",
    body="Lugra Cloak +1",
    hands="Sakpata's Gauntlets",
    legs="Carmine Cuisses +1",
    feet="Volte Sollerets",
    neck="Bale Choker",
    waist="Plat. Mog. Belt",
    left_ear="Cessance Earring",
    right_ear="Infused Earring",
    left_ring="Warp Ring",
    right_ring="Murky Ring",
    back="Reiki Cloak"}
	
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {Ammo="Perfect Lucky Egg",feet="Volte Boots",waist="Chaac Belt",head="White Rarab Cap +1"})
		
    end
	
	function job_state_change(stateField, newValue, oldValue)
		if stateField == 'Weapons' then
			if newValue == 'Caladbolg' then
				set_macro_page(1,4)
			elseif newValue == 'CaladbolgACC' then
				set_macro_page(1,4)
			elseif newValue == 'Ragnarok' then
				set_macro_page(5,4)
			elseif newValue == 'Apocalypse' then
				set_macro_page(4,4)
			elseif newValue == 'ApocalypseACC' then
				set_macro_page(4,4)
			elseif newValue == 'Naegling' then
				set_macro_page(3,4)
			elseif newValue == 'Loxotic' then
				set_macro_page(3,4)
			elseif newValue == 'Liberator' then
				set_macro_page(2,4)
			elseif newValue == 'LiberatorACC' then
				set_macro_page(2,4)
			end
			if stateField == 'Weapon Mode' then
				select_engaged_set()
			end
		end
	end
	
-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- Default macro set/book
    if player.sub_job == 'WAR' then
        set_macro_page(7, 4)
	elseif player.sub_job == 'SAM' then
		set_macro_page(1, 4)
    elseif player.sub_job == 'DNC' then
        set_macro_page(10, 4)
    elseif player.sub_job == 'THF' then
        set_macro_page(6, 4)
    else
        set_macro_page(1, 4)
    end
end

function set_lockstyle()
    send_command('wait 6; input /lockstyleset 02')
end