import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十一条（节选）　有关专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_463c8cd5aa99_51 : Rule := ⟨"有关专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_463c8cd5aa99_51 (e : Evidence) :
    review check_463c8cd5aa99_51 e = .unmet ↔ deficient check_463c8cd5aa99_51 e :=
  gap_iff check_463c8cd5aa99_51 e
example : tests check_463c8cd5aa99_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
