import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十五条（节选）　市人民政府、市中级人民法院和市人民检察院应当在市人民代表大会常务委员会举行会议的二十日前，将专项工作报告送交市人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_d204bd00ac2f_15 : Rule := ⟨"市人民政府、市中级人民法院和市人民检察院", "市人民代表大会常务委员会举行会议的", "将专项工作报告送交市人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_d204bd00ac2f_15 (e : Evidence) :
    review check_d204bd00ac2f_15 e = .met ↔ fulfilled check_d204bd00ac2f_15 e :=
  met_iff check_d204bd00ac2f_15 e
example : tests check_d204bd00ac2f_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十一条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表。
月数提前量核对
-/
def check_96651660d287_11 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_96651660d287_11 (e : Evidence) :
    review check_96651660d287_11 e = .met ↔ fulfilled check_96651660d287_11 e :=
  met_iff check_96651660d287_11 e
example : tests check_96651660d287_11 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十二条（节选）　拟提请常务委员会会议审议的地方性法规案，提案人应当在会议举行的三十日前将地方性法规案送交常务委员会。
日数提前量核对
-/
def check_96651660d287_22 : Rule := ⟨"拟提请常务委员会会议审议的地方性法规案，提案人", "会议举行的", "将地方性法规案送交常务委员会", .days, 30, false⟩
theorem rule_96651660d287_22 (e : Evidence) :
    review check_96651660d287_22 e = .met ↔ fulfilled check_96651660d287_22 e :=
  met_iff check_96651660d287_22 e
example : tests check_96651660d287_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
