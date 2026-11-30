# Quita el fondo blanco del Robux: el de fuera y el del hueco del centro. Solo el blanco CONECTADO con los bordes de la
# imagen o con el centro (relleno por inundación), así los brillos blancos del oro no se vuelven transparentes.
# Uso: .\quitar_blanco.ps1 -In "robux.png" -Out "robux_sin.png"
param([string]$In, [string]$Out)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @"
using System; using System.Collections.Generic; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class SinBlanco {
  public static void Run(string inPath, string outPath) {
    var src = new Bitmap(inPath); int w = src.Width, h = src.Height;
    var bmp = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    using (var g = Graphics.FromImage(bmp)) g.DrawImage(src, 0, 0, w, h);
    src.Dispose();
    var d = bmp.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    var px = new byte[d.Stride * h]; Marshal.Copy(d.Scan0, px, 0, px.Length);
    Func<int, int, int> white = (x, y) => { int i = y * d.Stride + x * 4; return Math.Min(px[i + 2], Math.Min(px[i + 1], px[i])); };
    var bg = new bool[w * h];
    var q = new Queue<int>();
    int[] seeds = { 0, w - 1, (h - 1) * w, h * w - 1, (h / 2) * w + w / 2 };
    foreach (int s in seeds) { if (!bg[s] && (px[(s / w) * d.Stride + (s % w) * 4 + 3] == 0 || white(s % w, s / w) > 200)) { bg[s] = true; q.Enqueue(s); } }
    while (q.Count > 0) {
      int s = q.Dequeue(); int x = s % w, y = s / w;
      int[] nx = { x - 1, x + 1, x, x }, ny = { y, y, y - 1, y + 1 };
      for (int k = 0; k < 4; k++) {
        if (nx[k] < 0 || ny[k] < 0 || nx[k] >= w || ny[k] >= h) continue;
        int n = ny[k] * w + nx[k];
        if (bg[n]) continue;
        int i = ny[k] * d.Stride + nx[k] * 4;
        if (px[i + 3] == 0 || white(nx[k], ny[k]) > 200) { bg[n] = true; q.Enqueue(n); }
      }
    }
    // background pixels: transparent; their neighbours fade with how white they are (soft edge)
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) {
      int i = y * d.Stride + x * 4;
      if (bg[y * w + x]) { px[i + 3] = 0; continue; }
      bool edge = (x > 0 && bg[y * w + x - 1]) || (x < w - 1 && bg[y * w + x + 1]) || (y > 0 && bg[(y - 1) * w + x]) || (y < h - 1 && bg[(y + 1) * w + x]);
      if (edge) { double a = Math.Max(0.35, Math.Min(1, (230 - white(x, y)) / 60.0)); px[i + 3] = (byte)(px[i + 3] * a); }
    }
    Marshal.Copy(px, 0, d.Scan0, px.Length); bmp.UnlockBits(d);
    bmp.Save(outPath, ImageFormat.Png);
  }
}
"@
[SinBlanco]::Run((Resolve-Path $In).Path, [System.IO.Path]::GetFullPath($Out))
