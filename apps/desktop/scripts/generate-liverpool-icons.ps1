# Generate the Red Harness (Liverpool FC themed) brand icons with pure .NET.
#
# This is the Windows-friendly alternative to scripts/generate-icons.mjs:
# no node_modules / sharp required. It renders the Liver-bird mark on the
# Liverpool red tile and writes every icon asset the desktop app and the
# ui-liverpool-theme plugin need, including the base64 brand-icon CSS.
#
# Usage: pwsh -File scripts/generate-liverpool-icons.ps1
# Run from apps/desktop (or pass -Root <apps/desktop path>).

param(
  [string]$Root = (Join-Path $PSScriptRoot '..')
)

Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'

function New-Bitmap([int]$size) {
  New-Object System.Drawing.Bitmap($size, $size, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb))
}

function New-HighQualityGraphics($bitmap) {
  $g = [System.Drawing.Graphics]::FromImage($bitmap)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
  return $g
}

# Render the Liver-bird mark as bold overlapping white shapes: a plump body,
# a two-feather tail fan, a thick S-curve neck, a round head, a tapered hooked
# beak, two legs and a branch. Overlapping same-colour fills keep the
# silhouette seamless while each part stays recognisable at 16 px.

function New-Brush([string]$hex) {
  New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml($hex))
}

function New-RoundPen([string]$hex, [double]$width) {
  $pen = New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml($hex), $width)
  $pen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
  $pen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
  $pen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
  return $pen
}

function Add-TailPath($path) {
  # Two pointed feathers fanning down-right from the body rear. Design-space
  # coordinates; Render-MasterIcon scales the whole mark by 1.3.
  # Long feather (outer, lower).
  $path.AddBezier(628, 506, 752, 560, 806, 652, 798, 722)   # upper edge
  $path.AddBezier(798, 722, 770, 736, 726, 730, 686, 706)   # tip turn
  $path.AddBezier(686, 706, 652, 686, 634, 664, 626, 652)   # inner edge back
  $path.CloseFigure()
  # Short feather (inner, higher).
  $path.AddBezier(636, 470, 738, 516, 778, 596, 764, 664)   # upper edge
  $path.AddBezier(764, 664, 736, 676, 700, 672, 668, 652)   # tip turn
  $path.AddBezier(668, 652, 650, 642, 642, 630, 638, 618)   # inner edge back
  $path.CloseFigure()
}

function Add-BranchPath($path) {
  # A branch capsule the bird stands on. Design-space coordinates.
  $left = 296.0; $top = 738.0; $width = 508.0; $height = 40.0
  $r = 20.0
  $path.AddArc($left, $top, $height, $height, 90, 180)
  $path.AddLine($left + $height, $top, $left + $width - $height, $top)
  $path.AddArc($left + $width - $height, $top, $height, $height, 270, 180)
  $path.AddLine($left + $width - $height, $top + $height, $left + $height, $top + $height)
  $path.CloseFigure()
}

function Render-Icon([string]$outPath, [double]$inset) {
  $bmp = New-Bitmap 1024
  $g = New-HighQualityGraphics $bmp
  $tile = New-Object System.Drawing.Drawing2D.GraphicsPath
  $tileSize = 1024.0 - 2 * $inset
  # Corner radius keeps the 196/896 ratio of the source artwork at any inset.
  $tileR = $tileSize * 0.21875
  $tile.AddArc($inset, $inset, $tileR * 2, $tileR * 2, 180, 90)
  $tile.AddArc($inset + $tileSize - $tileR * 2, $inset, $tileR * 2, $tileR * 2, 270, 90)
  $tile.AddArc($inset + $tileSize - $tileR * 2, $inset + $tileSize - $tileR * 2, $tileR * 2, $tileR * 2, 0, 90)
  $tile.AddArc($inset, $inset + $tileSize - $tileR * 2, $tileR * 2, $tileR * 2, 90, 90)
  $tile.CloseFigure()

  $red = [System.Drawing.ColorTranslator]::FromHtml('#C8102E')
  $white = [System.Drawing.Color]::White
  $whiteBrush = New-Object System.Drawing.SolidBrush($white)
  $g.FillPath((New-Object System.Drawing.SolidBrush($red)), $tile)

  # The Liver-bird mark is designed in a virtual 1024 space that spans only
  # the central ~78% of the tile; scale it with the tile so the bird reaches
  # the same optical size at every inset and icon resolution.
  $birdScale = 1.3 * $tileSize / 896.0
  $g.ScaleTransform($birdScale, $birdScale)
  $g.TranslateTransform(512 * (1 - $birdScale), 512 * (1 - $birdScale))

  # Body: upright, plump, with the breast carried forward-left.
  $body = New-Object System.Drawing.Drawing2D.GraphicsPath
  $body.AddEllipse(428, 396, 248, 292)
  $g.FillPath($whiteBrush, $body)

  # Tail fan (two feathers) behind the body.
  $tail = New-Object System.Drawing.Drawing2D.GraphicsPath
  Add-TailPath $tail
  $g.FillPath($whiteBrush, $tail)

  # S-curve neck: one bold round-cap stroke from the body up to the head.
  $neck = New-RoundPen '#FFFFFF' 118
  $g.DrawBezier($neck, 560, 505, 448, 462, 462, 336, 412, 298)

  # Head: round blob overlapping the neck top.
  $head = New-Object System.Drawing.Drawing2D.GraphicsPath
  $head.AddEllipse(344, 226, 96, 90)
  $g.FillPath($whiteBrush, $head)

  # Beak: three tapering round-cap strokes ending in a downward hook. The
  # base sits under the head blob so only the protruding part stays visible.
  $beak1 = New-RoundPen '#FFFFFF' 36
  $g.DrawLine($beak1, 430, 312, 342, 272)
  $beak2 = New-RoundPen '#FFFFFF' 25
  $g.DrawLine($beak2, 342, 272, 274, 236)
  $beak3 = New-RoundPen '#FFFFFF' 16
  $g.DrawLine($beak3, 274, 236, 260, 250)

  # Legs: two bold strokes from the belly down onto the branch.
  $leg = New-RoundPen '#FFFFFF' 38
  $g.DrawLine($leg, 502, 652, 470, 742)
  $g.DrawLine($leg, 610, 652, 590, 742)

  # Branch.
  $branch = New-Object System.Drawing.Drawing2D.GraphicsPath
  Add-BranchPath $branch
  $g.FillPath($whiteBrush, $branch)

  # Wing separation: a red stroke over the white body hints the raised
  # liver-bird wing without breaking the silhouette.
  $wingPen = New-Object System.Drawing.Pen($red, 26)
  $wingPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
  $wingPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
  $g.DrawBezier($wingPen, 570, 476, 652, 468, 676, 532, 648, 596)

  $g.ResetTransform()
  $g.Dispose()
  $bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
  Write-Host "wrote $outPath"
}

