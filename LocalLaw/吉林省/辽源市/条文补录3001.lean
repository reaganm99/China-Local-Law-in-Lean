import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十一条（节选）　煤矿文化遗产的保护标志说明，应当包括煤矿文化遗产的名称，
明确事项核对
-/
def check_734a06b70d45_11 : Rule := ⟨"煤矿文化遗产的保护标志说明，", .specify, none, "包括", "煤矿文化遗产的名称", []⟩
theorem rule_734a06b70d45_11 (e : Evidence) :
    review check_734a06b70d45_11 e = .unmet ↔ deficient check_734a06b70d45_11 e :=
  gap_iff check_734a06b70d45_11 e
example : tests check_734a06b70d45_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
