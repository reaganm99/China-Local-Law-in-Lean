import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第五十六条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由衡阳市人民代表大会常务委员会公布，自2018年3月1日起施行。
指定事件之后的办理记录
-/
def check_756c57fa6d76_56 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由衡阳市人民代表大会常务委员会公布，自2018年3月1日起施行", .after⟩
theorem rule_756c57fa6d76_56 (e : Evidence) :
    recordedInPhase check_756c57fa6d76_56 e = true ↔ e.sameCase = true ∧
    e.context check_756c57fa6d76_56.anchor = .yes ∧ e.occurrence check_756c57fa6d76_56.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_756c57fa6d76_56.mode e = true :=
  timing_iff check_756c57fa6d76_56 e
example : tests check_756c57fa6d76_56 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
