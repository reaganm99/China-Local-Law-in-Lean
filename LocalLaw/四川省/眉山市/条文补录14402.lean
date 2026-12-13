import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十九条（节选）　在重污染天气时段以及国家举办重大活动期间，同步实施污染物减排措施。
活动期间的办理记录
-/
def check_5ab7482024a3_39 : Rule :=
  ⟨"在重污染天气时段以及国家举办重大活动", "同步实施污染物减排措施", .within⟩
theorem rule_5ab7482024a3_39 (e : Evidence) :
    recordedInPhase check_5ab7482024a3_39 e = true ↔ e.sameCase = true ∧
    e.context check_5ab7482024a3_39.anchor = .yes ∧ e.occurrence check_5ab7482024a3_39.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5ab7482024a3_39.mode e = true :=
  timing_iff check_5ab7482024a3_39 e
example : tests check_5ab7482024a3_39 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
