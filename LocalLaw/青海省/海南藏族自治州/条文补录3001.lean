import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第十四条（节选）　供热单位与热用户应当签订供用热合同。
签署事项核对
-/
def check_9c863a61df97_14 : Rule := ⟨"供热单位与热用户", .sign, none, "签订", "供用热合同", []⟩
theorem rule_9c863a61df97_14 (e : Evidence) :
    review check_9c863a61df97_14 e = .unmet ↔ deficient check_9c863a61df97_14 e :=
  gap_iff check_9c863a61df97_14 e
example : tests check_9c863a61df97_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
