import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十九条（节选）　市、县（市、区）人民政府环境保护行政主管部门会同水利等部门制定水网水污染防治规划，报上级人民政府批准后实施。
报批后单项程序核对
-/
def check_f6018a5a9fe2_29 : Rule := ⟨"市、县（市、区）人民政府环境保护行政主管部门会同水利等部门制定水网水污染防治规划，", "报", "上级人民政府", .approval, .implement, none⟩
theorem rule_f6018a5a9fe2_29 (e : Evidence) : review check_f6018a5a9fe2_29 e = .met ↔ inOrder check_f6018a5a9fe2_29 e :=
  ordered_iff check_f6018a5a9fe2_29 e
example : tests check_f6018a5a9fe2_29 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
