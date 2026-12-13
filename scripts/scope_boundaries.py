"""条内地域或机关和事项共同限定的适用范围。仅匹配直接适用的正面分支。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
LABEL={'area':'地域边界与适用事项比对','actor':'机关边界与适用事项比对'}
KINDS=set(LABEL.values())
DOC=r'本(?:条例|办法|实施办法|规定|规则|细则|实施细则|决定|自治条例|单行条例)'
FRONT=re.compile('('+DOC+'适用于)([^。；:：]{6,200})。')
BACK=re.compile('([^。；:：]{6,200}?)(，?(?:均)?适用'+DOC+')。')
AREA=re.compile(r'(?:(?:凡在|在|凡属|凡)?(?:本省|本市|本县|本区|本州|本自治州|本自治区|本|省|市|自治州|自治区)(?:行政区域|行政区划|辖区|规划区|城市规划区|市区|城区|市辖区|城市建成区|中心城区|城市化地区|城镇规划区|建成区|城市市区|城镇建成区|中心城市规划区)(?:范围)?内)(?:的|，)?')
ACTOR=re.compile(r'(?:本市|本省|本州|本自治州|本自治区|市|省|自治州|州|自治区|县|本县|本区|区|本市各级|本省各级|本市市、县（区）两级|本省县级以上各级|本市县级以上|本省县级以上)?(?:人民代表大会(?:及其常务委员会|及其常委会|和其常务委员会|常务委员会|及市人民代表大会常务委员会|及其各专门委员会)?|人民政府及其有关部门|人民政府|地方各级人民代表大会及其常务委员会)(?:所|依法|的)?(?=制定|修改|废止|立法|审查|审议|讨论|决定|批准|监督|行使|开展|预算|组织|对|实施|编制|办理|备案|任免|规范|有关|接受|选举|听取|有关的)')
DROP=re.compile('不适用|另有|参照|排除|适用于.*适用|或适用|除外|依照.*执行|应当|可以|不得|以下称|除.*外|不包括|以外|军事|民兵|军队|武装|军用|航空|无线电|机场|战时|辅警|公安|生物|病害|保卫|应急|涉密|国防|栽培|化学|动物|网络安全|畜禽|疫情|枪|基因|病毒|药物|但|前款|下列|本条第|不含|不属于|依本|根据.*规定|不受|另行|享受|不在此限|所称|[;:：；]')
def parse(q):
    if len(q)>216 or not q.endswith('。') or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,DROP)):return
    f,b=FRONT.fullmatch(q),BACK.fullmatch(q)
    if f:prefix,body,suffix=f[1],f[2],''
    elif b:prefix,body,suffix='',b[1],b[2]
    else:return
    if '适用' in body:return
    g=AREA.match(body)
    mode='area' if g else 'actor'
    if not g:g=ACTOR.match(body)
    if not g:return
    boundary,matter=g[0],body[g.end():]
    if not 4<=len(matter)<=176 or matter.startswith(('，','、','和','与','的','以及','及','或','市人民政府','省人民政府','自治区人民政府','依法按照')):return
    if any(x.count(a)!=x.count(b) for x in (boundary,matter) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if matter.endswith(('，','或','、','和','与','及','以及','但','，均','为主','是指')):return
    if re.search('区域内|领域外|行政区域外|区域之外|境外|区域以外|行政区划外|境内外|以及在|跨省|区域间|区域之间|另有|本条规定|，由|，按|，依|，除|，对|，并|，在|；',matter):return
    if mode=='actor' and re.search('人民政府|及其|人大常委会|委员会|人民代表大会|人民法院|人民检察院|其他国家机关|规章|其他主体|县级以上|或者由|有关机关',matter):return
    if mode=='actor' and not re.search('地方性法规|地方立法|立法|规范性文件|自治条例|单行条例|重大事项|备案审查|预算|决算|议案|审议|选举|任免|代表建议',matter):return
    return LABEL[mode],mode,prefix,boundary,matter,suffix
def select(text):
    if '适用' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not x.endswith('。') or len(x)>1050 or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    if re.search('另有规定|不适用|除外|不受.*限制|不在此限|有特殊规定|不包括|但书',x):return
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

'''
def render_clause(tag,kind,quote):
    typ,mode,prefix,boundary,matter,suffix=parse(quote)
    assert kind==typ and prefix+boundary+matter+suffix+'。'==quote
    values=', '.join('.'+(v if mode==z else 'matches') for v in ('boundaryFailed','pending') for z in ('area','actor'))
    return f'''def check_{tag} : Rule :=
  ⟨.{mode}, "{boundary}", "{matter}"⟩
theorem rule_{tag} (e : Evidence) :
    route check_{tag} e = .matches ↔ e.sameVersion = true ∧ gate check_{tag} e = .yes ∧
      e.matter check_{tag}.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_{tag} e
example : tests check_{tag} =
    [.matches, .otherVersion, {values}, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl'''
