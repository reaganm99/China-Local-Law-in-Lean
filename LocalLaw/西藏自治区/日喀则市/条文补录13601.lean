import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十一条（节选）　执法检查报告经市人大常委会主任会议研究通过后，提请市人大常委会会议审议，并形成审议意见或者决议。
指定事件之后的办理记录
-/
def check_a497df2b440f_21 : Rule :=
  ⟨"执法检查报告经市人大常委会主任会议研究通过", "提请市人大常委会会议审议，并形成审议意见或者决议", .after⟩
theorem rule_a497df2b440f_21 (e : Evidence) :
    recordedInPhase check_a497df2b440f_21 e = true ↔ e.sameCase = true ∧
    e.context check_a497df2b440f_21.anchor = .yes ∧ e.occurrence check_a497df2b440f_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a497df2b440f_21.mode e = true :=
  timing_iff check_a497df2b440f_21 e
example : tests check_a497df2b440f_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十四条（节选）　经主席团决定不列入本次会议议程的议案，交有关的专门委员会在市人民代表大会闭会后审议并提出审议结果报告，经市人民代表大会常务委员会审议通过后，以适当形式向代表反馈，并印发市人民代表大会下次会议。
指定事件之后的办理记录
-/
def check_64f67de40245_34 : Rule :=
  ⟨"经主席团决定不列入本次会议议程的议案，交有关的专门委员会在市人民代表大会闭会后审议并提出审议结果报告，经市人民代表大会常务委员会审议通过", "以适当形式向代表反馈，并印发市人民代表大会下次会议", .after⟩
theorem rule_64f67de40245_34 (e : Evidence) :
    recordedInPhase check_64f67de40245_34 e = true ↔ e.sameCase = true ∧
    e.context check_64f67de40245_34.anchor = .yes ∧ e.occurrence check_64f67de40245_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_64f67de40245_34.mode e = true :=
  timing_iff check_64f67de40245_34 e
example : tests check_64f67de40245_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
