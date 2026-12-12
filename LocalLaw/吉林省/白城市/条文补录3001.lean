import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十五条（节选）　农村人居环境治理基础设施应当明确管护主体。
明确事项核对
-/
def check_b649b4c03e2e_15 : Rule := ⟨"农村人居环境治理基础设施", .specify, none, "明确", "管护主体", []⟩
theorem rule_b649b4c03e2e_15 (e : Evidence) :
    review check_b649b4c03e2e_15 e = .unmet ↔ deficient check_b649b4c03e2e_15 e :=
  gap_iff check_b649b4c03e2e_15 e
example : tests check_b649b4c03e2e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
