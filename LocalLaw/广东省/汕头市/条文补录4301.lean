import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十一条（节选）　市、区（县）级河长履行下列主要职责：（一）协调和督促解决责任河湖治理管护的重点难点问题；（二）建立区域间协同机制，协调责任河湖上下游、左右岸、干支流、江河交汇处等水情复杂河段的联防联控工作；（三）建立部门联动协作机制，督促相关责任单位依法履行河湖治理管护职责和查处相关违法行为；（四）开展河湖巡查工作，市河长每季度巡查不少于一次，区（县）河长每月巡查不少于一次；（五）组织对本级河长制工作责任单位、下一级河长履行责任河湖治理管护职责情况进行监督指导；（六）完成上级河长和本级总河长交办的任务；（七）国家、省和市规定的其他职责。
逐项分工核对
-/
def check_41ed45dc8920_11 : Rule := ⟨.responsibility, "市、区（县）级河长履行下列主要职责：", ["协调和督促解决责任河湖治理管护的重点难点问题", "建立区域间协同机制，协调责任河湖上下游、左右岸、干支流、江河交汇处等水情复杂河段的联防联控工作", "建立部门联动协作机制，督促相关责任单位依法履行河湖治理管护职责和查处相关违法行为", "开展河湖巡查工作，市河长每季度巡查不少于一次，区（县）河长每月巡查不少于一次", "组织对本级河长制工作责任单位、下一级河长履行责任河湖治理管护职责情况进行监督指导", "完成上级河长和本级总河长交办的任务", "国家、省和市规定的其他职责"]⟩
theorem rule_41ed45dc8920_11 (e : Evidence) (k : Nat) (s : String) (h : check_41ed45dc8920_11.items[k]? = some s) :
    (review check_41ed45dc8920_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_41ed45dc8920_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_41ed45dc8920_11 e k s h, applicable check_41ed45dc8920_11 e k s h⟩
example : probes check_41ed45dc8920_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十四条（节选）　各级河长制工作机构履行下列主要职责：（一）拟订河长制相关制度，开展河长制协调、指导、监督、考核以及宣传培训等工作；（二）组织协调河湖治理管护过程中涉及的信息资源共享工作；（三）按照一河一策、一湖（库）一策原则，组织编制本行政区域内主要河湖治理管护方案；（四）落实本级总河长、河长交办事项，负责下级河长、河长制工作机构报告和公众投诉举报事项的分办、督办工作；（五）国家、省和市规定的其他职责。
逐项分工核对
-/
def check_41ed45dc8920_14 : Rule := ⟨.responsibility, "各级河长制工作机构履行下列主要职责：", ["拟订河长制相关制度，开展河长制协调、指导、监督、考核以及宣传培训等工作", "组织协调河湖治理管护过程中涉及的信息资源共享工作", "按照一河一策、一湖（库）一策原则，组织编制本行政区域内主要河湖治理管护方案", "落实本级总河长、河长交办事项，负责下级河长、河长制工作机构报告和公众投诉举报事项的分办、督办工作", "国家、省和市规定的其他职责"]⟩
theorem rule_41ed45dc8920_14 (e : Evidence) (k : Nat) (s : String) (h : check_41ed45dc8920_14.items[k]? = some s) :
    (review check_41ed45dc8920_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_41ed45dc8920_14 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_41ed45dc8920_14 e k s h, applicable check_41ed45dc8920_14 e k s h⟩
example : probes check_41ed45dc8920_14 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第十七条（节选）　青年志愿者享有下列权利：（一）参加青年志愿服务活动；（二）获得与志愿服务相关的真实完整信息和物质安全保障；（三）获得志愿服务所需的教育和培训；（四）拒绝参加超出约定范围的服务活动；（五）对青年志愿服务组织的工作提出批评、建议和进行监督；（六）有困难时获得青年志愿服务组织的帮助；（七）退出青年志愿服务组织；（八）法律、法规及青年志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_5c67d4ab7ea2_17 : Rule := ⟨.right, "青年志愿者享有下列权利：", ["参加青年志愿服务活动", "获得与志愿服务相关的真实完整信息和物质安全保障", "获得志愿服务所需的教育和培训", "拒绝参加超出约定范围的服务活动", "对青年志愿服务组织的工作提出批评、建议和进行监督", "有困难时获得青年志愿服务组织的帮助", "退出青年志愿服务组织", "法律、法规及青年志愿服务组织章程规定的其他权利"]⟩
theorem rule_5c67d4ab7ea2_17 (e : Evidence) (k : Nat) (s : String) (h : check_5c67d4ab7ea2_17.items[k]? = some s) :
    (review check_5c67d4ab7ea2_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5c67d4ab7ea2_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_5c67d4ab7ea2_17 e k s h, applicable check_5c67d4ab7ea2_17 e k s h⟩
example : probes check_5c67d4ab7ea2_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
