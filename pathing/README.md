# FluX: Sloppy Seconds - Blish HUD Marker Pack

## Overview
This marker pack is designed for the Sloppy Seconds raid static, covering all 8 raid wings with detailed mechanics.

## Squad Structure
### Sub 1
- **Player 1:** Lotus | Heal Tank
- **Player 2:** Kal | BoonDPS
- **Player 3:** Erisae | DPS with Mechanics
- **Player 4:** Aenarioo | DPS without Mechanics
- **Player 5:** Fluxy | Mainhealer: Alac Mech

### Sub 2
- **Player 1:** Elizielle | BoonHeal: Offhealer
- **Player 2:** LeeeX | BoonDPS
- **Player 3:** HOU | DPS with Mechanics
- **Player 4:** Vacant | DPS with Mechanics
- **Player 5:** Kai | DPS without Mechanics

## Content Coverage
- **Wing 8:** Greer, Decima, Ura (NEW!)
- **Wing 7:** Gate, Pre-Djinns, Cardinal Sabir, Cardinal Adina, Qadim the Peerless
- **Wing 6:** Conjured Amalgamate, Sorting & Appraisal, Twin Largos, Grand Courseway, Qadim
- **Wing 5:** Start & Desmina, Soulless Horror, River of Souls, Eyes of Grenth, Eater of Souls, Broken King, Dhuum
- **Wing 4:** Cairn the Indomitable, MO Transition, Mursaat Overseer, Samarog, Deimos
- **Wing 3:** Escort, Keep Construct, Twisted Castle, Xera
- **Wing 2:** Pre-Sloth, Slothasor, Bandit Trio, Pre-Matthias, Matthias Gabriel
- **Wing 1:** Pre Vale Guardian, Vale Guardian, Spiritwoods, Gorseval the Multifarious, Pre-Sabetha, Sabetha the Saboteur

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
<MarkerCategory name="sofx" displayName="State of FluX: Sunday Raid Static">
  <!-- Your categories go here -->
</MarkerCategory>
```

**Attributes:**
- `name` - How the category is referenced internally (used in the 'type' attribute of a marker)
- `DisplayName` - What will be shown to the user when looking through categories
- `iconFile` - Path to the icon image file (optional)
- `alpha` - Transparency (0.0 to 1.0)
- `fadeNear` - Distance in game units where marker starts to fade
- `fadeFar` - Distance in game units where marker is fully faded
- `minimapVisibility` - Show on minimap (0 = no, 1 = yes)
- `mapVisibility` - Show on world map (0 = no, 1 = yes)
- `iconSize` - Size multiplier for the icon

### Example Category with Icon
```xml
<MarkerCategory name="bond_of_faith" 
                DisplayName="Bond of Faith" 
                iconFile="Data/icons/bond-of-faith.png" 
                iconSize="2.5" 
                alpha="0.75" 
                fadeNear="4000" 
                fadeFar="4100" />
```

---

## Markers (POIs)

All of your POIs (markers) and Trails go inside a `<POIs>` element at the end of your file.

### POI Structure
Every Marker starts with `POI` and has at least 6 attributes:

```xml
<POI MapID="1564" 
     xpos="155.048889" 
     ypos="270.083099" 
     zpos="224.609375" 
     type="sofx.sub1.p1.w8.ura.dps_stack" 
     iconFile="Data/icons/stack here.png" 
     alpha="0.75" 
     fadeNear="4000" 
     fadeFar="4100" />
```

**Attributes:**
- `MapID` - Tells us what map that marker is on
- `xpos` / `ypos` / `zpos` - XYZ coordinates where the marker is located
- `type` - What MarkerCategory this marker belongs to (uses dot notation: parent.child.grandchild)
- `GUID` - A unique identifier used for tracking certain behaviors (hide/unhide) - optional
- `iconFile` - Path to the icon image (optional, inherits from category if not specified)
- `alpha` - Transparency override (optional)
- `fadeNear` / `fadeFar` - Fade distance overrides (optional)

### Example POI - Ura DPS Stack Position
```xml
<!-- Wing 8: Ura - DPS Stack Position -->
<POI MapID="1564" 
     xpos="155.048889" 
     ypos="270.083099" 
     zpos="224.609375" 
     type="sofx.sub1.p1.w8.ura.dps_stack" 
     iconFile="Data/icons/stack here.png" 
     alpha="0.75" 
     fadeNear="4000" 
     fadeFar="4100" />
