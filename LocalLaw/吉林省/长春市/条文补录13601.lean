import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十六条（节选）　市人民检察院检察长的选举、罢免和辞职，经市人民代表大会通过后，须报经省人民检察院检察长提请省人民代表大会常务委员会批准。
指定事件之后的办理记录
-/
def check_ba56b5dabdff_56 : Rule :=
  ⟨"市人民检察院检察长的选举、罢免和辞职，经市人民代表大会通过", "须报经省人民检察院检察长提请省人民代表大会常务委员会批准", .after⟩
theorem rule_ba56b5dabdff_56 (e : Evidence) :
    recordedInPhase check_ba56b5dabdff_56 e = true ↔ e.sameCase = true ∧
    e.context check_ba56b5dabdff_56.anchor = .yes ∧ e.occurrence check_ba56b5dabdff_56.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ba56b5dabdff_56.mode e = true :=
  timing_iff check_ba56b5dabdff_56 e
example : tests check_ba56b5dabdff_56 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
