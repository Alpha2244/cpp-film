# Thumbprint clay

A soft pressed face holds still while tiny airborne spokes keep moving.

The code in src/04/ builds the full scene. Start at sneeze.hpp performance and pressed.
Take a is the selected demonstration. The adjacent studies share some of this renderer. Follow the selected take’s entry point.
Use recipe.json for the measurements, tests and the new-subject prompt. The still is for visual reference only.

## Reproduce

Use Python 3, a C++20 compiler (clang++), FFmpeg with libx264 and ffprobe on the path.
Run the following from this directory. The diagnostic frame is zero based.

    bash run.sh --preview 90
    bash run.sh
    bash run.sh --control

The native proof appears in src/04/scratch/. The original print goes to clips/04a.mp4.
The paired control is src/04/scratch/a-control.mp4. Each silent film runs for 144 frames at 24 fps.
The same source works without the gallery or any network services.
Read the instructions and build.sh before compiling. Use a new directory for edits.
Treat the supplied still as a reference. Rebuild the properties in the scene you were asked to make.
Verify that their effect survives motion, a different camera angle and a change of subject.

## Inside src/04/

Start at studio.cpp:15 and follow take a to sneeze.hpp:153.

Keep Stage::run and light.hpp for the two raster passes and material shading, including burnish.hpp and crumb.hpp even if you isolate a single scene.

Keep pressed and the CLAY branch of Stage::material together for irregular silhouettes and fingerprint ridges.

Rewrite performance in frames and move the step window in sneeze to give the fastest action single exposures while the rest holds for two.

## Make your own print

After editing the C++ scene, select a range within the 144 frames. This example writes four seconds at 24 fps with a fresh title and preserves the previous print.

    bash run.sh --start 12 --frames 96 --output revised.mp4 --title "Second take"

For a new action with its own timeline, put your C++20 program in shot.cpp. You can include the original headers by name. The printer compiles this file alone. It passes width, height, first frame and frame count as four command line arguments, without a take letter. Write exactly one packed RGB24 image to stdout per frame. Use stderr for diagnostics.

    bash run.sh --solo shot.cpp --preview 20
    bash run.sh --solo shot.cpp --frames 168 --output solo.mp4

Paths are relative to this project unless absolute. Use --width 512 to proof at half size. Shortening the frame range selects part of the existing motion. Change the C++ timing if the entire action needs to fit a new duration. Use --help for options.
