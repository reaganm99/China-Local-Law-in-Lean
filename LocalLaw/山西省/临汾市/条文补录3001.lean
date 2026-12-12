import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十四条（节选）　质询案应当写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_b6a7b4277352_54 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_b6a7b4277352_54 (e : Evidence) :
    review check_b6a7b4277352_54 e = .unmet ↔ deficient check_b6a7b4277352_54 e :=
  gap_iff check_b6a7b4277352_54 e
example : tests check_b6a7b4277352_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十九条（节选）　市地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_832ca0ef4d41_79 : Rule := ⟨"市地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_832ca0ef4d41_79 (e : Evidence) :
    review check_832ca0ef4d41_79 e = .unmet ↔ deficient check_832ca0ef4d41_79 e :=
  gap_iff check_832ca0ef4d41_79 e
example : tests check_832ca0ef4d41_79 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
