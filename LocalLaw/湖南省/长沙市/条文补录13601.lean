import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十三条（节选）　听证陈述人阐述性发言结束后，由听证主持人归纳分歧观点，组织听证陈述人围绕分歧点展开辩论。
指定事件之后的办理记录
-/
def check_159bd244cdb1_23 : Rule :=
  ⟨"听证陈述人阐述性发言结束", "由听证主持人归纳分歧观点，组织听证陈述人围绕分歧点展开辩论", .after⟩
theorem rule_159bd244cdb1_23 (e : Evidence) :
    recordedInPhase check_159bd244cdb1_23 e = true ↔ e.sameCase = true ∧
    e.context check_159bd244cdb1_23.anchor = .yes ∧ e.occurrence check_159bd244cdb1_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_159bd244cdb1_23.mode e = true :=
  timing_iff check_159bd244cdb1_23 e
example : tests check_159bd244cdb1_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
