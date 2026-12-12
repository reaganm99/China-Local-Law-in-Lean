import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第七条（节选）　县级河道和乡级河道名录，由县（市、区）水行政主管部门确定，报同级人民政府批准后公布。
报批后单项程序核对
-/
def check_18b4a453138b_7 : Rule := ⟨"县级河道和乡级河道名录，由县（市、区）水行政主管部门确定，", "报", "同级人民政府", .approval, .publish, none⟩
theorem rule_18b4a453138b_7 (e : Evidence) : review check_18b4a453138b_7 e = .met ↔ inOrder check_18b4a453138b_7 e :=
  ordered_iff check_18b4a453138b_7 e
example : tests check_18b4a453138b_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
