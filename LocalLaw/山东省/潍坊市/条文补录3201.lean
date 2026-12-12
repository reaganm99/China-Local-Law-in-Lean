import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十七条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_644c50a64345_17 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_644c50a64345_17 (e : Evidence) :
    review check_644c50a64345_17 e = .met ↔ fulfilled check_644c50a64345_17 e :=
  met_iff check_644c50a64345_17 e
example : tests check_644c50a64345_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第二十八条（节选）　提请常务委员会会议第一次审议的地方性法规案，提案人应当在会议举行的一个月前，将提请审议的地方性法规案送交常务委员会。
月数提前量核对
-/
def check_644c50a64345_28 : Rule := ⟨"提请常务委员会会议第一次审议的地方性法规案，提案人", "会议举行的", "将提请审议的地方性法规案送交常务委员会", .months, 1, false⟩
theorem rule_644c50a64345_28 (e : Evidence) :
    review check_644c50a64345_28 e = .met ↔ fulfilled check_644c50a64345_28 e :=
  met_iff check_644c50a64345_28 e
example : tests check_644c50a64345_28 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规案发给常务委员会组成人员。
日数提前量核对
-/
def check_644c50a64345_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_644c50a64345_30 (e : Evidence) :
    review check_644c50a64345_30 e = .met ↔ fulfilled check_644c50a64345_30 e :=
  met_iff check_644c50a64345_30 e
example : tests check_644c50a64345_30 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
