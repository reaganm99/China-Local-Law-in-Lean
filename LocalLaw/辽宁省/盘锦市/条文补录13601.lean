import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第二十三条（节选）　工程交付使用后，所有权人对工程使用安全负责。
指定事件之后的办理记录
-/
def check_8dc7d9afe504_23 : Rule :=
  ⟨"工程交付使用", "所有权人对工程使用安全负责", .after⟩
theorem rule_8dc7d9afe504_23 (e : Evidence) :
    recordedInPhase check_8dc7d9afe504_23 e = true ↔ e.sameCase = true ∧
    e.context check_8dc7d9afe504_23.anchor = .yes ∧ e.occurrence check_8dc7d9afe504_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8dc7d9afe504_23.mode e = true :=
  timing_iff check_8dc7d9afe504_23 e
example : tests check_8dc7d9afe504_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
