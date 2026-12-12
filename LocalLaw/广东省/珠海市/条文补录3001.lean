import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第九条（节选）　城市总体规划中的专项规划应当包括地下管线系统。
明确事项核对
-/
def check_e5f1db6603dc_9 : Rule := ⟨"城市总体规划中的专项规划", .specify, none, "包括", "地下管线系统", []⟩
theorem rule_e5f1db6603dc_9 (e : Evidence) :
    review check_e5f1db6603dc_9 e = .unmet ↔ deficient check_e5f1db6603dc_9 e :=
  gap_iff check_e5f1db6603dc_9 e
example : tests check_e5f1db6603dc_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
