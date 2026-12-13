import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第二十一条（节选）　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
指定事件之后的办理记录
-/
def check_f5c889cb55a4_21 : Rule :=
  ⟨"法规草案修改稿经各代表团审议", "由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过", .after⟩
theorem rule_f5c889cb55a4_21 (e : Evidence) :
    recordedInPhase check_f5c889cb55a4_21 e = true ↔ e.sameCase = true ∧
    e.context check_f5c889cb55a4_21.anchor = .yes ∧ e.occurrence check_f5c889cb55a4_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f5c889cb55a4_21.mode e = true :=
  timing_iff check_f5c889cb55a4_21 e
example : tests check_f5c889cb55a4_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
