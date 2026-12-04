# EFZ Viewpoint Scope Zoom Fix

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3850816467)

Project Zomboid Build 42 mod. Stops Project Viewpoint QOL's mouse-wheel camera zoom while the player is aiming, so the wheel only zooms the Escape From Zomboid Firearms scope and no longer pulls the camera out to third person. Wheel camera zoom works as normal when not aiming.

- **Workshop ID:** `3850816467`
- **Mod ID:** `EFZViewpointScopeZoomFix`
- **Requires:** Project Viewpoint QOL (`ProjectViewpointQOL`)
- **Made for:** Escape From Zomboid Firearms (`EscapeFromZomboidFirearms`); works with any aimed optic
- **Side:** client only; safe on existing saves and servers

## How it works

Project Viewpoint QOL checks `ProjectViewpointQOL.handsConsumesWheel()` before using a wheel notch for camera zoom or hotbar cycling. This mod wraps that check so it also returns `true` while the local player is aiming. The original check still runs in every other case.

## Credits

| Mod | Author(s) | Workshop |
| --- | --- | --- |
| Project Viewpoint | ellu, norkus | [3809306528](https://steamcommunity.com/sharedfiles/filedetails/?id=3809306528) |
| Project Viewpoint QOL | KodeMan | [3811256204](https://steamcommunity.com/sharedfiles/filedetails/?id=3811256204) |
| Escape From Zomboid Firearms | Manul | [3824755284](https://steamcommunity.com/sharedfiles/filedetails/?id=3824755284) |

This mod contains no code or assets from those mods.

## Layout

```
workshop.txt                      Steam Workshop metadata
preview.png                       Workshop preview image
Contents/mods/EFZViewpointScopeZoomFix/
  common/                         mod.info, poster, icon
  42/                             mod.info, poster, icon
  42/media/lua/client/EFZViewpointScopeZoomFix.lua
```
