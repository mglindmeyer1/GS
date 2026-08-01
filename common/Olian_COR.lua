
function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    -- Fast Cast
    sets.precast.FC = {
        head="Haruspex Hat", neck="Voltsuge Torque", ear1="Loquasious Earring", ear2="",
        body="", hands="", ring1="Lebeche Ring", ring2="Prolix Ring",
        back="", waist="", legs="", feet=""
    }

    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Phantom Roll'] = {main="Lanun Knife",range="Compensator",head="Lanun Tricorne +2",hands="Chasseur's Gants",back="Camulus's Mantle"}
    sets.precast.JA['Wild Card'] = {body=""}
    sets.precast.JA['Random Deal'] = {body=""}
    sets.precast.JA['Quick Draw'] = {hands=""}

    -- Weaponskills
    sets.precast.WS = {head="Adhemar Bonnet", body="Adhemar Jacket", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
    feet="Herculean Boots", neck="Asperity Necklace", waist="Sailfi Belt", 
    ear1="Ishvara Earring", ear2="Brutal Earring", ring1="Petrov Ring", ring2="Rajas Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%',}},
}
    sets.precast.WS['Savage Blade'] = {
        head="Adhemar Bonnet", body="Adhemar Jacket", hands="Meg. Gloves +2", legs="Meg. Chausses +2", 
        feet="Herculean Boots", neck="Asperity Necklace", waist="Sailfi Belt", 
        ear1="Ishvara Earring", ear2="Brutal Earring", ring1="Petrov Ring", ring2="Epona's Ring",back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
    }

    -- Quick Draw (Midcast)
    sets.midcast['Quick Draw'] = {
        head="", body="", hands="", legs="", feet="",
        neck="", waist="", ear1="", ear2="", ring1="", ring2="", back=""
    }

    -- Idle
    sets.idle = {main="Kaja Sword", sub="Gleti's Knife", range="Holliday", ammo="Bronze Bullet",
        head="Lanun Tricorne +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2", legs="Meg. Chausses +2", feet="Meg. Jam. +2",
        neck="Loricate Torque +1", waist="Flume Belt", ear1="Eabani earring", ear2="Infused Earring", ring1="Shneddick Ring", ring2="Meghanada Ring", back="Solemnity Cape"
    }

    -- Engaged
    sets.engaged = {main="Kaja Sword", sub="Gleti's Knife", range="Holliday",ammo="Bronze Bullet",
    head={ name="Adhemar Bonnet", augments={'STR+10','DEX+10','Attack+15',}},
    body={ name="Adhemar Jacket", augments={'STR+10','DEX+10','Attack+15',}},
    hands="Adhemar Wristbands",
    legs="Meg. Chausses +2",
    feet="Herculean Boots",
    neck="Asperity Necklace",
    waist="Windbuffet Belt",
    left_ear="Brutal Earring",
    right_ear="Eabani Earring",
    left_ring="Meghanada Ring",
    right_ring="Rajas Ring",
    back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10',}},
    }
end

function precast(spell)
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
    
    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif spell.type == 'WeaponSkill' and sets.precast.WS[spell.name] then
        equip(sets.precast.WS[spell.name])
    else 
        equip(sets.precast.WS) 

    end
end

function midcast(spell)
    if spell.name == 'Quick Draw' then
        equip(sets.midcast['Quick Draw'])
    elseif spell.name:contains('Roll') then
        equip(sets.precast.JA['Phantom Roll'])
    end
end

function aftercast(spell)
    if player.status == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end

function status_change(new, old)
    if new == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end
