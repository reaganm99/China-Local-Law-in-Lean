import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十一条（节选）　法律援助机构收到结案材料后，应当及时向接受指派或者安排的法律援助人员支付办案补贴。
指定事件之后的办理记录
-/
def check_750fb3fb3356_21 : Rule :=
  ⟨"法律援助机构收到结案材料", "应当及时向接受指派或者安排的法律援助人员支付办案补贴", .after⟩
theorem rule_750fb3fb3356_21 (e : Evidence) :
    recordedInPhase check_750fb3fb3356_21 e = true ↔ e.sameCase = true ∧
    e.context check_750fb3fb3356_21.anchor = .yes ∧ e.occurrence check_750fb3fb3356_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_750fb3fb3356_21.mode e = true :=
  timing_iff check_750fb3fb3356_21 e
example : tests check_750fb3fb3356_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
