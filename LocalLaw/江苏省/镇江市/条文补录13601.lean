import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，根据需要，法制工作委员会可以会同有关专门委员会或者常务委员会工作机构对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题、对法律特殊保护群体权益的影响等进行评估。
指定事件之前的办理记录
-/
def check_a006f5967c82_43 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告", "根据需要，法制工作委员会可以会同有关专门委员会或者常务委员会工作机构对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题、对法律特殊保护群体权益的影响等进行评估", .before⟩
theorem rule_a006f5967c82_43 (e : Evidence) :
    recordedInPhase check_a006f5967c82_43 e = true ↔ e.sameCase = true ∧
    e.context check_a006f5967c82_43.anchor = .yes ∧ e.occurrence check_a006f5967c82_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a006f5967c82_43.mode e = true :=
  timing_iff check_a006f5967c82_43 e
example : tests check_a006f5967c82_43 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
