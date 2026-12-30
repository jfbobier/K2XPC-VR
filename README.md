# K2XPC VR

A community Windows OpenXR fork of [dodoflump/K2XPC 1.1.9](https://github.com/dodoflump/K2XPC/releases/tag/v1.1.9) for seated Killzone 2 play. Aim with either motion controller while looking around, or aim with your headset.

**[Download the Windows x64 release](https://github.com/jfbobier/K2XPC-VR/releases/latest)** · [Installation and controls](vr/K2VR/README.md) · [Simulator tests](vr/K2VR/TESTS.md) · [Build from source](vr/BUILD.md)

## Quick start

1. Use your own US game and update (BCUS98116). Extract **K2XPC-1.1.9-vr.1-win64.zip** next to the existing `UPDATE AND GAME DATA HERE` directory. Keep the complete ZIP contents together.
2. Open **Killzone VR Settings.exe** (.NET Framework 4.8). Select the included simulator or your Windows OpenXR headset. Adjust resolution, game FPS and aiming method. Choose **Play** and allow time for the first local game build.
3. Start a Skirmish, choose a faction and spawn. Use the green dot to aim on foot. The selected trigger fires and the opposite trigger operates the sights. Right is the default. F7 or both stick clicks reset tracking. **Play Killzone 2 VR.cmd** keeps head aim by default.

## Stereo and limits

Killzone 2 renders the two eyes on alternate game frames. At 100 game fps, each eye gets up to 50 new images per second. The experimental 5090 preset requests 3840 × 2160 and 200 game fps for up to 100 views per eye. Try Mono view to avoid temporal stereo differences. Menus, movies and scripted sequences use a floating screen. Tracking is rotational. Positional leaning and tracked weapon translation are unsupported.

We tested Skirmish with the OpenXR Simulator on Radeon 780M graphics. A physical headset, motion controllers, RTX 5090 and Apple Vision Pro streaming still need testing. Keep your game data, compiled game module and saves private.

## Credits

The PC port, renderer and game build tools are by [dodoflump](https://github.com/dodoflump/K2XPC). See the [original README](README-upstream.md). This fork uses the [Khronos OpenXR loader](https://github.com/KhronosGroup/OpenXR-SDK) and a patched [OpenXR Simulator](https://github.com/elliotttate/OpenXR-Simulator). See also [K3XPC VR](https://github.com/jfbobier/K3XPC-vr).
