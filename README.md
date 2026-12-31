# K2XPC VR

A community Windows OpenXR fork of [dodoflump/K2XPC 1.1.9](https://github.com/dodoflump/K2XPC/releases/tag/v1.1.9) for seated Killzone 2 play. Aim with either motion controller while looking around, or aim with your headset.

**[Download the Windows x64 release](https://github.com/jfbobier/K2XPC-VR/releases/latest)** · [Installation and controls](vr/K2VR/README.md) · [Simulator tests](vr/K2VR/TESTS.md) · [Build from source](vr/BUILD.md)

## Quick start

1. Use your own US game and update (BCUS98116). Extract **K2XPC-1.1.9-vr.2-win64.zip** next to the existing `UPDATE AND GAME DATA HERE` directory. Keep the complete ZIP contents together.
2. Open **Killzone VR Settings.exe** (.NET Framework 4.8). Select the included simulator or your Windows OpenXR headset. Choose your resolution, frame rate, aiming method and stereo mode. Choose **Play** and allow time for the first local game build.
3. Start a Skirmish, choose a faction and spawn. Use the green dot to aim on foot. The selected trigger fires and the opposite trigger operates the sights. Right is the default. F7 or both stick clicks reset tracking. **Play Killzone 2 VR.cmd** keeps head aim by default.

## Stereo and limits

Choose **Alternating stereo** (the default), **Simultaneous stereo** or **Mono view** in the launcher. Simultaneous mode renders both eyes from one game update in separate Vulkan passes. It removes the one-frame gap between eyes and increases GPU work and memory use. At 100 game FPS, simultaneous mode can supply 100 new views per eye per second. Alternating mode can supply 50.

The experimental RTX 5090 preset requests 3840 × 2160 per eye. Its cap is 100 game FPS for simultaneous stereo and 200 for alternating. Actual throughput depends on the PC and the OpenXR runtime. Aiming down sights centers the same view in both eyes. Menus, movies and scripted sequences use a floating screen. Tracking is rotational. The game controls your position and weapon placement.

We tested Skirmish with the OpenXR Simulator on Radeon 780M graphics. A physical headset, motion controllers, RTX 5090 and Apple Vision Pro streaming still need testing. Keep your game data, compiled game module and saves private.

## Credits

The PC port, renderer and game build tools are by [dodoflump](https://github.com/dodoflump/K2XPC). See the [original README](README-upstream.md). This fork uses the [Khronos OpenXR loader](https://github.com/KhronosGroup/OpenXR-SDK) and a patched [OpenXR Simulator](https://github.com/elliotttate/OpenXR-Simulator). See also [K3XPC VR](https://github.com/jfbobier/K3XPC-vr).
