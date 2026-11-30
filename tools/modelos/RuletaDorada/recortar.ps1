# Recorta la cara de la ruleta dorada en un círculo con fondo transparente.
# ChatGPT da un fondo de cuadros grises «falso» (no transparente): se busca el borde del aro
# (primer píxel con color, no gris) y todo lo de fuera del círculo se vuelve transparente.
# Uso: .\recortar.ps1 -In "imagen.png" -Out "cara.png" [-Size 1024]
param([string]$In, [string]$Out, [int]$Size = 1024)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Recorte {
  // background = the colour of the corner: if it is grey (fake checkers) anything with colour is the wheel; if it
  // is a flat colour, anything far enough from that colour is the wheel
  static int bgR, bgG, bgB; static bool bgFlat;
  static bool Colored(byte b, byte g, byte r) {
    if (bgFlat) return Math.Abs(r - bgR) + Math.Abs(g - bgG) + Math.Abs(b - bgB) > 90;
    int mx = Math.Max(r, Math.Max(g, b)), mn = Math.Min(r, Math.Min(g, b)); return mx - mn > 40;
  }
  public static string Run(string inPath, string outPath, int size) {
    var src = new Bitmap(inPath); int w = src.Width, h = src.Height;
    var bmp = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(bmp)) g.DrawImage(src, 0, 0, w, h);
    var d = bmp.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    var px = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, px, 0, px.Length);
    int ci = 4 * d.Stride + 4 * 4; bgB = px[ci]; bgG = px[ci + 1]; bgR = px[ci + 2];
    bgFlat = Math.Max(bgR, Math.Max(bgG, bgB)) - Math.Min(bgR, Math.Min(bgG, bgB)) > 40;
    int minX = w, maxX = 0, minY = h, maxY = 0;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { int i = y * d.Stride + x * 4; if (Colored(px[i], px[i+1], px[i+2])) { if (x < minX) minX = x; if (x > maxX) maxX = x; if (y < minY) minY = y; if (y > maxY) maxY = y; } }
    // (30/11) the square that holds ALL the wheel (the gems of the rim stick out a little at the sides: before, the
    // circle cut them flat). Outside a circle that holds everything, transparent; inside, a flat background colour is
    // also removed (soft edge with the distance to that colour)
    double cx = (minX + maxX) / 2.0, cy = (minY + maxY) / 2.0, r = Math.Max(maxX - minX, maxY - minY) / 2.0 + 2;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
      double dist = Math.Sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy));
      int i = y * d.Stride + x * 4;
      double a = Math.Max(0, Math.Min(1, r - dist + 0.5));
      if (bgFlat) {
        int dd = Math.Abs(px[i + 2] - bgR) + Math.Abs(px[i + 1] - bgG) + Math.Abs(px[i] - bgB);
        a *= Math.Max(0, Math.Min(1, (dd - 40) / 80.0));
      } else if (!Colored(px[i], px[i + 1], px[i + 2])) {
        // fake grey checkers: grey pixels far out (outside the inner 92 %) are background
        if (dist > r * 0.92) a = 0;
      }
      px[i + 3] = (byte)(px[i + 3] * a);
    }
    Marshal.Copy(px, 0, d.Scan0, px.Length); bmp.UnlockBits(d);
    int side = (int)Math.Ceiling(r * 2);
    var outBmp = new Bitmap(size, size, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(outBmp)) { g.InterpolationMode = System.Drawing.Drawing2D.InterpolationMode.HighQualityBicubic; g.DrawImage(bmp, new Rectangle(0, 0, size, size), new Rectangle((int)(cx - r), (int)(cy - r), side, side), GraphicsUnit.Pixel); }
    outBmp.Save(outPath, ImageFormat.Png);
    return string.Format("centro {0:0},{1:0} radio {2:0} de {3}x{4}", cx, cy, r, w, h);
  }
}
"@
[Recorte]::Run((Resolve-Path $In).Path, [System.IO.Path]::GetFullPath($Out), $Size)
