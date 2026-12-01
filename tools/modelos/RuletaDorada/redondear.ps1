# Deja redonda la cara de la ruleta. El disco de colores de cara6 es una elipse (más ancha que alta) y el aro también
# un poco, así que se ajusta una elipse a cada uno y se deforma la imagen por anillos para que los dos queden como
# círculos centrados. El centro (hub) no se toca.
#  - Borde del disco: donde el rojo del Mítico pasa a oro (solo se mide en la zona roja, de 165° a 355°).
#  - Aro: último píxel opaco; en cada tramo de 12° se coge el mínimo, para quitar las gemas.
# Uso: .\redondear.ps1 -In cara6.png -Out cara7.png [-Hub 0.24]   (-SoloMedir: solo saca las medidas)
param([string]$In, [string]$Out, [double]$Hub = 0.24, [switch]$SoloMedir)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Redondo {
  static byte[] px; static int W, H, S;
  static void Load(string path) {
    var src = new Bitmap(path); W = src.Width; H = src.Height;
    var a = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(a)) g.DrawImage(src, 0, 0, W, H);
    var d = a.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    S = d.Stride; px = new byte[S * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); a.UnlockBits(d);
  }
  static Color C(int x, int y) { int o = y * S + x * 4; return Color.FromArgb(px[o + 3], px[o + 2], px[o + 1], px[o]); }
  static int Al(int x, int y) { if (x < 0 || y < 0 || x >= W || y >= H) return 0; return px[y * S + x * 4 + 3]; }
  // axis-aligned ellipse through points: A x^2 + B y^2 + Cx x + D y = 1 -> center, semi-axes
  static double[] Fit(List<double[]> pts) {
    var M = new double[4, 5];
    foreach (var p in pts) {
      double[] v = { p[0] * p[0], p[1] * p[1], p[0], p[1] };
      for (int i = 0; i < 4; i++) { for (int j = 0; j < 4; j++) M[i, j] += v[i] * v[j]; M[i, 4] += v[i]; }
    }
    for (int c = 0; c < 4; c++) {
      int piv = c; for (int r = c + 1; r < 4; r++) if (Math.Abs(M[r, c]) > Math.Abs(M[piv, c])) piv = r;
      for (int k = 0; k < 5; k++) { double t = M[c, k]; M[c, k] = M[piv, k]; M[piv, k] = t; }
      for (int r = 0; r < 4; r++) if (r != c) { double f = M[r, c] / M[c, c]; for (int k = 0; k < 5; k++) M[r, k] -= f * M[c, k]; }
    }
    double A = M[0, 4] / M[0, 0], B = M[1, 4] / M[1, 1], Cx = M[2, 4] / M[2, 2], D = M[3, 4] / M[3, 3];
    double x0 = -Cx / (2 * A), y0 = -D / (2 * B);
    double k2 = 1 + A * x0 * x0 + B * y0 * y0;
    return new double[] { x0, y0, Math.Sqrt(k2 / A), Math.Sqrt(k2 / B) };
  }
  public static double[] Measure(string path) {
    Load(path);
    double cx = W / 2.0, cy = H / 2.0;
    var inner = new List<double[]>();
    // all round: from r = 330 outwards (the disc is ~370-420), up to the first gold pixel; skipped where the disc
    // itself is gold-ish there (the yellow of the rainbow, the Estela wedge)
    Func<Color, bool> gold = (c) => { float h = c.GetHue(); return h >= 28 && h <= 60 && c.GetSaturation() > 0.4 && c.GetBrightness() > 0.45; };
    for (int t = 0; t < 360; t += 2) {
      double a = t * Math.PI / 180, sx = Math.Sin(a), sy = -Math.Cos(a);
      if (gold(C((int)(cx + sx * 330), (int)(cy + sy * 330)))) continue;
      for (int k = 330; k < 480; k++) {
        int x = (int)(cx + sx * k), y = (int)(cy + sy * k);
        if (gold(C(x, y))) { inner.Add(new double[] { x + 0.5, y + 0.5 }); break; }
      }
    }
    var r = new double[360];
    for (int t = 0; t < 360; t++) {
      double a = t * Math.PI / 180, sx = Math.Sin(a), sy = -Math.Cos(a), last = 0;
      for (double k = 0; k < W; k += 0.5) if (Al((int)(cx + sx * k), (int)(cy + sy * k)) > 128) last = k;
      r[t] = last;
    }
    var outer = new List<double[]>();
    for (int c0 = 0; c0 < 360; c0 += 12) {
      int best = c0; for (int i = -6; i < 6; i++) { int tt = ((c0 + i) % 360 + 360) % 360; if (r[tt] < r[best]) best = tt; }
      double a = best * Math.PI / 180;
      outer.Add(new double[] { cx + Math.Sin(a) * r[best], cy - Math.Cos(a) * r[best] });
    }
    var ei = Fit(inner); var eo = Fit(outer);
    return new double[] { ei[0], ei[1], ei[2], ei[3], eo[0], eo[1], eo[2], eo[3], inner.Count, W, H };
  }
  // output: circles centred in the image. Rh = hub (unchanged), Ri = inner disc, Ro = rim. Each ring maps to the
  // matching ring of the source (hub circle -> inner ellipse -> outer ellipse), along the same parametric angle.
  public static void Fix(string inPath, string outPath, double[] e, double hcx, double hcy, double Rh, double Ri, double Ro) {
    Load(inPath);
    var op = new byte[px.Length];
    double ox = W / 2.0, oy = H / 2.0;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      double dx = x + 0.5 - ox, dy = y + 0.5 - oy, rho = Math.Sqrt(dx * dx + dy * dy);
      double s = rho > 1e-9 ? dx / rho : 0, c = rho > 1e-9 ? -dy / rho : 1; // sin, cos of the angle from up
      double hx = hcx + s * Rh, hy = hcy - c * Rh;
      double ix = e[0] + s * e[2], iy = e[1] - c * e[3];
      double qx = e[4] + s * e[6], qy = e[5] - c * e[7];
      double sx, sy;
      if (rho <= Rh) { sx = hcx + dx; sy = hcy + dy; }
      else if (rho <= Ri) { double f = (rho - Rh) / (Ri - Rh); sx = hx + (ix - hx) * f; sy = hy + (iy - hy) * f; }
      else if (rho <= Ro) { double f = (rho - Ri) / (Ro - Ri); sx = ix + (qx - ix) * f; sy = iy + (qy - iy) * f; }
      else { double f = (rho - Ro); sx = qx + s * f * e[6] / Ro; sy = qy - c * f * e[7] / Ro; }
      sx -= 0.5; sy -= 0.5;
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
$m = [Redondo]::Measure($p)
"disco: centro ({0:N1}, {1:N1})  radio horizontal {2:N1}  vertical {3:N1}  ancho/alto {4:N3}  ({5} puntos)" -f $m[0], $m[1], $m[2], $m[3], ($m[2] / $m[3]), $m[8]
"aro:   centro ({0:N1}, {1:N1})  radio horizontal {2:N1}  vertical {3:N1}  ancho/alto {4:N3}" -f $m[4], $m[5], $m[6], $m[7], ($m[6] / $m[7])
if (-not $SoloMedir -and $Out) {
  $W = $m[9]
  $Ri = ($m[2] + $m[3]) / 2; $Ro = [Math]::Max($m[6], $m[7]); $Rh = $Hub * $W / 2
  [Redondo]::Fix($p, [System.IO.Path]::GetFullPath($Out), $m, $W / 2, $W / 2, $Rh, $Ri, $Ro)
  "guardado $Out (centro {0:N0}, disco {1:N1}, aro {2:N1})" -f $Rh, $Ri, $Ro
}
