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
CITE_LABEL={'direct':'明确转引的办理依据及事项','reference':'参照办理的可比性及事项','gap':'补充适用的前提与办理依据'}
CITE_KINDS=set(CITE_LABEL.values())
KINDS.update(CITE_KINDS)
CITE_RE=re.compile(r'(按照|依据|依照|遵照|参照|根据|按)([^，,；;。]{1,113}?(?:规定|约定|条例|规章|法律|程序|办法|制度|标准|要求|规划|协议|方案|规则|决议|政策|批复|通知|决定|原则|职责分工|分工|权限|章程|规范|部署|计划|细则|比例|范围|内容|目录|清单|意见|合同|法规|期限|法律法规|组织法|选举法|代表法|条例实施办法|自治条例|实施细则|协定|提名|提请|建议|》|第[一二三四五六七八九十百千零〇0-9]+条(?:第[一二三四五六七八九十百千零〇0-9]+款)?))(，?)(.+)[。；;]')
CITE_ACTION=re.compile('^(?:分别|组织|严格|依法|依规|及时|定期|统一|直接|认真|另行|给予|作出|予以|实施|依法|办理|处理|确定|移交|提出|报请|登记|放宽|制定|行使|执行|落实|开展|建立|设立|推行|采用|加强|审查|实施|享受|进行|处罚|批准|实行|收取|收缴|提交|支付|征收|公布|公示|报送|补偿|奖励|赔偿|发放|补助|拨付|考核|审议|安排|查处|支付|录用|审计|编制|编报|减免|追究|提请|任免|任命|选举|表决|决定|计算|核算|履行|承担|缴纳|申请|接受|完善|遵守|予以|提供|纳入|做好|适用|完成|享有|检查|核定|给予|出具|分配|交纳|推选|审核|征求|撤销|撤职|撤换|免除|免去|委托|聘任|退还|责令|警告|取得|确认|收回|划定|调整|组织实施|修订|修正|批准|审定|报批|减征|发给|备案|报备|管理|使用|办理|供应|撤回|清算|判定|签订|处置|参保|负担|征用|计算|订立|开展|解决|保障|调查|设置|保障|认定|监督|审理|资助|安排|清退|明确|落实|审批|罚款|处分|选派|授予|制定|如实|保护|处以|处理|免费|申报|转交|支付|优先|参照|参加|实行|核准|评定|决议|改变|领导|独立|选出|组织|接收|公开|指定|完善|审定|受理|派出|设定|交付|使用|处罚|加收|核发|负责|履行|采取|工作|表彰|决定|救济|处罚|适当|报送|办理)')
def cite_parse(q):
    from scoped_acts import claim_safe,balanced
    if not claim_safe(q) or re.search('另有|免予|但|不参照|不依|不按|未按|不依据|不得|未依|未参|不再|未能|不予|不受|应否|不遵守|不遵照|是否|不执行|擅自|所称|指的是|未遵守|没有按照|未经|尚未|有权要求|所指|认定为|以免|无需|不适用|应当.*的，.*给予|禁止|例外|除.*外|除外|方可|才可|必须经|或者按|或者依|或者参照|或按照|未履行|未按照|，若|，如|拒不|责令限期.*逾期|行政强制措施|可以不',q):return
    for m in CITE_RE.finditer(q):
        prefix=q[:m.start()]
        link,basis,sep,act=m.groups()
        if not balanced(prefix) or not balanced(basis) or not balanced(act) or not 3<=len(basis)<=114:continue
        if re.search('^([及为是与可，、或不]|以及|或者|的|负责|参照|按照|依照|依据|不同|并列|违反|有权|对|所作|实施了|相关规定的)|未|不符合|制定本|批准设立|情形之一|所列条件|批准的计划.*执行|领取|承担|是否|应当|不得|必须|可以|另行|申请人|办理|履行|关于.*的规定.*实施|执行情况|审查|符合|负责|进行|组织.*监督|给予|报送|受理|要求.*标准|处罚.*的规定|确定为|应予|行使|规定办理|提名的|决定的|处理的|有权|建议的|执行.*规定|处理.*规定|实施.*处罚|工作需要|记载|提交.*要求|职权.*规定的|办理.*规定|确认.*规定|具体.*执行',basis):continue
        if '适用本' in act or '，' in act and not act.split('，')[1].startswith(('并','加强','发挥','履行','建立','组织','实施','开展','领导','推动','维护','保障','协调','完善','落实','接受','支持','保持','保护','采取','确定','及时','提供')):continue
        if re.search('^(?:确定的|实施的|执行的|负责的|指定的|办理的|给予的|采用的|制定的|享受的|核准的|组织的|进行的|批准的|参照|任命的|处理的|规定的|使用的)|适用本|接受.*的监督.*应|负责.*的部门|依法.*免予|由.*负责|视为',act):continue
        if not CITE_ACTION.match(act) or not 2<=len(act)<=155:continue
        if re.search(r'^(?:[或、，的与]|根据|提名的|提出的|决定的|申请人|规定|为准)|(?:[，、与及或的前后时按和]|之前|以后|之后|期限内|之日起|情形|范围|条件下|以上|以下|不予|情形之一|之一|之内|规定的|机关|部门|主体|人员|单位|方法|时间内|标准的|职权范围内|要求下|期间|以下|事项的|方式|期间内|有关规定)$|是否|，(?:且|由|另|应|不|本|对|可以|经|其|如|若|有|并处|未|依法追究|其他|具体|县|市|省|设区|在|后|当事人|依照|依本|前款|除|否则|需要|报|属于|按照|决定|同时|当|并由|必要时|情节)|按照|不得|未按照|禁止|应当|是否|必须|可以|有权|所需|的，|时，|后，|前，|属于|另行规定|规定执行的|执行情况|履行.*责任的|负责.*部门|结合.*制定本|制定本|由.*确定|，从|依据.*处理|参照.*执行|作为|对.*进行.*的|未履行',act):continue
        if not prefix or prefix.endswith(('不','未','或','或者','以','前','已','即','无须','依','是否','根据','拟','应予','认为','或者由','只能由','在','违反','其','的','须经','为','未能','除','另有','可以不','并未','接受','通过','适用','支持')):continue
        matter=prefix.rstrip('，')
        if not 2<=len(matter)<=173 or not balanced(matter):continue
        if re.search(r'^(?:除|如果|如|若|其他由|并|或者|可以$|根据.*申请|在.*后方可|有关规定$|违反.*未)|^应当$|^必须$|由.*认定.*的|所称|定义|是指|按照|根据|参照|依照|是否|等于|不符合|违反.*规定的.*未|批准设立的|制定.*需要|取得.*证明的',matter):continue
        gap=re.search('未(作出|作)?规定|没有(作出|作)?规定|无规定',matter)
        if gap and link=='参照':continue
        mode='gap' if gap else 'reference' if link=='参照' else 'direct'
        return CITE_LABEL[mode],mode,prefix,link,basis,act
def cite_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not re.search('按|依据|根据|参照|依照|遵照',q):continue
        z=cite_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

INTRO='''import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

'''
def render_clause(tag,kind,quote):
    typ,mode,who,link,basis,act=cite_parse(quote) if kind in CITE_KINDS else parse(quote)
    assert typ==kind and quote[:-1] in (who+link+basis+act,who+link+basis+'，'+act)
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
