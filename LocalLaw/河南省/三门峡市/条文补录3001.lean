import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第十一条（节选）　山体保护专项规划应当包括山体保护名录、保护级别、保护范围、法定图则、保护措施、修复治理等内容。
明确事项核对
-/
def check_1f33dbecf7bf_11 : Rule := ⟨"山体保护专项规划", .specify, none, "包括", "山体保护名录、保护级别、保护范围、法定图则、保护措施、修复治理等内容", []⟩
theorem rule_1f33dbecf7bf_11 (e : Evidence) :
    review check_1f33dbecf7bf_11 e = .unmet ↔ deficient check_1f33dbecf7bf_11 e :=
  gap_iff check_1f33dbecf7bf_11 e
example : tests check_1f33dbecf7bf_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
