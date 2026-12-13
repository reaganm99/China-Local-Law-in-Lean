import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十条（节选）　文化行政主管部门负责保护区专项保护规划的制定，专项保护规划应当委托有资质的规划设计单位编制，经专家评审同意后，由本级人民政府批准组织实施。
指定事件之后的办理记录
-/
def check_008e04bcb31b_30 : Rule :=
  ⟨"文化行政主管部门负责保护区专项保护规划的制定，专项保护规划应当委托有资质的规划设计单位编制，经专家评审同意", "由本级人民政府批准组织实施", .after⟩
theorem rule_008e04bcb31b_30 (e : Evidence) :
    recordedInPhase check_008e04bcb31b_30 e = true ↔ e.sameCase = true ∧
    e.context check_008e04bcb31b_30.anchor = .yes ∧ e.occurrence check_008e04bcb31b_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_008e04bcb31b_30.mode e = true :=
  timing_iff check_008e04bcb31b_30 e
example : tests check_008e04bcb31b_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
