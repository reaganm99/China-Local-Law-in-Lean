import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十一条（节选）　自治州人民政府水行政主管部门会同同级有关部门编制涟江流域综合规划，征求流域内县级人民政府意见后，报自治州人民政府批准。
指定事件之后的办理记录
-/
def check_045539edf29e_11 : Rule :=
  ⟨"自治州人民政府水行政主管部门会同同级有关部门编制涟江流域综合规划，征求流域内县级人民政府意见", "报自治州人民政府批准", .after⟩
theorem rule_045539edf29e_11 (e : Evidence) :
    recordedInPhase check_045539edf29e_11 e = true ↔ e.sameCase = true ∧
    e.context check_045539edf29e_11.anchor = .yes ∧ e.occurrence check_045539edf29e_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_045539edf29e_11.mode e = true :=
  timing_iff check_045539edf29e_11 e
example : tests check_045539edf29e_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
