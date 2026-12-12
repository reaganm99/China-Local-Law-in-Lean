import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十条（节选）　河道名录应当包括河道名称、起止点、河道长度以及水域面积、主要功能、日常管护单位等内容。
明确事项核对
-/
def check_64c74ade5b74_10 : Rule := ⟨"河道名录", .specify, none, "包括", "河道名称、起止点、河道长度以及水域面积、主要功能、日常管护单位等内容", []⟩
theorem rule_64c74ade5b74_10 (e : Evidence) :
    review check_64c74ade5b74_10 e = .unmet ↔ deficient check_64c74ade5b74_10 e :=
  gap_iff check_64c74ade5b74_10 e
example : tests check_64c74ade5b74_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
