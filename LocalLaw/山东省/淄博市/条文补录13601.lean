import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十七条（节选）　住房城乡建设主管部门管理的建设工程，建设单位应当于项目开工前与住房城乡建设主管部门签订建设工程档案移交责任书，并在工程竣工验收后、备案前，根据建设工程施工许可权限向住房城乡建设主管部门移交档案。
指定事件之前的办理记录
-/
def check_acc2d22a4989_17 : Rule :=
  ⟨"住房城乡建设主管部门管理的建设工程，建设单位应当于项目开工前与住房城乡建设主管部门签订建设工程档案移交责任书，并在工程竣工验收后、备案", "根据建设工程施工许可权限向住房城乡建设主管部门移交档案", .before⟩
theorem rule_acc2d22a4989_17 (e : Evidence) :
    recordedInPhase check_acc2d22a4989_17 e = true ↔ e.sameCase = true ∧
    e.context check_acc2d22a4989_17.anchor = .yes ∧ e.occurrence check_acc2d22a4989_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_acc2d22a4989_17.mode e = true :=
  timing_iff check_acc2d22a4989_17 e
example : tests check_acc2d22a4989_17 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
