<#
.SYNOPSIS
  WorldBox desktop pilot for Windows: launch, close, focus, screenshot, send keys,
  click, scroll and read Player.log. Paths are auto-detected or configurable.

.DESCRIPTION
  Configuration precedence (highest first):
    1. Command-line parameters (-GameRoot, -LogPath, -SteamAppId)
    2. Environment variables WORLDBOX_GAME_ROOT, WORLDBOX_LOG_PATH, WORLDBOX_STEAM_APPID
    3. Config file: -ConfigPath, else $env:WORLDBOX_PILOT_CONFIG, else
       wb_pilot.config.json next to this script (keys: GameRoot, LogPath, SteamAppId)
    4. Auto-detection (Steam install folders and libraryfolders.vdf; default log path)

  Examples:
    .\wb_pilot.ps1 -Action status
    .\wb_pilot.ps1 -Action locate
    .\wb_pilot.ps1 -Action launch
    .\wb_pilot.ps1 -Action screenshot -OutPath .\shots\wb_01.png
    .\wb_pilot.ps1 -Action key -Key F7
    .\wb_pilot.ps1 -Action click -X 0.5 -Y 0.5
    .\wb_pilot.ps1 -Action wheel -Delta 480
    .\wb_pilot.ps1 -Action log -Lines 120 -Filter "Exception|NullReference|missing text"
    .\wb_pilot.ps1 -Action close
#>
param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("launch","close","status","locate","focus","screenshot","key","click","wheel","log")]
    [string]$Action,
    [string]$OutPath = "",
    [string]$Key = "",
    [double]$X = 0.5,
    [double]$Y = 0.5,
    [int]$Delta = 240,
    [int]$Lines = 80,
    [string]$Filter = "",
    [string]$GameRoot = "",
    [string]$LogPath = "",
    [string]$SteamAppId = "",
    [string]$ConfigPath = "",
    [int]$CloseTimeoutSec = 10
)

$ErrorActionPreference = "Stop"

# ---------- configuration ----------
function Read-Config {
    $candidates = @()
    if ($ConfigPath) { $candidates += $ConfigPath }
    elseif ($env:WORLDBOX_PILOT_CONFIG) { $candidates += $env:WORLDBOX_PILOT_CONFIG }
    elseif ($PSScriptRoot) { $candidates += (Join-Path $PSScriptRoot "wb_pilot.config.json") }
    foreach ($c in $candidates) {
        if ($c -and (Test-Path -LiteralPath $c)) {
            try { return (Get-Content -LiteralPath $c -Raw -Encoding UTF8 | ConvertFrom-Json) }
            catch { Write-Warning "Could not parse config file: $c" }
        }
    }
    return $null
}

