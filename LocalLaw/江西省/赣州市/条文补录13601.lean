import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第九条（节选）　乡（镇）人民政府在村庄规划批准前，继续执行经批准的土地利用总体规划和乡村规划。
指定事件之前的办理记录
-/
def check_714b3f54f059_9 : Rule :=
  ⟨"乡（镇）人民政府在村庄规划批准", "继续执行经批准的土地利用总体规划和乡村规划", .before⟩
theorem rule_714b3f54f059_9 (e : Evidence) :
    recordedInPhase check_714b3f54f059_9 e = true ↔ e.sameCase = true ∧
    e.context check_714b3f54f059_9.anchor = .yes ∧ e.occurrence check_714b3f54f059_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_714b3f54f059_9.mode e = true :=
  timing_iff check_714b3f54f059_9 e
example : tests check_714b3f54f059_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
