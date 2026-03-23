# FluX: n00bs Training Squad - Blish HUD Marker Pack

## Overview
This marker pack is designed for the n00bs training squad, focusing on SOTO (Secrets of the Obscure) strike missions.

## Squad Structure
- **Sub 1:** Lotus (HealTank), Vacant, Seka, Dantaliano, Noel
- **Sub 2:** Joe, Sevi, Dean, MoonMoon, Vacant

## Content
- **SOTO Strikes:** Temple of Febe mechanics (Lotus only)
- **No Raid Wings:** This pack is for training purposes and does not include raid wing mechanics

---

## Blish HUD Marker Pack - XML Guide

### Overview
This guide explains how to create and modify marker packs for Blish HUD in Guild Wars 2.

### Basic Structure
Everything for your pack should be contained inside of an `<OverlayData>` element.

```xml
<?xml version="1.0" encoding="utf-8"?>
<OverlayData>
  <!-- Your marker categories and POIs go here -->
</OverlayData>
```

---

## Marker Categories

This is where the organization for your pack happens, and where you can assign attributes on a categorical level.

For more information on attributes: https://blishhud.com/docs/markers/development/attributes/

### Category Structure
```xml
<MarkerCategory name="flux" displayName="FluX :: Pack Name">
  <!-- Your categories go here -->
</MarkerCategory>
```

**Attributes:**
- `name` - How the category is referenced internally (used in the 'type' attribute of a marker)
- `displayName` - What will be shown to the user when looking through categories
- `iconFile` - Path to the icon image file (optional)
- `alpha` - Transparency (0.0 to 1.0)
- `fadeNear` - Distance in game units where marker starts to fade
- `fadeFar` - Distance in game units where marker is fully faded
- `minimapVisibility` - Show on minimap (0 = no, 1 = yes)
- `mapVisibility` - Show on world map (0 = no, 1 = yes)

### Example Category
```xml
<MarkerCategory name="pool" displayName="Empowered Pools">
  <MarkerCategory name="d1-1" displayName="Dodge1: Subgroup1" 
                  minimapVisibility="0" mapVisibility="0" />
</MarkerCategory>
```

---

## Markers (POIs)

All of your POIs (markers) and Trails go inside a `<POIs>` element.

### POI Structure
Every Marker starts with `POI` and has at least 6 attributes (technically 'type' can be left out, but shouldn't be):

```xml
<POI MapID="1520" 
     xpos="-2.4" 
     ypos="179.1" 
     zpos="-127.6" 
     type="flux.pool.d1-1" 
     GUID="" 
     iconFile="Assets/Numbers/1.png"/>
```

**Attributes:**
- `MapID` - Tells us what map that marker is on
- `xpos` / `ypos` / `zpos` - XYZ coordinates where the marker is located (truncated to 6 digits, can be negative or positive)
- `type` - What MarkerCategory this marker belongs to (uses dot notation: parent.child.grandchild)
- `GUID` - A unique identifier used for tracking certain behaviors (hide/unhide)
- `iconFile` - Path to the icon image (optional, inherits from category if not specified)
- `alpha` - Transparency override (optional)
- `fadeNear` / `fadeFar` - Fade distance overrides (optional)

---

## Trails

Every Trail starts with `Trail` and has at least 2 attributes:

```xml
<Trail trailData="Assets/Strikes/SoTo-ToF-Dodge1-Sub1.trl" 
       trailScale="20"  
       alpha="0.65" 
       animSpeed="0" 
       type="flux.pool.d1-1" 
       texture="Assets/Boundary/BlueLine.png"/>
```

**Attributes:**
- `type` - Same as with markers (which category this trail belongs to)
- `trailData` - File path to the .trl file that should be used for this trail
- `trailScale` - Scale of the trail
- `alpha` - Transparency (0.0 to 1.0)
- `animSpeed` - Animation speed (0 = no animation)
- `texture` - Path to the texture image file

---

## Tips

1. **Comments:** Use `<!-- comment -->` to keep your XML organized
2. **Whitespace:** Doesn't matter in XML, use it to increase readability
3. **Hierarchy:** Use proper nesting to organize categories logically
4. **Testing:** Always test your markers in-game after making changes
5. **Coordinates:** You can get coordinates using Blish HUD's marker editor or TacO tools

---

## File Structure
```
pathing/FluX - n00bs/
├── README.md (this file)
├── sub1-p1.xml (Lotus | HealTank)
├── sub1-p2.xml (Vacant)
├── sub1-p3.xml (Seka)
├── sub1-p4.xml (Dantaliano)
├── sub1-p5.xml (Noel)
├── sub2-p1.xml (Joe)
├── sub2-p2.xml (Sevi)
├── sub2-p3.xml (Dean)
├── sub2-p4.xml (MoonMoon)
├── sub2-p5.xml (Vacant)
├── pack.lua
└── Assets/
    └── Strikes/
        ├── Numbers.trl
        ├── SoTo-ToF-Dodge1-Malice.trl
        ├── SoTo-ToF-Dodge1-Sub1.trl
        ├── SoTo-ToF-Dodge1-Sub2.trl
        ├── SoTo-ToF-Dodge2-Sub1.trl
        ├── SoTo-ToF-Dodge2-Sub2.trl
        ├── SoTo-ToF-Dodge3-Sub1.trl
        └── SoTo-ToF-Dodge3-Sub2.trl
```

---

## Resources
- Blish HUD Documentation: https://blishhud.com/docs/
- Marker Development: https://blishhud.com/docs/markers/development/
