import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第五条（节选）　市生态环境主管部门根据本市大气环境质量改善目标，会同有关部门制定管控方案，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_6aecc2db863b_5 : Rule := ⟨"市生态环境主管部门根据本市大气环境质量改善目标，会同有关部门制定管控方案，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_6aecc2db863b_5 (e : Evidence) : review check_6aecc2db863b_5 e = .met ↔ inOrder check_6aecc2db863b_5 e :=
  ordered_iff check_6aecc2db863b_5 e
example : tests check_6aecc2db863b_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
