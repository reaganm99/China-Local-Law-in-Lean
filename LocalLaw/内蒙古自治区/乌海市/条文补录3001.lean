import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第五十条（节选）　地方性法规标题的题注应当载明制定机关、批准机关和通过日期、批准日期。
明示记载内容核对
-/
def check_41f2a22450c3_50 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关", ["批准机关和通过日期", "批准日期"]⟩
theorem rule_41f2a22450c3_50 (e : Evidence) :
    review check_41f2a22450c3_50 e = .unmet ↔ deficient check_41f2a22450c3_50 e :=
  gap_iff check_41f2a22450c3_50 e
example : tests check_41f2a22450c3_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