function Get-SteamRoots {
    $roots = @()
    foreach ($key in @("HKCU:\Software\Valve\Steam", "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam", "HKLM:\SOFTWARE\Valve\Steam")) {
        try {
            $p = Get-ItemProperty -Path $key -ErrorAction Stop
            foreach ($v in @($p.SteamPath, $p.InstallPath)) {
                if ($v) { $roots += ($v -replace '/', '\') }
            }
        } catch { }
    }
    foreach ($d in @($env:ProgramFiles, ${env:ProgramFiles(x86)})) {
        if ($d) { $roots += (Join-Path $d "Steam") }
    }
    return ($roots | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -Unique)
}

function Find-WorldBoxRoot {
    $libs = @()
    foreach ($steam in (Get-SteamRoots)) {
        $libs += $steam
        $vdf = Join-Path $steam "steamapps\libraryfolders.vdf"
        if (Test-Path -LiteralPath $vdf) {
            $text = Get-Content -LiteralPath $vdf -Raw -ErrorAction SilentlyContinue
            foreach ($m in [regex]::Matches($text, '"path"\s+"([^"]+)"')) {
                $libs += ($m.Groups[1].Value -replace '\\\\', '\')
            }
        }
    }
    foreach ($lib in ($libs | Select-Object -Unique)) {
        $candidate = Join-Path $lib "steamapps\common\WorldBox"
        if (Test-Path -LiteralPath (Join-Path $candidate "worldbox.exe")) { return $candidate }
    }
    return ""
}

$cfg = Read-Config
function Pick([string]$param, [string]$envValue, [string]$cfgValue) {
    if ($param) { return $param }
    if ($envValue) { return $envValue }
    if ($cfgValue) { return $cfgValue }
    return ""
}
$cfgRoot  = if ($cfg -and $cfg.GameRoot)   { [string]$cfg.GameRoot }   else { "" }
$cfgLog   = if ($cfg -and $cfg.LogPath)    { [string]$cfg.LogPath }    else { "" }
$cfgAppId = if ($cfg -and $cfg.SteamAppId) { [string]$cfg.SteamAppId } else { "" }

$WbRoot  = Pick $GameRoot $env:WORLDBOX_GAME_ROOT $cfgRoot
if (-not $WbRoot) { $WbRoot = Find-WorldBoxRoot }
$WbLog   = Pick $LogPath $env:WORLDBOX_LOG_PATH $cfgLog
if (-not $WbLog) { $WbLog = Join-Path $(if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }) "AppData\LocalLow\mkarpenko\WorldBox\Player.log" }
$AppId   = Pick $SteamAppId $env:WORLDBOX_STEAM_APPID $cfgAppId
if (-not $AppId) { $AppId = "1206560" }   # WorldBox on Steam

# ---------- Win32 helpers ----------
$win32 = @"
using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Runtime.InteropServices;
using System.Threading;

public static class WbWin32 {
    [StructLayout(LayoutKind.Sequential)]
    public struct RECT { public int Left, Top, Right, Bottom; }

    public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);
    [DllImport("user32.dll")] public static extern bool EnumWindows(EnumWindowsProc lpEnumFunc, IntPtr lParam);
    [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint lpdwProcessId);
    [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT rect);
    [DllImport("user32.dll")] public static extern bool SetCursorPos(int X, int Y);
    [DllImport("user32.dll")] public static extern void mouse_event(uint dwFlags, int dx, int dy, int dwData, UIntPtr dwExtraInfo);
    [DllImport("user32.dll")] public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);

    public static IntPtr FindMainWindow(int pid) {
        IntPtr best = IntPtr.Zero;
        int bestArea = 0;
        EnumWindows((hWnd, lParam) => {
            uint wp;
            GetWindowThreadProcessId(hWnd, out wp);
            if ((int)wp == pid && IsWindowVisible(hWnd)) {
                RECT r;
                if (GetWindowRect(hWnd, out r)) {
                    int area = Math.Max(0, r.Right - r.Left) * Math.Max(0, r.Bottom - r.Top);
                    if (area > bestArea) { bestArea = area; best = hWnd; }
                }
            }
            return true;
        }, IntPtr.Zero);
        return best;
    }

    public const uint MOUSEEVENTF_LEFTDOWN = 0x0002;
    public const uint MOUSEEVENTF_LEFTUP   = 0x0004;
    public const uint MOUSEEVENTF_WHEEL    = 0x0800;
    public const uint KEYEVENTF_KEYUP      = 0x0002;

    public static void Focus(IntPtr hWnd) {
        ShowWindow(hWnd, 9); // SW_RESTORE
        SetForegroundWindow(hWnd);
        Thread.Sleep(220);
    }

    public static string CaptureWindow(IntPtr hWnd, string outPath) {
        Focus(hWnd);
        RECT r;
        if (!GetWindowRect(hWnd, out r)) throw new Exception("GetWindowRect failed");
        int w = Math.Max(1, r.Right - r.Left);
        int h = Math.Max(1, r.Bottom - r.Top);
        using (var bmp = new Bitmap(w, h, PixelFormat.Format32bppArgb))
        using (var g = Graphics.FromImage(bmp)) {
            g.CopyFromScreen(r.Left, r.Top, 0, 0, new Size(w, h), CopyPixelOperation.SourceCopy);
            bmp.Save(outPath, ImageFormat.Png);
        }
        return w + "x" + h;
    }

    public static void ClickNorm(IntPtr hWnd, double nx, double ny) {
        Focus(hWnd);
        RECT r;
        if (!GetWindowRect(hWnd, out r)) throw new Exception("GetWindowRect failed");
        int px = r.Left + (int)Math.Round((r.Right - r.Left) * nx);
        int py = r.Top + (int)Math.Round((r.Bottom - r.Top) * ny);
        SetCursorPos(px, py);
        Thread.Sleep(80);
        mouse_event(MOUSEEVENTF_LEFTDOWN, 0, 0, 0, UIntPtr.Zero);
        Thread.Sleep(50);
        mouse_event(MOUSEEVENTF_LEFTUP, 0, 0, 0, UIntPtr.Zero);
    }

    public static void Wheel(IntPtr hWnd, int delta) {
        Focus(hWnd);
        RECT r;
        if (GetWindowRect(hWnd, out r))
            SetCursorPos((r.Left + r.Right) / 2, (r.Top + r.Bottom) / 2);
        Thread.Sleep(60);
        mouse_event(MOUSEEVENTF_WHEEL, 0, 0, delta, UIntPtr.Zero);
    }

    public static void SendVk(byte vk) {
        keybd_event(vk, 0, 0, UIntPtr.Zero);
        Thread.Sleep(60);
        keybd_event(vk, 0, KEYEVENTF_KEYUP, UIntPtr.Zero);
    }
}
"@

