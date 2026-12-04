-- Viewpoint QOL Scope Zoom Fix
-- Author: JustChoochit
-- While aiming, Viewpoint QOL leaves the mouse wheel alone so it only drives scope zoom.

local function isAiming()
    local player = getSpecificPlayer(0)
    return player ~= nil and not player:isDead() and player:isAiming()
end

local function patch()
    if type(ProjectViewpointQOL) ~= "table" or ProjectViewpointQOL.scopeZoomFixApplied then return end
    local original = ProjectViewpointQOL.handsConsumesWheel
    ProjectViewpointQOL.handsConsumesWheel = function(...)
        if isAiming() then return true end
        if original then return original(...) end
        return false
    end
    ProjectViewpointQOL.scopeZoomFixApplied = true
    print("[ViewpointQOLScopeZoomFix] Applied")
end

patch()
Events.OnGameStart.Add(patch)
