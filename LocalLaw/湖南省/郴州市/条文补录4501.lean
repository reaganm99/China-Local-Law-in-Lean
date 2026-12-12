import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十条（节选）　具体办法由市人民政府风景名胜区主管部门制定，报市人民政府同意后实施。
报批后单项程序核对
-/
def check_2e11101802d3_30 : Rule := ⟨"具体办法由市人民政府风景名胜区主管部门制定，", "报", "市人民政府", .consent, .implement, none⟩
theorem rule_2e11101802d3_30 (e : Evidence) : review check_2e11101802d3_30 e = .met ↔ inOrder check_2e11101802d3_30 e :=
  ordered_iff check_2e11101802d3_30 e
example : tests check_2e11101802d3_30 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
