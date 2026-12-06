# PowerShell Script to Generate Expo Brand Assets from Official assets/images/
Add-Type -AssemblyName System.Drawing

$targetDir = "C:\Users\Stack\Desktop\Furgokid\assets\images"
$sqPath = "$targetDir\icon-shield-van.png"
$hzPath = "$targetDir\logo-horizontal.png"

if (!(Test-Path $sqPath) -or !(Test-Path $hzPath)) {
    Write-Error "Source images not found in $targetDir"
    exit 1
}

# 1. Process icon-shield-van.png -> 1024x1024 32-bit PNG (via temp file)
$imgSq = [System.Drawing.Image]::FromFile($sqPath)
$bmpSq = New-Object System.Drawing.Bitmap(1024, 1024, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$gSq = [System.Drawing.Graphics]::FromImage($bmpSq)
$gSq.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$gSq.DrawImage($imgSq, 0, 0, 1024, 1024)
$gSq.Dispose()
$imgSq.Dispose()
$tempSq = "$targetDir\icon-shield-van_temp.png"
$bmpSq.Save($tempSq, [System.Drawing.Imaging.ImageFormat]::Png)
$bmpSq.Dispose()
Move-Item $tempSq $sqPath -Force
Copy-Item $sqPath "assets\icon.png" -Force
Write-Output "✅ Processed main icon: assets\icon.png (1024x1024 px)"

# 2. Process Adaptive Icon (1024x1024 on #0B1F3A background with safe margin)
$adaptBmp = New-Object System.Drawing.Bitmap(1024, 1024, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$adaptG = [System.Drawing.Graphics]::FromImage($adaptBmp)
$adaptG.Clear([System.Drawing.Color]::FromArgb(255, 11, 31, 58)) # #0B1F3A
$adaptG.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$imgAdapt = [System.Drawing.Image]::FromFile($sqPath)
$adSize = 768 # safe zone (75% of 1024)
$adPos = (1024 - $adSize) / 2
$adaptG.DrawImage($imgAdapt, [single]$adPos, [single]$adPos, [single]$adSize, [single]$adSize)
$adaptBmp.Save("assets\adaptive-icon.png", [System.Drawing.Imaging.ImageFormat]::Png)
$imgAdapt.Dispose()
$adaptG.Dispose()
$adaptBmp.Dispose()
Write-Output "✅ Generated adaptive icon: assets\adaptive-icon.png (1024x1024 px on #0B1F3A)"

# 3. Generate Favicon (48x48)
$imgFav = [System.Drawing.Image]::FromFile($sqPath)
$bmpFav = New-Object System.Drawing.Bitmap(48, 48, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$gFav = [System.Drawing.Graphics]::FromImage($bmpFav)
$gFav.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$gFav.DrawImage($imgFav, 0, 0, 48, 48)
$bmpFav.Save("assets\favicon.png", [System.Drawing.Imaging.ImageFormat]::Png)
$gFav.Dispose()
$bmpFav.Dispose()
$imgFav.Dispose()
Write-Output "✅ Generated favicon: assets\favicon.png (48x48 px)"

# 4. Generate Splash Screen (1242x2436) on #F8FAFC background with logo-horizontal.png centered
$splashBmp = New-Object System.Drawing.Bitmap(1242, 2436, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$splashG = [System.Drawing.Graphics]::FromImage($splashBmp)
$splashG.Clear([System.Drawing.Color]::FromArgb(255, 248, 250, 252)) # #F8FAFC
$splashG.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

$imgLogo = [System.Drawing.Image]::FromFile($hzPath)
$logoW = 900
$logoH = [int]($logoW * ($imgLogo.Height / [double]$imgLogo.Width))
$logoX = (1242 - $logoW) / 2
$logoY = (2436 - $logoH) / 2
$splashG.DrawImage($imgLogo, [single]$logoX, [single]$logoY, [single]$logoW, [single]$logoH)
$splashBmp.Save("assets\splash.png", [System.Drawing.Imaging.ImageFormat]::Png)
$imgLogo.Dispose()
$splashG.Dispose()
$splashBmp.Dispose()
Write-Output "✅ Generated splash screen: assets\splash.png (1242x2436 px on #F8FAFC)"

Write-Output "🎉 ALL EXPO BRAND ASSETS SUCCESSFULLY GENERATED FROM NEW OFFICIAL IMAGES!"
