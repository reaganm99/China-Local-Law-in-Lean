"""完整列举中的逐项与择一判断。保留共同限定和各项全部文字。"""
import re
from item_reviews import MARK,cn,SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL={'duty':'逐项要求的履行记录','reason':'择一事由的触发','candidate':'列举事项的分项归属','role':'职责清单中适用项目的记录','procedure':'分项程序中的适用步骤记录','prohibited':'列举禁令的行为命中'}
KINDS=set(LABEL.values())
REJECT=re.compile('违反|不属于|免于|不得不|不予|未履行|不按照|所称|不能|应当不|未有|不执行|不适用|没有|有下列情形之一的除外|免予|除外|应当由|除非|不具有|未按|不符合|不具备|解释为|无下列|无以下|不包括|未依|可以不|不得依照|不再|另有|不得有下列情形之一的除外|但|前款|前项|或者下列|不列入|不应|批评教育|告诫|通报|不纳入|不计入|不承担|不在|不用|除.*外|不受|一律不|免除|不需要|免去|从其|未提供|情节严重|责令|受到|除.*以外|下列各项之一除外|依法给予|除.*之外|反恐|枪|军事|军队|战备|民兵|国防|种子|传染|病害|病虫|病原|疫|放射|畜禽|临床|制剂|安检|应急|化学品|技术防范|中药|作战|特种设备|保卫|应急|人身伤害')
def route(head):
    if head.startswith(('除','或','不','当事人未','对未','未','但','对违反','承办','申请人未','严禁在下列情形下不','无下列')) or REJECT.search(head):return
    if re.search('禁止|不得|严禁',head):
        if re.search('可以|应当|支持|鼓励|禁止.*除外|不予|禁止.*不得|责令|任意|之一',head):return
        if re.search('(?:禁止|不得|严禁).{0,42}(下列|以下|如下)|(?:下列|以下).{0,50}(?:禁止|不得|严禁)|禁止.*行为[：:]$',head):return 'prohibited'
        return
    if '之一' in head:
        if re.search('(?:有|具有|发生|存在|属于|符合|发现|出现|具备|遇有|遇到)(?:下列|以下)(?:情形|条件|事由|事项|情况|问题|行为|事实|情节)之一',head) and not re.search('无|未|不|必须同时|应当同时|且有|均有|可以选择',head):return 'reason'
        return
    if re.search('任意|择一|选择|选取|可采用|采取其中|具备一项|任选|下列情形|以下情形|下列情况|之一|部分条件|下列条件的|下列部门|下列单位|下列人员|下列组织|选择一种|下列主体',head):return
    if re.search('(?:职责|职能|主要任务)(?:是|有|如下|包括|为|有以下|为下列|包括下列)?[：:]$',head) and not re.search('有权|职权|享有|可以|鼓励|倡导|由下列|下列.*(?:机关|机构|部门)负责',head):return 'role'
    if re.search('(?:应当|应|须|必须)(?:依法|分别|严格|同时|向.{2,38})?(?:遵守|具备|提供|符合|提交|履行|做到|包括|包含|执行|载明|采取|报送|遵循|做好|达到|公示|公开|明确|审查|记载)(?:下列|以下|如下)?(?:各项|有关)?(?:材料|规定|条件|事项|要求|行为规范|规范|标准|文件|内容|工作|证明|义务|措施|规则|准则|原则|资料|信息|行为|手续|制度|情况)(?:和要求)?[：:]$',head) and not re.search('可以|鼓励|享有|有权|支持|倡导|优先|建议|申请人有权',head):return 'duty'
    if re.search('(?:应当|应|须|必须)(?:严格|依次)?(?:按照|遵循|依照|按|履行|经过)(?:以下|下列|如下)?(?:法定)?(?:程序|步骤|流程|顺序)(?:进行|办理|执行|实施)?[：:]$',head) and '可以' not in head:return 'procedure'
    if re.search('(?:范围|内容|事项|对象|区域|人员|行业|工作|职责范围|单位|职权|权利|活动|项目|行为|条件|方式|类型|种类|重点|地区|费用|业务|资料|材料|权限|场所|标准|职责分工|情形)(?:为|如下|包括|是|有|包括以下|有下列|包括下列|分为)?[：:]$',head) or re.search('(?:包括|包含|主要有|范围为|分为|下列各项|主要是|有权采取下列措施)[：:]$',head):
        if not re.search('应当|必须|有义务|应由|由下列|应提交|应具备|须|应遵守|应符合|应提供|需要同时|同时具备|同时符合|依次|按照下列|根据下列|依照下列',head):return 'candidate'
    if re.search('(?:下列|以下).{1,55}(?:可以|有权|享有|属于|纳入|列入|应当提交|应当报送|可以提请|可以作为|由.{2,32}负责|由.{2,32}管理|由.{2,32}组织|由.{2,32}决定|进行监督|进行审议|进行审查|作出决定)',head):return 'candidate'
