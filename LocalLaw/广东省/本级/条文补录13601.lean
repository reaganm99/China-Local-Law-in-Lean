import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十四条（节选）　选举工作结束后，选举委员会和选举工作领导小组自行解散。
指定事件之后的办理记录
-/
def check_de57a38d7235_14 : Rule :=
  ⟨"选举工作结束", "选举委员会和选举工作领导小组自行解散", .after⟩
theorem rule_de57a38d7235_14 (e : Evidence) :
    recordedInPhase check_de57a38d7235_14 e = true ↔ e.sameCase = true ∧
    e.context check_de57a38d7235_14.anchor = .yes ∧ e.occurrence check_de57a38d7235_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_de57a38d7235_14.mode e = true :=
  timing_iff check_de57a38d7235_14 e
example : tests check_de57a38d7235_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
