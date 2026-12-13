import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十八条（节选）　代表建议、批评和意见的承办单位确定后，代表工作机构应当及时告知提出建议、批评和意见的代表。
指定事件之后的办理记录
-/
def check_6d1388a5ca37_18 : Rule :=
  ⟨"代表建议、批评和意见的承办单位确定", "代表工作机构应当及时告知提出建议、批评和意见的代表", .after⟩
theorem rule_6d1388a5ca37_18 (e : Evidence) :
    recordedInPhase check_6d1388a5ca37_18 e = true ↔ e.sameCase = true ∧
    e.context check_6d1388a5ca37_18.anchor = .yes ∧ e.occurrence check_6d1388a5ca37_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6d1388a5ca37_18.mode e = true :=
  timing_iff check_6d1388a5ca37_18 e
example : tests check_6d1388a5ca37_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
