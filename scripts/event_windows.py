"""文内事件与办理时点的关系。只处理明示先后和期间，不推断期限起算日。"""
import re
from conditional_routes import safe,clean,EXCEPTION,DROP
LABEL={'before':'指定事件之前的办理记录','within':'活动期间的办理记录','after':'指定事件之后的办理记录'}
KINDS=set(LABEL.values())
MARK=re.compile('之前|之后|期间|前|后')
HEAD=re.compile('(.{3,136}?)(之前|之后|期间|前|后)，(.{3,163})。')
END=re.compile(
    '通过|交付|完成|批准|备案|申请|签订|登记|验收|评估|选举|实施|取得|公布|举行|生效|到期|确定|办理|听证|审查|会议|开工|复工|竣工|开业|审议|设立|成立|确认|讨论|审定|同意|决定|执行|制定|变更|提出|许可|表决|终止|开始|结束|召开|开会|闭会|发布|届满|施行|届期|解散|送达|公告|批准公布|使用'
    '|处理|考核|落实|支付|调整|核准|协商|签署|听取意见|编制|审核|通知|投票|审理|核实|离任|调查|转让|收回|选定|报批|清算|出让|审核通过|迁移|录用|接收|投产|报送|发放|暂停|交接|批准实施|发给|审计|公开|修改|批准设立|协议|建设|调查核实|收取|注册|受理|满|审查批准|建设项目|执照|许可证|报告|决'
    '议|通知书|立项|任职|申请书|方案|规划|意见|证明|材料|之日|手续|决定书|文件|证书|批复|合同|完毕|改正|选择|履行|移交|审查同意|作出|交易|征收|决定公布|调解|办理登记|缴纳|复议|复核|入职|公示|信任投票'
)
BAD=re.compile('以及其后|先后|事后|此后|此前|前后|之前和|现在|目前|的同时|届满.{1,6}日前|届满.{1,6}后|在此之前|最后|然后|此项|今后|其后|事前|事后|动工前后|现行|适用本|属于|视为|不适用|前次|假如|之前或者|之前或|之前及|以后|以前|从此|以上|以下|一旦|如果|特殊情况|除非|其他规定|不予|改为|不再|不具备|不需|没有|无需|免于|直至|已经|仍然|未能|原来|本条例施行|本办法施行|本规定施行|本法规施行|本决定施行|本细则施行|生效之日|日内|个工作日|月内|年内|小时内|期限内|逾期|以内|少于|不得超过')
ACTION=re.compile(
    '必须|应当|可以|有权|负责|由|办理|进行|出具|发给|听取|审议|设立|提出|提交|报送|召开|组织|予以|确认|决定|报请|作出|通知|履行|公示|向|公布|公开|发放|按照|根据|确定|实施|执行|依照|安排|举行|报告|发表|审查|方可|先行|提供|交付|给予|支付|收取|移交|采用|推选|表决|讨论|接受|要求|颁发|'
    '送交|收回|处置|登记|分配|选举|核实|填发|宣布|签订|实行|报|编制|补选|递交|成立|核发|制作|送达|征求'
)
def parse(q):
    m=HEAD.fullmatch(q)
    if not m or not safe(q) or EXCEPTION.search(q) or DROP.search(q) or BAD.search(q):return
    head,link,act=m.groups()
    if len(re.findall('(?:前|后|期间)，',q))!=1:return
    if re.search('个?月$|[一二三四五六七八九十百千万两0-9]+(?:年|日|天|时|小时|周|个月|分钟|工作日|学期|届|年底|月底|日前|日之)$|以前|以后|届满前|截止|此前|其后|未按|不按|不得|禁止|严禁|或者在|的，|按照规定的|原先|当年|在本|自本|未办理|今年|一年|同时|一律|撤销后|只有|不符合|如不',head):return
    if link=='期间':
        if not re.search('会|审议|履职|任职|选举|审查|建设|保修|公示|办理|调解|活动|施工|征求意见|经营|工作|服务|合同|流转|任期|租赁|保护|交接|参与|学习|休假|实习|休会|培训|使用',head):return
        mode='within'
    else:
        if not any(n.end()==len(head) for n in END.finditer(head)):return
        mode='before' if link.endswith('前') else 'after'
    if not ACTION.search(act) or re.search('不得|禁止|严禁|的，|之后|之前|期间|以后|以前|另行规定|不应|时，|原有|再次|以内|有效期|仍未|，但|直至|不用|作废|无需|不计|不适用',act):return
    if any(w.count(a)!=w.count(b) for w in (head,act) for a,b in [('（','）'),('《','》'),('“','”')]):return
    if act.startswith(('即为','不','若','如','但','未','或者','其后','还未','尚未','仍','且','方能不')) or act.endswith(('等','之前','之后','内','时','的','之一','方可','为止')):return
    return LABEL[mode],mode,head,link,act
def select(text):
    if not re.search('前，|后，|期间，',text):return
    x=clean(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

'''
def render_clause(tag,kind,quote):
    typ,mode,head,link,act=parse(quote)
    assert typ==kind and head+link+'，'+act+'。'==quote
    probe=', '.join(str(mode==k).lower() for k in ['before','within','within','within','after'])
    return f'''def check_{tag} : Rule :=
  ⟨"{head}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    recordedInPhase check_{tag} e = true ↔ e.sameCase = true ∧
    e.context check_{tag}.anchor = .yes ∧ e.occurrence check_{tag}.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_{tag}.mode e = true :=
  timing_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, false, false, false, {probe}] := by rfl'''
