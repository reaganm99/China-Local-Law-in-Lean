"""区分履行时间、记载方式、真实性和公开方式，仅核对节选的行为和明示限定。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

QUAL={'及时':'timely','立即':'immediate','定期':'periodic','主动':'proactive','如实':'truthful',
      '书面':'written','公开':'publicly','当场':'onSite','按时':'onTime','每年':'annual',
      '无偿':'free','优先':'priority'}
DUAL={'及时、准确':'accurate','及时、如实':'truthful','及时、完整':'complete',
      '及时、妥善':'proper','及时、全面':'full'}

KINDS={'履行时间限定核对','履行方式限定核对','履行双限定核对'}
RULE=re.compile(r'([^。；：]{1,112}?)(应当|必须)('+'|'.join(sorted([*QUAL,*DUAL],key=len,reverse=True))+r')([^。；：，]{2,88})[，。；]')
BLOCK=re.compile(r'["\\/#*|\x00-\x1f<>]|不得|禁止|下列|没有|未能|违反|拒不|另有|可以不|不应当|责令|追究|并非|不再|可以|机关认为|是否|某项|不予|无需|关于|所应|选择|必要时|该条|否则|其他情形|（[一二三四五六七八九十0-9]+）')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q):return
    context,verb,style,act=m.groups()
    if context.count('，')>5 or re.search('应当|必须|不必|本应|依法应|未按|不按|[其以不未在向中]$',context):return
    if act.startswith(('、','或','和','的','以及','时','性','等','所','年','应','不得','由','不','将下列','与','或者','并')):return
    if act.endswith(('应当','后','条件','前','的','情况的','时','内','之前','以内','期内','的规定','依法','方式','如下','为','完成后','阶段','和','以及','并','采取措施')):return
    if any(x in act for x in ('应当','必须','有关规定的','举行会议前','为基础','必要时','下述','时应','为主','为准','之日起')):return
    if any(part.count(a)!=part.count(b) for part in [context,act] for a,b in [('（','）'),('《','》'),('(',')'),('“','”')]):return
    if style=='公开' and act.startswith(('透明','公平','公正','竞争','招标的','拍卖的','选拔的','征集的','为','和透明','信息的','原则','场所','听证的')):return
    if style=='书面' and act.startswith(('材料','形式','方式','报告的','意见的','说明的')):return
    if style=='每年' and not act.startswith(('组织','公布','制定','安排','开展','向','进行','报告','编制','召开','评估','听取','报送','公示','审议','检查')):return
    kind=('履行双限定核对' if '、' in style else '履行时间限定核对' if style in ('及时','立即','定期','当场','按时','每年') else '履行方式限定核对')
    return kind,context,verb,style,act

def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if re.search(r'[\ue000-\uf8ff]',x) or len(x)>1000 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

'''

def render_clause(tag,kind,quote):
    label,context,verb,style,action=parse(quote)
    assert kind==label
    primary=QUAL[style.split('、')[0]]
    other=DUAL.get(style)
    secondary='(some .'+other+')' if other else 'none'
    dual=('.wrongAdditional, .pending, .bothWrong, .wrongAdditional' if other else
          '.met, .met, .wrongPrimary, .pending')
    probes=', '.join('.met' if style==s else '.pending' for s in ['及时','立即','定期','书面','如实'])
    return f'''def check_{tag} : Rule :=
  ⟨"{context+verb}", "{action}", .{primary}, {secondary}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ fulfilled check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [.met, .wrongPrimary, .pending, {dual},
     .outside, .pending, .missing, .pending,
     {probes}] := by rfl'''
