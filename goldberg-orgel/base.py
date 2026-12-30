import mido,subprocess,lilypond,re
I='/home/claude/ksnortum/bach-goldberg/includes'
A='/mnt/user-data/attachments/afd4a173-a816-53a4-81b0-8609b12a5a86/'
def load(f):
    out=[]
    for tr in mido.MidiFile(f).tracks:
        t=0;on={}
        for x in tr:
            t+=x.time
            if x.type=='note_on' and x.velocity: on[x.note]=t
            elif x.type in('note_on','note_off') and x.note in on:
                s=on.pop(x.note); out.append((s,x.note))
    out=[(s,n+12 if n<36 else n) for s,n in out]; out.sort(); o=out[0][0]; return [(s-o,n) for s,n in out]
def grid(f,per):
    notes=load(A+f); bars=[]
    for b in range(64):
        g={}
        for s,p in notes:
            k=round(s/240)-b*per
            if 0<=k<per: g.setdefault(k,[]).append(p)
        assert 0 in g
        bars.append([(k,tuple(sorted(g[k]))) for k in sorted(g)])
    return bars,per
THREE=grid('6789b212-vario_pedal_1.mid',6); FOUR=grid('c85c9798-vario_2_pedal.mid',4)
SHARP="c cs d ds e f fs g gs a as b".split()
def pit(p,name):
    return name+("," *(4-p//12) if p<48 else "'"*(p//12-4))
DUR=[(16,'1'),(12,'2.'),(8,'2'),(6,'4.'),(4,'4'),(3,'8.'),(2,'8'),(1,'16')]
def split(l):
    r=[]
    while l:
        v,d=next(x for x in DUR if x[0]<=l); r.append(d); l-=v
    return r
L16={'12/8':24,'3/8':6,'6/8':12,'3/4':12,'12/16':12,'9/8':18,'2/4':8,'4/4':16}
def ground(v,sig,minor):
    bars,per=THREE
    k=2 if v in('03','21') else 1
    slot=L16[sig]//k
    flat=[]
    for i,b in enumerate(bars):
        for p,ps in b: flat.append([i,p,ps])
    out=[[] for _ in range(64)]
    for j,(i,p,ps) in enumerate(flat):
        nxt=flat[j+1][2][-1]%12 if j+1<len(flat) else 7
        names=[]
        for n in ps:
            pc=n%12; nm=SHARP[pc]
            if minor:
                if pc==11: n-=1; nm='bf'
                elif pc==4: n-=1; nm='ef'
                elif pc==6 and nxt!=7: n-=1; nm='f'
            names.append(pit(n,nm))
        pos=p*slot/per
        if pos!=int(pos): pos=int(pos/2+0.5)*2
        pos=int(pos)
        if out[i] and out[i][-1][0]==pos: out[i].pop()
        out[i].append((int(pos),names[0] if len(names)==1 else '<'+' '.join(names)+'>'))
    res=[]
    for b in out:
        s=[]
        for q,(pos,h) in enumerate(b):
            end=b[q+1][0] if q+1<len(b) else slot
            s.append('~ '.join(h+d for d in split(end-pos)))
        res.append(' '.join(s))
    return res,k
def written(v,sig,minor):
    u,k=ground(v,sig,minor)
    J=lambda idx:' '.join(u[i]+(' |' if (n+1)%k==0 else '') for n,i in enumerate(idx))
    if v=='06':
        return '\n'.join(J([s])+' \\repeat volta 2 { %s \\alternative { { %s } { %s } } }'%(J(range(s+1,s+15)),J([s+15,s+16]),J([s+31])) for s in (0,32))
    return '\n'.join('\\repeat volta 2 { %s }'%J(range(s,s+16)) for s in (0,32))
TITLES={'03':"Canone all' Unisono",'06':'Canone alla Seconda','12':'Canone alla Quarta','15':'Canone alla Quinta','21':'Canone alla Settima','24':"Canone all' Ottava",'27':'Canone alla Nona'}
def build(v):
    parts=f'{I}/variation-{v}-bwv-988-parts.ily'; src=open(parts).read()
    sig=re.search(r'\\time (\d+/\d+)',src).group(1); minor='\\key g \\minor' in src
    if v=='26': sig='3/4'
    mark=f'\\tempo "{TITLES[v]}" ' if v in TITLES else ''
    ly=f'''\\version "2.24.0"
\\language "english"
#(set-global-staff-size 15)
\\include "variation-{v}-bwv-988-parts.ily"
ground = {{ \\global \\clef bass
{written(v,sig,minor)} }}
\\paper {{ #(set-paper-size "a4landscape") indent = 16\\mm short-indent = 10\\mm
  top-margin = 12\\mm bottom-margin = 9\\mm left-margin = 14\\mm right-margin = 14\\mm
  print-page-number = ##f
  bookTitleMarkup = \\markup \\fill-line {{ \\fontsize #5 \\fromproperty #'header:title }}
  oddFooterMarkup = \\markup \\fill-line {{ \\fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }}
  evenFooterMarkup = \\oddFooterMarkup }}
\\header {{ title = "Variation No. {int(v)}" tagline = ##f }}
\\score {{ \\keepWithTag layout <<
  \\new PianoStaff \\with {{ instrumentName = "Man." shortInstrumentName = "Man." }} <<
    \\new Staff = "upper" {{ {mark}\\clef treble \\rightHand }}
    \\new Staff = "lower" \\leftHand >>
  \\new Staff \\with {{ instrumentName = "Ped." shortInstrumentName = "Ped." }} \\ground >>
  \\layout {{}} }}
'''
    open(f'G{v}.ly','w').write(ly)
    r=subprocess.run([str(lilypond.executable()),'-I',I,'-o',f'G{v}',f'G{v}.ly'],capture_output=True,text=True)
    bad=[l for l in r.stderr.splitlines() if 'error' in l or 'check failed' in l]
    print(v,sig,minor,r.returncode,bad[:4],flush=True)
    # length check of the pedal part
    open('g.ly','w').write(ly.split('\\paper')[0]+'\\score { \\unfoldRepeats << \\new Staff \\ground >> \\midi {} }')
    subprocess.run([str(lilypond.executable()),'-I',I,'-o','g','g.ly'],capture_output=True,text=True)
