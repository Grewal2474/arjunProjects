# Spotify playlist controller (ESP32)

Press a button and your playlist starts, shuffled, on whatever device is running Spotify. A small OLED screen shows your picture and tells you what is happening.

## What you need

- An ESP32 board, a push button, and a 128x64 I2C OLED screen (SSD1306)
- Spotify Premium (Spotify only allows remote playback control with Premium)
- The Arduino IDE with the **esp32** boards by Espressif installed (compiles with 3.3.13 and 4.0.0)
- Three libraries from the Arduino Library Manager: **Adafruit SSD1306**, **Adafruit GFX Library**, **ArduinoJson**

You don't need to install the Spotify library. A modified copy is in `src/SpotifyEsp32`.

## Wiring

| Part | ESP32 pin |
|---|---|
| Button, one leg | GPIO 33 |
| Button, other leg | GND |
| Screen SDA | GPIO 23 |
| Screen SCL | GPIO 22 |
| Screen VCC | 3V3 |
| Screen GND | GND |

## Setup

1. **Make a Spotify app.** In the [Spotify Developer Dashboard](https://developer.spotify.com/dashboard), create an app and tick **Web API**. Add this redirect URI exactly:
   `https://spesp32.finianlandes.workers.dev/api/spotify/callback`
2. **Fill in `secrets.h`.** If you don't have that file, copy `secrets.example.h` and name the copy `secrets.h`. Replace every `ADD YOUR ... HERE` except the refresh token.
3. **Upload** the sketch from the Arduino IDE and open the Serial Monitor at **115200** baud.
4. **Log in.** Open the link it prints and approve. If nothing happens within two minutes, press the ESP32's reset button and use the new link.
5. **Save your token.** Copy the refresh token it prints into `secrets.h` and upload again. You won't have to log in each time.
6. Start any song in Spotify on your phone or PC, then press the button.

The login page passes through a small server run by the Spotify library's author. If you would rather not use it, the library includes its source so you can host your own.

## Add your own picture

The screen is 128 pixels wide and 64 tall, and each pixel is only on or off. A free web page, [image2cpp](https://javl.github.io/image2cpp/), turns a PNG into code. It runs in your browser and doesn't upload your picture.

1. **Pick a good picture.** Bold shapes, logos and high-contrast faces work best. Crop it to be twice as wide as it is tall.
2. Open image2cpp and choose your PNG under **Select image**.
3. Under **Image Settings**, set:
   - Canvas size: **128 x 64**
   - Canvas background color: **Black**
   - Scaling: **scale to fit, keeping proportions**, and tick both **Center image** boxes
   - Dithering: **Binary** for logos and drawings, **Floyd-Steinberg** for photos
4. Check the preview. White areas will light up. If it looks like a negative, tick **Invert image colors**. If it is too dark or too bright, change the **Brightness threshold**.
5. Under **Output**, set the code format to **Plain bytes** and the draw mode to **Horizontal - 1 bit per pixel**. Leave **Swap bits in bytes** unticked.
6. Click **Generate code**, then **Copy Output to clipboard**.
7. Open `picture.h` and paste over `// PASTE YOUR PICTURE CODE HERE`, between the `{` and `}`.
8. In the same file, delete the `//` in front of `#define USE_MY_PICTURE`, then upload.

**How the code works:** each `0x..` value is one byte, and each byte is 8 pixels in a row. 128 x 64 pixels / 8 = 1024 bytes. If you paste a picture of another size, the Arduino IDE stops with a message saying so.

## If something goes wrong

| What you see | What to do |
|---|---|
| Screen stays blank | Check SDA and SCL aren't swapped, and try `0x3D` for `SCREEN_ADDRESS` |
| WiFi failed | Check the name and password. The ESP32 needs a 2.4 GHz network |
| Open Spotify on your phone or PC | Spotify has no active device. Play any song there first |
| Spotify login failed | Tokens stop working 6 months after you log in ([Spotify's rule](https://developer.spotify.com/blog/2026-06-18-refresh-token-expiration)). Set the refresh token back to `ADD YOUR REFRESH TOKEN HERE` and repeat steps 3 to 5 |
| Picture is scrambled | Use draw mode **Horizontal - 1 bit per pixel** |

## Before you put this on GitHub

Never upload `secrets.h`. The `.gitignore` file only protects you when you use Git. If you drag files onto the GitHub website, leave `secrets.h` out yourself.

## Credits and license

Uses [SpotifyEsp32](https://github.com/FinianLandes/SpotifyEsp32) by Finian Landes. My changes to it are listed in `src/SpotifyEsp32/CHANGES.md`. That library is licensed under AGPL-3.0, so this project is too. See `LICENSE`.