$needsUi = @("focus","screenshot","key","click","wheel") -contains $Action
if ($needsUi) { Add-Type -TypeDefinition $win32 -ReferencedAssemblies System.Drawing }

function Get-WbHwnd {
    $procs = Get-Process -Name "worldbox" -ErrorAction SilentlyContinue
    foreach ($p in $procs) {
        $h = [WbWin32]::FindMainWindow($p.Id)
        if ($h -ne [IntPtr]::Zero) { return $h }
        if ($p.MainWindowHandle -ne [IntPtr]::Zero) { return $p.MainWindowHandle }
    }
    return [IntPtr]::Zero
}

function Assert-Norm([double]$v, [string]$name) {
    if ($v -lt 0.0 -or $v -gt 1.0) { throw "$name must be between 0.0 and 1.0 (normalized window coordinates)" }
}

switch ($Action) {
    "locate" {
        $exe = if ($WbRoot) { Join-Path $WbRoot "worldbox.exe" } else { "" }
        [pscustomobject]@{
            GameRoot   = if ($WbRoot) { $WbRoot } else { "NOT_FOUND (pass -GameRoot)" }
            GameExe    = if ($exe -and (Test-Path -LiteralPath $exe)) { $exe } else { "NOT_FOUND" }
            ModsDir    = if ($WbRoot) { Join-Path $WbRoot "Mods" } else { "" }
            NmlCache   = if ($WbRoot) { Join-Path $WbRoot "worldbox_Data\StreamingAssets\mods\NML\CompiledMods" } else { "" }
            ManagedDir = if ($WbRoot) { Join-Path $WbRoot "worldbox_Data\Managed" } else { "" }
            LogPath    = $WbLog
            LogExists  = (Test-Path -LiteralPath $WbLog)
            SteamAppId = $AppId
        } | Format-List
    }
    "status" {
        $p = Get-Process -Name "worldbox" -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($p) { Write-Output "RUNNING PID=$($p.Id) HWND=$($p.MainWindowHandle) Title=$($p.MainWindowTitle)" }
        else { Write-Output "NOT_RUNNING" }
    }
    "launch" {
        $p = Get-Process -Name "worldbox" -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($p) {
            Write-Output "Already running PID=$($p.Id)"
        } else {
            Start-Process "steam://rungameid/$AppId"
            Write-Output "Launched WorldBox via steam://rungameid/$AppId"
        }
    }
    "close" {
        $procs = Get-Process -Name "worldbox" -ErrorAction SilentlyContinue
        if ($procs) {
            foreach ($p in $procs) {
                $null = $p.CloseMainWindow()
                if (-not $p.WaitForExit($CloseTimeoutSec * 1000)) {
                    Write-Warning "WorldBox PID=$($p.Id) did not exit within $CloseTimeoutSec s; terminating."
                    $p.Kill()
                    $null = $p.WaitForExit(5000)
                }
            }
            Write-Output "Closed WorldBox."
        } else {
            Write-Output "WorldBox was not running."
        }
    }
    "focus" {
        $h = Get-WbHwnd
        if ($h -eq [IntPtr]::Zero) { throw "WorldBox window not found" }
        [WbWin32]::Focus($h)
        Write-Output "Focused WorldBox HWND=$h"
    }
    "screenshot" {
        $h = Get-WbHwnd
        if ($h -eq [IntPtr]::Zero) { throw "WorldBox window not found" }
        if ([string]::IsNullOrWhiteSpace($OutPath)) { throw "OutPath is required" }
        $OutPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutPath)
        $dir = Split-Path -Parent $OutPath
        if ($dir) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
        $sz = [WbWin32]::CaptureWindow($h, $OutPath)
        Write-Output "Captured $sz -> $OutPath"
    }
    "click" {
        Assert-Norm $X "X"; Assert-Norm $Y "Y"
        $h = Get-WbHwnd
        if ($h -eq [IntPtr]::Zero) { throw "WorldBox window not found" }
        [WbWin32]::ClickNorm($h, $X, $Y)
        Write-Output "Clicked ($X, $Y)"
    }
    "wheel" {
        $h = Get-WbHwnd
        if ($h -eq [IntPtr]::Zero) { throw "WorldBox window not found" }
        [WbWin32]::Wheel($h, $Delta)
        Write-Output "Wheel delta=$Delta"
    }
    "key" {
        $h = Get-WbHwnd
        if ($h -eq [IntPtr]::Zero) { throw "WorldBox window not found" }
        [WbWin32]::Focus($h)
        $map = @{
            "F1" = 0x70; "F2" = 0x71; "F3" = 0x72; "F4" = 0x73; "F5" = 0x74;
            "F6" = 0x75; "F7" = 0x76; "F8" = 0x77; "F9" = 0x78; "F10" = 0x79;
            "F11" = 0x7A; "F12" = 0x7B;
            "SPACE" = 0x20; "ESC" = 0x1B; "ENTER" = 0x0D; "TAB" = 0x09;
            "UP" = 0x26; "DOWN" = 0x28; "LEFT" = 0x25; "RIGHT" = 0x27
        }
        for ($i = 0; $i -le 9; $i++) { $map["$i"] = [byte](0x30 + $i) }
        for ($c = 0; $c -lt 26; $c++) { $map[[string][char](65 + $c)] = [byte](0x41 + $c) }
        $k = $Key.ToUpperInvariant()
        if (-not $k -or -not $map.ContainsKey($k)) { throw "Unsupported key: '$Key' (supported: F1-F12, A-Z, 0-9, Space, Esc, Enter, Tab, arrows)" }
        [WbWin32]::SendVk([byte]$map[$k])
        Write-Output "Sent key $k"
    }
    "log" {
        if (-not (Test-Path -LiteralPath $WbLog)) { Write-Output "Log not found: $WbLog"; break }
        $all = Get-Content -LiteralPath $WbLog -Tail $Lines -ErrorAction SilentlyContinue
        if ($Filter) { $all = $all | Select-String -Pattern $Filter | ForEach-Object { $_.Line } }
        $all | ForEach-Object { Write-Output $_ }
    }
}
