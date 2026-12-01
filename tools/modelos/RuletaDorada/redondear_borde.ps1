# Deja exactamente redondo el borde interior del aro (donde el disco de colores pasa a oro), grado a grado.
# 1) Mide el radio del borde en cada grado (como perfil_borde.ps1), quita lo que no es borde (brillos dorados dentro
#    del rojo, zonas amarillas) y ajusta una curva suave (serie de Fourier hasta el armónico 6).
# 2) Deforma la imagen SOLO en la dirección del radio (los ángulos no cambian, así que las casillas no se mueven):
#    el centro (hasta -Hub) y el borde de fuera del aro (desde -Rim) se quedan igual; en medio, el borde medido pasa a
#    ser un círculo del radio medio.
# Uso: .\redondear_borde.ps1 -In cara7_ajustada.png -Out cara8.png [-Hub 0.24] [-Rim 0.985]
param([string]$In, [string]$Out, [double]$Hub = 0.24, [double]$Rim = 0.985, [switch]$SoloMedir)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Borde {
  static byte[] px; static int W, H, S;
  static void Load(string path) {
    var src = new Bitmap(path); W = src.Width; H = src.Height;
    var a = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(a)) g.DrawImage(src, 0, 0, W, H);
    var d = a.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    S = d.Stride; px = new byte[S * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); a.UnlockBits(d);
  }
  static bool Gold(int x, int y) {
    int o = y * S + x * 4; var c = Color.FromArgb(px[o + 3], px[o + 2], px[o + 1], px[o]);
    float h = c.GetHue(); return h >= 28 && h <= 60 && c.GetSaturation() > 0.4 && c.GetBrightness() > 0.45;
  }
  const int K = 6;
  static double[] FitFourier(List<double[]> pts) {
    int n = 2 * K + 1; var M = new double[n, n + 1];
    foreach (var p in pts) {
      var v = Basis(p[0]);
      for (int i = 0; i < n; i++) { for (int j = 0; j < n; j++) M[i, j] += v[i] * v[j]; M[i, n] += v[i] * p[1]; }
    }
    for (int c = 0; c < n; c++) {
      int piv = c; for (int r = c + 1; r < n; r++) if (Math.Abs(M[r, c]) > Math.Abs(M[piv, c])) piv = r;
      for (int k = 0; k <= n; k++) { double t = M[c, k]; M[c, k] = M[piv, k]; M[piv, k] = t; }
      for (int r = 0; r < n; r++) if (r != c) { double f = M[r, c] / M[c, c]; for (int k = 0; k <= n; k++) M[r, k] -= f * M[c, k]; }
    }
    var co = new double[n]; for (int i = 0; i < n; i++) co[i] = M[i, n] / M[i, i];
    return co;
  }
  static double[] Basis(double tDeg) {
    double t = tDeg * Math.PI / 180; var v = new double[2 * K + 1]; v[0] = 1;
    for (int k = 1; k <= K; k++) { v[2 * k - 1] = Math.Cos(k * t); v[2 * k] = Math.Sin(k * t); }
    return v;
  }
  public static double Eval(double[] co, double tDeg) { var v = Basis(tDeg); double s = 0; for (int i = 0; i < v.Length; i++) s += co[i] * v[i]; return s; }
  public static double[] Profile(string path, out string report) {
    Load(path);
    double cx = W / 2.0, cy = H / 2.0;
    var raw = new double[360];
    for (int t = 0; t < 360; t++) {
      double an = t * Math.PI / 180, sx = Math.Sin(an), sy = -Math.Cos(an);
      if (Gold((int)(cx + sx * 300), (int)(cy + sy * 300))) continue;
      for (double k = 300; k < 480; k += 0.5) if (Gold((int)(cx + sx * k), (int)(cy + sy * k))) { raw[t] = k; break; }
    }
    // first pass: plausible values only; then drop the ones far from the curve and fit again (twice)
    var pts = new List<double[]>();
    for (int t = 0; t < 360; t++) if (raw[t] > 380 && raw[t] < 430) pts.Add(new double[] { t, raw[t] });
    var co = FitFourier(pts);
    for (int pass = 0; pass < 2; pass++) {
      var keep = new List<double[]>();
      foreach (var p in pts) if (Math.Abs(p[1] - Eval(co, p[0])) < 5) keep.Add(p);
      pts = keep; co = FitFourier(pts);
    }
    double mn = 1e9, mx = 0; for (int t = 0; t < 360; t++) { double v = Eval(co, t); mn = Math.Min(mn, v); mx = Math.Max(mx, v); }
    report = string.Format("puntos {0}, borde entre {1:F1} y {2:F1} (media {3:F1})", pts.Count, mn, mx, co[0]);
    return co;
  }
  public static void Fix(string inPath, string outPath, double[] co, double Rh, double Rr) {
    Load(inPath);
    var op = new byte[px.Length];
    double ox = W / 2.0, oy = H / 2.0, Ri = co[0];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      double dx = x + 0.5 - ox, dy = y + 0.5 - oy, rho = Math.Sqrt(dx * dx + dy * dy);
      double src = rho;
      if (rho > Rh && rho < Rr) {
        double t = Math.Atan2(dx, -dy) * 180 / Math.PI;
        double ri = Eval(co, t);
        src = rho <= Ri ? Rh + (rho - Rh) * (ri - Rh) / (Ri - Rh) : ri + (rho - Ri) * (Rr - ri) / (Rr - Ri);
      }
      double f = rho > 1e-9 ? src / rho : 1;
      double sx = ox + dx * f - 0.5, sy = oy + dy * f - 0.5;
      int x0 = (int)Math.Floor(sx), y0 = (int)Math.Floor(sy); double fx = sx - x0, fy = sy - y0;
      int o = y * S + x * 4;
      for (int ch = 0; ch < 4; ch++) {
        double v = 0;
        for (int j = 0; j < 2; j++) for (int i = 0; i < 2; i++) {
          int xx = x0 + i, yy = y0 + j;
          double sv = (xx < 0 || yy < 0 || xx >= W || yy >= H) ? 0 : px[yy * S + xx * 4 + ch];
          v += sv * (i == 0 ? 1 - fx : fx) * (j == 0 ? 1 - fy : fy);
        }
        op[o + ch] = (byte)Math.Round(v);
      }
    }
    var b = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    var bd = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
    Marshal.Copy(op, 0, bd.Scan0, op.Length); b.UnlockBits(bd);
    b.Save(outPath, ImageFormat.Png);
  }
}
"@
$p = (Resolve-Path $In).Path
$rep = ""
$co = [Borde]::Profile($p, [ref]$rep)
"antes: $rep"
if (-not $SoloMedir -and $Out) {
  $img = [System.Drawing.Image]::FromFile($p); $W = $img.Width; $img.Dispose()
  [Borde]::Fix($p, [System.IO.Path]::GetFullPath($Out), $co, $Hub * $W / 2, $Rim * $W / 2)
  $rep2 = ""; [void][Borde]::Profile([System.IO.Path]::GetFullPath($Out), [ref]$rep2)
  "después: $rep2"
}
