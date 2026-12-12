import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第十四条（节选）　村庄规划应当明确自然村的主要进出通道、供水及排污设施、生活垃圾收集设施等村庄基础设施和公共服务设施的布局，
明确事项核对
-/
def check_598401ebae92_14 : Rule := ⟨"村庄规划", .specify, none, "明确", "自然村的主要进出通道、供水及排污设施、生活垃圾收集设施等村庄基础设施和公共服务设施的布局", []⟩
theorem rule_598401ebae92_14 (e : Evidence) :
    review check_598401ebae92_14 e = .unmet ↔ deficient check_598401ebae92_14 e :=
  gap_iff check_598401ebae92_14 e
example : tests check_598401ebae92_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
