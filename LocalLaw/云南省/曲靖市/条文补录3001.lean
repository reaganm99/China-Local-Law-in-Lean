import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十三条（节选）　审议项目应当明确地方性法规草案的起草单位、负责初步审议的有关委员会和提请审议的时间。
明确事项核对
-/
def check_79d7e9ae22cb_13 : Rule := ⟨"审议项目", .specify, none, "明确", "地方性法规草案的起草单位、负责初步审议的有关委员会和提请审议的时间", []⟩
theorem rule_79d7e9ae22cb_13 (e : Evidence) :
    review check_79d7e9ae22cb_13 e = .unmet ↔ deficient check_79d7e9ae22cb_13 e :=
  gap_iff check_79d7e9ae22cb_13 e
example : tests check_79d7e9ae22cb_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
