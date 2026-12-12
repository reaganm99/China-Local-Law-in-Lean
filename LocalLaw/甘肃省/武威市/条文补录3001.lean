import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十三条（节选）　城市绿地系统规划应当明确绿化目标、规划布局、各类绿地的面积和控制原则；
明确事项核对
-/
def check_4ab6886f219c_13 : Rule := ⟨"城市绿地系统规划", .specify, none, "明确", "绿化目标、规划布局、各类绿地的面积和控制原则", []⟩
theorem rule_4ab6886f219c_13 (e : Evidence) :
    review check_4ab6886f219c_13 e = .unmet ↔ deficient check_4ab6886f219c_13 e :=
  gap_iff check_4ab6886f219c_13 e
example : tests check_4ab6886f219c_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
