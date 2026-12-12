"""仅核对地方条文明确引用的要求，各类别分别取证。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
SOURCES={'国家':'national','省':'provincial','本省':'provincial','市':'municipal','本市':'municipal',
         '本自治区':'regional','自治区':'regional','州':'prefecture','本州':'prefecture','自治州':'prefecture',
         '法律':'laws','法规':'regulations','行政法规':'administrative','地方性法规':'localRegulations','规章':'rules'}
PAIRS={}
for a,bb in [('国家','省 本省 市 本市 自治区 本自治区 州 本州 自治州'),('省','市 本市'),('本省','本市'),
             ('法律','法规 行政法规 地方性法规'),('法规','规章'),('行政法规','地方性法规')]:
    for b in bb.split():
        for sep in ['和','、','及','与','以及']:
            PAIRS[a+sep+b]=(a,b)
PAIRS['法律法规']=('法律','法规')
KINDS={'单类引用要求核对','两类引用要求核对'}
SOURCE='('+'|'.join(sorted([*PAIRS,*SOURCES],key=len,reverse=True))+')'
RULE=re.compile(r'([^。；：]{0,116}?)(按照|依照|根据|依据)(有关|相关)?'+SOURCE+r'(的有关规定|的相关规定|有关规定|相关规定|的规定|规定)(，?)([^。；：]{2,122})[。；]')
EXCLUDE=re.compile('适用本|违反|参照|不按|未按|未依|不依|没有按|没有依|应否|下列|免予|不得|禁止|无需|另行|其余|未能|不再|例外|从其|未履行|不予|未取得|拒不|可以不|不必|前条|前述|上述|按其|本条|不符合|除非|无须|依法追究|依法查处|凡未|追究|不适用|但|[;:!?]|保密|刑事|罪|行政处罚|从轻|减轻')
BAD_END=re.compile(r'^[的、，所和或及与等将须者也了是]$|^的|^，|^、|^和|^或者|^以及|^外|^除|^应当由|^按|^之|^为准|^另|^由.+?规定|^以上|^以外|^范围内|^程序|^条件|^权限|^时间|^标准|^期限|^时限|^要求|^比例|^进行处罚|^给予处罚|^情形|^内容|^方式|^数量|^或者|^条件下|^而|^需要|^属于|^本条|^报.+?的，|的，|规定的|未按照|不按照|不依照|不根据|，由.*处理')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or EXCLUDE.search(q):return
    pre,lead,modifier,src,word,comma,task=m.groups('')
    if re.search('[（(][一二三四五六七八九十0-9]+[）)]',q) or BAD_END.search(task) or pre.endswith(('不','未','没有','未能','无需','无须','应该不','为','如','或','、')):return
    if re.search('根据|按照|依据|依照',pre) or (not pre and not comma and not re.search('执行|办理|实施|进行|给予|组织|落实|确定|实行|开展|支付',task)):return
    if task.count('，')>2 or pre.count('，')>3 or q.count('规定')>2:return
    if re.search('(^|，)(一律|尚未|尚不|不再|未能|视为|除|但是)|不应当|另有|尚未|未办理|已按照',q):return
    if modifier and (src.startswith('国家') or '相关' in word or '有关' in word):return
    if any(t.count(a)!=t.count(b) for t in (pre,task) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return ('两类引用要求核对' if src in PAIRS else '单类引用要求核对'),pre,lead,modifier,src,word,comma,task

def select(text):
    if '规定' not in text or not any(w in text for w in ['按照','依照','根据','依据']):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

'''

def render_clause(tag,kind,quote):
    label,ctx,lead,modifier,src,word,comma,task=parse(quote)
    assert label==kind
    first,*more=PAIRS.get(src,(src,))
    other='(some .'+SOURCES[more[0]]+')' if more else 'none'
    right='.discrepancy, .pending' if more else '.conforms, .conforms'
    missing='.pending, .pending' if more else '.conforms, .conforms'
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", "{lead+modifier+src+word}", .{SOURCES[first]}, {other}, "{task}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .conforms ↔ aligned check_{tag} e :=
  aligned_iff check_{tag} e
example : tests check_{tag} =
    [.conforms, .discrepancy, .pending, {right}, .discrepancy, .pending, .pending,
     {missing}, .outside, .differentAction, .needsReview, .pending] := by rfl'''
