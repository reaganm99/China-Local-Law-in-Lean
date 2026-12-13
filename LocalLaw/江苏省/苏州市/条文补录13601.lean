import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第二十二条（节选）　对需要跨年度办理的代表议案，有关机关、组织应当在办理完成之前，每年向常务委员会报告办理情况。
指定事件之前的办理记录
-/
def check_7041f0cb600a_22 : Rule :=
  ⟨"对需要跨年度办理的代表议案，有关机关、组织应当在办理完成", "每年向常务委员会报告办理情况", .before⟩
theorem rule_7041f0cb600a_22 (e : Evidence) :
    recordedInPhase check_7041f0cb600a_22 e = true ↔ e.sameCase = true ∧
    e.context check_7041f0cb600a_22.anchor = .yes ∧ e.occurrence check_7041f0cb600a_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7041f0cb600a_22.mode e = true :=
  timing_iff check_7041f0cb600a_22 e
example : tests check_7041f0cb600a_22 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第五条（节选）　金庭镇人民代表大会主席团在镇人民代表大会闭会期间，通过安排代表听取和讨论人民政府专项工作报告，开展执法检查、视察、调研等方式，对太湖生态岛区域生态保护、绿色发展等情况进行监督。
活动期间的办理记录
-/
def check_a43f45a88a07_5 : Rule :=
  ⟨"金庭镇人民代表大会主席团在镇人民代表大会闭会", "通过安排代表听取和讨论人民政府专项工作报告，开展执法检查、视察、调研等方式，对太湖生态岛区域生态保护、绿色发展等情况进行监督", .within⟩
theorem rule_a43f45a88a07_5 (e : Evidence) :
    recordedInPhase check_a43f45a88a07_5 e = true ↔ e.sameCase = true ∧
    e.context check_a43f45a88a07_5.anchor = .yes ∧ e.occurrence check_a43f45a88a07_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a43f45a88a07_5.mode e = true :=
  timing_iff check_a43f45a88a07_5 e
example : tests check_a43f45a88a07_5 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
