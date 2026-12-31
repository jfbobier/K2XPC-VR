[CmdletBinding()]
param(
    [ValidateSet('Simulator','Headset','5090')][string]$Mode='Simulator',
    [ValidateSet('Head','Right','Left')][string]$Aim='Head',
    [string]$GameRoot='',
    [ValidateRange(0,80)][int]$IPD=64,
    [int]$Height=0,[int]$EyeWidth=0,[int]$Rate=0,
    [ValidateRange(80,135)][int]$Fov=110,
    [switch]$Simultaneous,[switch]$Mono,[switch]$Cinema,[switch]$SwapEyes,[switch]$SetupOnly,[switch]$Rebuild,
    [switch]$TestInput,[switch]$Mute,[switch]$TraceCamera
)
$ErrorActionPreference='Stop'
if($Simultaneous -and ($Mono -or $Cinema -or $IPD -eq 0)){
    throw 'Choose one view mode. Simultaneous stereo requires a nonzero IPD and cannot be combined with -Mono or -Cinema.'
}
$here=$PSScriptRoot
$root="$here\Local"
$engine="$here\K2XPC"
$profileName=if($TestInput){"simtest"}else{"userdata"}
$user="$root\$profileName"
$module="$engine\game\k2xpc_game.dll"
$cache="$engine\userdata\gpu"
$exe="$engine\K2XPC.exe"
$sim="$root\sim"
if(!$GameRoot){
    $GameRoot=Split-Path -Parent $here
}
$data=Join-Path $GameRoot 'UPDATE AND GAME DATA HERE'
$upd="$data\BCUS98116\USRDIR"
$elf="$upd\EBOOT.elf"
$env:KZ_DISC="$data\disc"
$env:KZ_ADDED_DATA="$upd\added_data_ps3.psarc"
$env:KZ_GPU_CACHE=$cache
$env:KZ_GAME_MODULE=$module
$env:KZ_PROGRAMS="$engine\game\shaders\programs.bin"
foreach($required in @($exe,$elf,$env:KZ_ADDED_DATA,"$env:KZ_DISC\PS3_GAME\USRDIR\data_ps3.psarc")){
    if(!(Test-Path -LiteralPath $required)){throw "Missing $required. Set -GameRoot to your Killzone2_PC folder."}
}
foreach($folder in @($root,$user,$sim,$cache)){[void][IO.Directory]::CreateDirectory($folder)}
foreach($n in 1..3){
    $pack="$upd\dlc_${n}_data_ps3.psarc"
    if(Test-Path -LiteralPath $pack){[Environment]::SetEnvironmentVariable("KZ_DLC_$n",$pack,'Process')}
}
function Start-K2Process([string]$Arguments,[string]$Name){
    $log="$root\$Name.log"
    if(Test-Path -LiteralPath $log){Copy-Item -LiteralPath $log -Destination "$root\$Name.previous.log" -Force}
    $p=New-Object System.Diagnostics.Process
    $p.StartInfo.FileName=$exe
    $p.StartInfo.Arguments=$Arguments
    $p.StartInfo.WorkingDirectory=$engine
    $p.StartInfo.UseShellExecute=$false
    $p.StartInfo.RedirectStandardOutput=$true
    $p.StartInfo.RedirectStandardError=$true
    $p.StartInfo.CreateNoWindow=$true
    $stdout=$stderr=$null
    try {
        $stdout=[IO.File]::Open("$root\$Name.stdout.txt",'Create','Write','ReadWrite')
        $stderr=[IO.File]::Open($log,'Create','Write','ReadWrite')
        if(!$p.Start()){throw "Cannot start $exe"}
        $a=$p.StandardOutput.BaseStream.CopyToAsync($stdout)
        $b=$p.StandardError.BaseStream.CopyToAsync($stderr)
        if($Name -eq 'build'){
            while(!$p.WaitForExit(10000)){Get-Content -LiteralPath "$root\build.stdout.txt" -Tail 1}
        }
        $p.WaitForExit()
        $code=$p.ExitCode
        $a.Wait()
        $b.Wait()
    } finally {
        if($stdout){$stdout.Dispose()}
        if($stderr){$stderr.Dispose()}
        $p.Dispose()
    }
    if($code -ne 0) {
        Get-Content -LiteralPath $log -Tail 8
        Get-Content -LiteralPath "$root\$Name.stdout.txt" -Tail 2
        throw "K2XPC exited with code $code. See $log"
    }
    Write-Host "K2XPC $Name exited normally."
}
$stamp=Get-Item -LiteralPath "$engine\game\k2xpc_game.stamp" -ErrorAction SilentlyContinue
if($Rebuild -or !$stamp -or $stamp.Length -lt 64 -or !(Test-Path $module) -or !(Test-Path "$engine\game\shaders\programs.bin")){
    Write-Host 'Building your game and preparing shaders. This can take several minutes.'
    Start-K2Process ('--build-game "'+$elf+'" game --threads 8') 'build'
}
if($SetupOnly){Write-Host 'Local game module and shaders are ready.';return}
if(!$Height){$Height=if($Mode -eq '5090'){2160}elseif($Mode -eq 'Headset'){1440}else{540}}
if(!$EyeWidth){$EyeWidth=if($Mode -eq '5090'){3840}elseif($Mode -eq 'Headset'){2560}else{960}}
if(!$Rate){
    $Rate=if($Mode -eq '5090'){100}elseif($Mode -eq 'Headset'){90}else{60}
    if(!$Simultaneous -and $Mode -ne 'Simulator'){$Rate*=2}
}
if($Height -notin @(360,480,540,720,900,1080,1440,2160) -or $Rate -notin @(-1,30,45,60,75,90,100,120,180,200) -or $EyeWidth -lt 640 -or $EyeWidth -gt 4096){throw 'Unsupported resolution or frame rate. See README.md.'}
$env:KZ_VR_AIM=@{Head='0';Right='1';Left='2'}[$Aim]
$env:KZ_HEIGHT="$Height"
$env:KZ_ASPECT='1'
$env:KZ_FPS="$Rate"
$env:KZ_DISPLAY_SYNC="0"
$env:KZ_FOCUS='1'
$env:KZ_LOG_TIME='1'
$env:K2VR='1'
$env:K2VR_MONO=[string][int]$Mono.IsPresent
$env:K2VR_PAIR=[string][int]$Simultaneous.IsPresent
$env:K2VR_AUTO_IPD=if($Simultaneous -and !$PSBoundParameters.ContainsKey('IPD')){'1'}else{'0'}
$env:K2VR_IPD="$IPD"
$env:K2VR_FOV="$Fov"
$env:K2VR_WIDTH="$EyeWidth"
$env:K2VR_SWAP=[string][int]$SwapEyes.IsPresent
$env:K2VR_CINEMA=[string][int]$Cinema.IsPresent
if($Mute){$env:KZ_MUTE='1'}
if($Mode -eq 'Simulator'){

    $env:SIMXR_DATA_DIR=$sim
    $env:XR_RUNTIME_JSON="$here\Simulator\openxr_simulator.json"
    if(!(Test-Path "$sim\settings.json")){Set-Content -LiteralPath "$sim\settings.json" -Value '{"view_mode":"both","layout":"side_by_side","window_width":1440,"window_height":405,"preview_fps":90,"show_stats":false,"full_render":false,"headset_profile":"quest3"}' -Encoding ascii}
    if($TestInput){
        $env:KZ_PAD_LIVE="$sim\pad.txt"
        $env:KZ_KBM_LIVE="$sim\keys.txt"
        if($TraceCamera){$env:KZ_CAM_LOG='1'}
        $env:KZ_PAD_CHECK='1'
        Set-Content -LiteralPath $env:KZ_PAD_LIVE -Encoding ascii -Value ''
        Set-Content -LiteralPath $env:KZ_KBM_LIVE -Encoding ascii -Value ''
    }
} else {
    Write-Host 'Using the active Windows OpenXR runtime. Connect the headset before starting.'
}
$viewMode=if($Cinema){'Cinema'}elseif($Mono -or !$IPD){'Mono'}elseif($Simultaneous){'Simultaneous stereo'}else{'Alternating stereo'}
Write-Host "K2VR $Mode. $viewMode. Game height $Height. Requested eye width $EyeWidth. Game rate $Rate. F7 recenters."
Write-Host "Log file $root\play.log"
Start-K2Process ('"'+$elf+'" "'+$user+'"') 'play'
