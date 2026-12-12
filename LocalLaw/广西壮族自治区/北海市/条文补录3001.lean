import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十四条（节选）　审议意见的内容应当包括制定该法规的必要性，
明确事项核对
-/
def check_321b9ca12ad7_34 : Rule := ⟨"审议意见的内容", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_321b9ca12ad7_34 (e : Evidence) :
    review check_321b9ca12ad7_34 e = .unmet ↔ deficient check_321b9ca12ad7_34 e :=
  gap_iff check_321b9ca12ad7_34 e
example : tests check_321b9ca12ad7_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
