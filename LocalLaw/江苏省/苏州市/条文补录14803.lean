import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十六条（节选）　代为维修费用经审核或者审计后，向业主公示并依法列支。
指定事件之后的办理记录
-/
def check_fe2ad679a073_76 : Rule :=
  ⟨"代为维修费用经审核或者审计", "向业主公示并依法列支", .after⟩
theorem rule_fe2ad679a073_76 (e : Evidence) :
    recordedInPhase check_fe2ad679a073_76 e = true ↔ e.sameCase = true ∧
    e.context check_fe2ad679a073_76.anchor = .yes ∧ e.occurrence check_fe2ad679a073_76.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fe2ad679a073_76.mode e = true :=
  timing_iff check_fe2ad679a073_76 e
example : tests check_fe2ad679a073_76 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
