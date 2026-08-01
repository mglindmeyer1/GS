texts = require('texts')

function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    WeaponMode = 1
    HybridMode = 'Off'
    IdleMode = 'Normal'

    HUD = texts.new('${current_string}',{
        pos={x=1200,y=200},
        text={font='Consolas',size=12},
        bg={alpha=150},
        flags={draggable=true}
    })
    HUD:show()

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

    -- Weapons
    sets.weapons = {}
    sets.weapons.Naegling = {
        main="Naegling",
        sub="Gleti's Knife",
    }

    sets.weapons.Ranged = {
        main="Naegling",
        sub="Lanun Knife",
    }

    sets.weapons.Evisceration = {
        main="Gleti's Knife",
        sub="Blurred Knife +1"
        
    }

    -- Weaponskills
    sets.precast.WS = {
        head="Adhemar Bonnet +1", body="Adhemar Jacket +1", hands="Adhemar Wristbands +1",
        legs="Meg. Chausses +2", feet="Herculean Boots", neck="Caro Necklace",
        waist="Grunfeld Rope", ear1="Ishvara Earring", ear2="Brutal Earring",
        ring1="Petrov Ring", ring2="Rajas Ring",
        back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%',}},
    }

    sets.precast.WS['Savage Blade'] = {
        head="Herculean Helm", body="Adhemar Jacket +1", hands="Adhemar Wristbands +1",
        legs="Meg. Chausses +2", feet="Herculean Boots", neck="Caro Necklace",
        waist="Grunfeld Rope", ear1="Ishvara Earring", ear2="Brutal Earring",
        ring1="Petrov Ring", ring2="Rajas Ring",
        back={ name="Camulus's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
    }

    -- Ranged Attack
    sets.precast.RA = {}

    sets.midcast.RA = {
        head="Malignance Chapeau",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        legs="Malignance Tights",
        feet="Malignance Boots",
    }

    -- Quick Draw
    sets.midcast['Quick Draw'] = {
        head="", body="", hands="", legs="", feet="",
        neck="", waist="", ear1="", ear2="", ring1="", ring2="", back=""
    }

    -- Idle
    sets.idle = {
        range="Holliday", ammo="Bronze Bullet",
        head="Rawhide Mask", body="Adhemar Jacket +1", hands="Adhemar Wristbands +1",
        legs="Mummu Kecks +1", feet="Herculean Boots",
        neck="Lissome Necklace", waist="Flume Belt",
        ear1="Eabani earring", ear2="Infused Earring",
        ring1="Warp Ring", ring2="Shneddick Ring", back="Moonbeam Cape"
    }

    sets.idle.DT = set_combine(sets.idle,{
        neck="Loricate Torque +1",
        ring1="Defending Ring",
        back="Moonbeam Cape",
    })

    -- Engaged
    sets.engaged = {
        range="Holliday", ammo="Bronze Bullet",
        head="Adhemar Bonnet +1",
        body="Adhemar Jacket +1",
        hands="Adhemar Wristbands +1",
        legs="Mummu Kecks +1",
        feet="Herculean Boots",
        neck="Lissome Necklace",
        waist="Windbuffet Belt",
        left_ear="Mache Earring",
        right_ear="Chasseur's Earring +1",
        left_ring="Petrov Ring",
        right_ring="Rajas Ring",
        back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20',}},
    }

    sets.engaged.DT = set_combine(sets.engaged,{
        neck="Loricate Torque +1",
        ring1="Defending Ring",
        ring2="Gelatinous Ring +1",
        back="Moonbeam Cape",
    })
end


function update_hud()
    if not HUD then return end

    local weapon = "Unknown"
    if WeaponMode == 1 then
        weapon = "Naegling"
    elseif WeaponMode == 2 then
        weapon = "Ranged"
    elseif WeaponMode == 3 then
        weapon = "Evisceration"
    end

    HUD.current_string =
        'COR STATUS\n' ..
        'Weapon : ' .. weapon .. '\n' ..
        'Hybrid : ' .. HybridMode .. '\n' ..
        'Idle   : ' .. IdleMode
end

function file_unload()
    if HUD then
        HUD:destroy()
    end
end

function precast(spell)
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])

    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)

    elseif spell.action_type == 'Ranged Attack' then
        equip(sets.precast.RA)

    elseif spell.type == 'WeaponSkill' then
        if sets.precast.WS[spell.name] then
            equip(sets.precast.WS[spell.name])
        else
            equip(sets.precast.WS)
        end
    end
end

function midcast(spell)
    if spell.action_type == 'Ranged Attack' then
        equip(sets.midcast.RA)

    elseif spell.name == 'Quick Draw' then
        equip(sets.midcast['Quick Draw'])

    elseif spell.name:contains('Roll') then
        equip(sets.precast.JA['Phantom Roll'])
    end
end

function aftercast(spell)
    status_change(player.status)
    update_hud()
end

function status_change(new, old)
    if new == 'Engaged' then
        if HybridMode == 'DT' then
            equip(sets.engaged.DT)
        else
            equip(sets.engaged)
        end
    else
        if IdleMode == 'DT' then
            equip(sets.idle.DT)
        else
            equip(sets.idle)
        end
    end
end

function self_command(cmd)

    if cmd == 'weapon' then

        WeaponMode = WeaponMode + 1
        if WeaponMode > 3 then WeaponMode = 1 end

        if WeaponMode == 1 then
            equip(sets.weapons.Naegling)
            add_to_chat(122,'Weapon Mode: Naegling')
            update_hud()
        elseif WeaponMode == 2 then
            equip(sets.weapons.Ranged)
            add_to_chat(122,'Weapon Mode: Ranged')
            update_hud()
        elseif WeaponMode == 3 then
            equip(sets.weapons.Evisceration)
            add_to_chat(122,'Weapon Mode: Evisceration')
            update_hud()
        end

    elseif cmd == 'hybrid' then

        if HybridMode == 'Off' then
            HybridMode = 'DT'
        else
            HybridMode = 'Off'
        end

        add_to_chat(122,'Hybrid Mode: '..HybridMode)
        update_hud()
        status_change(player.status)

    elseif cmd == 'idle' then

        if IdleMode == 'Normal' then
            IdleMode = 'DT'
        elseif IdleMode == 'DT' then
            IdleMode = 'Normal'
        else
            IdleMode = 'Normal'
        end

        add_to_chat(122,'Idle Mode: '..IdleMode)
        update_hud()
        status_change(player.status)
    end
end
