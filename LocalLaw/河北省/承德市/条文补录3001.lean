import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十八条（节选）　供热单位与热用户应当依法签定供用热合同。
签署事项核对
-/
def check_8bd86154a2e1_18 : Rule := ⟨"供热单位与热用户", .sign, some "依法", "签定", "供用热合同", []⟩
theorem rule_8bd86154a2e1_18 (e : Evidence) :
    review check_8bd86154a2e1_18 e = .unmet ↔ deficient check_8bd86154a2e1_18 e :=
  gap_iff check_8bd86154a2e1_18 e
example : tests check_8bd86154a2e1_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
