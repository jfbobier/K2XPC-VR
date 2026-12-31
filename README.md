# Killzone 2 VR · K2XPC-VR

**Keep your weapon on a doorway while you turn your head to check the flank.** This unofficial Windows OpenXR mod adds stereoscopic 3D and independent controller aiming to [dodoflump’s K2XPC](https://github.com/dodoflump/K2XPC). Play seated in the campaign or take on bots in Skirmish.

**[Download the Windows x64 ZIP](https://github.com/jfbobier/K2XPC-VR/releases/download/v1.1.9-vr.2/K2XPC-1.1.9-vr.2-win64.zip)** · [Latest release and checksum](https://github.com/jfbobier/K2XPC-VR/releases/latest) · [Quest controls](#meta-quest-touch-controls) · [Detailed setup](vr/K2VR/README.md)

## Before you start

- Bring your own **US Killzone 2 (BCUS98116)** with the 1.29 executable and 1.28 update data. The ZIP includes the VR version of the PC port, launcher, build tools and simulator. It contains no game files.
- Use 64-bit Windows 10 or 11, an AVX2 processor, a Vulkan graphics driver and .NET Framework 4.8. For headset play, connect your headset and controllers and start your active Windows OpenXR runtime.
- **No headset yet?** The bundled **Simulator** shows both eyes on your monitor. Use the game window for input. You can [simulate head turns and hand aiming](vr/K2VR/README.md#choose-your-aiming-hand) too.

## From download to your first match

1. Extract the entire ZIP into your writable game folder. `Killzone VR Settings.exe`, `K2VR` and `UPDATE AND GAME DATA HERE` should sit side by side. [Check the exact file layout](vr/K2VR/README.md#install) if you’re starting from extracted files.
2. Open **Killzone VR Settings.exe** and select **Killzone 2**. The app starts in **Simulator** on first use. For VR, switch **Launch profile** to **OpenXR headset** before setting **Resolution per eye** and **Game FPS**.
3. Under **Aim with**, select **Right controller** (default), **Left controller** or **Headset**. Leave **Alternating stereo** selected for a first run. Click **Play Killzone 2** to save and start. The first launch builds your game and shaders locally and can take several minutes.
4. Choose **Skirmish**, pick a map and a few bots, select a faction and spawn. Face forward and press **F7**. With controller aim, point the **green dot** at a wall and fire. Keep your hand still and turn your head. Your view should move while your aim stays on the wall.

Menus, movies and scripted scenes appear on a floating screen. In the campaign, wait until you control the soldier. When aiming by hand, follow the green dot even if the original crosshair stays centered. Tracking is rotational. Leaning forward or reaching out won’t move the camera or gun.

## Meta Quest Touch controls

**Right controller · A / B** &nbsp; **Left controller · X / Y**

Use the default in-game layout. The last column translates the PlayStation prompts you’ll see on screen.

| Quest input | Action | Game button |
| --- | --- | --- |
| Right **A** | Confirm in menus or jump | Cross (×) |
| Right **B** | Go back or interact | Circle (○) |
| Left **X** | Reload or pick up a weapon | Square (□) |
| Left **Y** | Switch weapon | Triangle (△) |
| Left stick / right stick | Move / turn | Left stick / right stick |
| Click left stick / click right stick | Sprint / melee | L3 / L1 |
| Right trigger / left trigger | Fire / aim down sights (default) | R1 / R3 |
| Left grip / right grip | Crouch or take cover / throw grenade | L2 / R2 |
| Hold both grips and move the right stick | Choose a direction | D-pad |
| Left Menu button or right **A + B** together | Pause or resume | Start |
| Click both sticks together or press **F7** | Recenter tracking | VR shortcut |

Selecting **Left controller** under **Aim with** swaps the triggers. The left trigger fires and the right trigger operates the sights. The face buttons, grips and sticks keep their usual functions. With **Headset** aim, look at your target and fire with the right trigger.

On Valve Index, left A and B take the place of X and Y. A gamepad or keyboard and mouse also work.

## Which stereo mode should I use?

| Mode | What you see | When to choose it |
| --- | --- | --- |
| **Alternating stereo** (default) | The game draws one eye per frame. At 90 game FPS each eye gets 45 new views per second. | Start here for lower GPU load. |
| **Simultaneous stereo** | Both eyes show the same moment. At 90 game FPS each eye gets 90 new views per second. | Try this if fast turns look uneven. It needs more GPU time and memory. |
| **Mono view** | Both eyes see the same picture. Head tracking still works. | Try this if stereo depth feels uncomfortable. |

**Looking through the sights?** Both eyes temporarily share one centered image to line up the reticle. Lower the weapon to restore stereo. Simultaneous stereo is experimental. Shadows, particles and HUD elements can show depth errors.

![Killzone 2 launcher with right controller aim and Simultaneous stereo selected](vr/launcher/settings.png)

The RTX 5090 example above requests 3840 × 2160 per eye with a 100 FPS cap in Simultaneous mode. Actual performance depends on your PC and headset. Lower the resolution first if movement stutters.

## If something feels wrong

- **Only the monitor shows the game.** Check the launch profile, connect the headset before launching and confirm the Windows OpenXR runtime is active.
- **The weapon follows my head.** Check that your chosen controller is tracking. The mod falls back to head aim if tracking drops. The separate `Play Killzone 2 VR.cmd` menu defaults to head aim and alternating stereo.
- **The game won’t start.** Check `K2VR/Local/build.log` for setup errors and `K2VR/Local/play.log` for runtime errors. Back up `K2VR/Local/userdata` before upgrading. Share only relevant log lines with personal paths removed.

[Simulator tests](vr/K2VR/TESTS.md) covered Skirmish on a Radeon 780M. Physical headsets, Touch controllers, Vision Pro streaming and RTX 5090 performance still need testing.

## Credits and development

Built on [K2XPC 1.1.9](README-upstream.md) by [dodoflump](https://github.com/dodoflump/K2XPC), with the [Khronos OpenXR loader](https://github.com/KhronosGroup/OpenXR-SDK) and a patched [OpenXR Simulator](https://github.com/elliotttate/OpenXR-Simulator).

[Build from source](vr/BUILD.md) · [Command-line options](vr/K2VR/README.md#options) · [Killzone 3 VR](https://github.com/jfbobier/K3XPC-vr)
