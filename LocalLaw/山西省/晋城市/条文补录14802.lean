import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十六条（节选）　维修资金管理部门对维修资金使用方案等资料审核同意后，予以列支划转。
指定事件之后的办理记录
-/
def check_c1de956f4ed7_46 : Rule :=
  ⟨"维修资金管理部门对维修资金使用方案等资料审核同意", "予以列支划转", .after⟩
theorem rule_c1de956f4ed7_46 (e : Evidence) :
    recordedInPhase check_c1de956f4ed7_46 e = true ↔ e.sameCase = true ∧
    e.context check_c1de956f4ed7_46.anchor = .yes ∧ e.occurrence check_c1de956f4ed7_46.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c1de956f4ed7_46.mode e = true :=
  timing_iff check_c1de956f4ed7_46 e
example : tests check_c1de956f4ed7_46 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
