-- follow/follow.lua
texts = require('texts')

if not gearswap_state then
    gearswap_state = {}
end

gearswap_state.following = false
gearswap_state.follow_target = 'Lazural'

-- FOLLOW HUD SETUP
local follow_display = texts.new({
    text = 'FOLLOW: OFF',
    pos = {x = 1200, y = 20},
    bg = {alpha = 0},
    fg = {red = 255, green = 255, blue = 255},
    size = 12,
    bold = true,
    draggable = true,
    visible = true
})

function update_follow_display()
    if gearswap_state.following then
        follow_display:text('FOLLOW: ON')
        follow_display:color(0, 255, 0)
    else
        follow_display:text('FOLLOW: OFF')
        follow_display:color(255, 0, 0)
    end
end

update_follow_display()

function follow_self_command(command)
    if command == 'follow' then
        send_command('input /follow '..gearswap_state.follow_target)
        gearswap_state.following = true
        add_to_chat(200, '[FOLLOW] Now following '..gearswap_state.follow_target..'.')
        update_follow_display()
    elseif command == 'unfollow' then
        send_command('input /disengage')
        gearswap_state.following = false
        add_to_chat(200, '[FOLLOW] Stopped following.')
        update_follow_display()
    elseif command:startswith('follow_target') then
        local _, name = command:match('(%S+)%s+(%S+)')
        if name then
            gearswap_state.follow_target = name
            add_to_chat(200, '[FOLLOW] Follow target set to '..name..'.')
        else
            add_to_chat(123, '[FOLLOW] Usage: //gs c follow_target <name>')
        end
    end
end

-- AUTO RE-FOLLOW ON ZONE
windower.register_event('zone change', function()
    coroutine.schedule(function()
        coroutine.sleep(6)
        if gearswap_state.following and gearswap_state.follow_target then
            send_command('input /follow '..gearswap_state.follow_target)
            add_to_chat(200, '[FOLLOW] Resuming follow on '..gearswap_state.follow_target..'.')
        end
    end)
end)
