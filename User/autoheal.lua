res = require('resources')

-- Settings
cure_threshold = 70   -- % HP to trigger Cure
cure_cooldown = 3     -- Seconds between Cure casts
min_mp_to_cast = 10   -- Minimum MP needed to cast Cure
buff_cooldown = 10    -- Seconds between buff casts
status_cooldown = 5   -- Seconds between status removal casts
refresh_cooldown = 15 -- Seconds between Refresh casts
safe_distance = 4     -- Minimum distance to stop following
max_follow_distance = 6  -- Maximum distance before re-following
follow_target = "Lazural"  -- Set the player to follow
last_cure_time = 0
last_buff_time = 0
last_status_time = 0
last_refresh_time = 0

-- Define job priority
tank_roles = {"PLD", "RUN", "NIN", "WAR"}
mp_jobs = {"WHM", "BLM", "RDM", "SCH", "PLD"}
melee_jobs = {"WAR", "MNK", "THF", "DRK", "SAM", "NIN", "DRG", "BLU"}

windower.register_event('prerender', function()
    local party = windower.ffxi.get_party()
    local current_time = os.clock()
    
    if not party or not party.party1 then return end

    -- Auto-Follow
    follow_logic()

    -- Auto-Heal
    if current_time - last_cure_time > cure_cooldown then
        auto_heal_logic()
        last_cure_time = current_time
    end

    -- Auto-Status Removal
    if current_time - last_status_time > status_cooldown then
        check_and_remove_status()
        last_status_time = current_time
    end

    -- Auto-Buff
    if current_time - last_buff_time > buff_cooldown then
        check_and_cast_buffs()
        last_buff_time = current_time
    end

    -- Auto-Refresh (only if MP < 50%)
    if current_time - last_refresh_time > refresh_cooldown then
        check_and_cast_refresh()
        last_refresh_time = current_time
    end
end)

-- **Auto-Follow Logic**
function follow_logic()
    local player = windower.ffxi.get_player()
    local follow_target_data = windower.ffxi.get_mob_by_name(follow_target)

    if player and follow_target_data and follow_target_data.valid_target then
        local distance = math.sqrt((player.x - follow_target_data.x)^2 + (player.y - follow_target_data.y)^2)

        if distance > max_follow_distance then
            windower.send_command('input /follow ' .. follow_target)
        elseif distance < safe_distance then
            windower.send_command('input /follow stop')
        end
    end
end

-- **Auto-Healing Function**
function auto_heal_logic()
    local lowest_member = nil
    local lowest_hpp = 100
    local party = windower.ffxi.get_party()

    for i = 1, 5 do
        local member = party['p' .. i]
        if member and member.hpp < cure_threshold and member.hpp < lowest_hpp then
            lowest_member = member
            lowest_hpp = member.hpp
        end
    end

    if lowest_member then
        cast_best_cure(lowest_member)
    end
end

-- **Check if Member Uses MP (for Refresh)**
function is_mp_user(member)
    if member and member.main_job then
        for _, job in ipairs(mp_jobs) do
            if member.main_job == job then
                return true
            end
        end
    end
    return false
end

-- **Auto-Healing Function**
function cast_best_cure(target)
    local missing_hp = 100 - target.hpp
    local player = windower.ffxi.get_player()
    local spell_to_cast = nil

    -- Choose best Cure spell based on missing HP and MP availability
    if missing_hp > 60 and player.vitals.mp >= 135 then
        spell_to_cast = 'Cure IV'
    elseif missing_hp > 40 and player.vitals.mp >= 80 then
        spell_to_cast = 'Cure III'
    elseif missing_hp > 20 and player.vitals.mp >= 40 then
        spell_to_cast = 'Cure II'
    elseif player.vitals.mp >= 10 then
        spell_to_cast = 'Cure'
    end

    if spell_to_cast then
        windower.send_command('input /ma "' .. spell_to_cast .. '" ' .. target.name)
    end
end

-- **Auto-Status Removal Function**
function check_and_remove_status()
    local ailments = {
        ['Paralyze'] = 'Paralyna',
        ['Silence'] = 'Silena',
        ['Blind'] = 'Blindna',
        ['Poison'] = 'Poisona',
        ['Curse'] = 'Cursna',
        ['Petrification'] = 'Stona',
        ['Disease'] = 'Viruna'
    }

    for ailment, spell in pairs(ailments) do
        if buffactive[ailment] then
            windower.send_command('input /ma "' .. spell .. '" <me>')
            return
        end
    end
end

-- **Auto-Buffing Function**
function check_and_cast_buffs()
    local buffs = {}

    -- Prioritized Buffs (Haste II > Protectra > Shellra > Regen > Barspells)
    buffs['Haste'] = {spell = 'Haste II', mp_cost = 80, target = '<me>'}
    buffs['Protect'] = {spell = 'Protectra IV', mp_cost = 100, target = '<me>'}
    buffs['Shell'] = {spell = 'Shellra IV', mp_cost = 100, target = '<me>'}
    buffs['Regen'] = {spell = 'Regen', mp_cost = 15, target = '<me>'}

    -- Additional buffs if RDM/SCH is present
    if windower.ffxi.get_player().main_job == 'RDM' or windower.ffxi.get_player().sub_job == 'SCH' then
        buffs['Phalanx'] = {spell = 'Phalanx', mp_cost = 40, target = '<me>'}
        buffs['Stoneskin'] = {spell = 'Stoneskin', mp_cost = 29, target = '<me>'}
        buffs['Blink'] = {spell = 'Blink', mp_cost = 30, target = '<me>'}
    end

    -- Cast missing buffs in priority order
    for buff, data in pairs(buffs) do
        if not buffactive[buff] and windower.ffxi.get_player().vitals.mp >= data.mp_cost then
            windower.send_command('input /ma "' .. data.spell .. '" ' .. data.target)
            return
        end
    end
end

-- **Check RDM JP Gifts for Refresh III eligibility**
function can_cast_refresh_iii()
    local job_points = windower.ffxi.get_player().job_points
    if job_points and job_points['rdm'] and job_points['rdm'].jp_spent >= 1200 then
        return true
    end
    return false
end

-- **Auto-Refresh Function (MP < 50%)**
function check_and_cast_refresh()
    local player = windower.ffxi.get_player()

    -- Determine the highest available Refresh spell
    local refresh_spell = nil
    if player.main_job == 'RDM' and player.main_job_level >= 96 and can_cast_refresh_iii() then
        refresh_spell = 'Refresh III'
    elseif player.main_job == 'RDM' and player.main_job_level >= 40 then
        refresh_spell = 'Refresh II'
    else
        refresh_spell = 'Refresh'
    end

    -- Apply Refresh only if the target is an MP-based job
    for i = 1, 5 do
        local member = windower.ffxi.get_party()['p' .. i]
        if member and is_mp_user(member) and not buffactive['Refresh'] and player.vitals.mp >= 40 then
            windower.send_command('input /ma "' .. refresh_spell .. '" ' .. member.name)
            return
        end
    end
end


