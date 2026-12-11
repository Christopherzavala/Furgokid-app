# PowerShell Script to Generate Professional High-Impact Horizontal Logo
Add-Type -AssemblyName System.Drawing

$width = 1200
$height = 320

$bmp = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($bmp)

$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

$g.Clear([System.Drawing.Color]::Transparent)

# Colors
$yellowBody = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 193, 7))
$yellowShadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 224, 150, 0))
$yellowRoof = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 213, 79))
$bluePin = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 25, 118, 210))
$glassBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 178, 235, 242))
$greenShield = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 46, 125, 50))
$darkTire = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 26, 30, 36))
$whiteBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$titleTextBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 25, 118, 210))
$subTextBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 90, 100, 110))

# Left Isotype Symbol (Icon)
$scale = 0.85
$iconX = 140
$iconY = 160

# 1. GPS PIN
$pinR = 110 * $scale
$pinX = $iconX
$pinY = $iconY - (25 * $scale)

$g.FillEllipse($bluePin, [single]($pinX - $pinR), [single]($pinY - $pinR), [single]($pinR*2), [single]($pinR*2))

$p1 = New-Object System.Drawing.PointF([single]($pinX - $pinR*0.85), [single]$pinY)
$p2 = New-Object System.Drawing.PointF([single]($pinX + $pinR*0.85), [single]$pinY)
$p3 = New-Object System.Drawing.PointF([single]$pinX, [single]($pinY + $pinR*2.15))
$g.FillPolygon($bluePin, [System.Drawing.PointF[]]@($p1, $p2, $p3))

# 2. Modern Van
$vanW = 180 * $scale
$vanH = 140 * $scale
$vanX = $iconX - ($vanW / 2.0)
$vanY = $iconY - ($vanH / 2.2)

# Roof
$r1 = New-Object System.Drawing.PointF([single]($vanX + 22*$scale), [single]$vanY)
$r2 = New-Object System.Drawing.PointF([single]($vanX + $vanW - 22*$scale), [single]$vanY)
$r3 = New-Object System.Drawing.PointF([single]($vanX + $vanW), [single]($vanY + 30*$scale))
$r4 = New-Object System.Drawing.PointF([single]$vanX, [single]($vanY + 30*$scale))
$g.FillPolygon($yellowRoof, [System.Drawing.PointF[]]@($r1, $r2, $r3, $r4))

# Body
$g.FillRectangle($yellowBody, [single]$vanX, [single]($vanY + 28*$scale), [single]$vanW, [single]($vanH - 28*$scale))
$g.FillRectangle($yellowShadow, [single]($vanX + 5*$scale), [single]($vanY + $vanH - 18*$scale), [single]($vanW - 10*$scale), [single](18*$scale))

# Windshield
$wsW = 120 * $scale
$wsH = 42 * $scale
$wsX = $iconX - ($wsW / 2.0)
$wsY = $vanY + (20 * $scale)
$g.FillRectangle($glassBrush, [single]$wsX, [single]$wsY, [single]$wsW, [single]$wsH)

# Headlights
$hlR = 10 * $scale
$g.FillEllipse($whiteBrush, [single]($vanX + (12 * $scale)), [single]($vanY + (75 * $scale)), [single]($hlR*2), [single]($hlR*2))
$g.FillEllipse($whiteBrush, [single]($vanX + $vanW - (12 * $scale) - ($hlR*2)), [single]($vanY + (75 * $scale)), [single]($hlR*2), [single]($hlR*2))

# Wheels
$wheelW = 30 * $scale
$wheelH = 20 * $scale
$wheelY = $vanY + $vanH - (8 * $scale)
$g.FillRectangle($darkTire, [single]($vanX + 15*$scale), [single]$wheelY, [single]$wheelW, [single]$wheelH)
$g.FillRectangle($darkTire, [single]($vanX + $vanW - 15*$scale - $wheelW), [single]$wheelY, [single]$wheelW, [single]$wheelH)

# Green Shield Check Badge
$shieldR = 26 * $scale
$shieldX = $vanX + $vanW - (4 * $scale)
$shieldY = $vanY - (4 * $scale)
$g.FillEllipse($greenShield, [single]($shieldX - $shieldR), [single]($shieldY - $shieldR), [single]($shieldR*2), [single]($shieldR*2))

$checkPen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, [single](4.5 * $scale))
$checkPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$checkPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawLine($checkPen, [single]($shieldX - 8*$scale), [single]$shieldY, [single]($shieldX - 2*$scale), [single]($shieldY + 8*$scale))
$checkPen.Dispose()

# Right Typography (FURGOKID)
$titleFont = New-Object System.Drawing.Font("Arial", [single]68, [System.Drawing.FontStyle]::Bold)
$subFont = New-Object System.Drawing.Font("Segoe UI", [single]26, [System.Drawing.FontStyle]::Bold)

$textX = 300
$textY = 80

$g.DrawString("FURGOKID", $titleFont, $titleTextBrush, [single]$textX, [single]$textY)
$g.DrawString("Seguridad y Ruta Escolar", $subFont, $subTextBrush, [single]($textX + 6), [single]($textY + 105))

$titleFont.Dispose()
$subFont.Dispose()

# Save PNG
$outPath = "C:\Users\Stack\Desktop\Furgokid\assets\images\logo-horizontal.png"
$bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)

$g.Dispose()
$bmp.Dispose()
$yellowBody.Dispose()
$yellowShadow.Dispose()
$yellowRoof.Dispose()
$bluePin.Dispose()
$glassBrush.Dispose()
$greenShield.Dispose()
$darkTire.Dispose()
$whiteBrush.Dispose()
$titleTextBrush.Dispose()
$subTextBrush.Dispose()

Write-Output "✅ Generated High-Impact Horizontal Logo: $outPath"
