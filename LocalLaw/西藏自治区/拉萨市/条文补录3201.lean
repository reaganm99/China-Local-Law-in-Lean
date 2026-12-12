import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第九条（节选）　常务委员会办事机构应当在常务委员会举行会议的七日前，将会议日期、地点等事项，通知常务委员会组成人员和列席人员；
日数提前量核对
-/
def check_53f650789672_9 : Rule := ⟨"常务委员会办事机构", "常务委员会举行会议的", "将会议日期、地点等事项，通知常务委员会组成人员和列席人员", .days, 7, false⟩
theorem rule_53f650789672_9 (e : Evidence) :
    review check_53f650789672_9 e = .met ↔ fulfilled check_53f650789672_9 e :=
  met_iff check_53f650789672_9 e
example : tests check_53f650789672_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十五条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、提议案人或者常务委员会有关工作机构应当在会议召开的十日前，向常务委员会提供有关资料。
日数提前量核对
-/
def check_53f650789672_15 : Rule := ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、提议案人或者常务委员会有关工作机构", "会议召开的", "向常务委员会提供有关资料", .days, 10, false⟩
theorem rule_53f650789672_15 (e : Evidence) :
    review check_53f650789672_15 e = .met ↔ fulfilled check_53f650789672_15 e :=
  met_iff check_53f650789672_15 e
example : tests check_53f650789672_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十四条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，市人民代表大会常务委员会工作机构应当在会议举行的三十日前将地方性法规草案印发代表。
日数提前量核对
-/
def check_44fe35306cd6_24 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，市人民代表大会常务委员会工作机构", "会议举行的", "将地方性法规草案印发代表", .days, 30, false⟩
theorem rule_44fe35306cd6_24 (e : Evidence) :
    review check_44fe35306cd6_24 e = .met ↔ fulfilled check_44fe35306cd6_24 e :=
  met_iff check_44fe35306cd6_24 e
example : tests check_44fe35306cd6_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十四条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案印发市人民代表大会常务委员会组成人员。
日数提前量核对
-/
def check_44fe35306cd6_34 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案印发市人民代表大会常务委员会组成人员", .days, 7, true⟩
theorem rule_44fe35306cd6_34 (e : Evidence) :
    review check_44fe35306cd6_34 e = .met ↔ fulfilled check_44fe35306cd6_34 e :=
  met_iff check_44fe35306cd6_34 e
example : tests check_44fe35306cd6_34 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
