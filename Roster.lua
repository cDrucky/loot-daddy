local addonName, LD = ...

LD.Roster = LD.Roster or {}

function LD.Roster:GetGroup()
    local roster = {}

    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do
            local name, _, _, _, _, class = GetRaidRosterInfo(i)
            if name then
                roster[name] = {
                    class = class,
                    spec = self:GetUnitSpec("raid"..i)
                }
            end
        end
    else
        for i = 0, GetNumSubgroupMembers() do
            local unit = (i == 0) and "player" or "party"..i
            local name = UnitName(unit)
            local _, class = UnitClass(unit)

            if name then
                roster[name] = {
                    class = class,
                    spec = self:GetUnitSpec(unit)
                }
            end
        end
    end

    return roster
end

function LD.Roster:GetUnitSpec(unit)
    -- If it's you, we can get spec instantly
    if UnitIsUnit(unit, "player") then
        local specIndex = GetSpecialization()
        if specIndex then
            local _, specName = GetSpecializationInfo(specIndex)
            return specName
        end
    end

    -- Everyone else (for now)
    return "UNKNOWN"
end