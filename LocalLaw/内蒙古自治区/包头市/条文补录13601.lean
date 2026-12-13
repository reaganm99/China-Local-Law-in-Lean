import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七条（节选）　市人民代表大会会议举行前，召开预备会议。
指定事件之前的办理记录
-/
def check_d46332588422_7 : Rule :=
  ⟨"市人民代表大会会议举行", "召开预备会议", .before⟩
theorem rule_d46332588422_7 (e : Evidence) :
    recordedInPhase check_d46332588422_7 e = true ↔ e.sameCase = true ∧
    e.context check_d46332588422_7.anchor = .yes ∧ e.occurrence check_d46332588422_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d46332588422_7.mode e = true :=
  timing_iff check_d46332588422_7 e
example : tests check_d46332588422_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
