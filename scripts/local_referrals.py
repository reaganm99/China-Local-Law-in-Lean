"""地方条文指定的办理依据，只核对本地转引关系。"""
import re
from conditional_routes import safe,clean,EXCEPTION
LABEL={'direct':'转引依据与办理记录','reference':'参照依据与可比性记录','gap':'补充转引与本地空缺记录'}
KINDS=set(LABEL.values())
LINK=re.compile('依照|按照|参照|根据|依据|遵照')
SUFFIX=re.compile('(.+?(?:规定|标准|条例|办法|政策|规则|制度|程序|要求|法律|条|法规|规章|规范|约定|决定|章程|细则|意见|约定|办法|期限|比例|范围|条件|内容|》|规定的程序|规定的权限和程序))，?((?:予以|进行|组织|严格|依法|分别|具体|统一|确定|及时|另行|由|向|对|将|给予|办理|作出|履行|制定|处理|执行|实行|实施|管理|开展|报|提供|收|负|公布|缴|享受|适用|承担|计算|支付|参加|申请|赔偿|补偿|予|建|审|公开|落实|遵守|规划|完成|核|安排|编制|征|处|追究|取|依|纳入|行使|不予|退|减|签订|附|补|加|提|设置|保护|登记|送|使用|通过|报告|调查|作|检查|评估|转|赔付|制作|保障|担任|供应|交|认定|调整|召开|做好|报送|完善|发放|救助|分配|赔|享|选|公示|保|接受|提交|申|按|发|审查|建立|备案|撤销|解决|考核|选举|批准|设立|发布|放|协助|促|收取|审核|整改|维护|负责|补办|缴纳|协商|移交|报请|表决|提出|缴付|记录|上报|列入|编报|建设|配备|给|清退)[^。]*)。')
BAD=re.compile('另有规定|未按|不按|不得|禁止|不依|擅自|未依|没有按照|不再|可以不|另有约定|不用|无须|无需|不适用|未根据|免于|未履行|另作|不受|不参|是否|严禁|所称|但|[：；;:]|下列|指的是|以下简称|以下简称|或者依|或者按|或者参|或按|或依|或者根据|不予按照')
def parse(q):
    if not safe(q) or BAD.search(q) or EXCEPTION.search(q):return
    hits=list(LINK.finditer(q))
    if len(hits)!=1:return
    link=hits[0]
    who=q[:link.start()]
    if not 2<=len(who)<=145 or who.endswith(('不','未','无','没','并未','没有','未经','而未','或者','或','并不','依法不')):return
    m=SUFFIX.fullmatch(q[link.end():])
    if not m:return
    basis,act=m.groups()
    if len(basis)>86 or '，' in basis or len(act)<2 or len(act)>124 or len(basis)<3:return
    if any(w.count(a)!=w.count(b) for w in (basis,who,act) for a,b in [('（','）'),('《','》'),('“','”')]):return
    if re.search('可以|应当|必须|的，|，经|，由|，在|，如果|，如|，若|制定本|制定《|的规定|的要求|的标准|的程序|的办法',act) or act.endswith(('的','等','后','前','时','时限','之日')):return
    if re.search('是指|应用|所作|未作出|不符合|未能|是否|已经|尚未|依照|可以|应当|必须|履行|处理|办理|执行|进行|或者|依次|制定本',basis):return
    if re.search('^.{1,2}的|^建议、|^对县|^执行情况|^报送的|^.*规定执行|^对[^，]{1,12}的规定|^执行的|^进行的|^确定的|^.{1,4}的[规条]',act):return
    if re.search('依法对|建议、|必须|进行|以外|未按|不按|监督管理工作|应当|依照|的职权|的职责|的范围|决定是否|的权限对|未作|不得|及其对|按照|行政机关对|分工|负责|所称|^职责|^程序|^其他|执行|监督检查|法律责任',basis):return
    missing=bool(re.search('未(作出|作)?规定|没有(作出|作)?规定|无规定',who))
    if missing and link[0]=='参照':return
    mode='gap' if missing else 'reference' if link[0]=='参照' else 'direct'
    return LABEL[mode],mode,who,link[0],basis,act
def select(text):
    if not LINK.search(text):return
    x=clean(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

'''
def render_clause(tag,kind,quote):
    typ,mode,who,link,basis,act=parse(quote)
    assert typ==kind and quote in (who+link+basis+act+'。',who+link+basis+'，'+act+'。')
    g=str(mode!='gap').lower()
    a=str(mode!='reference').lower()
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{basis}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    documented check_{tag} e = true ↔ e.sameVersion = true ∧ e.inScope check_{tag}.matter = .yes ∧
      e.identified check_{tag}.basis = .yes ∧ e.fits check_{tag}.matter check_{tag}.basis = .yes ∧
      condition check_{tag}.mode e = true ∧ e.performed check_{tag}.basis check_{tag}.action = .yes :=
  documented_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, false, false, false, false, {g}, {g}, {a}, {a}] := by rfl'''
