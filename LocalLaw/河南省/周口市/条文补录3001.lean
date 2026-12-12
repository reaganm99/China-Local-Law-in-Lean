import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第七条（节选）　公园名录应当包括公园名称、类别、等级、位置、面积、四至范围和管理单位等内容。
明确事项核对
-/
def check_e469d20e0ef2_7 : Rule := ⟨"公园名录", .specify, none, "包括", "公园名称、类别、等级、位置、面积、四至范围和管理单位等内容", []⟩
theorem rule_e469d20e0ef2_7 (e : Evidence) :
    review check_e469d20e0ef2_7 e = .unmet ↔ deficient check_e469d20e0ef2_7 e :=
  gap_iff check_e469d20e0ef2_7 e
example : tests check_e469d20e0ef2_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
