"""区分事前许可、同意、批准、登记等必要手续。"""
import re
from conditional import SKIP,FILTER,BAD_PREFIX,AVOID
from branches import EXTRA
from catalogues import BAD as SAFETY
SENSITIVE=re.compile(SAFETY.pattern.replace("方可|",""))
TYPES={'同意':'consent','许可':'license','批准':'approval','核准':'confirmation',
       '审核同意':'reviewConsent','审查同意':'examinationConsent','审批':'approvalReview',
       '审议通过':'deliberation','审查通过':'examination','审核通过':'review',
       '验收合格':'acceptance','审查合格':'qualification','登记':'registration',
       '备案':'filing','审定':'decision','认定':'recognition'}
FORMS={'未经':'未办手续禁止分支','经':'事前手续条件分支','须经':'必经手续要求'}
KINDS=set(FORMS.values())
OBTAIN='('+'|'.join(sorted(TYPES,key=len,reverse=True))+')'
ISSUER=r'([^，；。：！？]{0,58}?)'
NEG=re.compile(r'([^。；：！？]{0,96}?)(未经)'+ISSUER+OBTAIN+r'(，?)(不得)([^，。；：！？]{2,108})[，。；]')
PRIOR=re.compile(r'([^。；：！？]{0,112}?)(应当经|必须经|须经|经)'+ISSUER+OBTAIN+r'(后，?|，?)(方可)([^，。；：！？]{2,108})[，。；]')
DUTY=re.compile(r'([^。；：！？]{3,115}?)(应当经|必须经|须经)'+ISSUER+OBTAIN+r'[，。；]')
BAD=re.compile(r'除[^。]{1,90}外|另有|无须|免于|不需要|未取得|不应|不得不|可以不|视为|其他情形|如有|无需|从其|或者由|未经同意的|不经|未按|前款|依照前|依照本条|适用本条|违反|处罚|罚款|但|下列|其中|不适用|例外|不予|不准|不具备|拒绝|情形之一|上款|[,;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]|[①②③④⑤⑥⑦⑧⑨⑩]|人防|人民防空|爆破|危险|武装|军区|涉密|放射|医疗|血液|疫情|化学|动物|生物|信息安全|应急处置|航空摄影|侦察|防控|保卫|放射性|药物|警用|安全防范|民兵|国防|防空|空域|航空|核材|疫|病|种质|种子|种苗|蚕种|植物|繁育|诊治|医学|遗传|生育|身体检查|采样|采集标本|诊断|空中|实验|菌|药|航拍|急救|化工|射线|辐射')
WHO=re.compile('部门|机关|管理机构|机构|政府|单位|委员会|会议|所有权人|权利人|人|主管|组织|企业|管理者|经营者|村民|业主|主管机关|人大会|人大常委会|代表大会|学校|职工|行政管理局|海事局|机构|机关|大会|主席团|出租方|双方|街道办事处|董事会|管理局|理事会|承租方|工会|法院|依法|法定程序|规定程序|批准机关|监护人|行政审批局|共有权人|管理处|服务中心|管理所|负责同志|业主大会')
MULTIPLE=re.compile('未经|经由|申报|后|交付|处置|报送|签订|经其|证明|知情|不|核实|审查|审核|同意|批准|审议|许可|备案|登记|通过|验收|评审|负责的|申请|认定|履行|办理|审定|报请|并报|提出|依法向|经报|核准|接收|确定|作出|审批|受理|报经|合格|允许|出具|检查|附加|答复|递交|属于|委托|按照规定进行|取得|办理|提交|测量|设立|要求|鉴定|生产|说明|建议|应当|规定的条件|草案|方案|，|前款|依法进行')
def parse(q):
    if BAD.search(q) or BAD_PREFIX.match(q):return
    m=NEG.fullmatch(q) or PRIOR.fullmatch(q) or DUTY.fullmatch(q)
    if not m:return
    lead,trigger,issuer,procedure,*more=m.groups('')
    comma,word,action=more or ('','','')
    if not (lead or action) or '未经' in lead or '方可' in lead or '不得' in lead:return
    if lead.endswith(('不','应','未','尚未','无','须','必','待','报','事先征','已经','不需','要','并须','拟报','后再','或','或者','得','作出','并由')):return
    if issuer.startswith('过') or re.search('分之|[0-9]/[0-9]|过半|半数|以上|以下',issuer.replace('县级以上','').replace('市级以上','').replace('省级以上','')):return
    if issuer and (MULTIPLE.search(issuer) or not WHO.search(issuer) or issuer.endswith(('的','或','和','及','并','在','由','和其他','负责','申请','向','、'))):return
    if re.search('未经|应当|不得|取消|必须|可以|核发|后方可|之日起|按规定的|^的|^不|^或者|的$|前$|后$|时$|的除外|方可|不能|除外',action):return
    if any(s.count(a)!=s.count(b) for s in (lead,issuer,action) for a,b in [('（','）'),('《','》'),('(',')')]):return
    shape='未经' if word=='不得' else '经' if word=='方可' else '须经'
    return FORMS[shape],lead,trigger,issuer,procedure,comma,word,action

def select(text):
    if not any(x in text for x in ('未经','方可','应当经','须经')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http','�',chr(96)*3)):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,SENSITIVE,BAD)):return
    for sentence in re.findall(r'[^；。]+[；。]',x):
        for pat in (PRIOR,NEG,DUTY):
            m=pat.match(sentence)
            if not m:continue
            q=m[0]
            if x.count(q)!=1:continue
            data=parse(q)
            if data:return [data[0],q,list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

'''

def render_clause(tag,kind,quote):
    label,lead,trigger,quals,step,comma,word,action=parse(quote)
    assert kind==label
    form={'不得':'prohibition','方可':'prerequisite','':'duty'}[word]
    status='.pending, .late, .pending' if word else '.satisfied, .satisfied, .satisfied'
    tests=', '.join('.satisfied' if s==step else '.pending' for s in ('同意','批准','登记','验收合格','许可'))
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{form}, "{quals+step}", .{TYPES[step]}, "{action}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .satisfied ↔ completed check_{tag} e :=
  completed_iff check_{tag} e
example : tests check_{tag} =
    [.satisfied, {status}, .absent, .pending, .outside, .pending,
     {tests}] := by rfl'''
