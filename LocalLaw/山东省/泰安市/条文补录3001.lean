import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十三条（节选）　建设单位与施工单位签订的施工承包合同，应当明确施工单位的扬尘污染防治责任。
明确事项核对
-/
def check_0e8a7e200f7a_23 : Rule := ⟨"建设单位与施工单位签订的施工承包合同，", .specify, none, "明确", "施工单位的扬尘污染防治责任", []⟩
theorem rule_0e8a7e200f7a_23 (e : Evidence) :
    review check_0e8a7e200f7a_23 e = .unmet ↔ deficient check_0e8a7e200f7a_23 e :=
  gap_iff check_0e8a7e200f7a_23 e
example : tests check_0e8a7e200f7a_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
