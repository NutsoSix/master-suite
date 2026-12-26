Add-Type -AssemblyName System.Drawing
$here = $PSScriptRoot
function C($h){ [Drawing.ColorTranslator]::FromHtml($h) }
$cols = '#FF6B5E','#FFB000','#3DDC84','#35C4E8','#7B9BFF','#C58BFF'
foreach ($s in 1,2,3) {
  # side panel, 164 x 314
  $b = New-Object Drawing.Bitmap (164*$s),(314*$s); $g=[Drawing.Graphics]::FromImage($b)
  $g.SmoothingMode='AntiAlias'; $g.TextRenderingHint='AntiAlias'; $g.ScaleTransform($s,$s)
  $r = New-Object Drawing.Rectangle 0,0,164,314
  $g.FillRectangle((New-Object Drawing.Drawing2D.LinearGradientBrush $r,(C '#222838'),(C '#0C0E13'),70),$r)
  function T($t,$sz,$st,$c,$x,$y){ $f=New-Object Drawing.Font 'Segoe UI',$sz,$st,([Drawing.GraphicsUnit]::Pixel); $g.DrawString($t,$f,(New-Object Drawing.SolidBrush (C $c)),$x,$y) }
  T 'NUTSOSIX' 23 'Bold' '#FFFFFF' 9 14
  T 'MASTER SUITE' 14 'Bold' '#FFB000' 11 42
  $names='SYNERGY','AETHER NAM','FMX STEMDRIVE','CONSOLE','RETURN','MULTI-OUT'
  for($i=0;$i -lt 6;$i++){ $y=88+$i*30
    $p=New-Object Drawing.Pen (C $cols[$i]),3; $p.StartCap='Round';$p.EndCap='Round'
    $g.DrawBezier($p,0,160,16,160,10,($y+8),30,($y+8))
    $g.FillEllipse((New-Object Drawing.SolidBrush (C $cols[$i])),28,($y+4),8,8)
    T $names[$i] 12 'Bold' '#D6DBE6' 42 $y }
  T 'VST3 + STANDALONE' 10 'Regular' '#8E96A8' 12 288
  $b.Save("$here\side@${s}x.png"); $g.Dispose(); $b.Dispose()
  # corner tile, 58 x 58
  $b = New-Object Drawing.Bitmap (58*$s),(58*$s); $g=[Drawing.Graphics]::FromImage($b)
  $g.SmoothingMode='AntiAlias'; $g.ScaleTransform($s,$s); $g.Clear((C '#14161A'))
  for($i=0;$i -lt 6;$i++){ $h=(16,30,42,36,24,12)[$i]; $p=New-Object Drawing.Pen (C $cols[$i]),5; $p.StartCap='Round';$p.EndCap='Round'; $x=9+$i*8; $g.DrawLine($p,$x,(29-$h/2),$x,(29+$h/2)) }
  $b.Save("$here\small@${s}x.png"); $g.Dispose(); $b.Dispose()
}
# icon: one 256 px PNG image in an .ico
$b=New-Object Drawing.Bitmap 256,256; $g=[Drawing.Graphics]::FromImage($b); $g.SmoothingMode='AntiAlias'; $g.Clear((C '#14161A'))
for($i=0;$i -lt 6;$i++){ $h=(70,130,186,160,106,54)[$i]; $p=New-Object Drawing.Pen (C $cols[$i]),22; $p.StartCap='Round';$p.EndCap='Round'; $x=38+$i*36; $g.DrawLine($p,$x,(128-$h/2),$x,(128+$h/2)) }
$sizes=16,32,48,256; $imgs=foreach($z in $sizes){ $m=New-Object IO.MemoryStream; $t=New-Object Drawing.Bitmap $b,$z,$z; $t.Save($m,[Drawing.Imaging.ImageFormat]::Png); ,$m.ToArray() }
$w=New-Object IO.BinaryWriter ([IO.File]::Create("$here\icon.ico")); $w.Write([uint16]0);$w.Write([uint16]1);$w.Write([uint16]$sizes.Count); $o=6+16*$sizes.Count
for($i=0;$i -lt $sizes.Count;$i++){ $d=[byte]($sizes[$i]%256); $w.Write($d);$w.Write($d);$w.Write([uint16]0);$w.Write([uint16]1);$w.Write([uint16]32);$w.Write([uint32]$imgs[$i].Length);$w.Write([uint32]$o);$o+=$imgs[$i].Length }
foreach($m in $imgs){$w.Write([byte[]]$m)}; $w.Close()
