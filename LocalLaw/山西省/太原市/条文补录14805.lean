import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十七条（节选）　本规定经山西省人民代表大会常务委员会批准后，自公布之日起施行。
指定事件之后的办理记录
-/
def check_833d1365f39a_27 : Rule :=
  ⟨"本规定经山西省人民代表大会常务委员会批准", "自公布之日起施行", .after⟩
theorem rule_833d1365f39a_27 (e : Evidence) :
    recordedInPhase check_833d1365f39a_27 e = true ↔ e.sameCase = true ∧
    e.context check_833d1365f39a_27.anchor = .yes ∧ e.occurrence check_833d1365f39a_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_833d1365f39a_27.mode e = true :=
  timing_iff check_833d1365f39a_27 e
example : tests check_833d1365f39a_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
