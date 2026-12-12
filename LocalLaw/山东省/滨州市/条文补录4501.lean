import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第五条（节选）　市、县（市、区）供热专项规划由供热主管部门依据国土空间总体规划组织编制，按照法定程序报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_5d7cb166ef77_5 : Rule := ⟨"市、县（市、区）供热专项规划由供热主管部门依据国土空间总体规划组织编制，按照法定程序", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_5d7cb166ef77_5 (e : Evidence) : review check_5d7cb166ef77_5 e = .met ↔ inOrder check_5d7cb166ef77_5 e :=
  ordered_iff check_5d7cb166ef77_5 e
example : tests check_5d7cb166ef77_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
