import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第十六条（节选）　禁止使用高排放非道路移动机械的区域，由生态环境主管部门会同相关部门提出方案，报同级人民政府批准后公布。
报批后单项程序核对
-/
def check_ff0cf2901f4f_16 : Rule := ⟨"禁止使用高排放非道路移动机械的区域，由生态环境主管部门会同相关部门提出方案，", "报", "同级人民政府", .approval, .publish, none⟩
theorem rule_ff0cf2901f4f_16 (e : Evidence) : review check_ff0cf2901f4f_16 e = .met ↔ inOrder check_ff0cf2901f4f_16 e :=
  ordered_iff check_ff0cf2901f4f_16 e
example : tests check_ff0cf2901f4f_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
