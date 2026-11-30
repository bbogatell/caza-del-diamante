# Cambia el tamaño de los sectores de una cara de ruleta (ya recortada y cuadrada) sin tocar el aro ni el centro:
# deforma solo el anillo entre R1 y R2 (en fracción del radio), estirando o encogiendo cada sector por separado.
# -From: bordes de los sectores en la imagen (grados, desde arriba en el sentido de las agujas del reloj; el último
#        se repite +360). -To: los bordes que tienen que tener.
# Ejemplo (cara4, 30/11): -From -5,5,110,129,355 -To -2.7,2.7,81.9,105.3,357.3
param([string]$In, [string]$Out, [double[]]$From, [double[]]$To, [double]$R1 = 0.25, [double]$R2 = 0.83)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Sectores {
  public static void Run(string inPath, string outPath, double[] from, double[] to, double r1, double r2) {
    var src = new Bitmap(inPath); int w = src.Width, h = src.Height;
    var a = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(a)) g.DrawImage(src, 0, 0, w, h);
    var d = a.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var sp = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, sp, 0, sp.Length); a.UnlockBits(d);
    var op = (byte[])sp.Clone();
    double cx = w / 2.0, cy = h / 2.0, R = w / 2.0;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
      double dx = x + 0.5 - cx, dy = y + 0.5 - cy, r = Math.Sqrt(dx * dx + dy * dy) / R;
      if (r < r1 || r > r2) continue;
      double t = Math.Atan2(dx, -dy) * 180 / Math.PI; // 0 = up, clockwise
      while (t < to[0]) t += 360; while (t >= to[0] + 360) t -= 360;
      int k = 0; while (k < to.Length - 2 && t >= to[k + 1]) k++;
      double s = from[k] + (t - to[k]) * (from[k + 1] - from[k]) / (to[k + 1] - to[k]);
      double sr = s * Math.PI / 180, rr = r * R;
      double sx = cx + Math.Sin(sr) * rr - 0.5, sy = cy - Math.Cos(sr) * rr - 0.5;
      int x0 = (int)Math.Floor(sx), y0 = (int)Math.Floor(sy); double fx = sx - x0, fy = sy - y0;
      int o = y * d.Stride + x * 4;
      for (int c = 0; c < 4; c++) {
        double v = 0;
        for (int j = 0; j < 2; j++) for (int i = 0; i < 2; i++) {
          int xx = Math.Min(w - 1, Math.Max(0, x0 + i)), yy = Math.Min(h - 1, Math.Max(0, y0 + j));
          v += sp[yy * d.Stride + xx * 4 + c] * (i == 0 ? 1 - fx : fx) * (j == 0 ? 1 - fy : fy);
        }
        op[o + c] = (byte)Math.Round(v);
      }
    }
    var b = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    var bd = b.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    Marshal.Copy(op, 0, bd.Scan0, op.Length); b.UnlockBits(bd);
    b.Save(outPath, ImageFormat.Png);
  }
}
"@
[Sectores]::Run((Resolve-Path $In).Path, [System.IO.Path]::GetFullPath($Out), $From, $To, $R1, $R2)
