import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十八条（节选）　自治州人民代表大会会议举行前，自治州人民代表大会常务委员会将准备提请会议审议的法规草案向社会公布，广泛征求意见，并将意见整理印发会议。
指定事件之前的办理记录
-/
def check_ff1f610a09ca_28 : Rule :=
  ⟨"自治州人民代表大会会议举行", "自治州人民代表大会常务委员会将准备提请会议审议的法规草案向社会公布，广泛征求意见，并将意见整理印发会议", .before⟩
theorem rule_ff1f610a09ca_28 (e : Evidence) :
    recordedInPhase check_ff1f610a09ca_28 e = true ↔ e.sameCase = true ∧
    e.context check_ff1f610a09ca_28.anchor = .yes ∧ e.occurrence check_ff1f610a09ca_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ff1f610a09ca_28.mode e = true :=
  timing_iff check_ff1f610a09ca_28 e
example : tests check_ff1f610a09ca_28 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
