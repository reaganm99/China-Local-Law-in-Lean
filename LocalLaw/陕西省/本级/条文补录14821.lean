import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十五条（节选）　〔处置与删除〕公共信用信息工作机构处理异议申请期间，应当暂停披露该异议信息。
活动期间的办理记录
-/
def check_dc5012fa6e24_35 : Rule :=
  ⟨"〔处置与删除〕公共信用信息工作机构处理异议申请", "应当暂停披露该异议信息", .within⟩
theorem rule_dc5012fa6e24_35 (e : Evidence) :
    recordedInPhase check_dc5012fa6e24_35 e = true ↔ e.sameCase = true ∧
    e.context check_dc5012fa6e24_35.anchor = .yes ∧ e.occurrence check_dc5012fa6e24_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dc5012fa6e24_35.mode e = true :=
  timing_iff check_dc5012fa6e24_35 e
example : tests check_dc5012fa6e24_35 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
