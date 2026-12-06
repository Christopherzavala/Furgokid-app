# PowerShell Script to Generate Official FurgoKid Brand Assets in assets/
Add-Type -AssemblyName System.Drawing

function Create-FurgoKidAsset {
    param(
        [string]$Path,
        [int]$Width,
        [int]$Height,
        [string]$BgType
    )

    $bmp = New-Object System.Drawing.Bitmap($Width, $Height)
    $g = [System.Drawing.Graphics]::FromImage($bmp)

    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

    # Background
    if ($BgType -eq "blue") {
        $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
            (New-Object System.Drawing.Point(0, 0)),
            (New-Object System.Drawing.Point(0, $Height)),
            [System.Drawing.Color]::FromArgb(255, 33, 150, 243),
            [System.Drawing.Color]::FromArgb(255, 25, 118, 210)
        )
        $g.FillRectangle($bgBrush, 0, 0, $Width, $Height)
        $bgBrush.Dispose()
    } elseif ($BgType -eq "white") {
        $g.Clear([System.Drawing.Color]::White)
    } else {
        $g.Clear([System.Drawing.Color]::Transparent)
    }

    $scale = $Width / 1024.0
    $centerX = $Width / 2.0
    $centerY = $Height / 2.0
    if ($Height -gt $Width) {
        $centerY = $Height / 2.3
    }

    # Brushes
    $yellowBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 183, 3))
    $yellowDarkBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 230, 160, 0))
    $blueBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 25, 118, 210))
    $lightBlueBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 224, 247, 250))
    $greenBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 76, 175, 80))
    $darkBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 33, 37, 41))
    $whiteBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
    $whiteTransBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(50, 255, 255, 255))

    if ($BgType -eq "white") {
        $textColor = $darkBrush
        $subColor = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 100, 110, 120))
        $pinBrush = $blueBrush
    } else {
        $textColor = $whiteBrush
        $subColor = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 227, 242, 253))
        $pinBrush = $whiteTransBrush
    }

    # 1. Draw GPS Location Pin
    $pinR = 200 * $scale
    $pinX = $centerX
    $pinY = $centerY - (60 * $scale)

    $g.FillEllipse($pinBrush, [single]($pinX - $pinR), [single]($pinY - $pinR), [single]($pinR*2), [single]($pinR*2))

    $p1 = New-Object System.Drawing.PointF([single]($pinX - $pinR*0.85), [single]$pinY)
    $p2 = New-Object System.Drawing.PointF([single]($pinX + $pinR*0.85), [single]$pinY)
    $p3 = New-Object System.Drawing.PointF([single]$pinX, [single]($pinY + $pinR*2.1))
    $points = [System.Drawing.PointF[]]@($p1, $p2, $p3)
    $g.FillPolygon($pinBrush, $points)

    # 2. Draw Furgón Escolar (Bus)
    $busW = 320 * $scale
    $busH = 260 * $scale
    $busX = $centerX - ($busW / 2.0)
    $busY = $centerY - ($busH / 2.2)

    $g.FillRectangle($yellowBrush, [single]$busX, [single]$busY, [single]$busW, [single]$busH)
    $g.FillRectangle($yellowDarkBrush, [single]$busX, [single]($busY + $busH - (30 * $scale)), [single]$busW, [single](30 * $scale))

    # Windshield
    $wsW = 240 * $scale
    $wsH = 80 * $scale
    $wsX = $centerX - ($wsW / 2.0)
    $wsY = $busY + (30 * $scale)
    $g.FillRectangle($lightBlueBrush, [single]$wsX, [single]$wsY, [single]$wsW, [single]$wsH)

    # Headlights
    $hlR = 18 * $scale
    $g.FillEllipse($whiteBrush, [single]($busX + (25 * $scale)), [single]($busY + (150 * $scale)), [single]($hlR*2), [single]($hlR*2))
    $g.FillEllipse($whiteBrush, [single]($busX + $busW - (25 * $scale) - ($hlR*2)), [single]($busY + (150 * $scale)), [single]($hlR*2), [single]($hlR*2))

    # Grille
    $grilleW = 110 * $scale
    $grilleH = 28 * $scale
    $grilleX = $centerX - ($grilleW / 2.0)
    $grilleY = $busY + (155 * $scale)
    $g.FillRectangle($darkBrush, [single]$grilleX, [single]$grilleY, [single]$grilleW, [single]$grilleH)

    $whitePen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, [single](3 * $scale))
    $g.DrawLine($whitePen, [single]($grilleX + 28*$scale), [single]$grilleY, [single]($grilleX + 28*$scale), [single]($grilleY + $grilleH))
    $g.DrawLine($whitePen, [single]($grilleX + 55*$scale), [single]$grilleY, [single]($grilleX + 55*$scale), [single]($grilleY + $grilleH))
    $g.DrawLine($whitePen, [single]($grilleX + 82*$scale), [single]$grilleY, [single]($grilleX + 82*$scale), [single]($grilleY + $grilleH))
    $whitePen.Dispose()

    # Wheels
    $wheelW = 50 * $scale
    $wheelH = 30 * $scale
    $g.FillRectangle($darkBrush, [single]($busX + (30 * $scale)), [single]($busY + $busH - (5 * $scale)), [single]$wheelW, [single]$wheelH)
    $g.FillRectangle($darkBrush, [single]($busX + $busW - (30 * $scale) - $wheelW), [single]($busY + $busH - (5 * $scale)), [single]$wheelW, [single]$wheelH)

    # 3. Green Shield Badge
    $shieldR = 40 * $scale
    $shieldX = $busX + $busW - (15 * $scale)
    $shieldY = $busY - (10 * $scale)
    $g.FillEllipse($greenBrush, [single]($shieldX - $shieldR), [single]($shieldY - $shieldR), [single]($shieldR*2), [single]($shieldR*2))

    # Checkmark
    $checkPen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, [single](7 * $scale))
    $checkPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $checkPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLine($checkPen, [single]($shieldX - 14*$scale), [single]($shieldY), [single]($shieldX - 3*$scale), [single]($shieldY + 12*$scale))
    $g.DrawLine($checkPen, [single]($shieldX - 3*$scale), [single]($shieldY + 12*$scale), [single]($shieldX + 16*$scale), [single]($shieldY - 10*$scale))
    $checkPen.Dispose()

    # 4. Text Branding
    if ($Width -ge 400) {
        $titleFont = New-Object System.Drawing.Font("Arial", [single](58 * $scale), [System.Drawing.FontStyle]::Bold)
        $subFont = New-Object System.Drawing.Font("Arial", [single](22 * $scale), [System.Drawing.FontStyle]::Regular)

        $sf = New-Object System.Drawing.StringFormat
        $sf.Alignment = [System.Drawing.StringAlignment]::Center

        $textY = $busY + $busH + (60 * $scale)
        $g.DrawString("FURGOKID", $titleFont, $textColor, [single]$centerX, [single]$textY, $sf)

        $subY = $textY + (80 * $scale)
        $g.DrawString("Seguridad y Ruta Escolar", $subFont, $subColor, [single]$centerX, [single]$subY, $sf)

        $titleFont.Dispose()
        $subFont.Dispose()
        $sf.Dispose()
    }

    $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)

    $g.Dispose()
    $bmp.Dispose()
    $yellowBrush.Dispose()
    $yellowDarkBrush.Dispose()
    $blueBrush.Dispose()
    $lightBlueBrush.Dispose()
    $greenBrush.Dispose()
    $darkBrush.Dispose()
    $whiteBrush.Dispose()
    $whiteTransBrush.Dispose()
    if ($subColor -ne $null) { $subColor.Dispose() }

    Write-Output "✅ Generated: $Path (${Width}x${Height} px)"
}

$assetsDir = "C:\Users\Stack\Desktop\Furgokid\assets"

Create-FurgoKidAsset -Path "$assetsDir\icon.png" -Width 1024 -Height 1024 -BgType "blue"
Create-FurgoKidAsset -Path "$assetsDir\adaptive-icon.png" -Width 1024 -Height 1024 -BgType "transparent"
Create-FurgoKidAsset -Path "$assetsDir\splash.png" -Width 1242 -Height 2436 -BgType "white"
Create-FurgoKidAsset -Path "$assetsDir\favicon.png" -Width 48 -Height 48 -BgType "blue"

Write-Output "🎉 ALL FURGOKID BRAND ASSETS GENERATED SUCCESSFULLY IN assets/"
