import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十五条（节选）　住房竣工后，乡镇人民政府依建房户申请，对宅基地用地和建设规划进行检查核实。
指定事件之后的办理记录
-/
def check_d61771679628_25 : Rule :=
  ⟨"住房竣工", "乡镇人民政府依建房户申请，对宅基地用地和建设规划进行检查核实", .after⟩
theorem rule_d61771679628_25 (e : Evidence) :
    recordedInPhase check_d61771679628_25 e = true ↔ e.sameCase = true ∧
    e.context check_d61771679628_25.anchor = .yes ∧ e.occurrence check_d61771679628_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d61771679628_25.mode e = true :=
  timing_iff check_d61771679628_25 e
example : tests check_d61771679628_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
