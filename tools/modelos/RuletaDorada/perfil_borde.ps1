# Mide, grado a grado, a qué distancia del centro está el borde interior del aro (donde el disco de colores pasa a
# oro). Escribe "grado radio" (radio 0 = no se pudo medir ahí: el disco es amarillento o dorado en ese punto).
# Uso: .\perfil_borde.ps1 -In cara7_ajustada.png [-Out perfil.txt]
param([string]$In, [string]$Out)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Perfil {
  public static double[] Run(string path) {
    var src = new Bitmap(path); int W = src.Width, H = src.Height;
    var a = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(a)) g.DrawImage(src, 0, 0, W, H);
    var d = a.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    int S = d.Stride; var px = new byte[S * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); a.UnlockBits(d);
    Func<int, int, Color> C = (x, y) => { int o = y * S + x * 4; return Color.FromArgb(px[o + 3], px[o + 2], px[o + 1], px[o]); };
    Func<Color, bool> gold = (c) => { float h = c.GetHue(); return h >= 28 && h <= 60 && c.GetSaturation() > 0.4 && c.GetBrightness() > 0.45; };
    double cx = W / 2.0, cy = H / 2.0;
    var r = new double[360];
    for (int t = 0; t < 360; t++) {
      double an = t * Math.PI / 180, sx = Math.Sin(an), sy = -Math.Cos(an);
      if (gold(C((int)(cx + sx * 300), (int)(cy + sy * 300)))) continue;
      for (double k = 300; k < 480; k += 0.5) {
        if (gold(C((int)(cx + sx * k), (int)(cy + sy * k)))) { r[t] = k; break; }
      }
    }
    return r;
  }
}
"@
$r = [Perfil]::Run((Resolve-Path $In).Path)
$lines = for ($t = 0; $t -lt 360; $t++) { "{0} {1}" -f $t, $r[$t] }
if ($Out) { $lines | Set-Content -Encoding utf8 $Out } else { $lines }
