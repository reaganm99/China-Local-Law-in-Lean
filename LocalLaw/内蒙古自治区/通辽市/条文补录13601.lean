import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第十六条（节选）　市人民政府向市人民代表大会及其常务委员会提出的地方性法规案，在提请审议前，应当对涉及地方性法规草案的不同意见协调一致，并经市人民政府常务会议或者全体会议讨论通过，由市长签署。
指定事件之前的办理记录
-/
def check_a8ecf7dec67f_16 : Rule :=
  ⟨"市人民政府向市人民代表大会及其常务委员会提出的地方性法规案，在提请审议", "应当对涉及地方性法规草案的不同意见协调一致，并经市人民政府常务会议或者全体会议讨论通过，由市长签署", .before⟩
theorem rule_a8ecf7dec67f_16 (e : Evidence) :
    recordedInPhase check_a8ecf7dec67f_16 e = true ↔ e.sameCase = true ∧
    e.context check_a8ecf7dec67f_16.anchor = .yes ∧ e.occurrence check_a8ecf7dec67f_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a8ecf7dec67f_16.mode e = true :=
  timing_iff check_a8ecf7dec67f_16 e
example : tests check_a8ecf7dec67f_16 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
