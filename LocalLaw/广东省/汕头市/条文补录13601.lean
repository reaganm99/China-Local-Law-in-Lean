import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十九条（节选）　陈述发言结束后，由主持人归纳分歧点，主持各方陈述人围绕分歧点展开辩论。
指定事件之后的办理记录
-/
def check_273e78f1c4f8_29 : Rule :=
  ⟨"陈述发言结束", "由主持人归纳分歧点，主持各方陈述人围绕分歧点展开辩论", .after⟩
theorem rule_273e78f1c4f8_29 (e : Evidence) :
    recordedInPhase check_273e78f1c4f8_29 e = true ↔ e.sameCase = true ∧
    e.context check_273e78f1c4f8_29.anchor = .yes ∧ e.occurrence check_273e78f1c4f8_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_273e78f1c4f8_29.mode e = true :=
  timing_iff check_273e78f1c4f8_29 e
example : tests check_273e78f1c4f8_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
