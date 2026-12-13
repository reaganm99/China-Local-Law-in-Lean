import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十三条（节选）　村民委员会应当合理解决村母婴保健人员的补贴、奖励和待遇，
办理程度核对
-/
def check_2d953da17fac_33 : Rule := ⟨"村民委员会", .quality, "合理", "解决村母婴保健人员的补贴、奖励和待遇"⟩
theorem rule_2d953da17fac_33 (e : Evidence) :
    review check_2d953da17fac_33 e = .met ↔ fulfilled check_2d953da17fac_33 e :=
  met_iff check_2d953da17fac_33 e
example : tests check_2d953da17fac_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
