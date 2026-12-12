import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第七条（节选）　旅游发展规划应当包括旅游业发展的总体要求和发展目标，
明确事项核对
-/
def check_b96a6069c042_7 : Rule := ⟨"旅游发展规划", .specify, none, "包括", "旅游业发展的总体要求和发展目标", []⟩
theorem rule_b96a6069c042_7 (e : Evidence) :
    review check_b96a6069c042_7 e = .unmet ↔ deficient check_b96a6069c042_7 e :=
  gap_iff check_b96a6069c042_7 e
example : tests check_b96a6069c042_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
