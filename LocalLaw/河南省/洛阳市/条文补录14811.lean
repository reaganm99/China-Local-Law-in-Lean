import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十八条（节选）　抢修结束后，现场见证人员应当在抢修单上签字，并共同做好热用户财产安全保护工作。
指定事件之后的办理记录
-/
def check_1a591a385af0_38 : Rule :=
  ⟨"抢修结束", "现场见证人员应当在抢修单上签字，并共同做好热用户财产安全保护工作", .after⟩
theorem rule_1a591a385af0_38 (e : Evidence) :
    recordedInPhase check_1a591a385af0_38 e = true ↔ e.sameCase = true ∧
    e.context check_1a591a385af0_38.anchor = .yes ∧ e.occurrence check_1a591a385af0_38.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1a591a385af0_38.mode e = true :=
  timing_iff check_1a591a385af0_38 e
example : tests check_1a591a385af0_38 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
