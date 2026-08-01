
texts = require('texts')

-- Load saved settings
settings = {}
local settings_file = windower.addon_path .. 'AneyBRD_settings.lua'
local f = io.open(settings_file, 'r')
if f then
    local data = f:read('*a')
    f:close()
    local func = loadstring('return ' .. data)
    if func then
        settings = func() or {}
    end
end

-- Default DT mode and position
DT_mode = settings.DT_mode or false
local x_pos = settings.x or 1250
local y_pos = settings.y or 50

-- Create onscreen DT display (smaller and compact)
dt_display = texts.new({
    pos = {x = x_pos, y = y_pos},
    text = {font = 'Arial', size = 10, stroke = {width = 1, alpha = 180}},
    bg = {alpha = 120},
    flags = {draggable = true},
})
dt_display:hide()

-- Save settings helper
function save_settings()
    settings.DT_mode = DT_mode
    local x, y = dt_display:pos()
    settings.x, settings.y = x, y
    local f = io.open(settings_file, 'w+')
    if f then
        f:write('{\n')
        f:write(('  DT_mode = %s,\n'):format(tostring(DT_mode)))
        f:write(('  x = %d,\n'):format(settings.x))
        f:write(('  y = %d\n'):format(settings.y))
        f:write('}')
        f:close()
    end
end

-- Update onscreen display
function update_dt_display()
    if DT_mode then
        dt_display:text('DT:ON')
        dt_display:color(0, 255, 100) -- green
        dt_display:show()
    else
        dt_display:text('DT:OFF')
        dt_display:color(255, 100, 100) -- red
        dt_display:show()
        coroutine.schedule(function()
            if not DT_mode then
                dt_display:hide()
            end
        end, 3)
    end
    save_settings()
end


DT_mode = false

function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

windower.send_command('bind f10 gs c DT')

function self_command(command)
    if command == 'toggle DT' or command == 'DT' then
        DT_mode = not DT_mode
        update_dt_display()

        if DT_mode then
            windower.add_to_chat(8,'[DT mode: ON]')
            if player.status == 'Engaged' then
                equip(sets.engaged.DT)
                windower.add_to_chat(8,'[Equipped: Engaged DT Set]')
            else
                equip(sets.DT)
                windower.add_to_chat(8,'[Equipped: Idle DT Set]')
            end
        else
            windower.add_to_chat(8,'[DT mode: OFF]')
            if player.status == 'Engaged' then
                equip(sets.engaged)
                windower.add_to_chat(8,'[Equipped: Engaged Set]')
            else
                equip(sets.idle)
                windower.add_to_chat(8,'[Equipped: Idle Set]')
            end
        end
        save_settings()
    end
