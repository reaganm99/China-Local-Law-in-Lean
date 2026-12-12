import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十四条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将地方性法规草案发送给代表，
日数提前量核对
-/
def check_f406f8e72cc4_14 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发送给代表", .days, 30, false⟩
theorem rule_f406f8e72cc4_14 (e : Evidence) :
    review check_f406f8e72cc4_14 e = .met ↔ fulfilled check_f406f8e72cc4_14 e :=
  met_iff check_f406f8e72cc4_14 e
example : tests check_f406f8e72cc4_14 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第二十四条（节选）　市人民政府应当在常务委员会会议举行的三十日前，将拟提请会议审议的地方性法规草案送交常务委员会。
日数提前量核对
-/
def check_f406f8e72cc4_24 : Rule := ⟨"市人民政府", "常务委员会会议举行的", "将拟提请会议审议的地方性法规草案送交常务委员会", .days, 30, false⟩
theorem rule_f406f8e72cc4_24 (e : Evidence) :
    review check_f406f8e72cc4_24 e = .met ↔ fulfilled check_f406f8e72cc4_24 e :=
  met_iff check_f406f8e72cc4_24 e
example : tests check_f406f8e72cc4_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
