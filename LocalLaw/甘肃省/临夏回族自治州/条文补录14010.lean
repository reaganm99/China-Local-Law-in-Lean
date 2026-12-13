import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十三条（节选）　一级古树和名木由县（市）古树名木行政主管部门组织鉴定，自治州古树名木行政主管部门审核后，由自治州人民政府审定，报省人民政府认定公布，并报国务院古树名木保护管理行政主管部门备案。
指定事件之后的办理记录
-/
def check_c4951651c347_13 : Rule :=
  ⟨"一级古树和名木由县（市）古树名木行政主管部门组织鉴定，自治州古树名木行政主管部门审核", "由自治州人民政府审定，报省人民政府认定公布，并报国务院古树名木保护管理行政主管部门备案", .after⟩
theorem rule_c4951651c347_13 (e : Evidence) :
    recordedInPhase check_c4951651c347_13 e = true ↔ e.sameCase = true ∧
    e.context check_c4951651c347_13.anchor = .yes ∧ e.occurrence check_c4951651c347_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c4951651c347_13.mode e = true :=
  timing_iff check_c4951651c347_13 e
example : tests check_c4951651c347_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
