-- EFZ Viewpoint Scope Zoom Fix
-- Author: JustChoochit
-- While aiming, Project Viewpoint QOL leaves the mouse wheel alone so it only drives scope zoom
-- (Escape From Zomboid Firearms scopes and any other aimed optic).

local function isAiming()
    local player = getSpecificPlayer(0)
    return player ~= nil and not player:isDead() and player:isAiming()
end

local function patch()
    if type(ProjectViewpointQOL) ~= "table" or ProjectViewpointQOL.efzScopeZoomFixApplied then return end
    local original = ProjectViewpointQOL.handsConsumesWheel
    ProjectViewpointQOL.handsConsumesWheel = function(...)
        if isAiming() then return true end
        if original then return original(...) end
        return false
    end
    ProjectViewpointQOL.efzScopeZoomFixApplied = true
    print("[EFZViewpointScopeZoomFix] Applied")
end

patch()
Events.OnGameStart.Add(patch)
