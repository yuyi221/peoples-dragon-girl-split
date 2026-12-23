[CmdletBinding()]
param([Parameter(Mandatory)][string]$Folder)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$base = (Get-Item -LiteralPath $Folder -ErrorAction Stop)
if (!$base.PSIsContainer -or $base.PSProvider.Name -ne 'FileSystem') { throw 'Choose the extracted Windows launcher folder.' }
$expected = [ordered]@{
    '人民的龙娘 · The People''s Dragon Girl.exe'='562D5A65EDB1D601DD7655D734E21219FD05A38DBED849C39B4981C610AF3647'
    '壁纸\JarvisArt.deps.json'='4D13C5DE97FF5904ADC23E0B2DA45FA540F278723797E73073FDF9239CEEFD0D'
    '壁纸\JarvisArt.dll'='C781A97EEEEF4A6387431A32F2B76B1F46C9674B3D71392D515B51BCC35B3802'
    '壁纸\JarvisArt.exe'='F438A98F469A6B96B89532927E9F754213637BC3BE93B43447D4274692354BB2'
    '壁纸\JarvisArt.runtimeconfig.json'='C71152BF25E40D647B2440C5B39BE157A3D356106BE9D5B678AB97BB87B4E782'
    '开头动画\银月星庭.mp4'='66E6763856591C0AC767B7624510062C14F7D1E5C4D9FD7AE0E2E5CF2E617617'
    '开头动画\SilverMoon.exe'='62EC6D36C22D133D88B791425368D783B4FD33CA4B0E851FF36032A35C42134A'
    '插图\星庭双翼-柔光颈线.png'='FFF684A13CB1B7FC78D2C65C8F970CEAC2D499F224CFD7B629425CD4B15FA7B8'
    '程序\模式.ps1'='A06A02D95F8BAFC6287A17E038E3390169FD18154AF8EFAD0D5024746226F9BE'
    '程序\启动.ps1'='DC6F1C3A3BD82B8B4F83BD6B7A8F64CD9DADA633447B0AE46990BF46EC447BCF'
    '程序\Foo&Friends.files.json'='36171F9CFF33ED606C9BC3DF13B06278F2BB44B385FDE7C1BC7C7100A34DF2AA'
    '结尾动画\落幕首帧.jpg'='70224D667A1DA74260C94033738FB4B9FE739EA84D20C24BAC6C88A58B45092A'
    '结尾动画\我会一直等你的.mp4'='17EDFF30AA795848A27AE4940459656E42C9791FAEC11136187564D210362F8A'
    '结尾动画\SilverDusk.exe'='65A6DC259B5F01206CEF1E32047712104A36901475F7A320873AAA08D58F100B'
}
$bad = @()
foreach ($rel in $expected.Keys) {
    $p=Join-Path $base.FullName $rel
    if (![IO.File]::Exists($p)) { $bad += "missing $rel"; continue }
    if ((Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash -ne $expected[$rel]) { $bad += "changed $rel" }
}
function Read-Animation([string]$relative) {
    $p=Join-Path $base.FullName $relative
    if (![IO.File]::Exists($p) -or (Get-Item -LiteralPath $p).Length -gt 16384) { return 'missing or unexpected size' }
    $map=[ordered]@{}
    foreach($line in [IO.File]::ReadAllLines($p)) {
        if($line -match '^\s*(Enabled|Volume|Fullscreen)\s*=\s*([0-9]{1,3})\s*$'){
            $k=$Matches[1];$n=[int]$Matches[2]
            if($map.Contains($k) -or $n -gt 100 -or ($k -ne 'Volume' -and $n -gt 1)){return 'invalid settings'}
            $map[$k]=$n
        }
    }
    if($map.Count -ne 3){return 'incomplete settings'}
    return $map
}
$report=[ordered]@{
    Edition='split'
    ExpectedFiles=$expected.Count
    MissingOrChanged=$bad
    Opening=Read-Animation '开头动画\启动动画.ini'
    Farewell=Read-Animation '结尾动画\关闭动画.ini'
    DotNetDesktop8=[bool](Get-ChildItem -LiteralPath "$env:ProgramFiles\dotnet\shared\Microsoft.WindowsDesktop.App" -Filter '8.0.*' -Directory -ErrorAction SilentlyContinue)
    DesktopClient='unknown'
}
try{
    $app=Get-AppxPackage -Name OpenAI.Codex -ErrorAction Stop | Select-Object -First 1
    $report.DesktopClient=[bool]($app -and [IO.File]::Exists((Join-Path $app.InstallLocation 'app\ChatGPT.exe')))
}catch{}
$look=Join-Path $base.FullName '壁纸\外观.json'
$report.Wallpaper='missing or invalid'
try{
    if([IO.File]::Exists($look) -and (Get-Item -LiteralPath $look).Length -lt 16384){
        $v=[IO.File]::ReadAllText($look) | ConvertFrom-Json
        if($v.Strength -in @(36,52,68,82) -and $v.Rail -in @(0,220,240,260,280,300,320,360)){
            $report.Wallpaper=[ordered]@{Strength=[int]$v.Strength;Rail=[int]$v.Rail;Ribbon=[bool]$v.Bow;AutoFade=[bool]$v.AutoFade;DarkRail=[bool]$v.DarkRail;DarkTitle=[bool]$v.DarkTitle}
        }
    }
}catch{}

$report.FooAndFriends='not verified'
$vendor='程序\Foo&Friends.files.json'
$manifest=Join-Path $base.FullName $vendor
if([IO.File]::Exists($manifest) -and (Get-FileHash -LiteralPath $manifest).Hash -eq $expected[$vendor]){
    $installed=Join-Path $env:ProgramFiles 'Foo&Friends'
    $checks=[IO.File]::ReadAllText($manifest)|ConvertFrom-Json
    $valid=0
    foreach($entry in $checks.files){
        if($entry.path -match '(^|/)\.\.?(/|$)|[:\\]' -or [IO.Path]::IsPathRooted($entry.path)){throw 'Invalid path'}
        $p=Join-Path $installed $entry.path
        if([IO.File]::Exists($p) -and (Get-FileHash -LiteralPath $p).Hash -eq $entry.sha256){$valid++}
    }
    $report.FooAndFriends="$valid of 71 match 1.1.2 Build 1"
}
$report.Port7890='unknown'
try{
    $listener=Get-NetTCPConnection -State Listen -ErrorAction Stop | Where-Object { $_.LocalPort -eq 7890 -and $_.LocalAddress -in '127.0.0.1','0.0.0.0' } | Sort-Object LocalAddress -Descending | Select-Object -First 1
    if(!$listener){$report.Port7890='no listener'}
    elseif((Get-Process -Id $listener.OwningProcess -ErrorAction Stop).ProcessName -eq 'fnfCore'){$report.Port7890='fnfCore'}
    else{$report.Port7890='different program'}
}catch{}
$report.SystemProxyOrPAC='unknown'
try{
    $s=Get-ItemProperty -LiteralPath 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction Stop
    $report.SystemProxyOrPAC=[bool]($s.ProxyEnable -or $s.AutoConfigURL)
}catch{}
$report.ExitRegion='untested (offline inspection)'
$report | ConvertTo-Json -Depth 4
