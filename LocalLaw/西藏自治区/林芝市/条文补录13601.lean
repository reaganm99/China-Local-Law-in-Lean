import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十一条（节选）　市人民政府向市人民代表大会及其常务委员会提出地方性法规案，在提请审议前，应当经市人民政府常务会议或者全体会议讨论通过，由市长签署。
指定事件之前的办理记录
-/
def check_50e926db5f3d_51 : Rule :=
  ⟨"市人民政府向市人民代表大会及其常务委员会提出地方性法规案，在提请审议", "应当经市人民政府常务会议或者全体会议讨论通过，由市长签署", .before⟩
theorem rule_50e926db5f3d_51 (e : Evidence) :
    recordedInPhase check_50e926db5f3d_51 e = true ↔ e.sameCase = true ∧
    e.context check_50e926db5f3d_51.anchor = .yes ∧ e.occurrence check_50e926db5f3d_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_50e926db5f3d_51.mode e = true :=
  timing_iff check_50e926db5f3d_51 e
example : tests check_50e926db5f3d_51 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
