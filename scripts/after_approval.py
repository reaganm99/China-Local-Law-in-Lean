"""仅提取报请指定机关批准后公布、施行、实施的明确顺序。"""
import re
from alternatives import SKIP,FILTER,EXTRA,BAD,HAZARDS
from conditional import BAD_PREFIX,AVOID
EVENTS={'公布':'publish','公布实施':'publish implement','公布执行':'publish execute','公布施行':'publish commence',
        '公布并实施':'publish implement','公布并组织实施':'publish organize','公布并执行':'publish execute',
        '颁布实施':'promulgate implement','颁布施行':'promulgate commence','颁布执行':'promulgate execute',
        '组织实施':'organize','予以公布':'publish','实施':'implement','施行':'commence','执行':'execute',
        '发布':'release','发布实施':'release implement','发布施行':'release commence','发布执行':'release execute',
        '向社会公布':'publicNotice','向社会公开':'publicAccess','向社会公布实施':'publicNotice implement',
        '向社会公布并实施':'publicNotice implement','向社会公布并组织实施':'publicNotice organize',
        '向社会公告':'announce','予以公告':'announce','公告':'announce','公告实施':'announce implement',
        '印发实施':'distribute implement','印发执行':'distribute execute','下达执行':'deliver execute',
        '组织开展实施':'organize','组织执行':'organizeExecution','予以执行':'execute','报送备案':'submitFiling'}
TYPES={'批准':'approval','同意':'consent','核准':'confirmation','审定':'decision','审批':'examination'}
KINDS={'报批后单项程序核对','报批后两项程序核对'}
HEAD=re.compile(r'([^。；：]{2,152}?)(报经|报请|报)([^，。；：]{2,63}?)(批准|同意|核准|审定|审批)后(，?)([^。；，：]{2,23})[。；，]')
ORG=re.compile(r'(?:人民政府|政府|议事机构|行政部门|部门|常务委员会|人大常委会|常委会|主管机关|上级机关|授权机关|管理机构|主任会议|主席团|人民代表大会|委员会|审批机关|管理局|国务院|原批准机关|批准机关|本级人大常委会|管理委员会|行政机关|机构|行政公署|代表大会)$')
REJECT=re.compile('可以|方可|另行|或者由|其他情形|下列|另有|除.+外|不适用|但|不得|不再|无需|无须|未按|追究|未经|责令|拒绝|已报|不予|适用前|前条|前款|前项|依照前|需要时|报送备案的|公开的|已经批准|修改时|声明|表决通过时|不报|本条第|未报|没有|未取得|应当由其|国防|防空|应急处置|安全技术|监控|安全防范|安防|烟花|毒|药物|诊疗|医学|菌|疫|疾病|血液|保密|生物|育种|传染|核事故|辐射|易爆|航拍|军|野生动物|军事|侦查|调查取证|爆破|[;:!?【】①②③④⑤⑥⑦⑧⑨⑩]')
WRONG=re.compile('上报|报告|报表|报送|报请|申报|报批|报经|报刊|报备|制定|提请|提出|组织|听取|审议|审定|管理的|针对|事项|审核|编制|负责|核定|批准的|审批的|确定|提交|决定|办理|征求|制定|按照|根据|委托|备案|审查|予以|执行|认定|通过|作出|实施|申请|确定|公布|先由|建议|作出|方案|计划|应当|统一|意见|机构报|部门报|负责|交由|提出|经由|处理|后由|组织实施|批准并|有关的|并由|，|^表|^告|^给|^由|^于|^备|^送|^至|^请|^经|^其')
def parse(q):
    m=HEAD.fullmatch(q)
    if not m or REJECT.search(q) or BAD_PREFIX.match(q):return
    prefix,verb,authority,step,comma,actions=m.groups()
    if actions not in EVENTS or not ORG.search(authority) or WRONG.search(authority):return
    if re.search('未$|不$|报$|向$|如需$|未经$|批复$|材料$|备案的$|报告的$|申请的$|发布的$|上$|申$|函$|转$|通$|年$|请$|需$|二十日内$',prefix):return
    if any(t.count(a)!=t.count(b) for t in (authority,prefix) for a,b in [('（','）'),('《','》'),('(',')')]):return
    key='报批后两项程序核对' if ' ' in EVENTS[actions] else '报批后单项程序核对'
    return key,prefix,verb,authority,step,comma,actions

def select(text):
    if '报' not in text or not any(w+'后' in text for w in TYPES):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=HEAD.match(sentence)
        if not m:continue
        q=m[0]
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO = '''import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

'''

def render_clause(tag,kind,quote):
    label,lead,verb,office,step,comma,actions=parse(quote)
    assert kind==label
    first,*tail=EVENTS[actions].split()
    second='some .'+tail[0] if tail else 'none'
    probes='.unmet, .pending, .pending' if tail else '.met, .met, .met'
    return f'''def check_{tag} : Rule := ⟨"{lead}", "{verb}", "{office}", .{TYPES[step]}, .{first}, {second}⟩
theorem rule_{tag} (e : Evidence) : review check_{tag} e = .met ↔ inOrder check_{tag} e :=
  ordered_iff check_{tag} e
example : tests check_{tag} =
    [.met, .pending, .unmet, .pending, {probes}, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl'''
