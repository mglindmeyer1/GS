res = require('resources')

-- **Haste Buff Values (Percentages)**
haste_buffs = {
    ['Haste'] = 15.0,
    ['Haste II'] = 30.0,
    ['March (Honor)'] = 16.99,
    ['March (Victory)'] = 14.99,
    ['March (Advancing)'] = 9.99,
    ['Geo-Haste'] = 30.0,
    ['Embrava'] = 25.0,
    ['Hasso'] = 10.0,
    ['Mighty Guard'] = 15.0,
    ['Last Resort (JA)'] = 15.0
}

-- **Dual Wield Job Traits**
dual_wield_traits = {
    ['NIN'] = {main = 35, sub = 25}, 
    ['DNC'] = {main = 30, sub = 15}, 
    ['THF'] = {main = 25, sub = 0},
    ['BLU'] = {main = 0, sub = 0}  -- BLU handled separately
}

-- **BLU Dual Wield from Equipped Spells**
blu_dw_spells = {
    ['Blazing Bound'] = 10,
    ['Cesspool'] = 5,
    ['Quadratic Continuum'] = 5,
    ['Delta Thrust'] = 5,
    ['Frenetic Rip'] = 5,
    ['Sinker Drill'] = 10
}

-- **BLU JP Gift Bonus**
function get_blu_jp_bonus()
    local job_points = windower.ffxi.get_player().job_points
    if job_points and job_points['blu'] and job_points['blu'].jp_spent >= 1200 then
        return 5
    end
    return 0
end

-- **Calculate Total Haste Percentage**
function calculate_total_haste()
    local total_haste = 0
    for buff, value in pairs(haste_buffs) do
        if buffactive[buff] then
            total_haste = total_haste + value
        end
    end
    return math.min(total_haste, 43.75) -- Cap at 43.75%
end

-- **Determine Needed DW Reduction Based on Haste**
function determine_needed_dw(total_haste)
    local delay_reduction_needed = (1 - ((1 - (total_haste / 100)) / 0.8)) * 100
    return delay_reduction_needed
end

-- **Calculate Available Dual Wield**
function calculate_dual_wield()
    local player = windower.ffxi.get_player()
    local main_job = player.main_job
    local sub_job = player.sub_job
    local dw_total = 0

    -- Check job trait DW
    if dual_wield_traits[main_job] then
        dw_total = dw_total + dual_wield_traits[main_job].main
    elseif dual_wield_traits[sub_job] then
        dw_total = dw_total + dual_wield_traits[sub_job].sub
    end

    -- Add BLU DW from spells
    if main_job == 'BLU' then
        for spell, dw_value in pairs(blu_dw_spells) do
            if buffactive[spell] then
                dw_total = dw_total + dw_value
            end
        end
        -- Add JP Gift Bonus
        dw_total = dw_total + get_blu_jp_bonus()
    end

    return dw_total
end

-- **Equip the Appropriate DW Gear Set**
function equip_dw_gear(required_dw)
    if required_dw <= 0 then
        equip(sets.DW_0)
    elseif required_dw <= 10 then
        equip(sets.DW_LOW)
    elseif required_dw <= 25 then
        equip(sets.DW_MED)
    else
        equip(sets.DW_MAX)
    end
end

-- **Main Calculation Function**
function check_haste_dw()
    local total_haste = calculate_total_haste()
    local required_dw = determine_needed_dw(total_haste)
    local available_dw = calculate_dual_wield()

    if available_dw >= required_dw then
        windower.add_to_chat(207, "[DW Check] Haste: " .. total_haste .. "% | Needed DW: " .. required_dw .. "% | Available DW: " .. available_dw .. "% - ✅ Enough DW!")
    else
        windower.add_to_chat(167, "[DW Check] Haste: " .. total_haste .. "% | Needed DW: " .. required_dw .. "% | Available DW: " .. available_dw .. "% - ❌ Not enough DW!")
    end

    -- Equip the correct DW gear
    equip_dw_gear(required_dw)
end

-- **Trigger Check on Buff Change**
windower.register_event('buff_change', function()
    check_haste_dw()
end)
