import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十一条（节选）　有关专门委员会的审议意见应当包括立法的必要性，
明确事项核对
-/
def check_a4c7a87c16d3_41 : Rule := ⟨"有关专门委员会的审议意见", .specify, none, "包括", "立法的必要性", []⟩
theorem rule_a4c7a87c16d3_41 (e : Evidence) :
    review check_a4c7a87c16d3_41 e = .unmet ↔ deficient check_a4c7a87c16d3_41 e :=
  gap_iff check_a4c7a87c16d3_41 e
example : tests check_a4c7a87c16d3_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七十七条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_a4c7a87c16d3_77 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_a4c7a87c16d3_77 (e : Evidence) :
    review check_a4c7a87c16d3_77 e = .unmet ↔ deficient check_a4c7a87c16d3_77 e :=
  gap_iff check_a4c7a87c16d3_77 e
example : tests check_a4c7a87c16d3_77 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
