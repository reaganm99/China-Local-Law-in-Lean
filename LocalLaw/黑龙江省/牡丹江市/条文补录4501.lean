import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_6a4070e826e5_46 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会", "报", "省人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_6a4070e826e5_46 (e : Evidence) : review check_6a4070e826e5_46 e = .met ↔ inOrder check_6a4070e826e5_46 e :=
  ordered_iff check_6a4070e826e5_46 e
example : tests check_6a4070e826e5_46 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
