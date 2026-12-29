// Your private settings.
//
// Fill in secrets.h, NOT secrets.example.h.
// Never upload secrets.h to GitHub or paste it in a chat: anyone who has it
// can use your Wi-Fi and control your Spotify.

#pragma once

// ===== ADD YOUR WI-FI HERE ===== (2.4 GHz network; the ESP32 can't use 5 GHz)
#define WIFI_NAME      "ADD YOUR WIFI NAME HERE"
#define WIFI_PASSWORD  "ADD YOUR WIFI PASSWORD HERE"

// ===== ADD YOUR SPOTIFY APP HERE ===== (from developer.spotify.com/dashboard)
#define SPOTIFY_CLIENT_ID      "ADD YOUR CLIENT ID HERE"
#define SPOTIFY_CLIENT_SECRET  "ADD YOUR CLIENT SECRET HERE"

// ===== ADD YOUR REFRESH TOKEN HERE =====
// Leave this as it is the first time. The ESP32 prints a login link in the
// Serial Monitor, then prints your token. Paste the token here and upload again.
#define SPOTIFY_REFRESH_TOKEN  "ADD YOUR REFRESH TOKEN HERE"

// ===== ADD YOUR PLAYLIST HERE =====
// In Spotify: Share > Copy link to playlist. Paste the whole link.
#define SPOTIFY_PLAYLIST  "ADD YOUR PLAYLIST LINK HERE"