def parse(q):
    if re.search('机场|无线电|导航|试验技术|化学|矿井|野生|种子|辅警|警务|民警|畜禽|生物|危化|有害|安全防范|处置技术|防卫|武装|军民|卫星|作战|应急|病虫|测控|信号干扰|暴力|威胁|军人|航天|部队|通讯设备|检测设备',q):return
    if not q.endswith('。') or len(q)>990 or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE)):return
    if q.count('：')+q.count(':')!=1:return
    ms=list(MARK.finditer(q))
    if not 2<=len(ms)<=20:return
    head=q[:ms[0].start()]
    if not 4<=len(head)<=176 or not head.endswith(('：',':')) or re.search(r'[。；;]',head):return
    mode=route(head)
    if not mode:return
    items=[];punct=[]
    for i,m in enumerate(ms):
        if (m[1] or m[2])!=cn(i+1):return
        body=q[m.end():ms[i+1].start() if i+1<len(ms) else len(q)]
        if not 3<=len(body)<=224 or body[-1] not in '。；;' or re.search('[。:：]',body[:-1]):return
        w=body[:-1]
        if any(w.count(a)!=w.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
        if w in items or re.search('另有规定|本款|免于|以上各项|除外|但书|不适用|免予|除非|下列|前款|前项|前两项|上述各项|第一项至|其他各项|各项中|分别是|不包括|开除|情形之一|[、，；]$|^(?:但|前|或者|其中|和|及|以及|依照本项)',w):return
        if mode in ('role','duty','procedure') and re.search('任选|选取一个|二选一|任选其一|任意一|选择一项|任选一种|至少一项|可以选择|可以采用',w):return
        items.append(w)
        punct.append(body[-1])
    return LABEL[mode],mode,head,items,punct
def select(text):
    if '（一）' not in text and '(一)' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    ms=list(MARK.finditer(x))
    if not ms:return
    a=x.rfind('。',0,ms[0].start())+1
    b=x.find('。',ms[-1].end())+1
    q=x[a:b]
    if not b or x.count(q)!=1:return
    if re.search('除外|不适用|另有规定|不受前款|免予|但书|除非|不包括|无需|不要求|可以不|免除|不在此限|可以免|选取其中',x[:a]+x[b:]):return
    r=parse(q)
    if r:return [r[0],q,[len(r[2]),len(r[3]),*map(len,r[3])]]

# 从档案中完整抽取一个连续编号的项目组。法律效果与兜底项需按原条文确认。
from scoped_acts import plain_clause
GROUP_LABEL={m:'连续编号分项核对·'+v for m,v in LABEL.items()}
GROUP_KINDS=set(GROUP_LABEL.values())
KINDS.update(GROUP_KINDS)

def group_mode(head):
    if re.search('前项|前款|前条|不属于|未履行|不享有|并非|除非|免于|不必|另有|除外|不得不|不适用|不受|放弃|免予|无须|并未|不包括|没有下列|未有下列|无下列|不具备下列|不符合下列|不发生下列|拒绝履行|不履行|未按下列|未经下列|未执行|不执行|违反下列|不遵守|不需要|不包含|不得有下列情形之一的除外',head):return
    if re.search(r'^(?:其他|除|未|不符合|不得不|未经|无|违背|不具有|拒不|且|并|或者|但|没有|凡不|其中)',head):return
    if re.search('法定代表人|权力机关|禁止性规定|禁止的行为|违反.*禁止|对禁止|禁止.*的规定|禁止.*除|未遵守|未达到|未提供|未提交|不起诉|按下列.*处罚',head):return
    if re.search('(?:禁止|不得|严禁).{1,80}(?:区域外|范围外|地区外|以外|场所外|区内|范围内|区域内|规定外)|属于禁止|列为禁止|禁止.*的行为，|禁止.*标志|禁止.*区域，|禁止.*外，|除.*外.*禁止|排除.*下列|免除.*下列',head):
        return 'candidate' if re.search('下列|以下',head) else None
    if re.search('禁止|严禁|不得',head):
        if re.search('应当|必须|可以|享有|有权|责令|处罚|不予|禁止.*以外|禁止.*不得|有关.*禁止|下列.*不得.*除|未经|方可',head):return
        if re.search('(?:禁止|严禁|不得).*(?:下列|以下)|(?:下列|以下).*(?:禁止|严禁|不得)',head):return 'prohibited'
        return
    if re.search('(?:有|出现|发生|发现|存在|具有|符合|具备|遇有|属于)(?:以下|下列)(?:事项|情形|行为|情况|条件|事由|问题|情节|事实|表现)之一',head):
        if not re.search('未有|无下列|未出现|不符合|未发生|未具备|不具备|没有|不属于|无以下|尚无|未发现|不存在|不出现|不发生|不具有|不含|未发现',head):return 'reason'
        return
    if '之一' in head:return
    if re.search('(?:下列|以下).+(?:应当|必须)|(?:支持|倡导|指导|鼓励|督促|选择|建议|分别|引导).*(?:下列|以下)|(?:做到|符合|具备)(?:下列|以下)条件的',head):return 'candidate'
    mode=route(head)
    if mode:return mode
    if not re.search('下列|以下|主要包括|主要有|具体包括|范围是|主要职责|规定如下|分别为|包括[：:]|含义[：:]|职责[：:]|内容[：:]',head):return
    if re.search(r'^(?:违反|对违反|依法给予|构成犯罪)|按照下列标准.*罚款|追究|法律责任|撤销|处以|不予|不再|免除|违反.*规定的|处分',head):return
    if (re.search('应当|必须',head) and not re.search('可以|享有|有权|择一|选择|任一|依照|按照|遵循以下程序|采用以下方式|按下列|选取|分别|或者',head)
            and re.search(r'(?:履行|遵守|承担|具备|提供|提交|采取|做到|符合|落实|载明|供给|公开|建立|执行|办理|遵循|满足|做好|落实)(?:好)?(?:下列|以下).{1,24}[：:]$',head)):
        return 'duty'
    if re.search(r'(?:履行|主要|承担|工作|机构|下列|以下)职责(?:如下|为|包括|是|有)?[：:]$',head) and not re.search('支持|可以|鼓励|权利|职权|授权',head):return 'role'
    # 其余只核对列举归属，尤其不把选项、鼓励、权利和释义处理成应逐项履行的义务。
    return 'candidate'

def group_parse(q):
    if re.search('安保|具体操作|结构图|监测设备|危险物品|消防通道|疏散|灭火|巡逻|值守|人员密集场所|生物制|野生动物繁|监视|采集血|安全保卫|军用|易制|制造方法|作业规程|样品采集|检验方法|检测方法|监管系统|传染|配备.*器材|危险作业|消杀|采集样|消防站|安全防护|监测系统|野外调查|易燃|易爆',q):return
    if not q.endswith('。') or not 18<=len(q)<=1400 or q.count('。')!=1:return
    if q.count('：')+q.count(':')!=1:return
    ms=list(MARK.finditer(q))
    if not 2<=len(ms)<=22:return
    head=q[:ms[0].start()]
    if not 4<=len(head)<=208 or not head.endswith(('：',':')) or re.search('[。；;]',head):return
    if not plain_clause('引导语'+head) or not (mode:=group_mode(head)):return
    items=[];punct=[]
    for i,m in enumerate(ms):
        if (m[1] or m[2])!=cn(i+1):return
        body=q[m.end():ms[i+1].start() if i+1<len(ms) else len(q)]
        if len(body)<3 or body[-1:] not in ('。','；',';') or re.search('[。:：]',body[:-1]):return
        w=body[:-1]
        if not plain_clause('列举分项'+body) or w in items:return
        if re.search('另有规定|本款|免于|以上各项|除外|不适用|免予|除非|下列|前款|前项|前两项|上述各项|第一项至|其他各项|各项中|不包括|[、，；]$|^(?:但|或者|其中|和|及|以及|依照本项)',w):return
        if mode in ('role','duty','procedure') and re.search('任选|选取一个|二选一|任选其一|任意一|选择一项|任选一种|至少一项|可以选择|可以采用',w):return
        items.append(w)
        punct.append(body[-1])
    return GROUP_LABEL[mode],mode,head,items,punct

def group_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '（一）' not in body and '(一)' not in body:return
    for s in body.split('。')[:-1]:
        q=s.lstrip('\\\ue004')+'。'
        if body.count(q)!=1:continue
        r=group_parse(q)
        if r:return [r[0],q,[len(r[2]),len(r[3]),*map(len,r[3])]]

INTRO='''import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

'''

def render_clause(tag,kind,quote):
    label,mode,head,items,punct=group_parse(quote) if kind in GROUP_KINDS else parse(quote)
    assert label==kind and len(items)==len(punct)
    names=', '.join('"'+s+'"' for s in items)
    partial=str(mode in ('reason','prohibited','candidate')).lower()
    return f'''def check_{tag} : Rule :=
  ⟨"{head}", .{mode}, [{names}]⟩
theorem rule_{tag} (e : Evidence) :
    confirmed check_{tag} e = true ↔ e.sameCase = true ∧ e.common check_{tag}.head = .yes ∧
      (∃ s ∈ check_{tag}.items, matched check_{tag} e s = true) ∧
      (requiresAll check_{tag}.mode = true → ∀ s ∈ check_{tag}.items, accounted check_{tag} e s = true) :=
  confirmed_iff check_{tag} e
set_option maxRecDepth 4096 in
example : tests check_{tag} =
    [true, false, false, false, false, false, false, false, true, {partial}, {partial}, false] := by rfl'''
