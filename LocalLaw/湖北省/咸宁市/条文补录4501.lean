import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三条（节选）　具体保护范围由流域县（市）人民政府划定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_4f9ed77475b2_3 : Rule := ⟨"具体保护范围由流域县（市）人民政府划定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_4f9ed77475b2_3 (e : Evidence) : review check_4f9ed77475b2_3 e = .met ↔ inOrder check_4f9ed77475b2_3 e :=
  ordered_iff check_4f9ed77475b2_3 e
example : tests check_4f9ed77475b2_3 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
