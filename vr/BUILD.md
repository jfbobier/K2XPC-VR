# Build the Windows VR runtime

The fork contains the OpenXR bridge in `runtime/src/k2vr.inl` and hooks in K2XPC's Vulkan renderer, input handlers, settings and game clock. The game module is compiled locally by each player. You can build the release without any game files.

## Build environment

Use an x64 Visual Studio developer shell, MSVC build tools, Windows SDK, CMake 3.25 or later, Ninja, Git, the Vulkan SDK with glslc and SPIR-V headers, Python 3.11 or later and the .NET Framework 4.8 developer pack. Use the clang-cl and lld-link from the official K2XPC 1.1.9 Windows ZIP. That package also supplies the SDK and tools used to build a player's game module.

The commands below start in the parent of the K2XPC-VR checkout. Save [K2XPC-1.1.9.zip](https://github.com/dodoflump/K2XPC/releases/download/v1.1.9/K2XPC-1.1.9.zip) there. Verify that the upstream SHA-256 matches before running the compiler.

```powershell
$stock = 'K2XPC-1.1.9.zip'
if ((Get-FileHash $stock).Hash -ne '540302d7ecbcd075558ec7507565be291d6bcc80531ff7964895e5e5723eb64f') { throw 'Unexpected upstream ZIP' }
Expand-Archive $stock -DestinationPath stock
$env:Path = "$PWD\stock\K2XPC\toolchain\llvm\bin;" + $env:Path
git clone https://github.com/KhronosGroup/OpenXR-SDK.git
git -C OpenXR-SDK checkout --detach 955db1688a7e783c24a3a6bf48f9ebef203715b9
git clone https://github.com/elliotttate/OpenXR-Simulator.git
git -C OpenXR-Simulator checkout --detach 692a66de570189b29c684f48c6ef306a07d5764f
git -C OpenXR-Simulator apply --ignore-space-change ../K2XPC-VR/vr/simulator.patch
```

## Compile

```powershell
cmake -S OpenXR-SDK -B xrloader -G Ninja -DCMAKE_BUILD_TYPE=Release -DDYNAMIC_LOADER=ON -DBUILD_TESTS=OFF -DBUILD_API_LAYERS=OFF -DBUILD_WITH_SYSTEM_JSONCPP=OFF
cmake --build xrloader --target openxr_loader
cmake -S OpenXR-Simulator -B sim-build -G Ninja -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DSIMXR_BUILD_FRAMETIME_VIEWER=OFF
cmake --build sim-build
cmake -S K2XPC-VR -B K2XPC-VR/build/xr -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_COMPILER=clang-cl -DK2XPC_PACKAGE=ON '-DCMAKE_CXX_FLAGS=-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH /EHsc'
cmake --build K2XPC-VR/build/xr --target kz2
```

Set `VULKAN_SDK` to the Windows SDK root. If the loader lives elsewhere, set `K2VR_OPENXR_INCLUDE` and `K2VR_LOADER` at CMake configuration. The latter must contain the loader DLL and import library.

For the Windows release, glslc in Arch WSL compiled the utility shader include from `runtime/src/gpu/glsl/make.cmake`. To use such an include, pass `-DK2VR_SHADER_INCLUDE=<absolute path to util_shaders.inc>`. Regenerate it when changing shaders. With a complete Windows Vulkan SDK leave this option unset to build the shaders automatically.

## Create the release ZIP

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File K2XPC-VR/vr/launcher/Build.ps1
python K2XPC-VR/vr/package.py --stock K2XPC-1.1.9.zip --xr OpenXR-SDK --simulator OpenXR-Simulator/bin/openxr_simulator.dll --out dist
```

The packager verifies the stock ZIP and selects the SDK, build tools, compiler and notices from it. It adds the VR executable, loader, simulator and explicit launcher files. It never traverses a player's installation. Verify the ZIP and SHA-256 file and follow the [installation guide](K2VR/README.md) in an empty folder.

The launcher build invokes the Windows Framework compiler and runs a save and reload test in a temporary profile under `build/launcher`. An installed Microsoft.NETFramework.ReferenceAssemblies.net48 NuGet package can supply the compiler references instead of a developer pack.

## Implementation notes

- The launcher passes `-Aim Right`, `-Aim Left` or `-Aim Head` to the PowerShell script. The runtime reads `KZ_VR_AIM` (1, 2 or 0). When a hand is available, the game receives its aim orientation. The renderer removes the hand offset from the view and places the green marker in the projection. Dropped tracking falls back to the headset.

- The Windows Vulkan runtime uses the OpenXR graphics adapter and serializes game and compositor queue access. Alternating stereo associates each rendered frame with its source pose and eye, retaining the previous image for the opposite eye. Mono and sighted views supply a single image to both eyes.
- With `-Simultaneous` (`K2VR_PAIR=1`), Vulkan records each applicable render pass for two framebuffers. The second pass reuses the same game tick and geometry with separate writable targets, texture bindings and a second vertex uniform offset. Occlusion queries run once. Non-point world draws receive opposite clip-space shifts before perspective division. The post-processing path uses per-eye images at a minimum scale of 2. OpenXR receives two views from the same pose. `K2VR_AUTO_IPD` enables the runtime IPD in this mode unless the player supplies `-IPD`.
- The launcher verifies saved profiles for both games, stereo mode changes, custom caps and migration of the old `Extra=1` Mono setting. The K3 full-width option retains its prior meaning.

- Only the runtime requires OpenXR. Each player builds the game module locally using the original SDK. The release packager does not include generated modules, shaders from a player's game or save data.
- The simulator patch adds timed thumbstick commands and releases a preview swapchain reference on teardown. Its MIT license accompanies the binary.
