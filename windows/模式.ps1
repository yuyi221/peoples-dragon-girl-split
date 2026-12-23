# 公开版只读取官方安装目录，保留随包版的文件哈希与线路检查。
$endpoint = 'http://127.0.0.1:7890'
$clientDir = Join-Path $env:ProgramFiles 'Foo&Friends'
$clientExe = Join-Path $clientDir 'Foo&Friends.exe'
$officialPage = 'https://github.com/zhxddddd/fnf-releases/releases/tag/fnf-official-client-windows-v1.1.2-fnf1'

function Show-SetupPage {
    if (!$Check) {
        Add-Type -AssemblyName System.Windows.Forms
        $message = "请另装 Foo&Friends 1.1.2 Build 1（Windows x64），使用默认安装目录。是否打开官方 GitHub 发布页？不会自动下载或安装。`n`nInstall Foo&Friends separately in its default folder. Open the official release page?"
        $choice = [Windows.Forms.MessageBox]::Show($message,"人民的龙娘 · The People's Dragon Girl",'YesNo','Information','Button2')
        if ($choice -eq 'Yes') { Start-Process -FilePath $officialPage }
    }
    throw "缺少官方客户端，请参阅安装指引。Foo&Friends is required. $officialPage"
}

function Assert-EditionFiles {
    $manifest = Join-Path $PSScriptRoot 'Foo&Friends.files.json'
    if (![IO.File]::Exists($manifest)) { throw '请完整解压 VPN 分流版，客户端校验清单缺失。' }
    $vendor = [IO.File]::ReadAllText($manifest) | ConvertFrom-Json
    if ($vendor.files.Count -ne 71 -or $vendor.version -ne '1.1.2+1') { throw '无效的 Foo&Friends 校验清单。' }
    if (![IO.File]::Exists($clientExe)) { Show-SetupPage }
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        foreach ($item in $vendor.files) {
            if ($item.path -match '(^|/)\.\.?(/|$)|[:\\]' -or [IO.Path]::IsPathRooted($item.path)) { throw '无效的客户端清单。' }
            $path = Join-Path $clientDir $item.path
            if (![IO.File]::Exists($path)) { throw "Foo&Friends 组件缺失，请检查官方客户端安装。$($item.path)" }
            $stream = [IO.File]::OpenRead($path)
            try { $actual = [BitConverter]::ToString($sha.ComputeHash($stream)).Replace('-','') }
            finally { $stream.Dispose() }
            if ($actual -ne $item.sha256) { throw "请核对 Foo&Friends 版本与安装目录。需要 Windows x64 1.1.2 Build 1。$($item.path)" }
        }
    } finally { $sha.Dispose() }
}

function Initialize-Edition {
    $prefs = Join-Path $env:APPDATA 'Foo&Friends\Foo&Friends\shared_preferences.json'
    if ([IO.File]::Exists($prefs)) { return }
    Assert-LocalMode
    if (!(Get-Process -Name 'Foo&Friends' -ErrorAction SilentlyContinue)) {
        Start-Process -FilePath $clientExe -WorkingDirectory $clientDir
    }
    throw '首次使用，请在 Foo&Friends 中登录自己的账号，选择新加坡节点，按说明设置静默模式及端口。保存后重新双击启动器。'
}

function Assert-Edition($Main) {
    $expected = [regex]::Escape("--proxy-server=$endpoint")
    if ($Main.CommandLine -notmatch ('(?:^|\s)"?' + $expected + '"?(?:\s|$)')) {
        throw '未检测到新加坡分流参数。请先从托盘完全退出 ChatGPT，再启动 VPN 分流版。'
    }
}

function Assert-LocalMode {
    $settings = Get-ItemProperty -LiteralPath 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings'
    $tun = Get-NetAdapter | Where-Object { $_.Name -eq 'Foo&Friends' -and $_.Status -eq 'Up' }
    if ($settings.ProxyEnable -or $settings.AutoConfigURL -or $tun) {
        throw '检测到系统代理、自动配置脚本或 Foo&Friends TUN。请先关闭这些全局设置再使用分流版。'
    }
}

function Test-LocalPreferences([string]$Raw) {
    try {
        $saved = $Raw | ConvertFrom-Json
        $config = $saved.'flutter.config' | ConvertFrom-Json
    } catch { return $false }
    return ($config.networkProps.systemProxy -eq $false -and $config.networkProps.silentMode -eq $true -and
        $config.patchClashConfig.tun.enable -eq $false -and $config.appSettingProps.autoRun -eq $false)
}

