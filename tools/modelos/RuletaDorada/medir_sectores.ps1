# Mide los ángulos de los sectores de una cara de ruleta ya recortada (cuadrada, círculo que la llena).
# Recorre un anillo a media distancia del centro, cada 0,5°, empezando arriba y en el sentido de las agujas
# del reloj, y clasifica cada punto por color: M = rojo anaranjado (Mítico), R = arcoíris (cualquier otro tono
# saturado), D = dorado, A = azul eléctrico, - = oro de los separadores. Saca los tramos seguidos.
# Uso: .\medir_sectores.ps1 -In cara4.png [-Radius 0.3]
param([string]$In, [double]$Radius = 0.3)
Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap ((Resolve-Path $In).Path)
$w = $bmp.Width; $h = $bmp.Height; $cx = $w / 2; $cy = $h / 2; $r = $Radius * $w
$out = @()
for ($i = 0; $i -lt 720; $i++) {
  $a = $i * 0.5 * [Math]::PI / 180
  $x = [int]($cx + [Math]::Sin($a) * $r); $y = [int]($cy - [Math]::Cos($a) * $r)
  $c = $bmp.GetPixel($x, $y)
  $hue = $c.GetHue(); $sat = $c.GetSaturation(); $bri = $c.GetBrightness()
  $k = '?'
  if ($hue -ge 190 -and $hue -le 235 -and $sat -gt 0.5) { $k = 'A' }
  elseif ($hue -ge 0 -and $hue -le 22 -and $sat -gt 0.5) { $k = 'M' }
  elseif ($hue -ge 340 -and $sat -gt 0.5) { $k = 'M' }
  elseif ($hue -ge 35 -and $hue -le 55 -and $sat -gt 0.45) { $k = 'D' }
  else { $k = 'R' }
  $out += $k
}
# tramos
$runs = @(); $start = 0
for ($i = 1; $i -le 720; $i++) {
  if ($i -eq 720 -or $out[$i] -ne $out[$start]) { $runs += "{0} {1,6:0.0}° -> {2,6:0.0}°  ({3:0.0}°)" -f $out[$start], ($start * 0.5), ($i * 0.5), (($i - $start) * 0.5); $start = $i }
}
$runs
