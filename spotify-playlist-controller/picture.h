// ===== ADD YOUR PICTURE HERE =====
//
// Until you do, the screen shows "Press the button" instead.
// Full steps with tips are in README.md under "Add your own picture". Short version:
//
//   1. Open https://javl.github.io/image2cpp/ and choose your PNG.
//   2. Canvas size 128 x 64, background Black, "scale to fit, keeping proportions".
//   3. Draw mode "Horizontal - 1 bit per pixel", output format "Plain bytes".
//   4. Click "Generate code", copy it, and paste it between the { } below.
//   5. Remove the // in front of #define USE_MY_PICTURE.

#pragma once

// #define USE_MY_PICTURE

#ifdef USE_MY_PICTURE
const unsigned char my_picture[] PROGMEM = {
  // PASTE YOUR PICTURE CODE HERE

};

static_assert(sizeof(my_picture) == 128 * 64 / 8,
              "Your picture must be exactly 128x64. Check the canvas size and draw mode in image2cpp.");
#endif
