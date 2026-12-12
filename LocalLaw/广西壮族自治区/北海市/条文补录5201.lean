import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第二十三条（节选）　市、县（区）网格化服务管理机构应当对网格化服务管理工作进行综合评价，对在网格化服务管理工作中表现优秀的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_bd1c3c02e585_23 : Rule :=
  ⟨"市、县（区）网格化服务管理机构应当对网格化服务管理工作进行综合评价，对在网格化服务管理工作中表现优秀的单位和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_bd1c3c02e585_23 (e : Evidence) :
    review check_bd1c3c02e585_23 e = .conforms ↔ aligned check_bd1c3c02e585_23 e :=
  aligned_iff check_bd1c3c02e585_23 e
example : tests check_bd1c3c02e585_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
