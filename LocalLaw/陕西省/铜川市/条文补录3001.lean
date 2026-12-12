import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十六条（节选）　照金革命旧址应当明确保护管理责任人，
明确事项核对
-/
def check_0b59817a509b_16 : Rule := ⟨"照金革命旧址", .specify, none, "明确", "保护管理责任人", []⟩
theorem rule_0b59817a509b_16 (e : Evidence) :
    review check_0b59817a509b_16 e = .unmet ↔ deficient check_0b59817a509b_16 e :=
  gap_iff check_0b59817a509b_16 e
example : tests check_0b59817a509b_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
