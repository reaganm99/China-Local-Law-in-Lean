import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十二条（节选）　养老志愿服务时间储蓄具体办法由市民政部门制定，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_ea2533851d58_52 : Rule := ⟨"养老志愿服务时间储蓄具体办法由市民政部门制定，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_ea2533851d58_52 (e : Evidence) : review check_ea2533851d58_52 e = .met ↔ inOrder check_ea2533851d58_52 e :=
  ordered_iff check_ea2533851d58_52 e
example : tests check_ea2533851d58_52 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
