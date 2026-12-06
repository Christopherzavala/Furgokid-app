# PowerShell Script to Generate Modern Aerodynamic FurgoKid Brand Assets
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

    # Brushes & Colors
    $yellowBody = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 183, 3))
    $yellowShadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 235, 155, 0))
    $yellowRoof = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 205, 75))
    $bluePin = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 25, 118, 210))
    $glassBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 200, 240, 255))
    $glassDark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 160, 210, 235))
    $greenShield = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 76, 175, 80))
    $darkTire = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 33, 37, 41))
    $alloyRim = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 207, 216, 220))
    $whiteBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
    $whiteTrans = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(45, 255, 255, 255))
    $grilleBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 40, 44, 52))

    if ($BgType -eq "white") {
        $textColor = $darkTire
        $subColor = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 90, 100, 110))
        $pinBrush = $bluePin
    } else {
        $textColor = $whiteBrush
        $subColor = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 227, 242, 253))
        $pinBrush = $whiteTrans
    }

    # 1. GPS PIN (Background Drop Shape)
    $pinR = 210 * $scale
    $pinX = $centerX
    $pinY = $centerY - (50 * $scale)

    $g.FillEllipse($pinBrush, [single]($pinX - $pinR), [single]($pinY - $pinR), [single]($pinR*2), [single]($pinR*2))

    $p1 = New-Object System.Drawing.PointF([single]($pinX - $pinR*0.85), [single]$pinY)
    $p2 = New-Object System.Drawing.PointF([single]($pinX + $pinR*0.85), [single]$pinY)
    $p3 = New-Object System.Drawing.PointF([single]$pinX, [single]($pinY + $pinR*2.15))
    $g.FillPolygon($pinBrush, [System.Drawing.PointF[]]@($p1, $p2, $p3))

    # 2. MODERN AERODYNAMIC VAN (Mercedes Sprinter / Renault Master Front View)
    $vanW = 340 * $scale
    $vanH = 270 * $scale
    $vanX = $centerX - ($vanW / 2.0)
    $vanY = $centerY - ($vanH / 2.2)

    # Aerodynamic Roof (Curved top polygon)
    $r1 = New-Object System.Drawing.PointF([single]($vanX + 40*$scale), [single]$vanY)
    $r2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 40*$scale), [single]$vanY)
    $r3 = New-Object System.Drawing.PointF([single]($vanX + $vanW), [single]($vanY + 60*$scale))
    $r4 = New-Object System.Drawing.PointF([single]$vanX, [single]($vanY + 60*$scale))
    $g.FillPolygon($yellowRoof, [System.Drawing.PointF[]]@($r1, $r2, $r3, $r4))

    # Main Body Base
    $g.FillRectangle($yellowBody, [single]$vanX, [single]($vanY + 50*$scale), [single]$vanW, [single]($vanH - 50*$scale))

    # Curved Bottom Bumper
    $g.FillRectangle($yellowShadow, [single]($vanX + 10*$scale), [single]($vanY + $vanH - 35*$scale), [single]($vanW - 20*$scale), [single](35*$scale))

    # Side Mirrors (Retrovisores Aerodinámicos)
    $mirrorW = 22 * $scale
    $mirrorH = 45 * $scale
    $g.FillRectangle($darkTire, [single]($vanX - $mirrorW + 4*$scale), [single]($vanY + 90*$scale), [single]$mirrorW, [single]$mirrorH)
    $g.FillRectangle($darkTire, [single]($vanX + $vanW - 4*$scale), [single]($vanY + 90*$scale), [single]$mirrorW, [single]$mirrorH)

    # Panoramic Curved Windshield (Parabrisas Panorámico Moderno)
    $ws1 = New-Object System.Drawing.PointF([single]($vanX + 30*$scale), [single]($vanY + 30*$scale))
    $ws2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 30*$scale), [single]($vanY + 30*$scale))
    $ws3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 15*$scale), [single]($vanY + 115*$scale))
    $ws4 = New-Object System.Drawing.PointF([single]($vanX + 15*$scale), [single]($vanY + 115*$scale))
    $g.FillPolygon($glassBrush, [System.Drawing.PointF[]]@($ws1, $ws2, $ws3, $ws4))

    # Windshield Reflection Highlight
    $ref1 = New-Object System.Drawing.PointF([single]($vanX + 45*$scale), [single]($vanY + 38*$scale))
    $ref2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 110*$scale), [single]($vanY + 38*$scale))
    $ref3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 140*$scale), [single]($vanY + 105*$scale))
    $ref4 = New-Object System.Drawing.PointF([single]($vanX + 30*$scale), [single]($vanY + 105*$scale))
    $g.FillPolygon($glassDark, [System.Drawing.PointF[]]@($ref1, $ref2, $ref3, $ref4))

    # Wipers (Limpiaparabrisas)
    $wiperPen = New-Object System.Drawing.Pen($darkTire, [single](3 * $scale))
    $g.DrawLine($wiperPen, [single]($vanX + 50*$scale), [single]($vanY + 110*$scale), [single]($centerX - 10*$scale), [single]($vanY + 80*$scale))
    $g.DrawLine($wiperPen, [single]($centerX + 10*$scale), [single]($vanY + 110*$scale), [single]($vanX + $vanW - 50*$scale), [single]($vanY + 80*$scale))
    $wiperPen.Dispose()

    # Sleek Modern Slanted LED Headlights (Faros LED Agresivos y Modernos)
    $hl1 = New-Object System.Drawing.PointF([single]($vanX + 18*$scale), [single]($vanY + 138*$scale))
    $hl2 = New-Object System.Drawing.PointF([single]($vanX + 85*$scale), [single]($vanY + 148*$scale))
    $hl3 = New-Object System.Drawing.PointF([single]($vanX + 75*$scale), [single]($vanY + 172*$scale))
    $hl4 = New-Object System.Drawing.PointF([single]($vanX + 15*$scale), [single]($vanY + 162*$scale))
    $g.FillPolygon($whiteBrush, [System.Drawing.PointF[]]@($hl1, $hl2, $hl3, $hl4))

    $hr1 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 18*$scale), [single]($vanY + 138*$scale))
    $hr2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 85*$scale), [single]($vanY + 148*$scale))
    $hr3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 75*$scale), [single]($vanY + 172*$scale))
    $hr4 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 15*$scale), [single]($vanY + 162*$scale))
    $g.FillPolygon($whiteBrush, [System.Drawing.PointF[]]@($hr1, $hr2, $hr3, $hr4))

    # Modern Hexagonal Front Grille (Parrilla Hexagonal Moderna)
    $gr1 = New-Object System.Drawing.PointF([single]($vanX + 92*$scale), [single]($vanY + 145*$scale))
    $gr2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 92*$scale), [single]($vanY + 145*$scale))
    $gr3 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 102*$scale), [single]($vanY + 205*$scale))
    $gr4 = New-Object System.Drawing.PointF([single]($vanX + 102*$scale), [single]($vanY + 205*$scale))
    $g.FillPolygon($grilleBg, [System.Drawing.PointF[]]@($gr1, $gr2, $gr3, $gr4))

    # Chrome Horizontal Bars on Grille
    $chromePen = New-Object System.Drawing.Pen([System.Drawing.Color]::Silver, [single](4 * $scale))
    $g.DrawLine($chromePen, [single]($vanX + 96*$scale), [single]($vanY + 162*$scale), [single]($vanX + $vanW - 96*$scale), [single]($vanY + 162*$scale))
    $g.DrawLine($chromePen, [single]($vanX + 100*$scale), [single]($vanY + 180*$scale), [single]($vanX + $vanW - 100*$scale), [single]($vanY + 180*$scale))
    $g.DrawLine($chromePen, [single]($vanX + 104*$scale), [single]($vanY + 195*$scale), [single]($vanX + $vanW - 104*$scale), [single]($vanY + 195*$scale))
    $chromePen.Dispose()

    # Brand Emblem (Circle in Grille Center)
    $g.FillEllipse($alloyRim, [single]($centerX - 12*$scale), [single]($vanY + 168*$scale), [single](24*$scale), [single](24*$scale))

    # Sporty Wheels with Alloy Rims (Ruedas Deportivas con Llantas)
    $wheelW = 55 * $scale
    $wheelH = 40 * $scale
    $wheelY = $vanY + $vanH - (15 * $scale)

    # Left Wheel
    $g.FillRectangle($darkTire, [single]($vanX + 25*$scale), [single]$wheelY, [single]$wheelW, [single]$wheelH)
    $g.FillRectangle($alloyRim, [single]($vanX + 35*$scale), [single]($wheelY + 8*$scale), [single]($wheelW - 20*$scale), [single]($wheelH - 16*$scale))

    # Right Wheel
    $g.FillRectangle($darkTire, [single]($vanX + $vanW - 25*$scale - $wheelW), [single]$wheelY, [single]$wheelW, [single]$wheelH)
    $g.FillRectangle($alloyRim, [single]($vanX + $vanW - 25*$scale - $wheelW + 10*$scale), [single]($wheelY + 8*$scale), [single]($wheelW - 20*$scale), [single]($wheelH - 16*$scale))

    # 3. Green Shield Checkmark Badge (Top Right of Van)
    $shieldR = 48 * $scale
    $shieldX = $vanX + $vanW - (10 * $scale)
    $shieldY = $vanY - (5 * $scale)
    $g.FillEllipse($greenShield, [single]($shieldX - $shieldR), [single]($shieldY - $shieldR), [single]($shieldR*2), [single]($shieldR*2))

    # White Checkmark
    $checkPen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, [single](8 * $scale))
    $checkPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $checkPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLine($checkPen, [single]($shieldX - 16*$scale), [single]($shieldY), [single]($shieldX - 4*$scale), [single]($shieldY + 15*$scale))
    $g.DrawLine($checkPen, [single]($shieldX - 4*$scale), [single]($shieldY + 15*$scale), [single]($shieldX + 20*$scale), [single]($shieldY - 12*$scale))
    $checkPen.Dispose()

    # 4. Text Branding
    if ($Width -ge 400) {
        $titleFont = New-Object System.Drawing.Font("Arial", [single](58 * $scale), [System.Drawing.FontStyle]::Bold)
        $subFont = New-Object System.Drawing.Font("Arial", [single](22 * $scale), [System.Drawing.FontStyle]::Regular)

        $sf = New-Object System.Drawing.StringFormat
        $sf.Alignment = [System.Drawing.StringAlignment]::Center

        $textY = $vanY + $vanH + (65 * $scale)
        $g.DrawString("FURGOKID", $titleFont, $textColor, [single]$centerX, [single]$textY, $sf)

        $subY = $textY + (80 * $scale)
        $g.DrawString("Seguridad y Ruta Escolar", $subFont, $subColor, [single]$centerX, [single]$subY, $sf)

        $titleFont.Dispose()
        $subFont.Dispose()
        $sf.Dispose()
    }

    # Save PNG
    $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)

    # Cleanup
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

    Write-Output "✅ Generated modern asset: $Path (${Width}x${Height} px)"
}

$assetsDir = "C:\Users\Stack\Desktop\Furgokid\assets"

Create-FurgoKidAsset -Path "$assetsDir\icon.png" -Width 1024 -Height 1024 -BgType "blue"
Create-FurgoKidAsset -Path "$assetsDir\adaptive-icon.png" -Width 1024 -Height 1024 -BgType "transparent"
Create-FurgoKidAsset -Path "$assetsDir\splash.png" -Width 1242 -Height 2436 -BgType "white"
Create-FurgoKidAsset -Path "$assetsDir\favicon.png" -Width 48 -Height 48 -BgType "blue"

Write-Output "🎉 ALL MODERN AERODYNAMIC FURGOKID BRAND ASSETS GENERATED IN assets/"
