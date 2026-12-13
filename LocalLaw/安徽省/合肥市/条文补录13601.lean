import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十八条（节选）　在人大常委会会议举行前，市人大常委会财经(预算)工委对本级人民政府的决算草案和审计工作报告进行初审，县（区）人大常委会财经工委对本级人民政府的决算草案和审计工作报告进行研究。
指定事件之前的办理记录
-/
def check_b0a200cd1d0b_28 : Rule :=
  ⟨"在人大常委会会议举行", "市人大常委会财经(预算)工委对本级人民政府的决算草案和审计工作报告进行初审，县（区）人大常委会财经工委对本级人民政府的决算草案和审计工作报告进行研究", .before⟩
theorem rule_b0a200cd1d0b_28 (e : Evidence) :
    recordedInPhase check_b0a200cd1d0b_28 e = true ↔ e.sameCase = true ∧
    e.context check_b0a200cd1d0b_28.anchor = .yes ∧ e.occurrence check_b0a200cd1d0b_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b0a200cd1d0b_28.mode e = true :=
  timing_iff check_b0a200cd1d0b_28 e
example : tests check_b0a200cd1d0b_28 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
