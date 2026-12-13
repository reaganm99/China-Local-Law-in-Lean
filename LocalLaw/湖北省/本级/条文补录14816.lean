import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第七条（节选）　人民政府工作部门的设立、撤销或者合并方案,报经上一级人民政府批准后，应当报本级人大常委会备案。
指定事件之后的办理记录
-/
def check_0944aa481ec4_7 : Rule :=
  ⟨"人民政府工作部门的设立、撤销或者合并方案,报经上一级人民政府批准", "应当报本级人大常委会备案", .after⟩
theorem rule_0944aa481ec4_7 (e : Evidence) :
    recordedInPhase check_0944aa481ec4_7 e = true ↔ e.sameCase = true ∧
    e.context check_0944aa481ec4_7.anchor = .yes ∧ e.occurrence check_0944aa481ec4_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0944aa481ec4_7.mode e = true :=
  timing_iff check_0944aa481ec4_7 e
example : tests check_0944aa481ec4_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
