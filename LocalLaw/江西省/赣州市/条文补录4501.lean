import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第八条（节选）　市、县（市、区）果业管理机构组织编制赣南脐橙产业发展规划，报本级人民政府批准后向社会公布并组织实施。
报批后两项程序核对
-/
def check_b5b0f644db03_8 : Rule := ⟨"市、县（市、区）果业管理机构组织编制赣南脐橙产业发展规划，", "报", "本级人民政府", .approval, .publicNotice, some .organize⟩
theorem rule_b5b0f644db03_8 (e : Evidence) : review check_b5b0f644db03_8 e = .met ↔ inOrder check_b5b0f644db03_8 e :=
  ordered_iff check_b5b0f644db03_8 e
example : tests check_b5b0f644db03_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