end


    -- Fast Cast
    sets.precast.FC = {
        head="Bunzi's Hat", neck="Voltsurge Torque", ear1="Etiolation Earring", ear2="Loquacious Earring",
        body="Inyanga Jubbah +2", hands="Gendewitha Gages", ring1="Prolix Ring", ring2="Lebeche Ring",
        back={name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}}, 
        waist="Embla Sash", legs="Ayanmo Cosciales +2", feet="Fili Cothurnes +2"
    }

    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Nightingale'] = {feet=""}
    sets.precast.JA['Troubadour'] = {body=""}
    sets.precast.JA['Soul Voice'] = {legs=""}

    -- Song Precast (Fast Cast)
    sets.precast.Song = set_combine(sets.precast.FC, { head="Fili Calot"
        -- Replace with song precast gear
    })

    sets.precast.Song = set_combine(sets.precast.FC, { range="Marsyas", head="Fili Calot"
        -- Replace with song precast gear
    })

        -- Weapon Skills
    sets.precast.WS = {
    range={ name="Linos", augments={'Accuracy+14 Attack+14','Weapon skill damage +3%','DEX+8',}},
    head="Bunzi's Hat",
    body="Bihu Jstcorps. +3",
    hands="Bunzi's Gloves",
    legs={ name="Telchine Braconi", augments={'Accuracy+15 Attack+15','"Dbl.Atk."+3','STR+7 DEX+7',}},
    feet={ name="Telchine Pigaches", augments={'Accuracy+15 Attack+15','"Dbl.Atk."+3','STR+7 DEX+7',}},
    neck={ name="Bard's Charm +1", augments={'Path: A',}},
    waist="Grunfeld Rope",
    left_ear="Brutal Earring",
    right_ear="Ishvara Earring",
    left_ring="Petrov Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}},
    }
    
    sets.precast.WS['Mordant Rime'] = set_combine(sets.precast.WS, {
        -- CHR-focused tweaks go here later
        back={name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
    })

    sets.precast.WS['Rudra\'s Storm'] = set_combine(sets.precast.WS, {
        -- DEX/WSD tweaks go here later
        back={name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
    })

    sets.precast.WS['Savag Blade'] = set_combine(sets.precast.WS, {
        -- STR/WSD tweaks go here later
        back={name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
    })


    -- Song Midcast
    sets.midcast.Song = {range="Miracle Cheer",
        head="Inyanga Tiara +2", body="Fili Hongreline +2", hands="Inyanga Dastanas +2", 
        legs="Inyanga Shalwar +2", feet="Brioso Slippers +2",neck="Moonbow Whistle", waist="Aswang Sash", 
        ear1="", ear2="Fili Earring", ring1="Stikini Ring +1", ring2="Inyanga Ring", 
        back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}}
    }

    sets.midcast['Honor March'] = set_combine(sets.midcast.Song, {
    range="Marsyas",
    head="Fili Calot", body="Fili Hongreline +2", hands="Fili Manchettes +2", 
    legs="Inyanga Shalwar +2", feet="Brioso Slippers +2",neck="Moonbow Whistle",
  
    })

    -- Song Midcast Buffing
    sets.midcast.BuffSong = set_combine(sets.midcast.Song, {head="Fili Calot", body="Fili Hongreline +2", 
        hands="Fili Manchettes +2",legs="Fili Rhingrave +2", feet="Fili Cothurnes +2",waist="Swift Belt"
        -- Buff duration gear
    })

    -- Song Midcast Debuffing (like Elegy)
    sets.midcast.DebuffSong = set_combine(sets.midcast.Song, {range="Miracle Cheer",
    head="Brioso Roundlet +2", body="Fili Hongreline +2", hands="Brioso Cuffs +2", 
    legs="Inyanga Shalwar +2", feet="Brioso Slippers +2",neck="Moonbow Whistle", waist="Ovate Rope", 
    ear1="", ear2="Fili Earring", ring1="Stikini Ring +1", ring2="Inyanga Ring", 
    back={name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}}
        -- Magic accuracy gear
    })

    sets.midcast.Lullaby = set_combine(sets.midcast.DebuffSong, {
        -- Replace these with your Lullaby+ gear
        range="Blurred Harp",
  
    })


    -- Cure Midcast (optional)
    sets.midcast.Cure = {
        head="Vanya Hood", neck="Loricate Torque +1", ear1="Loquacious Earring", ear2="Mendi. Earring",
        body="Kaykaus Bliaut", hands="Telchine Gloves", ring1="Janniston Ring",ring2 = "Lebeche Ring",
        back="Tempered Cape +1", waist="Bishop's Sash", legs="Kaykaus Tights", feet="Kaykaus Boots"
    }

        -- Idle
    sets.idle = {
        head="Bunzi's Hat", body="Fili Hongreline +2", hands="Fili Manchettes +2", 
        legs="Fili Rhingrave +2", feet="Fili Cothurnes +2", neck="Loricate Torque +1", waist="Flume Belt", 
        ear1="Etiolation Earring", ear2="Alabaster Earring", ring1="Murky Ring", ring2="Shadow Ring", back="Shadow Mantle"
    }

    -- Engaged
    sets.engaged = {
    range={ name="Linos", augments={'Accuracy+14 Attack+14','Weapon skill damage +3%','DEX+8',}},
    head="Bunzi's Hat",
    body="Ayanmo Corazza +2",
    hands="Bunzi's Gloves",
    legs={ name="Telchine Braconi", augments={'Accuracy+15 Attack+15','"Dbl.Atk."+3','STR+7 DEX+7',}},
    feet={ name="Telchine Pigaches", augments={'Accuracy+15 Attack+15','"Dbl.Atk."+3','STR+7 DEX+7',}},
    neck={ name="Bard's Charm +1", augments={'Path: A',}},
    waist="Windbuffet Belt",
    left_ear="Brutal Earring",
    right_ear="Digni. Earring",
    left_ring="Chirich Ring",
    right_ring="Chirich Ring",
    back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}},
    }

    -- DT (Idle-focused)
    sets.DT = {
        head="Bunzi's Hat", body="Fili Hongreline +2", hands="Fili Manchettes +2", 
        legs="Fili Rhingrave +2", feet="Fili Cothurnes +2", neck="Loricate Torque +1", waist="Flume Belt", 
        ear1="Etiolation Earring", ear2="Alabaster Earring", ring1="Murky Ring", ring2="Shadow Ring", back="Shadow Mantle"
    }

    -- Engaged DT (hybrid defensive melee)
    sets.engaged.DT = {
        head="Aya. Zucchetto +2", body="Ayanmo Corazza +2", hands="Bunzi's Gloves", 
        legs="Aya. Cosciales +2", feet="Aya. Gambieras +2", neck="Loricate Torque +1", waist="Sailfi Belt",
        ear1="Etiolation Earring", ear2="Alabaster Earring", ring1="Murky Ring", ring2="Petrov Ring", back="Umbra Cape"
    }
