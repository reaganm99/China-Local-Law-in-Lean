import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第五十一条（节选）　本条例经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会公布，自2018年6月1日起施行。
指定事件之后的办理记录
-/
def check_465b776b4f52_51 : Rule :=
  ⟨"本条例经省人民代表大会常务委员会批准", "由市人民代表大会常务委员会公布，自2018年6月1日起施行", .after⟩
theorem rule_465b776b4f52_51 (e : Evidence) :
    recordedInPhase check_465b776b4f52_51 e = true ↔ e.sameCase = true ∧
    e.context check_465b776b4f52_51.anchor = .yes ∧ e.occurrence check_465b776b4f52_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_465b776b4f52_51.mode e = true :=
  timing_iff check_465b776b4f52_51 e
example : tests check_465b776b4f52_51 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
