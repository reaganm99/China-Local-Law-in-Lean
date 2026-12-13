import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十七条（节选）　候选人的提名人或者推荐人应当向会议如实介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_d46332588422_47 : Rule :=
  ⟨"候选人的提名人或者推荐人应当", "向会议如实介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_d46332588422_47 (e : Evidence) :
    review check_d46332588422_47 e = .both ↔ e.scope = .yes ∧ e.record check_d46332588422_47.first = .yes ∧
    e.record check_d46332588422_47.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d46332588422_47 e
example : tests check_d46332588422_47 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十条（节选）　编制市政设施专项规划和年度建设计划，以及政府投资建设市政设施，应当从生产、生活、区域经济社会发展需要、财政状况和地理、气候特征等实际出发，并科学合理安排市政设施建设资金，
明示并列义务同案核对
-/
def check_2adbdcce9b70_10 : Rule :=
  ⟨"编制市政设施专项规划和年度建设计划，以及政府投资建设市政设施，应当", "从生产、生活、区域经济社会发展需要、财政状况和地理、气候特征等实际出发", "科学合理安排市政设施建设资金"⟩
theorem rule_2adbdcce9b70_10 (e : Evidence) :
    review check_2adbdcce9b70_10 e = .both ↔ e.scope = .yes ∧ e.record check_2adbdcce9b70_10.first = .yes ∧
    e.record check_2adbdcce9b70_10.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_2adbdcce9b70_10 e
example : tests check_2adbdcce9b70_10 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第十九条（节选）　建筑垃圾消纳场、综合利用场接收建筑垃圾，应当查验《建筑垃圾收集运输证》复印件、《建筑垃圾运输车辆登记证》和《建筑垃圾收集运输协议》，并对产生单、运输单、处置单进行登记，
明示并列义务同案核对
-/
def check_93474a5f59a9_19 : Rule :=
  ⟨"建筑垃圾消纳场、综合利用场接收建筑垃圾，应当", "查验《建筑垃圾收集运输证》复印件、《建筑垃圾运输车辆登记证》和《建筑垃圾收集运输协议》", "对产生单、运输单、处置单进行登记"⟩
theorem rule_93474a5f59a9_19 (e : Evidence) :
    review check_93474a5f59a9_19 e = .both ↔ e.scope = .yes ∧ e.record check_93474a5f59a9_19.first = .yes ∧
    e.record check_93474a5f59a9_19.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_93474a5f59a9_19 e
example : tests check_93474a5f59a9_19 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
