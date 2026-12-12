import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十条（节选）　市、县（市）园林绿化主管部门应当会同自然资源和规划等部门，编制公园体系规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_e469d20e0ef2_10 : Rule := ⟨"市、县（市）园林绿化主管部门应当会同自然资源和规划等部门，编制公园体系规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_e469d20e0ef2_10 (e : Evidence) : review check_e469d20e0ef2_10 e = .met ↔ inOrder check_e469d20e0ef2_10 e :=
  ordered_iff check_e469d20e0ef2_10 e
example : tests check_e469d20e0ef2_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第七条（节选）　市、县（市）人民政府民政部门应当会同自然资源和规划等部门，根据国土空间总体规划、老龄化发展趋势、老年人口分布以及居家社区养老服务需求等情况，编制居家社区养老服务设施专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_c46b76b7736f_7 : Rule := ⟨"市、县（市）人民政府民政部门应当会同自然资源和规划等部门，根据国土空间总体规划、老龄化发展趋势、老年人口分布以及居家社区养老服务需求等情况，编制居家社区养老服务设施专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_c46b76b7736f_7 (e : Evidence) : review check_c46b76b7736f_7 e = .met ↔ inOrder check_c46b76b7736f_7 e :=
  ordered_iff check_c46b76b7736f_7 e
example : tests check_c46b76b7736f_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
