"""按同一事项的记录序位核对明示先后关系。表决或审议的完成与批准结果分开。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK
STEPS={'审议通过':'positive','表决通过':'positive','审核通过':'positive','审查通过':'positive',
       '审核同意':'positive','审查同意':'positive','审议同意':'positive','同意':'positive','批准':'positive','核准':'positive','验收合格':'positive','表决':'done','审议':'done','讨论':'done','审查':'done','审核':'done','审定':'done','审查批准':'positive','签署':'done','评估':'done','公示':'done','发布':'done','公布':'done','公告':'done','收到':'done','提交':'done','送达':'done','备案':'done','登记':'done','印发':'done','受理':'done','转交':'done','报告':'done','提交审议':'done','确认':'done','决定':'done','确定':'done','选举':'done','成立':'done','任命':'done','公布实施':'done','立案':'done','移交':'done','核实':'done','办理':'done','完成':'done','草拟':'done','意见':'done','征求意见':'done','修改':'done','提出':'done','核定':'done','出具':'done','认证':'done','审议决定':'done','审议批准':'positive','签订':'done','签发':'done','制定':'done','调整':'done','编制':'done','生效':'done','施行':'done','通过':'positive'}
LABEL={'positive':'经准许或通过后的事项时序','done':'前一环节结束后的事项时序'}
KINDS=set(LABEL.values())
MARK=re.compile('('+'|'.join(sorted(STEPS,key=lambda w:(-len(w),w)))+')(?:之)?后')
EXCLUDE=re.compile('：|；|下列|除非|另有|以外|免于|不予|不经|没有|不得|不必|不再|无需|不受|拒不|只要|是否|无效|失效|人身|自动[失生]效|刑事|禁止|违[法反]|罚|职务犯罪|治安|安全技术|武器|军|警察|病毒|防治技术|保密|应急|攻击|拘留|消防|侦查|武装|生物|枪|火灾|药|医学|疫|爆|防空|养殖|安检|检疫|安防|中医|安全防范|抢险|实验|事故|危害|看守|危险|暴力|安全设施|公共安全|侦察|保卫|强制|损害|赔偿|安全生产|交通事故|截止|逾期|过后|后的|后方能不|未审批|备案审查后再|受理后再|有效期|不服|否决|同意或|不批准|未通过|不通过|不合格|没有通过|不同意|未获|的除外|未取得|未达|未按|除本|未作|不合法|不能|不符合|未能|不应当|保留意见|前款|前项|起算|作出相反|一经|提交表决后再|生效时间|反对|审议结果产生|有权拒绝|不适用|无正当理由|自[^，。]{0,37}之日起|届满|审议案|视为|除.*外')
def parse(q):
    if not 9<=len(q)<=213 or q.count('。')!=1 or not q.endswith('。'):return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,EXCLUDE)):return
    ms=list(MARK.finditer(q))
    if len(ms)!=1:return
    m=ms[0]
    if q.count('后')!=1:return
    verb=m[1];mode=STEPS[verb]
    left=q[:m.end()]
    right=q[m.end():-1]
    if left.startswith(('不','除','未','但','或','前述','其余','自','其他','以下','同时','若','本条第','如','未经','在前','所称','禁止','自本','此外','申请人不','对已','已','与前','或者','其中','以及','已经')):return
    if len(left)<5 or len(left)>149 or len(right)<2 or len(right)>126:return
    if left.count('，')>3 or right.count('，')>4:return
    if re.search('不[予得应再]|未能|未|，或|，同时|，若|，如|不.{0,5}(相关|表决|审议|签订|讨论|提交|确认|提出|同意|通过|批准)|表示异议|之前|不得|没有|或者|依法不|原则上|市民意见后|建议后|意见后|不作|所称|不符合|不宜|未予|如果|如果在|期满|以.*为准|所列|有下列|以.*为依据|无须|早于|尚无|需另|除本|何时|经常.*之后',left):return
    if verb=='通过' and re.search('根据|依据|按照|从|在.*中通过|借助|，通过|方式通过|途径通过|审议未通过',left):return
    if verb in ('成立','完成','办理','签订','收到','确认','提出','决定','确定','公示','生效','施行','公布','修改','备案','登记','审批','审议','讨论','任命','核准','提交','生效') and right.startswith(('对','尚','不','所','行','已','的','生效的','条件','其','可以不','未','是','有下','期间','过','至','或者','仍','同意','无','不再','如','确认','才能不','又','还','将','者','时','需','发生','向其','本条','继续有效','同时','前','才有','及','期限','各','一个','之','除','直接按','不超过')):return
    if right.startswith(('，','、')):body=right[1:]
    else:body=right
    if len(body)<2 or body.startswith(('，','、','及','和','或','且','应当不','除','自','仍','尚','不','届满','在未','没有','未','另','如果','如','若','至','的','发生','同时','任何','期满','不再','其效力','是','有关事项','有下','是否','需要','确需','根据需要','并不','十','二十','三十','四十','五十','六十','七十','八十','九十','一年','二年','三年','有效','因','遇','其中','发现','期限','每年','享受','不满','具有','有权','存在','按照前','为准','意见','即视为','即为')):return
    if re.search('的，|时，|，如|，若|，但|，再由|，另行|，未|，按照前|，其他|如有|如果|应该不|必要时|除.*外|在此之前|，经.*同意|，需经|经批准|同意后|期限届满|无效|需报|，不得|，同时|撤销的|，除|有.*情形|次日|为期|月内|年内|工作日内|日内|小时内|之日|后者|或者不|职权的|情况的|，仍|任期|负法律责任',body):return
    if body.endswith(('之一','或者','和','的','时','期间','以后','之前','以来','以上','以下','以内','期限内','为','情况','除外','。','以及','之外','时间','在','报','则','未','效力的','所列','条件','行为的','为准')):return
    if not re.search('报|提请|告知|可以|通知|方可|予以|申请|交|送|安排|处理|审议|发|执行|公[布示告开]|印发|批准|报送|确定|履行|举行|召开|起草|审批|发展|签发|编制|组织|施行|办理|应当|及时|签订|受理|列入|登[记报载]|生效|启动|调整|提交|讨论|征求|分送|实施|投入|开展|作出|由|领取|选举|负责|移交|决定|建[立设]|任命|收回|备案|答复|撤回|制定|修改|审查|审定|表决|方能|评审|才能|必须|颁布|颁发|送达|转送|授予|纳入|保存|存档|应用|变更|呈送|宣读|归档|接收|确定|宣布|确认|抄送|报告',body):return
    if any(x.count('（')!=x.count('）') or x.count('《')!=x.count('》') for x in (left,body)):return
    return LABEL[mode],mode,left,verb,right
def select(text):
    if '后' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '后' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,left,verb,right=parse(quote)
    assert typ==kind and left!=right
    a,b=('notAccepted','pending') if mode=='positive' else ('inOrder','inOrder')
    option='set_option maxRecDepth 4096 in\n' if len(left)>=88 else ''
    return f'''def check_{tag} : Rule :=
  ⟨"{left}", .{mode}, "{right}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .inOrder ↔ e.scope check_{tag}.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_{tag}.before = .yes ∧ requiredOutcome check_{tag} e = .yes ∧
      e.secondRecorded check_{tag}.next = .yes ∧ ∃ i j, e.position check_{tag}.before = some i ∧
        e.position check_{tag}.next = some j ∧ i < j :=
  order_iff check_{tag} e
{option}example : tests check_{tag} =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .{a}, .{b}, .reversed, .pending, .pending, .pending, .pending] := by rfl'''
