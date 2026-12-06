# PowerShell Script to Generate Ultra-Modern, High-End FurgoKid Brand Assets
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
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

    # Background
    if ($BgType -eq "blue") {
        $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
            (New-Object System.Drawing.Point(0, 0)),
            (New-Object System.Drawing.Point(0, $Height)),
            [System.Drawing.Color]::FromArgb(255, 30, 136, 229),
            [System.Drawing.Color]::FromArgb(255, 13, 71, 161)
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

    # High-End Brand Colors
    $yellowBody = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 193, 7))
    $yellowShadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 224, 150, 0))
    $yellowRoof = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 213, 79))
    $bluePin = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 33, 150, 243))
    $glassBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 178, 235, 242))
    $glassDark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 128, 222, 234))
    $greenShield = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 46, 125, 50))
    $darkTire = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 26, 30, 36))
    $alloyRim = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 189, 195, 199))
    $whiteBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
    $whiteTrans = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(40, 255, 255, 255))
    $grilleBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 20, 24, 33))

    if ($BgType -eq "white") {
        $textColor = $darkTire
        $subColor = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 90, 100, 110))
        $pinBrush = $bluePin
    } else {
        $textColor = $whiteBrush
        $subColor = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 227, 242, 253))
        $pinBrush = $whiteTrans
    }

    # 1. GPS PIN (Glow & Shape)
    $pinR = 215 * $scale
    $pinX = $centerX
    $pinY = $centerY - (45 * $scale)

    $g.FillEllipse($pinBrush, [single]($pinX - $pinR), [single]($pinY - $pinR), [single]($pinR*2), [single]($pinR*2))

    $p1 = New-Object System.Drawing.PointF([single]($pinX - $pinR*0.85), [single]$pinY)
    $p2 = New-Object System.Drawing.PointF([single]($pinX + $pinR*0.85), [single]$pinY)
    $p3 = New-Object System.Drawing.PointF([single]$pinX, [single]($pinY + $pinR*2.2))
    $g.FillPolygon($pinBrush, [System.Drawing.PointF[]]@($p1, $p2, $p3))

    # 2. ULTRA-MODERN AERODYNAMIC VAN
    $vanW = 350 * $scale
    $vanH = 275 * $scale
    $vanX = $centerX - ($vanW / 2.0)
    $vanY = $centerY - ($vanH / 2.2)

    # Curved Aerodynamic Roof
    $r1 = New-Object System.Drawing.PointF([single]($vanX + 45*$scale), [single]$vanY)
    $r2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 45*$scale), [single]$vanY)
    $r3 = New-Object System.Drawing.PointF([single]($vanX + $vanW), [single]($vanY + 65*$scale))
    $r4 = New-Object System.Drawing.PointF([single]$vanX, [single]($vanY + 65*$scale))
    $g.FillPolygon($yellowRoof, [System.Drawing.PointF[]]@($r1, $r2, $r3, $r4))

    # Main Body
    $g.FillRectangle($yellowBody, [single]$vanX, [single]($vanY + 55*$scale), [single]$vanW, [single]($vanH - 55*$scale))

    # Bottom Body Shadow / Bumper
    $g.FillRectangle($yellowShadow, [single]($vanX + 10*$scale), [single]($vanY + $vanH - 35*$scale), [single]($vanW - 20*$scale), [single](35*$scale))

    # Side Mirrors
    $mirrorW = 22 * $scale
    $mirrorH = 48 * $scale
    $g.FillRectangle($darkTire, [single]($vanX - $mirrorW + 5*$scale), [single]($vanY + 95*$scale), [single]$mirrorW, [single]$mirrorH)
    $g.FillRectangle($darkTire, [single]($vanX + $vanW - 5*$scale), [single]($vanY + 95*$scale), [single]$mirrorW, [single]$mirrorH)

    # Panoramic Windshield
    $ws1 = New-Object System.Drawing.PointF([single]($vanX + 35*$scale), [single]($vanY + 35*$scale))
    $ws2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 35*$scale), [single]($vanY + 35*$scale))
    $ws3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 18*$scale), [single]($vanY + 120*$scale))
    $ws4 = New-Object System.Drawing.PointF([single]($vanX + 18*$scale), [single]($vanY + 120*$scale))
    $g.FillPolygon($glassBrush, [System.Drawing.PointF[]]@($ws1, $ws2, $ws3, $ws4))

    # Windshield Highlight Reflection
    $ref1 = New-Object System.Drawing.PointF([single]($vanX + 50*$scale), [single]($vanY + 42*$scale))
    $ref2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 120*$scale), [single]($vanY + 42*$scale))
    $ref3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 150*$scale), [single]($vanY + 110*$scale))
    $ref4 = New-Object System.Drawing.PointF([single]($vanX + 35*$scale), [single]($vanY + 110*$scale))
    $g.FillPolygon($glassDark, [System.Drawing.PointF[]]@($ref1, $ref2, $ref3, $ref4))

    # Wipers
    $wiperPen = New-Object System.Drawing.Pen($darkTire, [single](3.5 * $scale))
    $g.DrawLine($wiperPen, [single]($vanX + 55*$scale), [single]($vanY + 115*$scale), [single]($centerX - 10*$scale), [single]($vanY + 85*$scale))
    $g.DrawLine($wiperPen, [single]($centerX + 10*$scale), [single]($vanY + 115*$scale), [single]($vanX + $vanW - 55*$scale), [single]($vanY + 85*$scale))
    $wiperPen.Dispose()

    # Sleek LED Headlights
    $hl1 = New-Object System.Drawing.PointF([single]($vanX + 15*$scale), [single]($vanY + 140*$scale))
    $hl2 = New-Object System.Drawing.PointF([single]($vanX + 85*$scale), [single]($vanY + 152*$scale))
    $hl3 = New-Object System.Drawing.PointF([single]($vanX + 75*$scale), [single]($vanY + 178*$scale))
    $hl4 = New-Object System.Drawing.PointF([single]($vanX + 12*$scale), [single]($vanY + 165*$scale))
    $g.FillPolygon($whiteBrush, [System.Drawing.PointF[]]@($hl1, $hl2, $hl3, $hl4))

    $hr1 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 15*$scale), [single]($vanY + 140*$scale))
    $hr2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 85*$scale), [single]($vanY + 152*$scale))
    $hr3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 75*$scale), [single]($vanY + 178*$scale))
    $hr4 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 12*$scale), [single]($vanY + 165*$scale))
    $g.FillPolygon($whiteBrush, [System.Drawing.PointF[]]@($hr1, $hr2, $hr3, $hr4))

    # Front Grille
    $gr1 = New-Object System.Drawing.PointF([single]($vanX + 90*$scale), [single]($vanY + 148*$scale))
    $gr2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 90*$scale), [single]($vanY + 148*$scale))
    $gr3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 100*$scale), [single]($vanY + 210*$scale))
    $gr4 = New-Object System.Drawing.PointF([single]($vanX + 100*$scale), [single]($vanY + 210*$scale))
    $g.FillPolygon($grilleBg, [System.Drawing.PointF[]]@($gr1, $gr2, $gr3, $gr4))

    # Chrome Grille Bars
    $chromePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 224, 224, 224), [single](4 * $scale))
    $g.DrawLine($chromePen, [single]($vanX + 94*$scale), [single]($vanY + 165*$scale), [single]($vanX + $vanW - 94*$scale), [single]($vanY + 165*$scale))
    $g.DrawLine($chromePen, [single]($vanX + 98*$scale), [single]($vanY + 185*$scale), [single]($vanX + $vanW - 98*$scale), [single]($vanY + 185*$scale))
    $chromePen.Dispose()

    # Emblem Center
    $g.FillEllipse($alloyRim, [single]($centerX - 14*$scale), [single]($vanY + 172*$scale), [single](28*$scale), [single](28*$scale))

    # Wheels & Alloy Rims
    $wheelW = 58 * $scale
    $wheelH = 42 * $scale
    $wheelY = $vanY + $vanH - (14 * $scale)

    $g.FillRectangle($darkTire, [single]($vanX + 22*$scale), [single]$wheelY, [single]$wheelW, [single]$wheelH)
    $g.FillRectangle($alloyRim, [single]($vanX + 32*$scale), [single]($wheelY + 8*$scale), [single]($wheelW - 20*$scale), [single]($wheelH - 16*$scale))

    $g.FillRectangle($darkTire, [single]($vanX + $vanW - 22*$scale - $wheelW), [single]$wheelY, [single]$wheelW, [single]$wheelH)
    $g.FillRectangle($alloyRim, [single]($vanX + $vanW - 22*$scale - $wheelW + 10*$scale), [single]($wheelY + 8*$scale), [single]($wheelW - 20*$scale), [single]($wheelH - 16*$scale))

    # 3. Premium Green Shield Check Badge
    $shieldR = 50 * $scale
    $shieldX = $vanX + $vanW - (8 * $scale)
    $shieldY = $vanY - (8 * $scale)
    $g.FillEllipse($greenShield, [single]($shieldX - $shieldR), [single]($shieldY - $shieldR), [single]($shieldR*2), [single]($shieldR*2))

    $checkPen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, [single](8.5 * $scale))
    $checkPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $checkPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLine($checkPen, [single]($shieldX - 16*$scale), [single]$shieldY, [single]($shieldX - 4*$scale), [single]($shieldY + 16*$scale))
    $g.DrawLine($checkPen, [single]($shieldX - 4*$scale), [single]($shieldY + 16*$scale), [single]($shieldX + 20*$scale), [single]($shieldY - 12*$scale))
    $checkPen.Dispose()

    # 4. Typography
    if ($Width -ge 400) {
        $titleFont = New-Object System.Drawing.Font("Segoe UI", [single](62 * $scale), [System.Drawing.FontStyle]::Bold)
        $subFont = New-Object System.Drawing.Font("Segoe UI", [single](22 * $scale), [System.Drawing.FontStyle]::Regular)

        $sf = New-Object System.Drawing.StringFormat
        $sf.Alignment = [System.Drawing.StringAlignment]::Center

        $textY = $vanY + $vanH + (60 * $scale)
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
    $yellowBody.Dispose()
    $yellowShadow.Dispose()
    $yellowRoof.Dispose()
    $bluePin.Dispose()
    $glassBrush.Dispose()
    $glassDark.Dispose()
    $greenShield.Dispose()
    $darkTire.Dispose()
    $alloyRim.Dispose()
    $whiteBrush.Dispose()
    $whiteTrans.Dispose()
    $grilleBg.Dispose()
    if ($subColor -ne $null) { $subColor.Dispose() }

    Write-Output "✅ Generated ultra-modern asset: $Path (${Width}x${Height} px)"
}

$assetsDir = "C:\Users\Stack\Desktop\Furgokid\assets"

Create-FurgoKidAsset -Path "$assetsDir\icon.png" -Width 1024 -Height 1024 -BgType "blue"
Create-FurgoKidAsset -Path "$assetsDir\adaptive-icon.png" -Width 1024 -Height 1024 -BgType "transparent"
Create-FurgoKidAsset -Path "$assetsDir\splash.png" -Width 1242 -Height 2436 -BgType "white"
Create-FurgoKidAsset -Path "$assetsDir\favicon.png" -Width 48 -Height 48 -BgType "blue"

Write-Output "🎉 ALL ULTRA-MODERN FURGOKID BRAND ASSETS GENERATED SUCCESSFULLY IN assets/"
