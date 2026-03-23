--We're forced to load these scripts for Pathing Module and script compatibility.
Pack:Require(Dir[3] .. "Storage")
Pack:Require(Dir[3] .. "VersionCheck")
Pack:Require(Dir[1] .. "MenuInfo")

if(not Mumble.IsAvailable) then Debug:Error("Hero's Pack: Mumble API unavailable, script load aborted.")
elseif( not GetBool("PackScriptToggle") ) then Debug:Error("Hero's Pack: Main Script loading aborted on user preference.")
elseif( HMP_GetPathingVersion(1) == false ) then Debug:Error("Hero's Pack: Pathing Module version is not the Stable nor a Pre-Release version. Please update the Pathing Module.")
else
  local map, check = Mumble.CurrentMap.Id, false
  
  --Temporary check for the Fractal Daily Script (Future me needs to make this better)
  if( map == 872 and HMP_GetPathingVersion(2) ) then Pack:Require("scripts/Fractals/Fractal_Dailies.lua")
  elseif( map == 872 and HMP_GetPathingVersion(2) == false ) then Debug:Error("Hero's Pack: Pathing Module version is not v1.10.5 or above. Fractal Daily script aborted.") HMP_NotifyUser(2)
  end
  
  -- ========== Script Loading ==========
  for a,maps in ipairs(HMP.MapScripts) do
    for b,id in ipairs(maps) do
      if( map == id[1] ) then
        check = true
        if( id[2][1] ~= nil ) then
          for c,script in ipairs(id[2]) do
            Pack:Require(script)
          end
        end
        break
      end
    end
    if( check ) then break end
  end
  
  --For use with the script-filter attribute
  function combatFade(marker) return Mumble.PlayerCharacter.IsInCombat end
  function onlyCombatFade(marker) if(not Mumble.PlayerCharacter.IsInCombat) then return true end end
  --This is for annoying markers that need to disappear when they should
  function heightFade(marker) if(Mumble.PlayerCharacter.Position.Z > marker.Position.Z+20) then return true end end
end