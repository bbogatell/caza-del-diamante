# Deja el aro de la ruleta completamente redondo. Grado a grado mide tres líneas:
#   1. el borde interior del aro (donde el disco de colores pasa a oro);
#   2. el centro de la banda de gemas y bombillas (centroide de los píxeles de gema, colores saturados no dorados,
#      y de bombilla, muy brillantes y poco saturados);
#   3. el borde exterior del aro (último píxel opaco; mínimo en ±5° para no contar las gemas que sobresalen).
# A cada una le ajusta una curva suave (serie de Fourier) y deforma la imagen SOLO en la dirección del radio (los
# ángulos no cambian: las casillas no se mueven) para que las tres pasen a ser círculos de su radio medio. El
# centro (hasta -Hub) no se toca.
# Uso: .\redondear_aro.ps1 -In cara8.png -Out cara9.png   (-SoloMedir: solo saca las medidas)
param([string]$In, [string]$Out, [double]$Hub = 0.24, [switch]$SoloMedir)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Aro {
  static byte[] px; static int W, H, S;
  static void Load(string path) {
    var src = new Bitmap(path); W = src.Width; H = src.Height;
    var a = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(a)) g.DrawImage(src, 0, 0, W, H);
    var d = a.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    S = d.Stride; px = new byte[S * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); a.UnlockBits(d);
  }
  static Color C(double fx, double fy) {
    int x = (int)fx, y = (int)fy; if (x < 0 || y < 0 || x >= W || y >= H) return Color.Transparent;
    int o = y * S + x * 4; return Color.FromArgb(px[o + 3], px[o + 2], px[o + 1], px[o]);
  }
  static bool Gold(Color c) { float h = c.GetHue(); return c.A > 128 && h >= 28 && h <= 60 && c.GetSaturation() > 0.4 && c.GetBrightness() > 0.45; }
  static bool Feature(Color c) {
    if (c.A < 128) return false;
    float h = c.GetHue(), s = c.GetSaturation(), b = c.GetBrightness();
    bool gem = s > 0.45 && b > 0.25 && (h < 20 || h > 70); // red, green, blue, purple
    bool bulb = b > 0.9 && s < 0.6;
    return gem || bulb;
  }
  const int K = 10;
  static double[] Basis(double tDeg) {
    double t = tDeg * Math.PI / 180; var v = new double[2 * K + 1]; v[0] = 1;
    for (int k = 1; k <= K; k++) { v[2 * k - 1] = Math.Cos(k * t); v[2 * k] = Math.Sin(k * t); }
    return v;
  }
  public static double Eval(double[] co, double t) { var v = Basis(t); double s = 0; for (int i = 0; i < v.Length; i++) s += co[i] * v[i]; return s; }
  static double[] Fit(List<double[]> pts, int k) {
    // (ridge on the higher harmonics so gaps don't blow up)
    int n = 2 * K + 1; var M = new double[n, n + 1];
    foreach (var p in pts) { var v = Basis(p[0]); for (int i = 0; i < n; i++) { for (int j = 0; j < n; j++) M[i, j] += v[i] * v[j]; M[i, n] += v[i] * p[1]; } }
    for (int i = 1; i < n; i++) { int harm = (i + 1) / 2; M[i, i] += harm > k ? 1e9 : 0.5 * harm * harm; }
    for (int c = 0; c < n; c++) {
      int piv = c; for (int r = c + 1; r < n; r++) if (Math.Abs(M[r, c]) > Math.Abs(M[piv, c])) piv = r;
      for (int q = 0; q <= n; q++) { double t = M[c, q]; M[c, q] = M[piv, q]; M[piv, q] = t; }
      for (int r = 0; r < n; r++) if (r != c) { double f = M[r, c] / M[c, c]; for (int q = 0; q <= n; q++) M[r, q] -= f * M[c, q]; }
    }
    var co = new double[n]; for (int i = 0; i < n; i++) co[i] = M[i, n] / M[i, i];
    return co;
  }
  static double[] Robust(List<double[]> pts, int k, double tol) {
    var co = Fit(pts, k);
    for (int pass = 0; pass < 3; pass++) {
      var keep = new List<double[]>(); foreach (var p in pts) if (Math.Abs(p[1] - Eval(co, p[0])) < tol) keep.Add(p);
      if (keep.Count < 20) break; pts = keep; co = Fit(pts, k);
    }
    return co;
  }
  public static double[][] Measure(string path, out string report) {
    Load(path);
    double cx = W / 2.0, cy = H / 2.0;
    var inner = new List<double[]>(); var band = new List<double[]>(); var outer = new List<double[]>();
    var rawOut = new double[720];
    for (int i = 0; i < 720; i++) {
      double t = i * 0.5, an = t * Math.PI / 180, sx = Math.Sin(an), sy = -Math.Cos(an);
      // inner edge
      if (!Gold(C(cx + sx * 300, cy + sy * 300)))
        for (double k = 300; k < 480; k += 0.5) if (Gold(C(cx + sx * k, cy + sy * k))) { if (k > 380 && k < 430) inner.Add(new double[] { t, k }); break; }
      // band centre
      double sum = 0, cnt = 0;
      for (double k = 420; k < 505; k += 0.5) if (Feature(C(cx + sx * k, cy + sy * k))) { sum += k; cnt++; }
      if (cnt >= 12) band.Add(new double[] { t, sum / cnt });
      // outer edge
      double last = 0; for (double k = 440; k < 520; k += 0.5) if (C(cx + sx * k, cy + sy * k).A > 128) last = k;
      rawOut[i] = last;
    }
    for (int i = 0; i < 720; i++) { double m = 1e9; for (int j = -10; j <= 10; j++) m = Math.Min(m, rawOut[((i + j) % 720 + 720) % 720]); outer.Add(new double[] { i * 0.5, m }); }
    var ci = Robust(inner, 10, 4); var cb = Robust(band, 8, 6); var cq = Robust(outer, 8, 4);
    Func<double[], string> range = (co) => { double mn = 1e9, mx = 0; for (int t = 0; t < 360; t++) { double v = Eval(co, t); mn = Math.Min(mn, v); mx = Math.Max(mx, v); } return string.Format("{0:F1}-{1:F1} (media {2:F1})", mn, mx, co[0]); };
    report = string.Format("borde interior {0} [{1} puntos] | banda de gemas {2} [{3}] | borde exterior {4}", range(ci), inner.Count, range(cb), band.Count, range(cq));
    return new double[][] { ci, cb, cq };
  }
  public static void Fix(string inPath, string outPath, double[][] co, double Rh) {
    Load(inPath);
    var op = new byte[px.Length];
    double ox = W / 2.0, oy = H / 2.0;
    double Ti = co[0][0], Tb = co[1][0], To = co[2][0];
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      double dx = x + 0.5 - ox, dy = y + 0.5 - oy, rho = Math.Sqrt(dx * dx + dy * dy), src = rho;
      if (rho > Rh) {
        double t = Math.Atan2(dx, -dy) * 180 / Math.PI;
        double ri = Eval(co[0], t), rb = Eval(co[1], t), ro = Eval(co[2], t);
        if (rho <= Ti) src = Rh + (rho - Rh) * (ri - Rh) / (Ti - Rh);
        else if (rho <= Tb) src = ri + (rho - Ti) * (rb - ri) / (Tb - Ti);
        else if (rho <= To) src = rb + (rho - Tb) * (ro - rb) / (To - Tb);
        else src = ro + (rho - To);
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
$co = [Aro]::Measure($p, [ref]$rep)
"antes:   $rep"
if (-not $SoloMedir -and $Out) {
  $img = [System.Drawing.Image]::FromFile($p); $W = $img.Width; $img.Dispose()
  $o = [System.IO.Path]::GetFullPath($Out)
  [Aro]::Fix($p, $o, $co, $Hub * $W / 2)
  $rep2 = ""; [void][Aro]::Measure($o, [ref]$rep2)
  "despues: $rep2"
}
