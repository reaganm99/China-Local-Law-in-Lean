import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第四十八条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由怀化市人民代表大会常务委员会公布，自2018年1月1日起施行。
指定事件之后的办理记录
-/
def check_4aadcdb051c4_48 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由怀化市人民代表大会常务委员会公布，自2018年1月1日起施行", .after⟩
theorem rule_4aadcdb051c4_48 (e : Evidence) :
    recordedInPhase check_4aadcdb051c4_48 e = true ↔ e.sameCase = true ∧
    e.context check_4aadcdb051c4_48.anchor = .yes ∧ e.occurrence check_4aadcdb051c4_48.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4aadcdb051c4_48.mode e = true :=
  timing_iff check_4aadcdb051c4_48 e
example : tests check_4aadcdb051c4_48 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
