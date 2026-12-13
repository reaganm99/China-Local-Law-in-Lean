import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第十七条（节选）　有关活动结束后，临时设置的停车区域、路内停车泊位应当及时撤除。
指定事件之后的办理记录
-/
def check_f48c7f0b6012_17 : Rule :=
  ⟨"有关活动结束", "临时设置的停车区域、路内停车泊位应当及时撤除", .after⟩
theorem rule_f48c7f0b6012_17 (e : Evidence) :
    recordedInPhase check_f48c7f0b6012_17 e = true ↔ e.sameCase = true ∧
    e.context check_f48c7f0b6012_17.anchor = .yes ∧ e.occurrence check_f48c7f0b6012_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f48c7f0b6012_17.mode e = true :=
  timing_iff check_f48c7f0b6012_17 e
example : tests check_f48c7f0b6012_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
