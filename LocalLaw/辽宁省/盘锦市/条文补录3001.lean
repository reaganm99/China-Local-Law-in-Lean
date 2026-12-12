import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第八条（节选）　气象灾害防御规划应当包括气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容。
明确事项核对
-/
def check_5f91d40d7d95_8 : Rule := ⟨"气象灾害防御规划", .specify, none, "包括", "气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容", []⟩
theorem rule_5f91d40d7d95_8 (e : Evidence) :
    review check_5f91d40d7d95_8 e = .unmet ↔ deficient check_5f91d40d7d95_8 e :=
  gap_iff check_5f91d40d7d95_8 e
example : tests check_5f91d40d7d95_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
