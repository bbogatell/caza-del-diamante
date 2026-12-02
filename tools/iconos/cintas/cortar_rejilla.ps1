# Corta una hoja opaca (texturas, pantallas) en una cuadrícula y guarda cada celda como PNG de -W x -H píxeles,
# sin tocar el fondo (a diferencia de tools/modelos/Estelas/recortar_hoja.ps1, que lo vuelve transparente).
# Uso: .\cortar_rejilla.ps1 -In hoja.png -OutDir texturas -Nombres a,b,c... [-Cols 4] [-Filas 3] [-W 512] [-H 512] [-Margen 3]
param([string]$In, [string]$OutDir, [string[]]$Nombres, [int]$Cols = 4, [int]$Filas = 3, [int]$W = 512, [int]$H = 512, [int]$Margen = 3)
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force $OutDir | Out-Null
$OutDir = (Resolve-Path $OutDir).Path
$src = New-Object System.Drawing.Bitmap((Resolve-Path $In).Path)
$cw = $src.Width / $Cols; $ch = $src.Height / $Filas
for ($i = 0; $i -lt $Nombres.Count; $i++) {
  $col = $i % $Cols; $row = [Math]::Floor($i / $Cols)
  $rect = New-Object System.Drawing.Rectangle([int]($col * $cw + $Margen), [int]($row * $ch + $Margen), [int]($cw - 2 * $Margen), [int]($ch - 2 * $Margen))
  $b = New-Object System.Drawing.Bitmap($W, $H)
  $g = [System.Drawing.Graphics]::FromImage($b)
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.DrawImage($src, (New-Object System.Drawing.Rectangle(0, 0, $W, $H)), $rect, [System.Drawing.GraphicsUnit]::Pixel)
  $g.Dispose()
  $o = [System.IO.Path]::GetFullPath((Join-Path $OutDir ($Nombres[$i] + '.png')))
  $b.Save($o, [System.Drawing.Imaging.ImageFormat]::Png); $b.Dispose()
  $o
}
$src.Dispose()
