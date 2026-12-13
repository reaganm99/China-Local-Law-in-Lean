import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十六条（节选）　撤职案在提请表决前，被提出撤职的人员有权在省人大常委会会议上提出申辨意见，或者书面提出申辨意见，由主任会议决定印发省人大常委会会议。
指定事件之前的办理记录
-/
def check_68dd06430c95_26 : Rule :=
  ⟨"撤职案在提请表决", "被提出撤职的人员有权在省人大常委会会议上提出申辨意见，或者书面提出申辨意见，由主任会议决定印发省人大常委会会议", .before⟩
theorem rule_68dd06430c95_26 (e : Evidence) :
    recordedInPhase check_68dd06430c95_26 e = true ↔ e.sameCase = true ∧
    e.context check_68dd06430c95_26.anchor = .yes ∧ e.occurrence check_68dd06430c95_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_68dd06430c95_26.mode e = true :=
  timing_iff check_68dd06430c95_26 e
example : tests check_68dd06430c95_26 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