end

function precast(spell)
    if spell.type == 'WeaponSkill' then
        if sets.precast.WS[spell.name] then
            equip(sets.precast.WS[spell.name])
        else
            equip(sets.precast.WS)
        end
        return
    end

    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
    elseif spell.skill == 'Singing' then
        equip(sets.precast.Song)
    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    end
end


function midcast(spell)
    if spell.skill == 'Singing' then
        if spell.name == 'Honor March' then
            equip(sets.midcast['Honor March'])
        elseif spell.name:contains('Lullaby') then
            equip(sets.midcast.Lullaby)
        elseif spell.target.type == 'SELF' then
            equip(sets.midcast.BuffSong)
        else
            equip(sets.midcast.DebuffSong)
        end
    elseif spell.skill == 'Healing Magic' then
        equip(sets.midcast.Cure)
    end
end

function aftercast(spell)
    -- Always return to correct gear after any spell or action
    if DT_mode then
        if player.status == 'Engaged' then
            equip(sets.engaged.DT)
            windower.add_to_chat(8,'[Equipped: Engaged DT Set]')
        else
            equip(sets.DT)
            windower.add_to_chat(8,'[Equipped: Idle DT Set]')
        end
    else
        if player.status == 'Engaged' then
            equip(sets.engaged)
            windower.add_to_chat(8,'[Equipped: Engaged Set]')
        else
            equip(sets.idle)
            windower.add_to_chat(8,'[Equipped: Idle Set]')
        end
    end
end

function status_change(new, old)
    if DT_mode then
        if new == 'Engaged' then
            equip(sets.engaged.DT)
            windower.add_to_chat(8,'[Equipped: Engaged DT Set]')
        else
            equip(sets.DT)
            windower.add_to_chat(8,'[Equipped: Idle DT Set]')
        end
    else
        if new == 'Engaged' then
            equip(sets.engaged)
            windower.add_to_chat(8,'[Equipped: Engaged Set]')
        else
            equip(sets.idle)
            windower.add_to_chat(8,'[Equipped: Idle Set]')
        end
    end
end