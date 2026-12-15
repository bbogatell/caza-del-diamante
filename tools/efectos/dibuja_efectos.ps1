param([string]$Out = "$PSScriptRoot\png")
# Dibuja (por código, en blanco, para teñirlas en Roblox) las imágenes de las auras de los bichos: ver ReplicatedStorage.CreatureAura.
New-Item -ItemType Directory -Force $Out | Out-Null
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class Fx {
  // pixel function: x,y in -1..1 (y up) -> {lum, alpha}
  public delegate double[] Px(double x, double y, int frame);
  static double C(double v){ return v<0?0:v>1?1:v; }
  static double S(double a,double b,double v){ double t=C((v-a)/(b-a)); return t*t*(3-2*t); }
  static double H(int x,int y,int s){ unchecked{ uint h=(uint)(x*374761393+y*668265263+s*974634777); h=(h^(h>>13))*1274126177; h^=h>>16; return (h&0xffffff)/(double)0xffffff; } }
  static double N(double x,double y,int s){ int ix=(int)Math.Floor(x),iy=(int)Math.Floor(y); double fx=x-ix,fy=y-iy; fx=fx*fx*(3-2*fx); fy=fy*fy*(3-2*fy);
    double a=H(ix,iy,s),b=H(ix+1,iy,s),c=H(ix,iy+1,s),d=H(ix+1,iy+1,s); return (a+(b-a)*fx)+((c+(d-c)*fx)-(a+(b-a)*fx))*fy; }
  static double F(double x,double y,int s){ return N(x,y,s)*.55+N(x*2.1,y*2.1,s+7)*.3+N(x*4.3,y*4.3,s+13)*.15; }
  static double Seg(double x,double y,double ax,double ay,double bx,double by){ double dx=bx-ax,dy=by-ay; double t=C(((x-ax)*dx+(y-ay)*dy)/(dx*dx+dy*dy)); double ex=x-ax-dx*t,ey=y-ay-dy*t; return Math.Sqrt(ex*ex+ey*ey); }
  public static void Draw(string path,int size,int grid,int ss,Px f){
    int cell=size/grid; byte[] buf=new byte[size*size*4];
    System.Threading.Tasks.Parallel.For(0,size,py=>{ for(int px=0;px<size;px++){ int gx=px/cell,gy=py/cell; int fr=gy*grid+gx; double L=0,A=0;
      for(int j=0;j<ss;j++)for(int i=0;i<ss;i++){ double x=((px%cell)+(i+.5)/ss)/cell*2-1,y=1-((py%cell)+(j+.5)/ss)/cell*2; double[] r=f(x,y,fr); double a=C(r[1]); L+=C(r[0])*a; A+=a; }
      double al=A/(ss*ss); byte l=(byte)(A>0?255*L/A:255); int o=(py*size+px)*4; buf[o]=l;buf[o+1]=l;buf[o+2]=l;buf[o+3]=(byte)(255*al+.5); } });
    using(var b=new Bitmap(size,size,PixelFormat.Format32bppArgb)){ var d=b.LockBits(new Rectangle(0,0,size,size),ImageLockMode.WriteOnly,PixelFormat.Format32bppArgb); Marshal.Copy(buf,0,d.Scan0,buf.Length); b.UnlockBits(d); b.Save(path,ImageFormat.Png); } }
  public static void All(string o){ o+="\\";
    // soft glow
    Draw(o+"glow.png",256,1,1,(x,y,f)=>{ double r=Math.Sqrt(x*x+y*y); double a=Math.Pow(C(1-r),2.2); return new[]{1,a}; });
    // light rays
    Draw(o+"rays.png",512,1,2,(x,y,f)=>{ double r=Math.Sqrt(x*x+y*y),t=Math.Atan2(y,x); double k=.5+.5*Math.Cos(t*12); double k2=.5+.5*Math.Cos(t*7+1); double a=(Math.Pow(k,3)*.8+Math.Pow(k2,5)*.5)*Math.Pow(C(1-r),1.1)*S(.05,.3,r)+Math.Pow(C(1-r*1.6),2)*.6; return new[]{1,a}; });
    // magic circle for the ground: rings, 12 ticks, two triangles and 6 small orbs
    Draw(o+"rune.png",1024,1,2,(x,y,f)=>{ double r=Math.Sqrt(x*x+y*y),t=Math.Atan2(y,x); double a=0; Func<double,double,double> L=(d,w)=>1-S(w*.6,w*1.4,Math.Abs(d));
      a=Math.Max(a,L(r-.95,.018)); a=Math.Max(a,L(r-.80,.012)); a=Math.Max(a,L(r-.46,.012));
      double q=Math.PI*2/36; double m=Math.Abs(((t+Math.PI*4)%q)-q/2)*r; if(r>.83&&r<.92) a=Math.Max(a,1-S(.010,.018,m));
      for(int k=0;k<6;k++){ double a0=k*Math.PI/3+Math.PI/2,a1=a0+Math.PI*2/3; a=Math.Max(a,1-S(.008,.016,Seg(x,y,.80*Math.Cos(a0),.80*Math.Sin(a0),.80*Math.Cos(a1),.80*Math.Sin(a1))));
        double cx=.63*Math.Cos(a0+Math.PI/6),cy=.63*Math.Sin(a0+Math.PI/6),dd=Math.Sqrt((x-cx)*(x-cx)+(y-cy)*(y-cy)); a=Math.Max(a,L(dd-.07,.011)); a=Math.Max(a,1-S(.02,.035,dd)); }
      double halo=Math.Exp(-Math.Pow((r-.88)/.07,2))*.25+Math.Exp(-Math.Pow(r/.45,2))*.16; return new[]{1,Math.Max(a,halo)*S(1,.97,r)}; });
    // shock ring
    Draw(o+"ring.png",512,1,1,(x,y,f)=>{ double r=Math.Sqrt(x*x+y*y); double a=r<.86?Math.Pow(C(r/.86),7)*.75:S(.95,.86,r); return new[]{1,a}; });
    // comet that flies in a circle (flat disc, spins): two heads with a tail that fades
    Draw(o+"comet.png",1024,1,2,(x,y,f)=>{ double r=Math.Sqrt(x*x+y*y),t=Math.Atan2(y,x); double u=((t/(Math.PI*2))+2)%1; double best=0; for(int k=0;k<2;k++){ double v=(u+k*.5)%1; double tail=v<.42?Math.Pow(v/.42,1.6):0; double w=.006+.030*tail; double R=.86+(k==0?0:-.07); double d=Math.Abs(r-R); double a=tail*(1-S(w*.6,w*1.25,d))+tail*Math.Exp(-Math.Pow(d/(w*3),2))*.3; double ha=.42*Math.PI*2-k*Math.PI; double hx=R*Math.Cos(ha),hy=R*Math.Sin(ha); double hd=Math.Sqrt((x-hx)*(x-hx)+(y-hy)*(y-hy)); a=Math.Max(a,1-S(.032,.045,hd)); a=Math.Max(a,Math.Exp(-hd*hd/.006)*.6); best=Math.Max(best,a); } return new[]{1,best*S(1,.97,r)}; });
    // galaxy
    Draw(o+"galaxy.png",1024,1,1,(x,y,f)=>{ double r=Math.Sqrt(x*x+y*y),t=Math.Atan2(y,x); double arm=.5+.5*Math.Cos(2*t-Math.Log(r+.04)*5.2); double n=F(x*5+9,y*5+9,3); double a=(Math.Pow(arm,2.2)*(.45+.9*n)*Math.Pow(C(1-r),.9)+Math.Exp(-r*r*28)); double st=H((int)((x+1)*170),(int)((y+1)*170),5); if(st>.992&&r<.93) a=Math.Max(a,.9*(1-r*.5)); return new[]{1,a*S(1,.9,r)}; });
    // flame, 16 looping frames
    Draw(o+"flame.png",1024,4,1,(x,y,f)=>{ double p=f/16.0; double up=(y+1)/2; Func<double,double> nz=o2=>{ double v=p+o2; return F(x*2.2+3,y*1.7-v*4+20,1); }; double w=nz(0)*(1-p)+nz(-1)*p;
      double bx=x+(w-.5)*.9*up; double half=.62*Math.Pow(C(1-up),.62)*S(0,.16,up+.03)+.02; double d=half-Math.Abs(bx); double body=d+(w-.5)*.35*up; double a=S(0,.07,body)*S(.99,.86,up); double core=S(.1,.34,body-up*.12); return new[]{.62+.38*core,a*(.72+.28*core)}; });
    // gas / smoke puff, 16 frames (is born, swells, breaks up)
    Draw(o+"smoke.png",1024,4,1,(x,y,f)=>{ double p=f/15.0; double R=.42+.45*Math.Sqrt(p); double n=F(x*2.6+5,y*2.6+5-p*.8,11); double r=Math.Sqrt(x*x+y*y); double d=R-r+(n-.5)*.55; double a=S(0,.3,d)*S(.0+p*.62,.35+p*.62,n+.28); a*=S(.98,.85,r); double l=.62+.38*C(.5+y*.35+(n-.5)*1.3); return new[]{l,a*(1-p*p*.85)*.85}; });
    // lightning, 16 different bolts
    Draw(o+"bolt.png",1024,4,2,(x,y,f)=>{ double a=0; double px=0,py=1; double d=9; for(int k=1;k<=7;k++){ double ny=1-2*k/7.0,nx=k==7?0:(H(k,f,21)-.5)*.75; d=Math.Min(d,Seg(x,y,px,py,nx,ny)); if(H(k,f,33)>.62) d=Math.Min(d,Seg(x,y,nx,ny,nx+(H(k,f,44)-.5)*1.1,ny-.3)+.012); px=nx;py=ny; } a=Math.Max(1-S(.018,.04,d),Math.Exp(-d*13)*.55); double r=Math.Max(Math.Abs(x),Math.Abs(y)); return new[]{1,a*S(1,.93,Math.Abs(x))}; });
    // 4x4 sheet of little symbols: 0 star4, 1 drop, 2 bubble, 3 snowflake, 4 leaf, 5 skull, 6 note, 7 gear, 8 shard, 9 heart, 10 eye, 11 pebble, 12 crown, 13 feather, 14 petal, 15 star5
    for(int i=0;i<16;i++){ int id=i; Draw(o+"s"+i+".png",128,1,4,(x,y,f)=>Sym(x*1.08,y*1.08,id)); }
    // beam of light with streaks (tiles along its length = X)
    Draw(o+"beam.png",256,1,1,(x,y,f)=>{ double u=(x+1)*Math.PI; double n=.5+.25*Math.Sin(u*2+y*9)+.25*Math.Sin(u*3-y*13+1); double a=Math.Pow(C(1-Math.Abs(y)),1.5)*(.45+.55*n)+Math.Pow(C(1-Math.Abs(y)*3),2)*.5; return new[]{1,a}; });
    // ribbon of energy (tiles in X): wavy core with dashes
    Draw(o+"ribbon.png",256,1,2,(x,y,f)=>{ double u=(x+1)*Math.PI; double w=Math.Sin(u)*.28; double a=Math.Exp(-Math.Pow((y-w)/.13,2))+Math.Exp(-Math.Pow((y+w)/.07,2))*.6+Math.Exp(-y*y*6)*.22; return new[]{1,a*S(1,.8,Math.Abs(y))}; });
  }
  static double[] Sym(double x,double y,int id){ double r=Math.Sqrt(x*x+y*y),t=Math.Atan2(y,x); double a=0,l=1; Func<double,double> E=d=>1-S(-.02,.02,d);
    switch(id){
      case 0: { double d=Math.Sqrt(Math.Abs(x))+Math.Sqrt(Math.Abs(y)); a=Math.Max(S(1.0,.9,d),Math.Pow(C(1-r*1.5),2)*.7); break; }
      case 1: { double yy=y+.25; double d=yy<.0?Math.Sqrt(x*x+yy*yy)-.55:Math.Abs(x)-.55*Math.Pow(C(1-yy/1.15),1.15); a=E(d); l=.72+.28*S(.2,.1,Math.Sqrt((x+.2)*(x+.2)+(y+.3)*(y+.3)))+.1*y; break; }
      case 2: { double rim=1-S(.05,.1,Math.Abs(r-.82)); a=Math.Max(rim*.95,r<.82?.16+.35*Math.Pow(r/.82,5):0); double h=Math.Sqrt((x+.35)*(x+.35)*1.6+(y-.4)*(y-.4)); a=Math.Max(a,S(.2,.13,h)); break; }
      case 3: { double d=9; for(int k=0;k<6;k++){ double q=k*Math.PI/3,c=Math.Cos(q),s=Math.Sin(q),u=x*c+y*s,v=-x*s+y*c; d=Math.Min(d,Seg(u,v,0,0,.88,0)); d=Math.Min(d,Seg(u,v,.5,0,.72,.22)); d=Math.Min(d,Seg(u,v,.5,0,.72,-.22)); } a=1-S(.05,.085,d); break; }
      case 4: { double w=.42*Math.Pow(C(1-Math.Pow(y/.9,2)),.8); double d=Math.Abs(x)-w; a=E(d); l=Math.Abs(x)<.045?.6:(.82+.18*(x>0?1:0)); break; }
      case 5: { double d=Math.Min(Math.Sqrt(x*x+(y-.18)*(y-.18))-.68,Math.Max(Math.Abs(x)-.4,Math.Abs(y+.5)-.3)); a=E(d); double e=Math.Sqrt((Math.Abs(x)-.28)*(Math.Abs(x)-.28)+(y-.08)*(y-.08)); if(e<.19) l=.12; if(Math.Abs(x)<.09&&y<-.14&&y>-.3) l=.2; if(y<-.48&&Math.Abs(Math.Abs(x)-.13)<.035) l=.2; break; }
      case 6: { double d=Math.Min(Math.Sqrt((x+.38)*(x+.38)+(y+.6)*(y+.6)*1.7)-.28,Math.Sqrt((x-.42)*(x-.42)+(y+.48)*(y+.48)*1.7)-.28); d=Math.Min(d,Seg(x,y,-.15,-.55,-.15,.6)-.06); d=Math.Min(d,Seg(x,y,.65,-.43,.65,.74)-.06); d=Math.Min(d,Seg(x,y,-.15,.6,.65,.74)-.14); a=E(d); break; }
      case 7: { double g=.66+.16*S(-.25,.25,Math.Cos(t*8)); a=E(r-g)*S(.25,.3,r); l=r<.48?.75:1; break; }
      case 8: { double d=Math.Abs(x)*1.9+Math.Abs(y-.05)-.9; a=E(d); l=x<-.12?1:(x<.14?.8:.6); if(y<-.2&&x>-.1) l*=.9; break; }
      case 9: { double xx=Math.Abs(x); double d=Math.Sqrt((xx-.40)*(xx-.40)+(y-.30)*(y-.30))-.46; double k=C((y+.88)/1.02); if(y<.14) d=Math.Min(d,xx-.83*Math.Pow(k,.8)); else if(y<.4) d=Math.Min(d,xx-.4); if(y<-.86) d=1; a=E(d); l=.8+.2*S(.22,.1,Math.Sqrt((x+.42)*(x+.42)+(y-.4)*(y-.4)))+.1*y; break; }
      case 10: { double w=.55*Math.Pow(C(1-x*x/.85),.9); a=E(Math.Abs(y)-w); l=r<.16?.05:(r<.36?.62:1); if(Math.Sqrt((x+.1)*(x+.1)+(y-.13)*(y-.13))<.07) l=1; break; }
      case 11: { double d=Math.Max(Math.Max(Math.Abs(x)-.62,Math.Abs(y)-.5),(Math.Abs(x)+Math.Abs(y))-.85); a=E(d); l=y>.12?1:(x<.1?.8:.62); break; }
      case 12: { double top=-.05+.6*Math.Abs(((x+3*.6667+.3333)%.6667)/.3333-1); double d=Math.Max(Math.Abs(x)-.82,Math.Max(-.6-y,y-top)); a=E(d); for(int k=-1;k<=1;k++) a=Math.Max(a,E(Math.Sqrt((x-k*.6667)*(x-k*.6667)+(y-.66)*(y-.66))-.12)); if(y<-.36) l=.8; break; }
      case 13: { double xx=x-.16*y*y; double w=.3*Math.Pow(C((y+.75)/.5),.7)*Math.Pow(C((.95-y)/.9),.6); a=Math.Max(E(Math.Abs(xx)-w),1-S(.025,.05,Seg(xx,y,0,-.95,0,.8))); l=Math.Abs(xx)<.035?.7:.95; if(Math.Sin((y+Math.Abs(xx))*22)>.9) l=.75; break; }
      case 14: { double w=.6*Math.Sqrt(C((y+.85)/1.2))*(y>.35?Math.Sqrt(C(1-Math.Pow((y-.35)/.5,2))):1); double notch=y>.45?S(.0,.16,Math.Abs(x)-(y-.5)*.35):1; a=E(Math.Abs(x)-w)*notch; l=.78+.22*C(y+.4); break; }
      case 15: { double q=Math.PI*2/5; double u=((t-Math.PI/2+Math.PI*6)%q)-q/2; u=Math.Abs(Math.Abs(u)-q/2); double R=.9*Math.Cos(Math.PI/5*1.9)/Math.Cos(Math.PI/5*1.9-u*1.0); double k=u/(q/2); R=1/((1-k)/.9+k/.42); a=E(r-R); l=.85+.15*C(y+.5); break; }
    } if((id==1&&y>.9)||(id==4&&Math.Abs(y)>.87)||(id==10&&Math.Abs(x)>.9)||(id==13&&y>.93)||(id==14&&y<-.83)) a=0; return new[]{l,a}; }
}
'@
[Fx]::All((Resolve-Path $Out).Path)
# contact sheet to look at them
$files = Get-ChildItem $Out -Filter *.png | Where-Object Name -ne '_hoja.png' | Sort-Object Name
$sheet = New-Object Drawing.Bitmap 1280, 1024; $gr = [Drawing.Graphics]::FromImage($sheet); $gr.Clear([Drawing.Color]::FromArgb(40, 60, 90)); $i = 0
foreach ($f in $files) { $im = [Drawing.Image]::FromFile($f.FullName); $gr.DrawImage($im, ($i % 5) * 256 + 4, [math]::Floor($i / 5) * 200 + 4, 190, 190); $gr.DrawString($f.BaseName, (New-Object Drawing.Font 'Arial', 11), [Drawing.Brushes]::Yellow, ($i % 5) * 256 + 4, [math]::Floor($i / 5) * 200 + 4); $im.Dispose(); $i++ }
$sheet.Save("$Out\_hoja.png"); $gr.Dispose(); $sheet.Dispose(); "$i imagenes"