```

---

## Trails

Every Trail starts with `Trail` and has at least 2 attributes:

```xml
<Trail trailData="Data/pathing/direction-arrow-cairn.trl" 
       trailScale="1.0"  
       alpha="0.75" 
       animSpeed="1" 
       type="sofx.sub1.p1.w4.cairn.direction" 
       texture="Data/boundary/red-line.png"/>
```

**Attributes:**
- `type` - Same as with markers (which category this trail belongs to)
- `trailData` - File path to the .trl file that should be used for this trail
- `trailScale` - Scale of the trail
- `alpha` - Transparency (0.0 to 1.0)
- `animSpeed` - Animation speed (0 = no animation, higher = faster)
- `texture` - Path to the texture image file

---

## Common Icon Files Used

### Position Markers
- `Data/icons/stack here.png` - General stacking position
- `Data/icons/tank-here.png` - Tank position
- `Data/icons/spread-1.png` to `spread-5.png` - Individual spread positions

### Utility Markers
- `Data/icons/raptor.png` - Mount location
- `Data/icons/portal_exe.png` - Portal entrance
- `Data/icons/portal_entre.png` - Portal exit
- `Data/icons/temporal_curtain.png` - Mesmer pull spot
- `Data/icons/savespot.png` - Safe spot
- `Data/icons/blink.png` - Blink location

### Boss-Specific
- `Data/icons/bond-of-faith.png` - Greer bond mechanic
- `Data/icons/kill.png` - Kill target
- `Data/icons/Top.png` - Ceiling/upper position
- `Data/icons/bot.png` - Bottom position

### Group Markers
- `Data/icons/group1.png` to `group5.png` - Subgroup positions
- `Data/markers/arrow.png`, `circle.png`, `heart.png`, `square.png`, `star.png`, `triangle.png`, `spiral.png`, `cross.png` - Commander tag markers

### Cat Markers (Pylons/Portals)
- `Data/icons/bluecat_1.png`, `bluecat_2.png` - Blue team positions
- `Data/icons/redcat_1.png`, `redcat_2.png` - Red team positions
- `Data/icons/greencat_1.png`, `greencat_2.png` - Green team positions
- `Data/icons/purplecat_1.png`, `purplecat_2.png` - Purple team positions

---

## Tips for Editing

1. **Comments:** Use `<!-- comment -->` to keep your XML organized
2. **Whitespace:** Doesn't matter in XML, use it to increase readability for editing
3. **Hierarchy:** Use proper nesting to organize categories logically
4. **Testing:** Always test your markers in-game after making changes
5. **Type Paths:** Make sure the `type` attribute matches your category hierarchy exactly
6. **Coordinates:** Get coordinates using Blish HUD's marker editor or by copying from existing markers

---

## File Structure
```
pathing/FluX - Sloppy Seconds/
├── README.md (this file)
├── sub1-p1.xml (Lotus | Heal Tank)
├── sub1-p2.xml (Kal | BoonDPS)
├── sub1-p3.xml (Erisae | DPS with Mechanics)
├── sub1-p4.xml (Aenarioo | DPS without Mechanics)
├── sub1-p5.xml (Fluxy | Mainhealer: Alac Mech)
├── sub2-p1.xml (Elizielle | BoonHeal: Offhealer)
├── sub2-p2.xml (LeeeX | BoonDPS)
├── sub2-p3.xml (HOU | DPS with Mechanics)
├── sub2-p4.xml (Vacant | DPS with Mechanics)
├── sub2-p5.xml (Kai | DPS without Mechanics)
└── Data/
    ├── icons/ (marker icons)
    ├── markers/ (commander tag markers)
    ├── pathing/ (trail files)
    └── boundary/ (trail textures)
```

---

## Recent Changes
- **Wing 8 - Ura:** Added DPS stack position marker for all players (MapID: 1564)
- **SOTO Content:** Moved to n00bs training squad
- **All Wings:** Cleaned and organized marker categories

---

## Resources
- Blish HUD Documentation: https://blishhud.com/docs/
- Marker Development: https://blishhud.com/docs/markers/development/
- Marker Attributes Guide: https://blishhud.com/docs/markers/development/attributes/
