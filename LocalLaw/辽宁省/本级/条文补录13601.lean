import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十一条（节选）　选举工作结束后，选举机构即行撤销。
指定事件之后的办理记录
-/
def check_d2e74a1f21c2_11 : Rule :=
  ⟨"选举工作结束", "选举机构即行撤销", .after⟩
theorem rule_d2e74a1f21c2_11 (e : Evidence) :
    recordedInPhase check_d2e74a1f21c2_11 e = true ↔ e.sameCase = true ∧
    e.context check_d2e74a1f21c2_11.anchor = .yes ∧ e.occurrence check_d2e74a1f21c2_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d2e74a1f21c2_11.mode e = true :=
  timing_iff check_d2e74a1f21c2_11 e
example : tests check_d2e74a1f21c2_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
