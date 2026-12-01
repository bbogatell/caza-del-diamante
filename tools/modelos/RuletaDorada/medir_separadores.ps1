# Mide por dónde pasan las líneas que separan las casillas a cada distancia del centro. Si son radiales (como en
# una ruleta de verdad), el ángulo de cada borde es casi el mismo a cualquier radio.
# Recorre arcos de -A0 a -A1 grados (0 = arriba, sentido de las agujas del reloj) a radios de -R0 a -R1 (px) y
# saca los tramos de color: M = rojo (Mítico), R = arcoíris, D = dorado, A = azul, - = otro.
# Uso: .\medir_separadores.ps1 -In cara9.png -A0 125 -A1 170
param([string]$In, [double]$A0 = -12, [double]$A1 = 12, [int]$R0 = 140, [int]$R1 = 390, [int]$Paso = 25)
Add-Type -AssemblyName System.Drawing
$b = New-Object System.Drawing.Bitmap ((Resolve-Path $In).Path)
$cx = $b.Width / 2; $cy = $b.Height / 2
for ($r = $R0; $r -le $R1; $r += $Paso) {
  $runs = @(); $prev = ''; $start = $A0
  for ($t = $A0; $t -le $A1 + 0.001; $t += 0.1) {
    $a = $t * [Math]::PI / 180
    $c = $b.GetPixel([int]($cx + [Math]::Sin($a) * $r), [int]($cy - [Math]::Cos($a) * $r))
    $h = $c.GetHue(); $s = $c.GetSaturation(); $v = $c.GetBrightness()
    $k = '-'
    if ($s -gt 0.45 -and $h -ge 185 -and $h -le 240) { $k = 'A' }
    elseif ($s -gt 0.45 -and ($h -le 25 -or $h -ge 335)) { $k = 'M' }
    elseif ($s -gt 0.35 -and $h -ge 30 -and $h -le 60) { $k = 'D' }
    elseif ($s -gt 0.45) { $k = 'R' }
    if ($k -ne $prev) { if ($prev -ne '') { $runs += "{0}[{1:0.0}..{2:0.0}]" -f $prev, $start, $t }; $prev = $k; $start = $t }
  }
  $runs += "{0}[{1:0.0}..{2:0.0}]" -f $prev, $start, $A1
  "r={0,3}: {1}" -f $r, ($runs -join ' ')
}
$b.Dispose()
