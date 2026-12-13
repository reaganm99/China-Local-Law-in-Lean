import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第二十五条（节选）　应对响应结束后，市、县（市、区）人民政府应当及时开展应对预案实施情况的评估，适时修改完善应对预案。
指定事件之后的办理记录
-/
def check_a75f9036b285_25 : Rule :=
  ⟨"应对响应结束", "市、县（市、区）人民政府应当及时开展应对预案实施情况的评估，适时修改完善应对预案", .after⟩
theorem rule_a75f9036b285_25 (e : Evidence) :
    recordedInPhase check_a75f9036b285_25 e = true ↔ e.sameCase = true ∧
    e.context check_a75f9036b285_25.anchor = .yes ∧ e.occurrence check_a75f9036b285_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a75f9036b285_25.mode e = true :=
  timing_iff check_a75f9036b285_25 e
example : tests check_a75f9036b285_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
