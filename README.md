# Viewpoint QOL Scope Zoom Fix

Project Zomboid Build 42 mod. Stops Project Viewpoint QOL's mouse-wheel camera zoom while the player is aiming, so the wheel only zooms the scope and no longer pulls the camera out to third person. Wheel camera zoom works as normal when not aiming.

- **Mod ID:** `ViewpointQOLScopeZoomFix`
- **Requires:** Project Viewpoint QOL (`ProjectViewpointQOL`)
- **Side:** client only; safe on existing saves and servers

## How it works

Project Viewpoint QOL checks `ProjectViewpointQOL.handsConsumesWheel()` before using a wheel notch for camera zoom or hotbar cycling. This mod wraps that check so it also returns `true` while the local player is aiming. The original check still runs in every other case.

## Layout

```
workshop.txt                      Steam Workshop metadata
preview.png                       Workshop preview image
Contents/mods/ViewpointQOLScopeZoomFix/
  common/                         mod.info, poster, icon
  42/                             mod.info, poster, icon
  42/media/lua/client/ViewpointQOLScopeZoomFix.lua
```
