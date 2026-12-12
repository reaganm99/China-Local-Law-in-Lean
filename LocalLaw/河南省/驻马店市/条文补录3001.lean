import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第十二条（节选）　山体保护规划应当包括保护名录、保护范围、法定图则、保护措施、修复治理以及其他有关事项。
明确事项核对
-/
def check_5feb71f4ca71_12 : Rule := ⟨"山体保护规划", .specify, none, "包括", "保护名录、保护范围、法定图则、保护措施、修复治理以及其他有关事项", []⟩
theorem rule_5feb71f4ca71_12 (e : Evidence) :
    review check_5feb71f4ca71_12 e = .unmet ↔ deficient check_5feb71f4ca71_12 e :=
  gap_iff check_5feb71f4ca71_12 e
example : tests check_5feb71f4ca71_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
