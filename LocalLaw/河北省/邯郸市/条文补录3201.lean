import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十二条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_578ea3df8164_22 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_578ea3df8164_22 (e : Evidence) :
    review check_578ea3df8164_22 e = .met ↔ fulfilled check_578ea3df8164_22 e :=
  met_iff check_578ea3df8164_22 e
example : tests check_578ea3df8164_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十三条（节选）　市人民政府提请常务委员会审议的法规案，应当在常务委员会会议召开的三十日前，将地方性法规草案提交市人民代表大会常务委员会。
日数提前量核对
-/
def check_578ea3df8164_33 : Rule := ⟨"市人民政府提请常务委员会审议的法规案，", "常务委员会会议召开的", "将地方性法规草案提交市人民代表大会常务委员会", .days, 30, false⟩
theorem rule_578ea3df8164_33 (e : Evidence) :
    review check_578ea3df8164_33 e = .met ↔ fulfilled check_578ea3df8164_33 e :=
  met_iff check_578ea3df8164_33 e
example : tests check_578ea3df8164_33 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将文本及其说明和其他有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_578ea3df8164_34 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将文本及其说明和其他有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_578ea3df8164_34 (e : Evidence) :
    review check_578ea3df8164_34 e = .met ↔ fulfilled check_578ea3df8164_34 e :=
  met_iff check_578ea3df8164_34 e
example : tests check_578ea3df8164_34 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
