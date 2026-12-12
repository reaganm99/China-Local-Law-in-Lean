import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第十五条（节选）　城市绿化工程的招标文件应当明确投标人具有相应的履约能力、良好的从业信用记录等内容。
明确事项核对
-/
def check_5ac078019551_15 : Rule := ⟨"城市绿化工程的招标文件", .specify, none, "明确", "投标人具有相应的履约能力、良好的从业信用记录等内容", []⟩
theorem rule_5ac078019551_15 (e : Evidence) :
    review check_5ac078019551_15 e = .unmet ↔ deficient check_5ac078019551_15 e :=
  gap_iff check_5ac078019551_15 e
example : tests check_5ac078019551_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
