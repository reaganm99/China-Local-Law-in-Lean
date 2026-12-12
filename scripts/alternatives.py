"""识别明示“下列……之一”的列举式条件，仅核对是否命中该组事由。"""
import re,json
from conditional import SKIP,FILTER
from branches import EXTRA
from index import ORDERED
from catalogues import MARK
from circumstances import HAZARDS
LABELS={'情形':'列举情形择一核对','情况':'列举情形择一核对','行为':'列举行为择一核对','违法行为':'列举行为择一核对',
        '条件':'列举条件择一核对','事迹':'列举事迹择一核对','成绩':'列举事迹择一核对'}
KINDS=set(LABELS.values())
START=re.compile(r'([^；;。:：]{0,101}?)(下列)('+'|'.join(LABELS)+r')之一([^。：:]{0,173})[：:]')
BAD=re.compile(r'除外|另有|不适用|免予|免责|不予追究|但是|前款|除非|从轻|减轻|免于|同时具备|符合全部|均符合|全部符合|同时符合|不具有下列|无下列|没有下列|不具备下列|不符合下列|不存在下列|未有下列|未发生下列|非下列|下列规定|前条|[“”"\\#*<>【】①②③④⑤⑥⑦⑧⑨⑩]|附录|附件|疑似|诊断|诊疗|医学|药|采血|血液|菌|样本|医疗|生物|物种|繁殖|繁育|遗传|疾病|传染|流行病|疫情|疫苗|养殖技术|治安|侦查|警用|刑事侦查|强制隔离|危险|安全防范|安全技术|机场净空|防范设施|检测装置|安防|安检|国防|防空|武装|军事|军人|爆竹|烟花|毒品|管制|枪|防卫|保卫|有毒|武器|应急处置技术|伤害|反恐|穿透|制剂|放射|射击|动物防疫|爆破|故意杀人|实弹')

def listed(q,headEnd):
    marks=list(MARK.finditer(q))
    if not 2<=len(marks)<=15 or marks[0].start()!=headEnd:return
    if [ORDERED.get(m[1]) for m in marks]!=list(range(1,len(marks)+1)):return
    items=[]
    for i,m in enumerate(marks):
        end=marks[i+1].start() if i+1<len(marks) else len(q)
        frag=q[m.end():end]
        if not 3<=len(frag)<=167 or frag[-1] not in ('；;' if i+1<len(marks) else '。'):return
        v=frag[:-1]
        if re.search(r'[。；;:：]|下列|第[一二三四五六七八九十百]+项|前[一二三四五六七八九十]+项|[（(][0-9一二三四五六七八九十]+[)）]',v):return
        items.append(v)
    if len(set(items))!=len(items):return
    if any(t.count(a)!=t.count(b) for t in [q[:headEnd]]+items for a,b in [('（','）'),('《','》'),('(',')')]):return
    return items

def parse(q):
    m=START.match(q)
    if not m or BAD.search(q) or q.count('下列')!=1 or q.count('之一')!=1:return
    lead,word,subject,after=m.groups()
    if not lead.endswith(('有','具有','发生','属于','出现','符合','存在','具备','实施')):return
    if re.search('无|未有|未曾|不曾|未出现|未实施|未发生|未具备|未具有|不得有|不应有|不得实施|不得出现|不属于|禁止|未符合|没有|不予|除非|不曾有|一律不|防止|避免|禁止出现',lead):return
    if not after or not after.startswith(('的','，',',')):return
    items=listed(q,m.end())
    if not items:return
    return LABELS[subject],lead,subject,after,items

def select(text):
    if '下列' not in text or '之一' not in text or '（二）' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,HAZARDS,BAD)):return
    q=x.split('。',1)[0]+'。'
    if x.count(q)!=1 or '（' in x[len(q):] or '下列' in x[len(q):]:return
    data=parse(q)
    if data:
        label,lead,subject,after,items=data
        return [label,q,list(map(len,[lead,subject,after,*items]))]

RESIDUAL=re.compile('^(?:其他|其它|法律、法规[^，。；]{0,36}(?:其他|其它)|法律法规[^，。；]{0,36}(?:其他|其它)|国家规定的其他|有其他|存在其他|实施其他)')
INTRO = '''import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

'''

def render_clause(tag,kind,quote):
    label,lead,subject,after,items=parse(quote)
    assert kind==label
    tail=items[-1] if RESIDUAL.search(items[-1]) else ''
    other=f'some "{tail}"' if tail else 'none'
    tests='.triggered, .pending, .pending' if tail else '.absent, .absent, .absent'
    return f'''def check_{tag} : Rule := ⟨"{lead}", "下列{subject}之一{after}",
    "{items[0]}", "{items[1]}", {json.dumps(items[2:],ensure_ascii=False)}, {other}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .triggered ↔ hit check_{tag} e :=
  hit_iff check_{tag} e
example : tests check_{tag} =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, {tests}] := by rfl'''
