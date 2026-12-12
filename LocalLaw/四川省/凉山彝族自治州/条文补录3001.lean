import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十条（节选）　年度立法计划应当包含立法项目、提案人、起草主体、送审时间等内容。
明确事项核对
-/
def check_c870e5fa9ef4_10 : Rule := ⟨"年度立法计划", .specify, none, "包含", "立法项目、提案人、起草主体、送审时间等内容", []⟩
theorem rule_c870e5fa9ef4_10 (e : Evidence) :
    review check_c870e5fa9ef4_10 e = .unmet ↔ deficient check_c870e5fa9ef4_10 e :=
  gap_iff check_c870e5fa9ef4_10 e
example : tests check_c870e5fa9ef4_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
