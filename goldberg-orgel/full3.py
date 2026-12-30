import sys,os
from base import *
L16['2/2']=16
def prep(minor):
    bars,per=THREE
    flat=[]
    for i,b in enumerate(bars):
        for p,ps in b: flat.append([i,p,ps])
    slots=[[] for _ in range(64)]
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
        slots[i].append((p,names[0] if len(names)==1 else '<'+' '.join(names)+'>'))
    return slots,per
def make_render(minor):
    slots,per=prep(minor)
    def R(i,length,drop=0):
        eff=length-drop; out=[]
        for p,h in slots[i]:
            pos=p*length/per
            if pos!=int(pos): pos=int(pos/2+0.5)*2
            pos=int(pos)
            if pos>=eff: continue
            if out and out[-1][0]==pos: out.pop()
            out.append((pos,h))
        s=[]
        for q,(pos,h) in enumerate(out):
            end=out[q+1][0] if q+1<len(out) else eff
            s.append('~ '.join(h+d for d in split(end-pos)))
        return ' '.join(s)
    return R
def written(v,sig,minor):
    R=make_render(minor)
    k=2 if v in('03','21','09','30') else 1
    slot=L16[sig]//k
    def rest(L): return ' '.join('r'+d for d in split(L))
    def bars(idx,length=None,lastdrop=0,rf=False):
        l=length or slot; o=[]
        for n,i in enumerate(idx):
            d=lastdrop if n==len(idx)-1 else 0
            if rf and n<k:
                if n==0: o.append(rest(l*k)+' |')
                continue
            o.append(R(i,l,d)+(' |' if (n+1)%k==0 else ''))
        return ' '.join(o)
    RE=lambda L: rest(L)+' |'
    if v=='06':
        return '\n'.join(bars([s])+' \\repeat volta 2 { %s \\alternative { { %s } { %s } } }'%(bars(range(s+1,s+15)),bars([s+15,s+16]),RE(slot)) for s in (0,32))
    if v in('02','04','25'):
        return '\n'.join('\\repeat volta 2 { %s \\alternative { { %s } { %s } } }'%(bars(range(s,s+15)),bars([s+15]),RE(slot)) for s in (0,32))
    if v=='16':
        a='\\repeat volta 2 { %s \\alternative { { %s } { \\time 3/8 %s } } }'%(bars(range(0,15),16),bars([15],16),RE(6))
        b='\\repeat volta 2 { %s \\alternative { { %s } { \\time 2/2 %s %s } } }'%(bars(range(32,62),6),bars([62,63],6),RE(16),'')
        return a+'\n'+b
    if v=='30':
        return '\n'.join('\\repeat volta 2 { \\partial 8 r8 | %s }'%bars(range(s,s+16),None,2).rstrip(' |') for s in (0,32))
    return '\n'.join('\\repeat volta 2 { %s }'%bars(range(s,s+16)) for s in (0,32))
TITLES={'03':"Canone all' Unisono",'06':'Canone alla Seconda','09':'Canone alla Terza','12':'Canone alla Quarta','15':'Canone alla Quinta','18':'Canone alla Sesta','21':'Canone alla Settima','24':"Canone all' Ottava",'27':'Canone alla Nona'}
def build(v):
    pf='aria-bwv-988-parts.ily' if v=='aria' else f'variation-{v}-bwv-988-parts.ily'
    parts=f'{I}/{pf}'; src=open(parts).read()
    sig=re.search(r'\\time (\d+/\d+)',src).group(1); minor='\\key g \\minor' in src
    if v=='26': sig='3/4'
    mark=f'\\tempo "{TITLES[v]}" ' if v in TITLES else ''
    ly=f'''\\version "2.24.0"
\\language "english"
#(set-global-staff-size 15)
\\include "{pf}"
ground = {{ \\global \\clef bass
{written(v,sig,minor)} }}
\\paper {{ #(set-paper-size "a4landscape") indent = 16\\mm short-indent = 10\\mm
  top-margin = 12\\mm bottom-margin = 9\\mm left-margin = 14\\mm right-margin = 14\\mm
  print-page-number = ##f
  bookTitleMarkup = \\markup \\fill-line {{ \\fontsize #5 \\fromproperty #'header:title }}
  oddFooterMarkup = \\markup \\fill-line {{ \\fontsize #-3 "Notensatz: K. Snortum, CC BY-SA 4.0 · Pedalstimme: Christoph Keil" }}
  evenFooterMarkup = \\oddFooterMarkup }}
\\header {{ title = "{'Aria' if v=='aria' else 'Variation No. '+str(int(v))}" tagline = ##f }}
\\score {{ \\keepWithTag layout <<
  \\new PianoStaff \\with {{ instrumentName = "Man." shortInstrumentName = "Man." }} <<
    \\new Staff = "upper" {{ {mark}\\clef treble \\rightHand }}
    \\new Staff = "lower" \\leftHand >>
  \\new Staff \\with {{ instrumentName = "Ped." shortInstrumentName = "Ped." }} \\ground >>
  \\layout {{}} }}
'''
    open(f'G{v}.ly','w').write(ly)
    r=subprocess.run([str(lilypond.executable()),'-I',I,'-o',f'G{v}',f'G{v}.ly'],capture_output=True,text=True)
    bad=[l for l in r.stderr.splitlines() if 'error' in l or 'check failed' in l or 'arning' in l]
    print(v,sig,minor,r.returncode,bad[:5],flush=True)
    open('g.ly','w').write(ly.split('\\paper')[0]+'\\score { \\unfoldRepeats << \\new Staff \\ground >> \\midi {} }')
    subprocess.run([str(lilypond.executable()),'-I',I,'-o','g','g.ly'],capture_output=True,text=True)
    m=mido.MidiFile('g.midi'); print('  ped',sum(x.time for x in m.tracks[-1])/m.ticks_per_beat)
for v in sys.argv[1:]: build(v)
