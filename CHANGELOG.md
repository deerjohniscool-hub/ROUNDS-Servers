# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2024-12-30

### Added
- Initial release of Rounds Workshop Mod
- Peer-to-peer mod sharing via Steam P2P networking
- In-game lobby browser showing workshop-enabled lobbies
- Mod list viewer with missing/shared mod highlighting
- One-click mod installation from Thunderstore
- Download progress tracking with pause/cancel support
- Auto-download missing mods when joining lobbies (configurable)
- Draggable, tabbed UI accessible via F6 key
- Configuration via BepInEx config file
- Mod checksum verification for downloads
- Support for up to 50 mods per lobby display
- Thunderstore API integration for mod search and download

### Technical
- Built on BepInEx 5, UnboundLib, and MMHook
- Uses Steamworks.NET for lobby communication
- Mod lists stored in Steam lobby metadata
- No server required - fully decentralized
- Compatible with RoundsWithFriends multiplayer
- No Harmony patches on game code

## [Unreleased]

### Planned
- Mod dependency resolution
- Mod update notifications
- Favorites/bookmarks for lobbies
- Local mod backup/restore
- Custom mod repository support
- In-game mod enable/disable toggle
- Steam Rich Presence integration