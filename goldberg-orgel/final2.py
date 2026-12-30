from pypdf import PdfReader,PdfWriter
from reportlab.pdfgen import canvas
import io
def f(v):
    if v=='28': return 'G28.pdf'
    return f'p2/T{v}.pdf'
parts=['aria']+[f'{i:02d}' for i in range(1,31)]+['aria']
w=PdfWriter(); starts=[]
for v in parts:
    r=PdfReader(f(v)); starts.append((v,len(w.pages)))
    for p in r.pages: w.add_page(p)
for i,p in enumerate(w.pages):
    W=float(p.mediabox.width);H=float(p.mediabox.height)
    b=io.BytesIO();c=canvas.Canvas(b,pagesize=(W,H));c.setFont('Helvetica',9)
    if (i+1)%2: c.drawRightString(W-30,H-22,str(i+1))
    else: c.drawString(30,H-22,str(i+1))
    c.save();b.seek(0);p.merge_page(PdfReader(b).pages[0])
for v,s in starts: w.add_outline_item('Aria' if v=='aria' else 'Var. '+str(int(v)),s)
out='/mnt/user-data/outputs/Goldberg Aria Variationen Teil 2 Middelschulte Pedal.pdf'
w.write(out);print(len(w.pages),starts[-1])
