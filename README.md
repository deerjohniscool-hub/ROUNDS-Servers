# Rounds Workshop Mod

Peer-to-peer workshop mod sharing for ROUNDS. Browse lobbies, see what mods other players have, and install missing mods directly from Thunderstore. No server required — works entirely through Steam P2P networking.

## Features

- **Lobby Browser** — See all workshop-enabled lobbies with player counts and mod lists
- **One-Click Install** — Click any missing mod to download and install from Thunderstore automatically
- **Auto-Download** — Optional setting to automatically fetch missing mods when joining a lobby
- **Mod Comparison** — View shared mods, missing mods, and version mismatches at a glance
- **Public & Private Lobbies** — Create public lobbies (16 players) or friends-only private lobbies (8 players)
- **RoundsWithFriends Compatible** — Works alongside existing RoundsWithFriends lobbies
- **In-Game UI** — Press **F6** to open the workshop panel anytime
- **Zero Server Cost** — Pure Steam P2P networking, no external infrastructure needed

## Installation

1. Install required dependencies via Thunderstore Mod Manager:
   - BepInExPack_ROUNDS
   - UnboundLib
   - MMHook
2. Drag `RoundsWorkshopMod-1.0.0.zip` into Thunderstore Mod Manager, or extract to:
   ```
   <ROUNDS>/BepInEx/plugins/RoundsWorkshopMod/
   ```
3. Launch ROUNDS — the mod loads automatically

## Usage

1. Press **F6** in-game to open the Workshop panel
2. **Lobbies tab** — Click "Refresh" to find workshop lobbies, or "Create Lobby" to host
3. Select **Public** (anyone can join) or **Private** (friends only) when creating
4. Click a lobby → **View Mods** to see their mod list
5. Click **Install** on any missing mod, or **Install All Missing** to grab everything
6. **Downloads tab** — Track progress; restart game after downloads complete

## Settings

Open the **Settings** tab in the workshop panel to configure:
- Enable/disable the mod
- Auto-download missing mods
- Thunderstore API URL
- Max mods displayed per list

## How It Works

- Uses Steam Matchmaking lobbies with custom metadata (`rwm_workshop`, `rwm_modlist`)
- Mod lists are serialized to JSON and shared via lobby data
- Missing mods are searched on Thunderstore API and downloaded directly
- Checksums verify file integrity after download
- No accounts, no servers, no tracking — just Steam P2P

## Requirements

- ROUNDS (Steam version)
- BepInEx 5.x
- UnboundLib
- MMHook
- Steam running in background

## Troubleshooting

**UI doesn't open (F6):**
- Ensure BepInEx loaded the mod (check `BepInEx/LogOutput.log` for "RoundsWorkshopMod loaded")

**No lobbies found:**
- Make sure Steam is online
- Other players need the mod installed to appear in the list

**Mods won't install:**
- Check internet connection
- Thunderstore API may be rate-limited — wait a moment and retry

**Game crashes on launch:**
- Verify all dependencies are installed and up to date
- Try disabling other mods to isolate conflicts

## License

MIT License — free to use, modify, and distribute.