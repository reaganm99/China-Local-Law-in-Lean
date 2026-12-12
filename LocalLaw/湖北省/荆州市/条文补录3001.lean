import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第九条（节选）　公共停车场年度建设计划应当包括建设主体、责任单位、建设时序、投资规模、资金来源和停车泊位数量等内容。
明确事项核对
-/
def check_e7e4a3396f0b_9 : Rule := ⟨"公共停车场年度建设计划", .specify, none, "包括", "建设主体、责任单位、建设时序、投资规模、资金来源和停车泊位数量等内容", []⟩
theorem rule_e7e4a3396f0b_9 (e : Evidence) :
    review check_e7e4a3396f0b_9 e = .unmet ↔ deficient check_e7e4a3396f0b_9 e :=
  gap_iff check_e7e4a3396f0b_9 e
example : tests check_e7e4a3396f0b_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
