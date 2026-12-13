import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十六条（节选）　主席团审查通过后，印发会议，并将关于批准全市国民经济和社会发展计划的决议草案，关于批准市本级预算及上年度市本级预算执行情况的报告的决议草案提请大会全体会议表决。
指定事件之后的办理记录
-/
def check_04048ecbfdd0_36 : Rule :=
  ⟨"主席团审查通过", "印发会议，并将关于批准全市国民经济和社会发展计划的决议草案，关于批准市本级预算及上年度市本级预算执行情况的报告的决议草案提请大会全体会议表决", .after⟩
theorem rule_04048ecbfdd0_36 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_36 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_36.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_36.mode e = true :=
  timing_iff check_04048ecbfdd0_36 e
example : tests check_04048ecbfdd0_36 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
