# 桌寵更新檢查（開機時呼叫）
# 讀本機 version.txt 與線上的 update.json 比版本，有新版就提示並下載到桌面。
param(
  [string]$Local = (Join-Path $PSScriptRoot 'version.txt'),
  [string]$Remote = 'https://raw.githubusercontent.com/cccvitk-cyber/xiuxian-updater/main/update.json'
)
$ErrorActionPreference = 'SilentlyContinue'
try { $info = Invoke-RestMethod -Uri $Remote -TimeoutSec 8 } catch { exit 0 }
if (-not $info.version) { exit 0 }
$cur = '0.0.0'
if (Test-Path $Local) { $cur = (Get-Content $Local -Raw).Trim() }
if ([version]$info.version -le [version]$cur) { exit 0 }
$msg = "有新版本 $($info.version)（目前 $cur）`n`n$($info.notes)`n`n要下載嗎？"
if ([System.Windows.Forms.MessageBox]::Show($msg, '桌寵更新', 'YesNo', 'Question') -ne 'Yes') { exit 0 }
$dest = Join-Path ([Environment]::GetFolderPath('Desktop')) ("桌寵更新_" + $info.version + ".zip")
Invoke-WebRequest -Uri $info.package -OutFile $dest -UseBasicParsing
[System.Windows.Forms.MessageBox]::Show("已下載到：`n$dest`n`n解壓後覆蓋原本的資料夾即可。", '桌寵更新', 'OK', 'Information')
