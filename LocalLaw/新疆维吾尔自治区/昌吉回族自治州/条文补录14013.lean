import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十条（节选）　全域旅游发展规划经本级人民政府批准后，报上一级文化和旅游主管部门备案。
指定事件之后的办理记录
-/
def check_a4761baa7bf7_10 : Rule :=
  ⟨"全域旅游发展规划经本级人民政府批准", "报上一级文化和旅游主管部门备案", .after⟩
theorem rule_a4761baa7bf7_10 (e : Evidence) :
    recordedInPhase check_a4761baa7bf7_10 e = true ↔ e.sameCase = true ∧
    e.context check_a4761baa7bf7_10.anchor = .yes ∧ e.occurrence check_a4761baa7bf7_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a4761baa7bf7_10.mode e = true :=
  timing_iff check_a4761baa7bf7_10 e
example : tests check_a4761baa7bf7_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第九条（节选）　景区专项保护规划或详细规划经批准后，景区管委会应当向社会公布。
指定事件之后的办理记录
-/
def check_aa508585ef3c_9 : Rule :=
  ⟨"景区专项保护规划或详细规划经批准", "景区管委会应当向社会公布", .after⟩
theorem rule_aa508585ef3c_9 (e : Evidence) :
    recordedInPhase check_aa508585ef3c_9 e = true ↔ e.sameCase = true ∧
    e.context check_aa508585ef3c_9.anchor = .yes ∧ e.occurrence check_aa508585ef3c_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_aa508585ef3c_9.mode e = true :=
  timing_iff check_aa508585ef3c_9 e
example : tests check_aa508585ef3c_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
