import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十六条（节选）　审查通过后，在政府信息网公开。
指定事件之后的办理记录
-/
def check_bf961083adc0_16 : Rule :=
  ⟨"审查通过", "在政府信息网公开", .after⟩
theorem rule_bf961083adc0_16 (e : Evidence) :
    recordedInPhase check_bf961083adc0_16 e = true ↔ e.sameCase = true ∧
    e.context check_bf961083adc0_16.anchor = .yes ∧ e.occurrence check_bf961083adc0_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bf961083adc0_16.mode e = true :=
  timing_iff check_bf961083adc0_16 e
example : tests check_bf961083adc0_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
