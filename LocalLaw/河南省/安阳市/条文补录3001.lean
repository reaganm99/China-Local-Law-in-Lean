import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十条（节选）　城市更新片区策划方案应当包括现状调查报告、更新目标、可行性分析、规划建议、资金测算和预期效益。
明确事项核对
-/
def check_5c2b80da91fe_10 : Rule := ⟨"城市更新片区策划方案", .specify, none, "包括", "现状调查报告、更新目标、可行性分析、规划建议、资金测算和预期效益", []⟩
theorem rule_5c2b80da91fe_10 (e : Evidence) :
    review check_5c2b80da91fe_10 e = .unmet ↔ deficient check_5c2b80da91fe_10 e :=
  gap_iff check_5c2b80da91fe_10 e
example : tests check_5c2b80da91fe_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
