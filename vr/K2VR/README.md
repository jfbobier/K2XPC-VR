# Killzone 2 VR for Windows

This Windows x64 mod adds seated OpenXR support to [K2XPC 1.1.9](https://github.com/dodoflump/K2XPC/releases/tag/v1.1.9). Use 64-bit Windows 10 or 11, an AVX2 CPU, a Vulkan graphics driver, .NET Framework 4.8 and a writable folder. The ZIP includes no game data or locally translated game module.

## Install

Use your own US copy (**BCUS98116**) with the **1.29** `EBOOT.elf` and **1.28** update data. Keep the `patch_data_ps3` folder with the rest of the update. Extract [K2XPC-1.1.9-vr.2-win64.zip](https://github.com/jfbobier/K2XPC-VR/releases/latest) into your game folder. The following paths should exist alongside each other. Keep all other disc and update files in place, including movies and any installed DLC.

```text
Killzone VR Settings.exe
Killzone VR Settings.exe.config
Play Killzone 2 VR.cmd
K2VR/
UPDATE AND GAME DATA HERE/
  disc/PS3_GAME/USRDIR/data_ps3.psarc
  BCUS98116/USRDIR/EBOOT.elf
  BCUS98116/USRDIR/added_data_ps3.psarc
```

Open **Killzone VR Settings.exe**, select **Killzone 2**, then choose **OpenXR headset** for PC VR or **Simulator** to preview on a monitor. Select your aiming hand and stereo mode, then click **Play Killzone 2**. Allow several minutes on first launch for the local game build and shaders. Check `K2VR/Local/build.log` if preparation fails. The original flat launcher, game files and saves stay separate. To upgrade, close the game and settings app, back up `K2VR\Local` and extract the new ZIP over the previous installation. Keep your local game module, profile and settings.

## Choose the stereo mode

Open **Killzone VR Settings.exe** from this Killzone 2 installation. Use the menu below the aiming buttons, then press **Play**. **Save** remembers the choice for next time. Choose **Defaults** to return to alternating stereo. Older launcher copies in other game folders may only offer Mono and Alternating.

- **Alternating stereo** is the default. The game renders one eye per frame. Each eye gets half the game frame rate. The views are separated by one game frame, which can be noticeable during fast movement.
- **Simultaneous stereo** is experimental. Separate Vulkan passes render both eyes from a single game update. At 100 game FPS, each eye can receive 100 new images per second. This costs more graphics memory and more GPU work per frame. If performance drops, lower the resolution or switch back to Alternating.
- **Mono view** sends the same fresh image to both eyes. Try it if stereo feels uncomfortable.

| Profile | Resolution per eye | Alternating or Mono cap | Simultaneous cap |
| --- | --- | ---: | ---: |
| Simulator | 960 × 540 | 60 FPS | 60 FPS |
| OpenXR headset | 2560 × 1440 | 180 FPS | 90 FPS |
| RTX 5090 headset | 3840 × 2160 | 200 FPS | 100 FPS |

These are requested limits. Changing stereo mode updates the cap if it still matches the profile’s preset. Other FPS choices stay in place. The simulator preview targets 90 Hz independently of the game.

The headset modes use your active Windows OpenXR runtime. Connect your headset and controllers first. For Vision Pro you need a working PC VR streaming connection to a Windows OpenXR runtime with Vulkan support. This package runs on the PC. It does not install headset software or change the global runtime.

## Choose your aiming hand

Open **Killzone VR Settings.exe** next to the VR folder. It detects both games if the folders are siblings named `Killzone2_PC` and `Killzone3_PC`. Either installation also works alone. Choose a launch profile first, then adjust resolution per eye and the game FPS limit. **Save** and **Play** remember the current game’s choices in `K2VR/Local/VRSettings.ini`. The first launch defaults to **Simulator** and **Right controller**. Switch **Launch profile** to **OpenXR headset** for a connected headset. The **Headset** button under **Aim with** changes how you aim.

- **Right controller** points the weapon. The right trigger fires and the left trigger operates the sights.
- **Left controller** points the weapon. The left trigger fires and the right trigger operates the sights.
- **Headset** ties aim to your view. The right trigger fires. Stick functions stay the same in all three modes.

With a tracked controller on foot, look around freely and use the **green dot** in the headset to aim. The original HUD can still show a centered crosshair. The green dot tracks the controller’s direction. The game still owns the gun position, rotation limits and animations. If tracking drops, the game uses head aim. Face forward and press **F7** or click both sticks together to recenter. Vehicles, scripted sequences and scopes can behave differently. Use the headset mode of aiming if a scene requires centered sights.

**Play Killzone 2 VR.cmd** continues to default to head aim independently of the app. To select a hand from the command line, run `"Play Killzone 2 VR.cmd" -Mode Headset -Aim Left`. Valid values are `Right`, `Left` and `Head`.

To try this on a monitor, choose **Simulator** and **Right controller**. Spawn in **Skirmish** and open PowerShell in `K2VR`. Run the commands one at a time. The second fires to your right. The third turns your head left while keeping the weapon pointed at the same spot. The simulator measures hand angles relative to the headset.

```powershell
.\Set-Pose.ps1 -Yaw 0 -Pitch 0 -Hand Right
.\Set-Pose.ps1 -Hand Right -HandYaw 16 -HandPitch -7 -Fire
.\Set-Pose.ps1 -Yaw -10 -Hand Right -HandYaw 26 -HandPitch -7
```

## What the headset sees

In Simultaneous mode the runtime uses the distance between the two OpenXR eye positions (IPD) when it is valid and between 40 and 80 mm. The fallback is 64 mm. You can override this with `-IPD`. Alternating mode keeps its original 64 mm default.

Simultaneous stereo estimates the eye offset in the vertex shader and limits separation on very close objects. Both eyes share the game’s visibility decisions. The HUD, shadows, particles and other effects can have depth errors, especially near the edges of the view.

Turn your head to look around. The right stick turns your character. F7 or clicking both XR sticks together resets the head tracking reference. The game controls pitch limits. Head movement does not move you around the room.

Menus, movies and scripted views without player control use a floating screen. Aiming through the optic gives both eyes the same centered image to align the reticle. Head tracking remains active. Lowering the weapon restores stereo. Vehicles and scripted camera changes may stay on the screen. The preview window uses the simulator's own layout and can compress the menu image.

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

For a quick test, select **Skirmish**, choose a map and a small number of bots, select a faction and spawn. With either hand selected, point at a wall and fire at the green dot. Keep your hand steady while you turn your head to check independent aiming. The campaign starts with a scripted sequence. Wait for player control before checking head aiming.

## Options

From a command prompt in the game folder, you can use the launcher without the menu.

```bat
"Play Killzone 2 VR.cmd" -Mode Simulator
"Play Killzone 2 VR.cmd" -Mode Headset -Height 1080 -EyeWidth 1920 -Rate 120
"Play Killzone 2 VR.cmd" -Mode 5090 -Simultaneous -Aim Right
"Play Killzone 2 VR.cmd" -Mode Simulator -Simultaneous -IPD 55 -Aim Left
"Play Killzone 2 VR.cmd" -Mode Headset -Mono
```

- `-Simultaneous` enables both eyes per game frame. It cannot be combined with `-Mono`, `-Cinema` or `-IPD 0`. The command menu defaults to alternating stereo and head aim, independent of the settings app.
- `-Mono` sends the same fresh view to both eyes every frame. Try this first if fast motion is uncomfortable or game performance is low.
- `-IPD 55` changes the virtual camera separation in mm. Use `-SwapEyes` only if depth appears reversed.
- `-Cinema` keeps the game on the floating screen. `-Mute` disables game sound.
- `-Rebuild` rebuilds the game module from your local copy. Add `-SetupOnly` to stop after preparation.

In simulator mode, open PowerShell in the K2VR folder and try these commands during gameplay.

```powershell
.\Set-Pose.ps1 -Yaw 20 -Pitch 10
.\Set-Pose.ps1 -Stick Left -StickY 1 -Milliseconds 750
.\Set-Pose.ps1 -ToggleAim
.\Set-Pose.ps1 -Fire
.\Set-Pose.ps1 -Yaw 0 -Pitch 0
```

## Files and troubleshooting

Keep the launcher and K2VR folder next to the original UPDATE AND GAME DATA HERE folder. You can move the whole Killzone2_PC folder together. The mod uses no WSL, development workspace or Internet connection at launch. The generated module and shaders are local to your game copy. Keep them private.

Your VR profile is in `K2VR\Local\userdata`. Simulator and headset play share this profile. The `-TestInput` option uses a separate `simtest` profile. Back up your profile before removing the mod. To uninstall, close the game and remove only the two settings app files, the VR command file and the K2VR folder.

Check `K2VR\Local\play.log` for the OpenXR session, game and compositor rates. A focused session reports state 5. On foot, look for `projection` with `stereo=1` and both L and R counts increasing. Simultaneous mode logs `paired Vulkan passes enabled` and `eye=3` with matching L and R counts. Alternating mode uses `eye=0` and `eye=1`. Sights and Mono use `eye=2`. If the log reports desktop fallback, check your active runtime, GPU selection and headset connection. OpenXR support was tested using the bundled simulator. A physical headset, motion controllers and the RTX 5090 target remain unverified.
