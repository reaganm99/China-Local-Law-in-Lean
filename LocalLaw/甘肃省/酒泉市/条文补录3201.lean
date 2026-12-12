import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十七条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的一个月前将法规草案发给代表，
月数提前量核对
-/
def check_c3732a083d8c_17 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_c3732a083d8c_17 (e : Evidence) :
    review check_c3732a083d8c_17 e = .met ↔ fulfilled check_c3732a083d8c_17 e :=
  met_iff check_c3732a083d8c_17 e
example : tests check_c3732a083d8c_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
