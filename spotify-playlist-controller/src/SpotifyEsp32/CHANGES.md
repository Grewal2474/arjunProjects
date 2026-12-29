# Changes to this copy of SpotifyEsp32

Original: https://github.com/FinianLandes/SpotifyEsp32, version 5.0.2, by Finian Landes, licensed AGPL-3.0 (see LICENSE).

Changed 2026-12-24:

1. Added `play_playlist_override(playlist_id, device_id)`. The original library can resume playback but has no function to start a chosen playlist.
2. In `RestApi`, any 401 reply now renews the access token and tries again. The original only did this for one specific error message, which does not match the one Spotify sends when a token expires.
3. Removed `#include "mbedtls/sha256.h"`. Nothing used it, and the header no longer exists in version 4 of the ESP32 board package, so the original does not compile there.
