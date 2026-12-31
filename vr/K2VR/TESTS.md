# OpenXR validation

## Simultaneous stereo in 1.1.9-vr.2

Tested on Windows with the bundled OpenXR Simulator, Radeon 780M graphics, a 960 × 540 request per eye and a 60 FPS game cap. Tests used a separate Skirmish profile. The launcher supplied `-Simultaneous -Aim Right`.

- The OpenXR session reported 64.00 mm eye spacing. The game submitted paired views on foot (`eye=3`). Both counts reached 1,400 together before aiming down sights.
- In a 1440 × 405 side-by-side preview, horizontal block matching measured 16 pixels of disparity on the weapon, 3 on the floor and 0 on the score display. Sights produced identical eye images. Lowering the weapon restored stereo at L=1401 and R=1401.
- The right trigger fired with the controller angled 22° right and 9° down. In a separate turn, the head moved 12° left while the weapon stayed at −163.30° yaw and −0.81° pitch.
- The 17 full three-second reporting intervals between spawning and using the sights averaged 24.1 distinct stereo pairs per second. The range was 17.0–28.2. This is one scene on the staging laptop. The simulator’s display rate includes repeat frames.

The Windows launcher tests check all three modes, preset caps, a custom 75 FPS cap, saved settings, migration from Mono and isolation of Killzone 3’s full-width option. To reproduce the gameplay check, open the settings app, select Simulator and Simultaneous stereo, then spawn in Skirmish. Look for `paired Vulkan passes enabled`, `projection` and `eye=3` with equal, increasing counts in `K2VR\Local\play.log`. Use the pose commands in the [player guide](README.md) for independent hand and head input.

## Alternating stereo in 1.1.9-vr.1

Windows, Radeon 780M graphics, bundled OpenXR Simulator, 960 × 540 per eye. Skirmish ran with an isolated test profile. The compositor reported projection with alternating left and right views on foot.

- With the left controller selected, neutral heading was −106.79°. Moving the controller 28° left and 7° down changed the weapon to −134.79°, −7° while the view held at −106.79°, 0°.
- The left trigger reduced ammunition from 64 to 61. Wall impacts appeared near the green pointer. Pause and resume preserved the offset.
- Turning the simulated head 14° left and 5° up with the controller direction held constant changed the camera to −120.79°, 5°. The weapon held at −134.79°, −7°.

The launcher checks cover both games, three profiles, three aiming choices, the initial right-hand selection and saved settings. Physical controllers, headset comfort, Apple Vision Pro streaming and 5090 throughput remain untested.
