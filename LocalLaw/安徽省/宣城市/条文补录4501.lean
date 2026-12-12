import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第十条（节选）　市管理处管理的水利工程岁修方案由市管理处制定，由市水行政主管部门报市人民政府批准后实施；
报批后单项程序核对
-/
def check_0ce4f9a2b610_10 : Rule := ⟨"市管理处管理的水利工程岁修方案由市管理处制定，由市水行政主管部门", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_0ce4f9a2b610_10 (e : Evidence) : review check_0ce4f9a2b610_10 e = .met ↔ inOrder check_0ce4f9a2b610_10 e :=
  ordered_iff check_0ce4f9a2b610_10 e
example : tests check_0ce4f9a2b610_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
