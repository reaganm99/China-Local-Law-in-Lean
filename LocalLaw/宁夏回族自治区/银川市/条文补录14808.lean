import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十二条（节选）　市政设施工程竣工后，经验收合格，建设单位应当按照相关规定及时与市政设施主管部门办理移交手续。
指定事件之后的办理记录
-/
def check_bf4c1a855f11_12 : Rule :=
  ⟨"市政设施工程竣工", "经验收合格，建设单位应当按照相关规定及时与市政设施主管部门办理移交手续", .after⟩
theorem rule_bf4c1a855f11_12 (e : Evidence) :
    recordedInPhase check_bf4c1a855f11_12 e = true ↔ e.sameCase = true ∧
    e.context check_bf4c1a855f11_12.anchor = .yes ∧ e.occurrence check_bf4c1a855f11_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bf4c1a855f11_12.mode e = true :=
  timing_iff check_bf4c1a855f11_12 e
example : tests check_bf4c1a855f11_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
