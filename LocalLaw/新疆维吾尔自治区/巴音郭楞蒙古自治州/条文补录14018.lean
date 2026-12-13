import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十九条（节选）　物业服务企业应当在登记备案后，将物业承接查验情况在物业管理区域内进行公示。
指定事件之后的办理记录
-/
def check_7544b42e8e33_19 : Rule :=
  ⟨"物业服务企业应当在登记备案", "将物业承接查验情况在物业管理区域内进行公示", .after⟩
theorem rule_7544b42e8e33_19 (e : Evidence) :
    recordedInPhase check_7544b42e8e33_19 e = true ↔ e.sameCase = true ∧
    e.context check_7544b42e8e33_19.anchor = .yes ∧ e.occurrence check_7544b42e8e33_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7544b42e8e33_19.mode e = true :=
  timing_iff check_7544b42e8e33_19 e
example : tests check_7544b42e8e33_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
