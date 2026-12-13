import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十二条（节选）　在国有土地使用权出让前，由市、县级人民政府确定的单位按照规定开展有关评估和现状普查，形成评估结果和普查意见清单，在订立国有土地使用权出让合同时一并交付用地单位，推进“拿地即开工”工作。
指定事件之前的办理记录
-/
def check_0d0b2a2cfba9_12 : Rule :=
  ⟨"在国有土地使用权出让", "由市、县级人民政府确定的单位按照规定开展有关评估和现状普查，形成评估结果和普查意见清单，在订立国有土地使用权出让合同时一并交付用地单位，推进“拿地即开工”工作", .before⟩
theorem rule_0d0b2a2cfba9_12 (e : Evidence) :
    recordedInPhase check_0d0b2a2cfba9_12 e = true ↔ e.sameCase = true ∧
    e.context check_0d0b2a2cfba9_12.anchor = .yes ∧ e.occurrence check_0d0b2a2cfba9_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0d0b2a2cfba9_12.mode e = true :=
  timing_iff check_0d0b2a2cfba9_12 e
example : tests check_0d0b2a2cfba9_12 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
