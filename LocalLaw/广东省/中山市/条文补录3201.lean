import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二十二条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将法规草案发给代表。
月数提前量核对
-/
def check_b88b5d80b6ad_22 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_b88b5d80b6ad_22 (e : Evidence) :
    review check_b88b5d80b6ad_22 e = .met ↔ fulfilled check_b88b5d80b6ad_22 e :=
  met_iff check_b88b5d80b6ad_22 e
example : tests check_b88b5d80b6ad_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
