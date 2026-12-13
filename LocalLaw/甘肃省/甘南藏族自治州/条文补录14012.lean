import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十九条（节选）　书面合同在签订之前，应当向全体业主进行公示。
指定事件之前的办理记录
-/
def check_594403bd1123_19 : Rule :=
  ⟨"书面合同在签订", "应当向全体业主进行公示", .before⟩
theorem rule_594403bd1123_19 (e : Evidence) :
    recordedInPhase check_594403bd1123_19 e = true ↔ e.sameCase = true ∧
    e.context check_594403bd1123_19.anchor = .yes ∧ e.occurrence check_594403bd1123_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_594403bd1123_19.mode e = true :=
  timing_iff check_594403bd1123_19 e
example : tests check_594403bd1123_19 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
