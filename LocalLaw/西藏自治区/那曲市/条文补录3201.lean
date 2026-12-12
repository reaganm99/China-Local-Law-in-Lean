import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第二十六条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将地方性法规草案印发代表，
日数提前量核对
-/
def check_ad4a4313dbf9_26 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案印发代表", .days, 30, false⟩
theorem rule_ad4a4313dbf9_26 (e : Evidence) :
    review check_ad4a4313dbf9_26 e = .met ↔ fulfilled check_ad4a4313dbf9_26 e :=
  met_iff check_ad4a4313dbf9_26 e
example : tests check_ad4a4313dbf9_26 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十六条（节选）　提请市人民代表大会常务委员会审议的地方性法规案，提案人应当在会议举行的三十日前，将提请审议的地方性法规案送交市人民代表大会常务委员会办事机构。
日数提前量核对
-/
def check_ad4a4313dbf9_36 : Rule := ⟨"提请市人民代表大会常务委员会审议的地方性法规案，提案人", "会议举行的", "将提请审议的地方性法规案送交市人民代表大会常务委员会办事机构", .days, 30, false⟩
theorem rule_ad4a4313dbf9_36 (e : Evidence) :
    review check_ad4a4313dbf9_36 e = .met ↔ fulfilled check_ad4a4313dbf9_36 e :=
  met_iff check_ad4a4313dbf9_36 e
example : tests check_ad4a4313dbf9_36 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十六条（节选）　市人民代表大会常务委员会应当在自治区人民代表大会常务委员会会议举行的三十日前，将报请批准的地方性法规的文本、说明、报告以及论证、听证情况等有关资料报送自治区人民代表大会常务委员会。
日数提前量核对
-/
def check_ad4a4313dbf9_56 : Rule := ⟨"市人民代表大会常务委员会", "自治区人民代表大会常务委员会会议举行的", "将报请批准的地方性法规的文本、说明、报告以及论证、听证情况等有关资料报送自治区人民代表大会常务委员会", .days, 30, false⟩
theorem rule_ad4a4313dbf9_56 (e : Evidence) :
    review check_ad4a4313dbf9_56 e = .met ↔ fulfilled check_ad4a4313dbf9_56 e :=
  met_iff check_ad4a4313dbf9_56 e
example : tests check_ad4a4313dbf9_56 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
