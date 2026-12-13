import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十一条（节选）　市人民代表大会会议秘书处根据各代表团的审议意见，向主席团提出对工作报告的修改意见和相应的决议草案，经主席团通过后，将修改后的工作报告和相应的决议草案印发会议，并由主席团将关于工作报告的决议草案提交大会全体会议表决。
指定事件之后的办理记录
-/
def check_cad2e06e1f75_31 : Rule :=
  ⟨"市人民代表大会会议秘书处根据各代表团的审议意见，向主席团提出对工作报告的修改意见和相应的决议草案，经主席团通过", "将修改后的工作报告和相应的决议草案印发会议，并由主席团将关于工作报告的决议草案提交大会全体会议表决", .after⟩
theorem rule_cad2e06e1f75_31 (e : Evidence) :
    recordedInPhase check_cad2e06e1f75_31 e = true ↔ e.sameCase = true ∧
    e.context check_cad2e06e1f75_31.anchor = .yes ∧ e.occurrence check_cad2e06e1f75_31.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cad2e06e1f75_31.mode e = true :=
  timing_iff check_cad2e06e1f75_31 e
example : tests check_cad2e06e1f75_31 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
