# CORRUPTION: CHAOS OF HAVEN

Independent Godot 4 project, Android-first, Mobile renderer.

## Included environments
- **City:** imported CC0 GLB assets for city blocks, skyline, glass skyscraper, road intersection, cars and public transport.
- **Darck's home:** imported furnished home-interior GLB starter.
- **Adry's gentlemen's club:** imported nightclub main-room GLB, with scene zones reserved for the public lounge, companion area, private rooms, VIP / offices and restricted service corridors.
- **NPC visual set:** five CC0 GLB assets for a security guard, woman in casual clothes, businesswoman, man in a black suit and a small group of people.

The scene selector is in the main scene. The infernal second circle is intentionally not visible: it is revealed later when Adry lifts the veil.

## Import and licensing
The imported GLB files are stored locally in `assets/imported`, so the game does not need runtime internet access for these assets. All listed files are CC0 1.0; see `ASSET_MANIFEST.md` for source links and exact paths.

The NPC figures currently included are static, unrigged models. They provide visual population only; animation, navigation, schedules, dialogue and interaction still need to be implemented.

## Open in Godot
Open this folder in Godot 4.x with the Mobile renderer.

## Honest status
The repository now contains the imported GLB source files and a main scene that references them. The project has not yet been opened and validated in the user's Godot installation, and it is not a finished game or an Android APK. The city / home / club scenes still need a visual pass in Godot for scale, lighting, collisions, navigation and final composition.
