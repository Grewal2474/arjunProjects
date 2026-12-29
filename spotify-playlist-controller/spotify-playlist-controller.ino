// Spotify playlist controller for the ESP32.
// Press the button and your chosen playlist starts, shuffled, on whichever
// device is running Spotify. A small OLED screen shows what is happening.
//
// Put your own details in secrets.h and your own picture in picture.h.
// Setup and wiring steps are in README.md.

#include <WiFi.h>
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
#include "src/SpotifyEsp32/SpotifyEsp32.h"  // our copy, with play_playlist_override() added
#include "secrets.h"
#include "picture.h"

// ===== CHANGE THESE IF YOUR WIRING IS DIFFERENT =====
const int BUTTON_PIN = 33;  // other leg of the button goes to GND
const int SDA_PIN = 23;
const int SCL_PIN = 22;
const int SCREEN_ADDRESS = 0x3C;  // some screens use 0x3D

const int SCREEN_WIDTH = 128;
const int SCREEN_HEIGHT = 64;
const unsigned long WIFI_TIMEOUT_MS = 20000;
const unsigned long MESSAGE_MS = 3000;

Adafruit_SSD1306 display(SCREEN_WIDTH, SCREEN_HEIGHT, &Wire, -1);

// True while a setting still holds its "ADD YOUR ... HERE" text.
bool isMissing(const char* setting) {
  return strlen(setting) == 0 || strncmp(setting, "ADD YOUR", 8) == 0;
}

// With an empty refresh token, the library starts a new Spotify login.
Spotify sp(SPOTIFY_CLIENT_ID, SPOTIFY_CLIENT_SECRET,
           isMissing(SPOTIFY_REFRESH_TOKEN) ? "" : SPOTIFY_REFRESH_TOKEN);

String playlistId;

void showMessage(const char* message) {
  Serial.println(message);
  display.clearDisplay();
  display.setTextSize(1);
  display.setTextColor(SSD1306_WHITE);
  display.setCursor(0, 0);
  display.println(message);
  display.display();
}

void showHomeScreen() {
#ifdef USE_MY_PICTURE
  display.clearDisplay();
  display.drawBitmap(0, 0, my_picture, SCREEN_WIDTH, SCREEN_HEIGHT, SSD1306_WHITE);
  display.display();
#else
  showMessage("Press the button\nto play your playlist");
#endif
}

// Shows a problem that needs a code change, and stops.
void stopWith(const char* message) {
  showMessage(message);
  while (true) delay(1000);
}

// Accepts a playlist link, a spotify:playlist: URI or a bare ID, and returns the ID.
String readPlaylistId(const char* setting) {
  String id = setting;
  id.trim();
  int start = id.indexOf("playlist");
  if (start >= 0) id = id.substring(start + strlen("playlist") + 1);
  int end = id.indexOf('?');
  if (end >= 0) id = id.substring(0, end);
  return id;
}

bool connectToWiFi() {
  showMessage("Connecting to WiFi...");
  WiFi.mode(WIFI_STA);
  WiFi.begin(WIFI_NAME, WIFI_PASSWORD);
  unsigned long start = millis();
  while (WiFi.status() != WL_CONNECTED) {
    if (millis() - start > WIFI_TIMEOUT_MS) return false;
    delay(250);
  }
  return true;
}

void logInToSpotify() {
  bool firstLogin = !sp.is_auth();
  if (firstLogin) showMessage("Spotify login:\nopen the link in the\nSerial Monitor");
  sp.begin();
  while (!sp.is_auth()) {
    sp.handle_client();
    delay(10);
  }
  if (firstLogin) {
    Serial.println("\nPaste this refresh token into secrets.h. Keep it private:");
    Serial.println(sp.get_user_tokens().refresh_token);
  } else if (!sp.get_access_token()) {
    stopWith("Spotify login failed.\nCheck secrets.h. If\nyour token is over 6\nmonths old, get a\nnew one (see README).");
  }
}

void playPlaylist() {
  if (WiFi.status() != WL_CONNECTED && !connectToWiFi()) {
    showMessage("No WiFi");
    return;
  }

  showMessage("Starting playlist...");
  sp.toggle_shuffle(true);
  response result = sp.play_playlist_override(playlistId.c_str());
  Serial.printf("Spotify answered with code %d\n", result.status_code);

  switch (result.status_code) {
    case 200:
    case 204: showMessage("Playing!"); break;
    case -1:  showMessage("Couldn't reach Spotify\nor log in. Restart the\nESP32 to check."); break;
    case 401: showMessage("Login expired.\nGet a new token\n(see README)."); break;
    case 403: showMessage("Spotify refused.\nThis needs Premium."); break;
    case 404: showMessage("Open Spotify on your\nphone or PC, play any\nsong, then try again."); break;
    case 429: showMessage("Too many requests.\nWait a minute."); break;
    default:  showMessage("Something went wrong.\nSee Serial Monitor."); break;
  }
}

void setup() {
  Serial.begin(115200);
  pinMode(BUTTON_PIN, INPUT_PULLUP);

  Wire.begin(SDA_PIN, SCL_PIN);
  // The last "false" stops the screen library from resetting our I2C pins.
  if (!display.begin(SSD1306_SWITCHCAPVCC, SCREEN_ADDRESS, true, false)) {
    Serial.println("Screen could not start. Restart the ESP32.");
    while (true) delay(1000);
  }

  if (isMissing(WIFI_NAME) || isMissing(SPOTIFY_CLIENT_ID) ||
      isMissing(SPOTIFY_CLIENT_SECRET) || isMissing(SPOTIFY_PLAYLIST)) {
    stopWith("Fill in secrets.h,\nthen upload again.");
  }
  playlistId = readPlaylistId(SPOTIFY_PLAYLIST);

  while (!connectToWiFi()) {
    showMessage("WiFi failed. Check\nthe name and password\nin secrets.h.");
    delay(MESSAGE_MS);
  }
  logInToSpotify();
  showHomeScreen();
}

void loop() {
  if (digitalRead(BUTTON_PIN) != LOW) return;
  delay(50);  // debounce: ignore the button's electrical chatter
  if (digitalRead(BUTTON_PIN) != LOW) return;

  playPlaylist();
  while (digitalRead(BUTTON_PIN) == LOW) delay(10);  // wait for release
  delay(MESSAGE_MS);
  showHomeScreen();
}