function Export-Resized([string]$srcPath, [string]$dstPath, [int]$size) {
  $src = New-Object System.Drawing.Bitmap($srcPath)
  $bmp = New-Bitmap $size
  $g = New-HighQualityGraphics $bmp
  $g.DrawImage($src, 0, 0, $size, $size)
  $g.Dispose()
  $bmp.Save($dstPath, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
  $src.Dispose()
  Write-Host "wrote $dstPath"
}

# ---- main ---------------------------------------------------------------
$assets = Join-Path $Root 'assets'
$iconsDir = Join-Path $assets 'icons'
$repoRoot = Split-Path (Split-Path $Root -Parent) -Parent
$themeDir = Join-Path $repoRoot 'packages/client/ui-liverpool-theme'
$themeAssets = Join-Path $themeDir 'assets'
$themeSrc = Join-Path $themeDir 'src/client'
New-Item -ItemType Directory -Force -Path $iconsDir, $themeAssets, $themeSrc | Out-Null

$master = Join-Path $assets 'icon-master.png'
Render-Icon $master 64

# Platform launcher variant: the macOS optical inset (856px artwork on the
# 1024px canvas) also drives Windows/Linux launcher sizing.
$platform = Join-Path $env:TEMP 'rh-platform.png'
Render-Icon $platform 84

# In-app edge-to-edge variant: the rounded artwork fills the whole canvas so
# component marks keep their intended size (no launcher padding inside the UI).
$edge = Join-Path $env:TEMP 'rh-edge.png'
Render-Icon $edge 0

# Desktop app icons.
Export-Resized $platform (Join-Path $assets 'icon.png') 512
Export-Resized $edge (Join-Path $assets 'brand-icon.png') 256
foreach ($size in 16, 32, 48, 64, 128, 256, 512, 1024) {
  Export-Resized $platform (Join-Path $iconsDir "$size`x$size.png") $size
}

# ICO container (PNG-compressed entries; supported since Windows Vista).
$icoPath = Join-Path $assets 'icon.ico'
$entries = @(16, 32, 48, 256)
foreach ($size in $entries) {
  Export-Resized $platform (Join-Path $env:TEMP "rh-ico-$size.png") $size | Out-Null
}
$stream = [System.IO.File]::Create($icoPath)
$writer = New-Object System.IO.BinaryWriter($stream)
$writer.Write([uint16]0)          # reserved
$writer.Write([uint16]1)          # type: icon
$writer.Write([uint16]$entries.Count)
$offset = 6 + 16 * $entries.Count
$pngBytes = @()
foreach ($size in $entries) {
  $bytes = [System.IO.File]::ReadAllBytes((Join-Path $env:TEMP "rh-ico-$size.png"))
  $pngBytes += , $bytes
  $writer.Write([byte]($size -band 0xFF))
  $writer.Write([byte]($size -band 0xFF))
  $writer.Write([byte]0)          # palette
  $writer.Write([byte]0)          # reserved
  $writer.Write([uint16]1)        # planes
  $writer.Write([uint16]32)       # bpp
  $writer.Write([uint32]$bytes.Length)
  $writer.Write([uint32]$offset)
  $offset += $bytes.Length
}
foreach ($bytes in $pngBytes) { $writer.Write($bytes) }
$writer.Dispose(); $stream.Dispose()
foreach ($size in $entries) { Remove-Item (Join-Path $env:TEMP "rh-ico-$size.png") -ErrorAction SilentlyContinue }
Write-Host "wrote $icoPath"

# Theme plugin brand icon + embedded base64 CSS (mirrors generate-icons.mjs).
$themeIcon = Join-Path $themeAssets 'red-harness-icon.png'
Export-Resized $edge $themeIcon 128 | Out-Null
$b64 = [System.Convert]::ToBase64String([System.IO.File]::ReadAllBytes($themeIcon))
$css = @(
  '/* Generated by apps/desktop/scripts/generate-liverpool-icons.ps1. */'
  'html[data-liverpool-theme] {'
  "  --liverpool-brand-icon: url('data:image/png;base64,$b64');"
  '}'
  ''
) -join "`n"
[System.IO.File]::WriteAllText((Join-Path $themeSrc 'brand-icon.module.css'), $css, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "wrote $(Join-Path $themeSrc 'brand-icon.module.css')"

Remove-Item $platform, $edge -ErrorAction SilentlyContinue
Write-Host 'Liverpool icon set generated.'
