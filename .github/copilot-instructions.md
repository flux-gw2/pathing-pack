# Copilot Instructions

## Project Guidelines
- Do not add iconFile attributes to POI elements; iconFile is allowed only on specific POIs and must never be added to other POIs.
- Never use PowerShell scripts to edit pathing XML files. Always edit files directly using the replace_string_in_file or multi_replace_string_in_file tools.
- Always use Windows-style line endings (CRLF, `\r\n`) when writing or modifying any file in this repository or the pathing pack repository.
- After making edits to pathing XML files, always verify: 1. the change made is present in the file(s), and 2. the previous/old record is no longer present.
- When the user provides coordinates for POIs, they are always in the order X, Y, Z as given by the game. However, GW2 reports coordinates as X, Z, Y internally — so the second value given is the in-game Z (horizontal) and the third value is the in-game Y (vertical/height). Always map them as: xpos = first value, ypos = third value, zpos = second value.