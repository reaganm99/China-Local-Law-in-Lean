import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第四十九条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由娄底市人民代表大会常务委员会公布，自2018年1月1日起施行。
指定事件之后的办理记录
-/
def check_eda45f650239_49 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由娄底市人民代表大会常务委员会公布，自2018年1月1日起施行", .after⟩
theorem rule_eda45f650239_49 (e : Evidence) :
    recordedInPhase check_eda45f650239_49 e = true ↔ e.sameCase = true ∧
    e.context check_eda45f650239_49.anchor = .yes ∧ e.occurrence check_eda45f650239_49.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eda45f650239_49.mode e = true :=
  timing_iff check_eda45f650239_49 e
example : tests check_eda45f650239_49 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
