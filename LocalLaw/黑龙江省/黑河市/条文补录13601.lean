import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十三条（节选）　提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前，根据需要，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施可能出现的问题等进行评估。
指定事件之前的办理记录
-/
def check_d1e809aaf680_53 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告", "根据需要，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施可能出现的问题等进行评估", .before⟩
theorem rule_d1e809aaf680_53 (e : Evidence) :
    recordedInPhase check_d1e809aaf680_53 e = true ↔ e.sameCase = true ∧
    e.context check_d1e809aaf680_53.anchor = .yes ∧ e.occurrence check_d1e809aaf680_53.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d1e809aaf680_53.mode e = true :=
  timing_iff check_d1e809aaf680_53 e
example : tests check_d1e809aaf680_53 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
