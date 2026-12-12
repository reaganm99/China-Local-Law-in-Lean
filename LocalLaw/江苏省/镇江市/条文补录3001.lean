import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第十三条（节选）　山体保护规划应当包括山体现状、保护原则、保护目标、山体定位及功能引导、保护控制线、管控措施等内容。
明确事项核对
-/
def check_f497d4000a5c_13 : Rule := ⟨"山体保护规划", .specify, none, "包括", "山体现状、保护原则、保护目标、山体定位及功能引导、保护控制线、管控措施等内容", []⟩
theorem rule_f497d4000a5c_13 (e : Evidence) :
    review check_f497d4000a5c_13 e = .unmet ↔ deficient check_f497d4000a5c_13 e :=
  gap_iff check_f497d4000a5c_13 e
example : tests check_f497d4000a5c_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第五条（节选）　河道名录应当包括河道名称、起止点、河道长度以及水域面积、主要功能、河道管理单位等内容。
明确事项核对
-/
def check_1fdde00d4b74_5 : Rule := ⟨"河道名录", .specify, none, "包括", "河道名称、起止点、河道长度以及水域面积、主要功能、河道管理单位等内容", []⟩
theorem rule_1fdde00d4b74_5 (e : Evidence) :
    review check_1fdde00d4b74_5 e = .unmet ↔ deficient check_1fdde00d4b74_5 e :=
  gap_iff check_1fdde00d4b74_5 e
example : tests check_1fdde00d4b74_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