function Get-LocalPreferences([string]$Raw) {
    if (Test-LocalPreferences $Raw) { return $Raw }
    # 局部修改已知字段，保留客户端自己的 JSON 序列化与其余用户数据。
    try { $cfg = ($Raw | ConvertFrom-Json).'flutter.config' | ConvertFrom-Json }
    catch { throw '无法读取 Foo&Friends 设置，请在客户端中检查。' }
    $changes = [ordered]@{}
    if ($cfg.networkProps.systemProxy -eq $true) {
        $changes['\"networkProps\":{\"systemProxy\":true'] = '\"networkProps\":{\"systemProxy\":false'
    }
    if ($cfg.networkProps.silentMode -eq $false) {
        $changes['\"silentMode\":false'] = '\"silentMode\":true'
    }
    if ($cfg.patchClashConfig.tun.enable -eq $true) {
        $changes['\"tun\":{\"enable\":true'] = '\"tun\":{\"enable\":false'
    }
    if ($cfg.appSettingProps.autoRun -eq $true) {
        $changes['\"autoRun\":true'] = '\"autoRun\":false'
    }
    $updated = $Raw
    foreach ($key in $changes.Keys) {
        if ([regex]::Matches($updated,[regex]::Escape($key)).Count -eq 1) {
            $updated = $updated.Replace($key,$changes[$key])
        }
    }
    if (!(Test-LocalPreferences $updated)) {
        throw '请先在 Foo&Friends 完成登录，开启静默模式，关闭系统代理、TUN 和启动后自动连接，选择新加坡节点并保存。'
    }
    return $updated
}

function Confirm-ClientSettings {
    Add-Type -AssemblyName System.Windows.Forms
    $question = 'Foo&Friends 保存的设置与分流模式不一致。是否备份并调整它的偏好设置？' +
        [Environment]::NewLine + [Environment]::NewLine +
        '开启静默模式，关闭系统代理、TUN 和启动后自动连接。备份保存在 Foo&Friends 自己的配置目录。选择“否”将取消本次启动。'
    return [Windows.Forms.MessageBox]::Show($question,"人民的龙娘 · The People's Dragon Girl",'YesNo','Question','Button2') -eq 'Yes'
}

function Initialize-ClientSettings {
    $file = Join-Path $env:APPDATA 'Foo&Friends\Foo&Friends\shared_preferences.json'
    if (![IO.File]::Exists($file)) { throw '请先在 Foo&Friends 登录并选好新加坡节点。' }
    $raw = [IO.File]::ReadAllText($file)
    $updated = Get-LocalPreferences $raw
    if ($raw -ceq $updated) { return }
    if (!(Confirm-ClientSettings)) { throw '已取消启动，没有修改设置。' }
    $temp = "$file.silvermoon-$([guid]::NewGuid().ToString('N')).tmp"
    try {
        [IO.File]::WriteAllText($temp,$updated)
        if ((Get-Process 'Foo&Friends' -ErrorAction SilentlyContinue) -or [IO.File]::ReadAllText($file) -cne $raw) {
            throw 'Foo&Friends 已启动或配置已变化，未替换原文件，请稍后重试。'
        }
        [IO.File]::Replace($temp,$file,"$file.before-silvermoon-$(Get-Date -Format yyyyMMddHHmmssfff).bak")
    } finally {
        if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) }
    }
}

function Start-LocalClient {
    if (!(Get-Process -Name 'Foo&Friends' -ErrorAction SilentlyContinue)) {
        Initialize-ClientSettings
        Start-Process -FilePath $clientExe -WorkingDirectory $clientDir
    }
}

function Get-SplitRegion {
    $trace = & "$env:SystemRoot\System32\curl.exe" -q -fs --max-time 6 --noproxy 'localhost,127.0.0.1,::1' --proxy $endpoint 'https://chatgpt.com/cdn-cgi/trace'
    if ($LASTEXITCODE -eq 0) {
        foreach ($line in $trace) {
            if ($line -match '^loc=([A-Z]{2})$') { return $Matches[1] }
        }
    }
    return 'unknown'
}

function Wait-SplitRoute {
    $end = [DateTime]::UtcNow.AddSeconds(35)
    do {
        $listener = Get-NetTCPConnection -LocalPort 7890 -State Listen -ErrorAction SilentlyContinue |
            Where-Object { $_.LocalAddress -in '127.0.0.1','0.0.0.0' } |
            Sort-Object LocalAddress -Descending | Select-Object -First 1
        $reason = '未检测到 Foo&Friends 的 127.0.0.1:7890 端口，请检查混合端口和连接状态。'
        if ($listener) {
            $owner = Get-Process -Id $listener.OwningProcess -ErrorAction SilentlyContinue
            if ($owner.ProcessName -ne 'fnfCore') { throw '本地 7890 端口由其他程序占用，已停止启动。' }
            $region = Get-SplitRegion
            if ($region -eq 'SG') { return }
            if ($region -ne 'unknown') { throw "当前出口为 $region，请在 Foo&Friends 选择新加坡节点后重试。" }
            $reason = '无法通过 Foo&Friends 确认新加坡出口，请检查节点连接。'
        }
        if ([DateTime]::UtcNow -ge $end) { throw $reason }
        Start-Sleep -Seconds 2
    } while ($true)
}

function Set-Edition([Diagnostics.ProcessStartInfo]$Info) {
    Assert-LocalMode
    Start-LocalClient
    Wait-SplitRoute
    Assert-LocalMode
    # 只传给 ChatGPT 及其子进程，不影响启动器、壁纸、动画或其他程序。
    foreach ($name in @('HTTP_PROXY','HTTPS_PROXY','ALL_PROXY','WS_PROXY','WSS_PROXY')) {
        $Info.EnvironmentVariables[$name] = $endpoint
    }
    $Info.EnvironmentVariables['NODE_USE_ENV_PROXY'] = '1'
    $Info.EnvironmentVariables['NO_PROXY'] = 'localhost,127.0.0.1,::1'
    $Info.Arguments = "--proxy-server=$endpoint"
}
