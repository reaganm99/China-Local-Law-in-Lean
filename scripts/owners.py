"""逐项核对同一条文中的参与门槛和同意门槛。"""
import re
from limits import SKIP

TURNOUT = '专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决'
HIGH = '参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意'
HALF = '参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意'
KINDS = {1: '业主参与及过半同意', 2: '业主参与及四分之三同意', 3: '业主参与及分类表决'}
INTRO = '''import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

'''


def select(text):
    s = re.sub(r'[\s\u200b\ufeff]', '', text)
    if len(s)>1400 or not s.endswith('。') or SKIP.search(s) or any(x in s for x in ('/-','-/','http','```','\ufffd')):
        return
    if s.count(TURNOUT)!=1 or max(s.count(HIGH),s.count(HALF))>1:
        return
    start = s.index(TURNOUT)
    mode = int(HALF in s) + 2 * int(HIGH in s)
    votes = [q for q in (HALF,HIGH) if q in s]
    if not mode or any(s.index(q)<start or s[s.index(q)-1] not in '经由' for q in votes):
        return
    end = max(s.index(q)+len(q) for q in votes)
    return [KINDS[mode],s[start:end],[mode]]


def render(tag, kind, vals):
    mode, = vals
    assert kind==KINDS[mode]
    f, th = 'check_'+tag, 'rule_'+tag
    if mode==3:
        result = f'''def {f} := meets
theorem {th} (a v y : Count) (h : {f} true a v y = true) :
    {f} false a v y = true := weaker a v y h
example : {f} false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : {f} true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide'''
        call = f+' true'
    else:
        switch = 'true' if mode==2 else 'false'
        result = f'''def {f} := meets {switch}
theorem {th} (a v y : Count) (h : {f} a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout {switch} a v y h'''
        call = f
    p,q = (5,41) if mode==1 else (6,60)
    return result+f'''
example : {call} ⟨12,120⟩ ⟨8,80⟩ ⟨{p},{q}⟩ = true := by decide
example : {call} ⟨12,120⟩ ⟨8,80⟩ ⟨{p-1},{q}⟩ = false := by decide
example : {call} ⟨12,120⟩ ⟨8,80⟩ ⟨{p},{q-1}⟩ = false := by decide
example : {call} ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : {call} ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide'''
