import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十条（节选）　编制城市景观风貌保护规划，应当进行科学论证、广泛征求意见，经市、县（市）国土空间规划委员会研究同意，同级人民政府批复后，向社会公布。
指定事件之后的办理记录
-/
def check_6b1adc7dcc75_10 : Rule :=
  ⟨"编制城市景观风貌保护规划，应当进行科学论证、广泛征求意见，经市、县（市）国土空间规划委员会研究同意，同级人民政府批复", "向社会公布", .after⟩
theorem rule_6b1adc7dcc75_10 (e : Evidence) :
    recordedInPhase check_6b1adc7dcc75_10 e = true ↔ e.sameCase = true ∧
    e.context check_6b1adc7dcc75_10.anchor = .yes ∧ e.occurrence check_6b1adc7dcc75_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6b1adc7dcc75_10.mode e = true :=
  timing_iff check_6b1adc7dcc75_10 e
example : tests check_6b1adc7dcc75_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
