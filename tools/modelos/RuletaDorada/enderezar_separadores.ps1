# Endereza las líneas que separan las casillas para que sean radiales (apunten al centro exacto), como en una
# ruleta de verdad: cada separador queda como una franja de ancho fijo cuyo eje pasa por el centro, en el ángulo
# exacto del borde de la casilla (Config.goldWheelAngles: x2 de -2,7 a 2,7°; Estela de 135,9 a 159,3°).
# 1) A cada radio (de -RMin a -RMax px) mide dónde están los bordes de color de los separadores de la casilla x2
#    (azul) y de la Estela (dorada). Cada borde es una recta, así que se ajusta como ángulo = a + b/r.
# 2) Deforma la imagen SOLO en ángulo y solo dentro del disco (entre el centro y el aro): a cada radio, los bordes
#    medidos pasan a su sitio ideal (eje del separador ± medio ancho / r). El centro y el aro no se tocan.
# Uso: .\enderezar_separadores.ps1 -In cara9.png -Out cara10.png [-SoloMedir]
param([string]$In, [string]$Out, [double]$RMin = 135, [double]$RMax = 398, [switch]$SoloMedir,
      [double]$TicketA = -2.7, [double]$TicketB = 2.7, [double]$EstelaA = 135.9, [double]$EstelaB = 159.3,
      [double]$Hub = 121, [double]$Rim = 404)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Sep {
  static byte[] px; static int W, H, S;
  static void Load(string path) {
    var src = new Bitmap(path); W = src.Width; H = src.Height;
    var a = new Bitmap(W, H, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(a)) g.DrawImage(src, 0, 0, W, H);
    var d = a.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    S = d.Stride; px = new byte[S * H]; Marshal.Copy(d.Scan0, px, 0, px.Length); a.UnlockBits(d);
  }
  // M red, R rainbow, D gold, A blue, '-' other
  static char Cls(double t, double r) {
    double a = t * Math.PI / 180; int x = (int)(W / 2.0 + Math.Sin(a) * r), y = (int)(H / 2.0 - Math.Cos(a) * r);
    int o = y * S + x * 4; var c = Color.FromArgb(px[o + 3], px[o + 2], px[o + 1], px[o]);
    float h = c.GetHue(), s = c.GetSaturation();
    if (s > 0.45 && h >= 185 && h <= 240) return 'A';
    if (s > 0.45 && (h <= 25 || h >= 335)) return 'M';
    if (s > 0.35 && h >= 30 && h <= 60) return 'D';
    if (s > 0.45) return 'R';
    return '-';
  }
  // first angle in [a0, a1] (step 0.05) where want() holds for the next run degrees and before() held just before
  static double Find(double r, double a0, double a1, Func<char, bool> before, Func<char, bool> want, double run) {
    for (double t = a0; t <= a1; t += 0.05) {
      if (!before(Cls(t - 0.1, r))) continue;
      bool ok = true; for (double u = t; u < t + run; u += 0.05) if (!want(Cls(u, r))) { ok = false; break; }
      if (ok) return t;
    }
    return double.NaN;
  }
  // the same, scanning from a1 down to a0 (the edge where want() ends, looking from the right)
  static double FindRev(double r, double a0, double a1, Func<char, bool> after, Func<char, bool> want, double run) {
    for (double t = a1; t >= a0; t -= 0.05) {
      if (!after(Cls(t + 0.1, r))) continue;
      bool ok = true; for (double u = t; u > t - run; u -= 0.05) if (!want(Cls(u, r))) { ok = false; break; }
      if (ok) return t;
    }
    return double.NaN;
  }
  // edges: 0 ticket left outer, 1 ticket left inner (blue starts), 2 ticket right inner (blue ends), 3 ticket right
  // outer, 4 estela left outer (separator starts), 5 estela left inner (wedge starts), 6 estela right (red starts)
  public static double[][] Measure(string path, double rMin, double rMax, out string report) {
    Load(path);
    var pts = new List<double[]>[7]; for (int i = 0; i < 7; i++) pts[i] = new List<double[]>();
    Func<char, bool> isM = c => c == 'M', notM = c => c != 'M', isA = c => c == 'A', notA = c => c != 'A';
    Func<char, bool> gold = c => c == 'D' || c == '-', any = c => true, colour = c => c == 'R' || c == 'A';
    for (double r = rMin; r <= rMax; r += 3) {
      double e0 = Find(r, -8, -1, isM, gold, 0.6);
      double e1 = Find(r, -4.5, 1, gold, isA, 0.3);
      double e2 = FindRev(r, -1, 4.5, gold, isA, 0.3); // (from the right: the blue has a bright streak inside)
      double e3 = Find(r, 1.5, 8, gold, c => c == 'M' || c == 'R', 0.6);
      double e4 = Find(r, 127, 140, colour, gold, 0.8);
      double e5 = Find(r, 136, 142.5, any, isM, 0.15);
      double e6 = Find(r, 147, 165, c => c != 'M', isM, 1.5);
      double[] e = { e0, e1, e2, e3, e4, e5, e6 };
      for (int i = 0; i < 7; i++) if (!double.IsNaN(e[i])) pts[i].Add(new double[] { r, e[i] });
    }
    // straight line not through the centre: angle = a + b / r (b in degrees·px); robust fit
    var fits = new double[7][]; var sb = new System.Text.StringBuilder();
    for (int i = 0; i < 7; i++) {
      var p = pts[i]; double[] f = LineFit(p);
      for (int pass = 0; pass < 3; pass++) {
        var keep = new List<double[]>(); foreach (var q in p) if (Math.Abs(q[1] - (f[0] + f[1] / q[0])) < 0.6) keep.Add(q);
        if (keep.Count < 8) break; p = keep; f = LineFit(p);
      }
      fits[i] = f;
      sb.AppendFormat("borde {0}: {1} puntos, a r=150 {2:F2}°, a r=390 {3:F2}°\n", i, p.Count, f[0] + f[1] / 150, f[0] + f[1] / 390);
    }
    report = sb.ToString();
    return fits;
  }
  static double[] LineFit(List<double[]> p) {
    double n = p.Count, sx = 0, sy = 0, sxx = 0, sxy = 0;
    foreach (var q in p) { double x = 1 / q[0]; sx += x; sy += q[1]; sxx += x * x; sxy += x * q[1]; }
    double b = (n * sxy - sx * sy) / (n * sxx - sx * sx), a = (sy - b * sx) / n;
    return new double[] { a, b };
  }
  // knots at radius r: source (measured) and target angles, plus fixed anchors far from the edges
  public static void Fix(string inPath, string outPath, double[][] f, double[] target, double hub, double rim) {
    Load(inPath);
    var op = (byte[])px.Clone();
    double ox = W / 2.0, oy = H / 2.0;
    const double R2D = 180 / Math.PI;
    for (int y = 0; y < H; y++) for (int x = 0; x < W; x++) {
      double dx = x + 0.5 - ox, dy = y + 0.5 - oy, r = Math.Sqrt(dx * dx + dy * dy);
      if (r < hub || r > rim) continue;
      double t = Math.Atan2(dx, -dy) * R2D; if (t < -90) t += 360; // range -90..270
      // fade the warp in/out over 6 px at the hub and the rim
      double w = Math.Min(1, Math.Min((r - hub) / 6, (rim - r) / 6));
      double rr = Math.Max(r, 130); // (the fit is for r >= ~135)
      var src = new List<double>(); var dst = new List<double>();
      src.Add(-60); dst.Add(-60);
      for (int i = 0; i < 4; i++) { src.Add(f[i][0] + f[i][1] / rr); dst.Add(target[i * 2] + target[i * 2 + 1] / rr); }
      src.Add(70); dst.Add(70);
      for (int i = 4; i < 7; i++) { src.Add(f[i][0] + f[i][1] / rr); dst.Add(target[i * 2] + target[i * 2 + 1] / rr); }
      src.Add(240); dst.Add(240);
      int k = -1; for (int j = 0; j < dst.Count - 1; j++) if (t >= dst[j] && t < dst[j + 1]) { k = j; break; }
      if (k < 0) continue;
      double s = src[k] + (t - dst[k]) * (src[k + 1] - src[k]) / (dst[k + 1] - dst[k]);
      s = t + (s - t) * w;
      double sa = s / R2D, sx = ox + Math.Sin(sa) * r - 0.5, sy = oy - Math.Cos(sa) * r - 0.5;
      int x0 = (int)Math.Floor(sx), y0 = (int)Math.Floor(sy); double fx = sx - x0, fy = sy - y0;
      int o = y * S + x * 4;
      for (int ch = 0; ch < 4; ch++) {
        double v = 0;
        for (int j = 0; j < 2; j++) for (int i = 0; i < 2; i++) {
          int xx = Math.Min(W - 1, Math.Max(0, x0 + i)), yy = Math.Min(H - 1, Math.Max(0, y0 + j));
          v += px[yy * S + xx * 4 + ch] * (i == 0 ? 1 - fx : fx) * (j == 0 ? 1 - fy : fy);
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
$f = [Sep]::Measure($p, $RMin, $RMax, [ref]$rep)
$rep
if (-not $SoloMedir -and $Out) {
  # each separator: a strip of constant width whose axis is the edge of the box. Width from the measurements.
  $R2D = 180 / [Math]::PI
  $wT = (( ($f[1][1] - $f[0][1]) + ($f[3][1] - $f[2][1]) ) / 2) # degrees·px between the two edges of a ticket separator
  $wE = ($f[5][1] - $f[4][1])
  $hT = [Math]::Abs($wT) / 2; $hE = [Math]::Abs($wE) / 2
  # (if the measured b is not a width, fall back to 10 px / 12 px half-widths)
  if ($hT -lt 3 * $R2D -or $hT -gt 9 * $R2D) { $hT = 5.5 * $R2D }
  if ($hE -lt 5 * $R2D -or $hE -gt 14 * $R2D) { $hE = 10 * $R2D }
  "medio ancho: separador x2 {0:F1} px, separador Estela {1:F1} px" -f ($hT / $R2D), ($hE / $R2D)
  $target = @($TicketA, -$hT, $TicketA, $hT, $TicketB, -$hT, $TicketB, $hT, $EstelaA, -$hE, $EstelaA, $hE, $EstelaB, $hE)
  $o = [System.IO.Path]::GetFullPath($Out)
  [Sep]::Fix($p, $o, $f, [double[]]$target, $Hub, $Rim)
  "guardado $Out"
  $rep2 = ""; [void][Sep]::Measure($o, $RMin, $RMax, [ref]$rep2); "--- después:"; $rep2
}
