--========================================================--
-- Advanced Generic GearSwap Template
--========================================================--

config = require('config')
texts = require('texts')

defaults = {}
defaults.hud = {x=1200,y=200}
settings = config.load(defaults)

function get_sets()

    -- Modes
    state = {}

    state.Weapon = {
        index = 1,
        modes = {'Default'}
    }

    state.Combat = {
        index = 1,
        modes = {'TP','Accuracy','PDL','DT','Hybrid'}
    }

    state.Idle = {
        index = 1,
        modes = {'Normal','DT'}
    }

    state.Magic = {
        index = 1,
        modes = {'Normal','Accuracy','Burst'}
    }

    -- Gear Tables
    sets = {}
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}

    -- Weapons
    sets.weapons = {}

    sets.weapons.Default = {
        main="",
        sub="",
        range="",
        ammo="",
    }

    -- Fast Cast
    sets.precast.FC = {}

    -- Job Abilities
    sets.precast.JA = {}

    -- Weapon Skills
    sets.precast.WS = {}

    -- Magic
    sets.midcast.Cure = {}
    sets.midcast.Enhancing = {}
    sets.midcast.Enfeebling = {}
    sets.midcast.Elemental = {}
    sets.midcast.DarkMagic = {}
    sets.midcast.Divine = {}

    -- Ranged Attack
    sets.precast.RA = {}
    sets.midcast.RA = {}

    -- Idle
    sets.idle = {}

    sets.idle.DT = set_combine(sets.idle,{
    })

    -- Engaged
    sets.engaged = {}

    sets.engaged.DT = set_combine(sets.engaged,{
    })

    -- HUD
    HUD = texts.new('${current_string}',{
        pos={x=settings.hud.x,y=settings.hud.y},
        text={font='Consolas',size=12},
        bg={alpha=150},
        flags={draggable=true}
    })

    HUD:show()
    update_hud()
end


function current_state(name)
    return state[name].modes[state[name].index]
end

function cycle_state(name)
    local s = state[name]
    s.index = s.index + 1
    if s.index > #s.modes then
        s.index = 1
    end
    update_hud()
    status_change(player.status)
end


function update_hud()

    if not HUD then return end

    HUD:text(
        "JOB TEMPLATE
" ..
        "Weapon : " .. current_state('Weapon') .. "
" ..
        "Combat : " .. current_state('Combat') .. "
" ..
        "Idle   : " .. current_state('Idle') .. "
" ..
        "Magic  : " .. current_state('Magic')
    )
end

function equip_current_weapon()
    if sets.weapons[WeaponMode] then
        equip(sets.weapons[WeaponMode])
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

    elseif spell.skill == 'Healing Magic' then
        equip(sets.midcast.Cure)

    elseif spell.skill == 'Enhancing Magic' then
        equip(sets.midcast.Enhancing)

    elseif spell.skill == 'Enfeebling Magic' then
        equip(sets.midcast.Enfeebling)

    elseif spell.skill == 'Elemental Magic' then
        equip(sets.midcast.Elemental)

    elseif spell.skill == 'Dark Magic' then
        equip(sets.midcast.DarkMagic)

    elseif spell.skill == 'Divine Magic' then
        equip(sets.midcast.Divine)
    end
end

function aftercast(spell)
    status_change(player.status)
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

    equip_current_weapon()
    update_hud()
end

function self_command(cmd)

    if cmd == 'hybrid' then

        if HybridMode == 'Off' then
            HybridMode = 'DT'
        else
            HybridMode = 'Off'
        end

    elseif cmd == 'idle' then

        if IdleMode == 'Normal' then
            IdleMode = 'DT'
        else
            IdleMode = 'Normal'
        end

    elseif cmd == 'magic' then

        if MagicMode == 'Normal' then
            MagicMode = 'Accuracy'
        elseif MagicMode == 'Accuracy' then
            MagicMode = 'Burst'
        else
            MagicMode = 'Normal'
        end
    end

    update_hud()
    status_change(player.status)
end

function file_unload()

    if HUD then
        settings.hud.x = HUD:pos_x()
        settings.hud.y = HUD:pos_y()
        config.save(settings)
        HUD:destroy()
    end

end
