import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第五十一条（节选）　应对响应结束后，应当及时开展应对预案实施情况的评估，适时修改完善应对预案。
指定事件之后的办理记录
-/
def check_0af3265117b0_51 : Rule :=
  ⟨"应对响应结束", "应当及时开展应对预案实施情况的评估，适时修改完善应对预案", .after⟩
theorem rule_0af3265117b0_51 (e : Evidence) :
    recordedInPhase check_0af3265117b0_51 e = true ↔ e.sameCase = true ∧
    e.context check_0af3265117b0_51.anchor = .yes ∧ e.occurrence check_0af3265117b0_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0af3265117b0_51.mode e = true :=
  timing_iff check_0af3265117b0_51 e
example : tests check_0af3265117b0_51 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
