import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会通过的地方性法规，报请省人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_66c67b599b06_49 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", "报请", "省人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_66c67b599b06_49 (e : Evidence) : review check_66c67b599b06_49 e = .met ↔ inOrder check_66c67b599b06_49 e :=
  ordered_iff check_66c67b599b06_49 e
example : tests check_66c67b599b06_49 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
