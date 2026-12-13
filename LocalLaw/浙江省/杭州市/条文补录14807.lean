import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十九条（节选）　用户用水设施竣工后，应经城市供水行政主管部门和有关部门及城市公共供水企业验收合格，并向城市公共供水企业办理供水手续。
指定事件之后的办理记录
-/
def check_0d59ff57251f_29 : Rule :=
  ⟨"用户用水设施竣工", "应经城市供水行政主管部门和有关部门及城市公共供水企业验收合格，并向城市公共供水企业办理供水手续", .after⟩
theorem rule_0d59ff57251f_29 (e : Evidence) :
    recordedInPhase check_0d59ff57251f_29 e = true ↔ e.sameCase = true ∧
    e.context check_0d59ff57251f_29.anchor = .yes ∧ e.occurrence check_0d59ff57251f_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0d59ff57251f_29.mode e = true :=
  timing_iff check_0d59ff57251f_29 e
example : tests check_0d59ff57251f_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
