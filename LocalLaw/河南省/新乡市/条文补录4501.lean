import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第九条（节选）　二级、三级古树分别由市、县（市）、区古树名木主管部门认定，报同级人民政府批准后公布。
报批后单项程序核对
-/
def check_41c80db29a2b_9 : Rule := ⟨"二级、三级古树分别由市、县（市）、区古树名木主管部门认定，", "报", "同级人民政府", .approval, .publish, none⟩
theorem rule_41c80db29a2b_9 (e : Evidence) : review check_41c80db29a2b_9 e = .met ↔ inOrder check_41c80db29a2b_9 e :=
  ordered_iff check_41c80db29a2b_9 e
example : tests check_41c80db29a2b_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
