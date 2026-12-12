import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第三条（节选）　市区内河名录应当包括市区内河名称、起止点、管理事项等内容。
明确事项核对
-/
def check_f69eb893d04a_3 : Rule := ⟨"市区内河名录", .specify, none, "包括", "市区内河名称、起止点、管理事项等内容", []⟩
theorem rule_f69eb893d04a_3 (e : Evidence) :
    review check_f69eb893d04a_3 e = .unmet ↔ deficient check_f69eb893d04a_3 e :=
  gap_iff check_f69eb893d04a_3 e
example : tests check_f69eb893d04a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
