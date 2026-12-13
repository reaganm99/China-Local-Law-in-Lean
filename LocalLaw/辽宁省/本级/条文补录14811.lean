import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第八条（节选）　购置渔船，须按第五条规定经批准后，由买方申请办理过户手续。
指定事件之后的办理记录
-/
def check_4b4d8eff6f11_8 : Rule :=
  ⟨"购置渔船，须按第五条规定经批准", "由买方申请办理过户手续", .after⟩
theorem rule_4b4d8eff6f11_8 (e : Evidence) :
    recordedInPhase check_4b4d8eff6f11_8 e = true ↔ e.sameCase = true ∧
    e.context check_4b4d8eff6f11_8.anchor = .yes ∧ e.occurrence check_4b4d8eff6f11_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4b4d8eff6f11_8.mode e = true :=
  timing_iff check_4b4d8eff6f11_8 e
example : tests check_4b4d8eff6f11_8 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十一条（节选）　有关部门接到求救报告后，须立即组织救助。
指定事件之后的办理记录
-/
def check_4b4d8eff6f11_41 : Rule :=
  ⟨"有关部门接到求救报告", "须立即组织救助", .after⟩
theorem rule_4b4d8eff6f11_41 (e : Evidence) :
    recordedInPhase check_4b4d8eff6f11_41 e = true ↔ e.sameCase = true ∧
    e.context check_4b4d8eff6f11_41.anchor = .yes ∧ e.occurrence check_4b4d8eff6f11_41.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4b4d8eff6f11_41.mode e = true :=
  timing_iff check_4b4d8eff6f11_41 e
example : tests check_4b4d8eff6f11_41 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
