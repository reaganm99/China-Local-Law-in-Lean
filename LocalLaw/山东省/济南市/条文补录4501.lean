import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十条（节选）　市、县（市）民政部门应当拟定地名有偿冠名项目方案，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_d29f06259dff_20 : Rule := ⟨"市、县（市）民政部门应当拟定地名有偿冠名项目方案，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_d29f06259dff_20 (e : Evidence) : review check_d29f06259dff_20 e = .met ↔ inOrder check_d29f06259dff_20 e :=
  ordered_iff check_d29f06259dff_20 e
example : tests check_d29f06259dff_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
