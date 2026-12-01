# Recorta una hoja de sprites cuadrada en una cuadrícula (por defecto 4x4) y guarda cada celda como PNG de
# -Tam píxeles con los nombres dados (fila por fila). Si la hoja no trae transparencia, quita el fondo: se fija en
# el color de las esquinas de cada celda y vuelve transparente lo que se le parece (con borde suave).
# Uso: .\recortar_hoja.ps1 -In hoja.png -OutDir sprites -Nombres fuego,brasa,... [-Cols 4] [-Filas 4] [-Tam 256]
param([string]$In, [string]$OutDir, [string[]]$Nombres, [int]$Cols = 4, [int]$Filas = 4, [int]$Tam = 256, [int]$Margen = 4)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Hoja {
  public static void Cut(string inPath, string outPath, int col, int row, int cols, int rows, int size, int margin) {
    var src = new Bitmap(inPath);
    double cw = src.Width / (double)cols, ch = src.Height / (double)rows;
    var rect = new Rectangle((int)(col * cw) + margin, (int)(row * ch) + margin, (int)cw - 2 * margin, (int)ch - 2 * margin);
    var b = new Bitmap(size, size, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(b)) {
      g.InterpolationMode = System.Drawing.Drawing2D.InterpolationMode.HighQualityBicubic;
      g.DrawImage(src, new Rectangle(0, 0, size, size), rect, GraphicsUnit.Pixel);
    }
    src.Dispose();
    var d = b.LockBits(new Rectangle(0, 0, size, size), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    var px = new byte[d.Stride * size]; Marshal.Copy(d.Scan0, px, 0, px.Length);
    // opaque background? (corners) -> key it out
    int[] cx = { 2, size - 3, 2, size - 3 }, cy = { 2, 2, size - 3, size - 3 };
    double br = 0, bg = 0, bb = 0, ba = 0;
    for (int k = 0; k < 4; k++) { int o = cy[k] * d.Stride + cx[k] * 4; bb += px[o]; bg += px[o + 1]; br += px[o + 2]; ba += px[o + 3]; }
    br /= 4; bg /= 4; bb /= 4; ba /= 4;
    if (ba > 200) {
      for (int y = 0; y < size; y++) for (int x = 0; x < size; x++) {
        int o = y * d.Stride + x * 4;
        double dist = Math.Sqrt(Math.Pow(px[o + 2] - br, 2) + Math.Pow(px[o + 1] - bg, 2) + Math.Pow(px[o] - bb, 2));
        double a = Math.Max(0, Math.Min(1, (dist - 18) / 50.0));
        px[o + 3] = (byte)(px[o + 3] * a);
      }
    }
    // fade the outer 6 px so nothing is cut sharp at the cell border
    for (int y = 0; y < size; y++) for (int x = 0; x < size; x++) {
      int e = Math.Min(Math.Min(x, y), Math.Min(size - 1 - x, size - 1 - y));
      if (e < 6) { int o = y * d.Stride + x * 4; px[o + 3] = (byte)(px[o + 3] * e / 6.0); }
    }
    Marshal.Copy(px, 0, d.Scan0, px.Length); b.UnlockBits(d);
    b.Save(outPath, ImageFormat.Png); b.Dispose();
  }
}
"@
New-Item -ItemType Directory -Force $OutDir | Out-Null
$p = (Resolve-Path $In).Path
for ($i = 0; $i -lt $Nombres.Count; $i++) {
  $col = $i % $Cols; $row = [Math]::Floor($i / $Cols)
  $o = [System.IO.Path]::GetFullPath((Join-Path $OutDir ($Nombres[$i] + '.png')))
  [Hoja]::Cut($p, $o, $col, $row, $Cols, $Filas, $Tam, $Margen)
  $o
}
