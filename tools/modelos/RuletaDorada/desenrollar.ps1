# Desenrolla la cara de la ruleta en una tira: X = ángulo (0..360°, desde arriba en el sentido de las agujas del
# reloj, -PxPorGrado píxeles por grado) e Y = radio (de -R0 a -R1 píxeles desde el centro, hacia abajo). Un círculo
# perfecto sale como una línea horizontal recta. Pinta líneas guía cada -Guia píxeles de radio.
# Uso: .\desenrollar.ps1 -In cara8.png -Out tira.png [-R0 340] [-R1 512] [-PxPorGrado 4]
param([string]$In, [string]$Out, [int]$R0 = 340, [int]$R1 = 512, [int]$PxPorGrado = 4, [int]$Guia = 10)
Add-Type -AssemblyName System.Drawing
$src = New-Object System.Drawing.Bitmap ((Resolve-Path $In).Path)
$w = 360 * $PxPorGrado; $h = $R1 - $R0
$dst = New-Object System.Drawing.Bitmap $w, $h
$cx = $src.Width / 2; $cy = $src.Height / 2
for ($x = 0; $x -lt $w; $x++) {
  $a = ($x / $PxPorGrado) * [Math]::PI / 180; $s = [Math]::Sin($a); $c = [Math]::Cos($a)
  for ($y = 0; $y -lt $h; $y++) {
    $r = $R0 + $y
    $sx = [int]($cx + $s * $r); $sy = [int]($cy - $c * $r)
    if ($sx -ge 0 -and $sy -ge 0 -and $sx -lt $src.Width -and $sy -lt $src.Height) {
      $col = $src.GetPixel($sx, $sy)
      if ($col.A -lt 128) { $col = [System.Drawing.Color]::Black }
      if (($r % $Guia) -eq 0 -and ($x % 3) -eq 0) { $col = [System.Drawing.Color]::White }
      $dst.SetPixel($x, $y, $col)
    }
  }
}
$dst.Save([System.IO.Path]::GetFullPath($Out), [System.Drawing.Imaging.ImageFormat]::Png)
$src.Dispose(); $dst.Dispose()
"guardado $Out ($w x $h)"
