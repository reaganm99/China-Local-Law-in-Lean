import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十八条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由怀化市人民代表大会常务委员会公布，自公布之日起施行。
指定事件之后的办理记录
-/
def check_11f709295a9f_48 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由怀化市人民代表大会常务委员会公布，自公布之日起施行", .after⟩
theorem rule_11f709295a9f_48 (e : Evidence) :
    recordedInPhase check_11f709295a9f_48 e = true ↔ e.sameCase = true ∧
    e.context check_11f709295a9f_48.anchor = .yes ∧ e.occurrence check_11f709295a9f_48.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_11f709295a9f_48.mode e = true :=
  timing_iff check_11f709295a9f_48 e
example : tests check_11f709295a9f_48 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
