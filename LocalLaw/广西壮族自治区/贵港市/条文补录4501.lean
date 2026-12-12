import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十条（节选）　市人民代表大会及其常务委员会通过的地方性法规，报自治区人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_220289818c48_10 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", "报", "自治区人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_220289818c48_10 (e : Evidence) : review check_220289818c48_10 e = .met ↔ inOrder check_220289818c48_10 e :=
  ordered_iff check_220289818c48_10 e
example : tests check_220289818c48_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
