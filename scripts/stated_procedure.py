"""明示依规、按程序、按权限和分工办理的局部核对。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

TRACKS={'rules':'规定 有关规定 相关规定 规定的要求 规定要求 有关要求 相关要求',
        'division':'职责分工 各自职责 各自的职责 各自职责分工 各自的职责分工 各自分工 分工 职责 工作职责 法定职责 规定的职责',
        'process':'法定程序 有关程序 规定程序 规定的程序 相关程序 程序',
        'power':'法定权限 规定权限 规定的权限 权限 职责权限 各自职责权限 管理权限 审批权限',
        'standard':'规定标准 规定的标准 法定标准 相关标准 有关标准',
        'powerProcess':'规定的权限和程序 法定权限和程序 权限和程序 法定的权限和程序 规定的程序和权限 法定程序和权限 权限、程序'}
CLASS={t:k for k,words in TRACKS.items() for t in words.split()}
KINDS={'明示办理依据核对','明示办理权限和程序核对','可选办理依据核对','可选办理权限和程序核对'}
GRAMMAR=re.compile(r'([^。；：]{1,95}?)(应当|必须|可以)(按照|依照|依据|按)('+'|'.join(sorted(CLASS,key=len,reverse=True))+r')(，?)([^。；：，]{2,110})[。；，]')
STOP=re.compile(r'["\\/#*|\x00-\x1f<>]|不得|未按|未依|违反|禁止|责令|未能|不适用|未取得|没有|不予|另有|下列|无须|不符合|不依|不按|另行规定|否则|视为|本条|从其规定|不要求|除外|之一|例外|追究|刑事|监控|治安|执法检查|公安|强制执行|具体办法|（[一二三四五六七八九十0-9]+）')
WEAK=re.compile(r'^(?:的|和|及|与|以及|或|、|，|权限|职责|程序|标准|条件|分工|部门|范围|期限|时限|方式|时间|要求|数量|方法|标准|比例|权限|规定|办理的|等|内|权限内|予以办理的|有关|相关|之|作出的|分别由|由|确定的|所|应|结合|依法由|不予|不再|按|依照|依据|可以|应当|是|属于|为准)')
def parse(q):
    m=GRAMMAR.fullmatch(q)
    if not m or STOP.search(q):return
    pre,mode,lead,phrase,sep,action=m.groups()
    if pre.endswith(('不','未','不得','是否','不必','是否应','仅在','未能','还不','尚不','认为','又不')):return
    if any(v in pre+action for v in ('可以','必须','应当','情形之一','或由','具体规定','另行制定')):return
    if WEAK.search(action) or pre.count('，')>4 or action.count('，')>2:return
    if any(t.count(a)!=t.count(b) for t in (pre,action) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.search(r'[\x00-\x1f]|及其|的规定|另有|不具备|擅自|以下|之一|但是',action):return
    if action.endswith(('依法','的','之前','时','条件','情况下','或者','为准')):return
    key=CLASS[phrase]
    label=('可选' if mode=='可以' else '明示')+('办理权限和程序核对' if key=='powerProcess' else '办理依据核对')
    return label,pre,mode,lead,phrase,sep,action,key

def select(text):
    if not any(w in text for w in ('按','依照','依据')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if re.search(r'[\ue000-\uf8ff]',x) or len(x)>1000 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        hit=GRAMMAR.match(sentence)
        if not hit:continue
        q=hit[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:-1]))]

INTRO='''import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

'''

def render_clause(tag,kind,quote):
    label,pre,mode,lead,phrase,sep,action,key=parse(quote)
    assert kind==label
    both=key=='powerProcess'
    track='power' if both else key
    elective=mode=='可以'
    not_used='.unused' if elective else '.missing'
    extra='.processIssue, .pending, .bothIssues' if both else '.met, .met, .deviation'
    cases=', '.join('.met' if key==k else '.pending' for k in ['rules','division','process','power','standard'])
    return f'''def check_{tag} : Rule :=
  ⟨"{pre+mode}", {str(elective).lower()}, "{lead+phrase}", "{action}", .{track}, {str(both).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ observed check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [.met, .deviation, .pending, {extra}, .outside, .pending,
     {not_used}, .pending, .pending, .pending,
     {cases}] := by rfl'''
