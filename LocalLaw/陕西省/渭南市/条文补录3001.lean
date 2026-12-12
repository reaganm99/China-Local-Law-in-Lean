import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十一条（节选）　一般湿地名录应当明确湿地的名称、类型、保护级别、保护范围、土地权属、主管部门、责任单位等事项。
明确事项核对
-/
def check_fa2fa2b150d9_11 : Rule := ⟨"一般湿地名录", .specify, none, "明确", "湿地的名称、类型、保护级别、保护范围、土地权属、主管部门、责任单位等事项", []⟩
theorem rule_fa2fa2b150d9_11 (e : Evidence) :
    review check_fa2fa2b150d9_11 e = .unmet ↔ deficient check_fa2fa2b150d9_11 e :=
  gap_iff check_fa2fa2b150d9_11 e
example : tests check_fa2fa2b150d9_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
