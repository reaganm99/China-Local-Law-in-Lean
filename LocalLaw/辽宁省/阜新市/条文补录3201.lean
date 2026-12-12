import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十七条（节选）　常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的一个月前将法规草案及有关资料发给市人民代表大会代表，
月数提前量核对
-/
def check_d7aad9c26b2b_27 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的地方性法规案，", "会议举行的", "将法规草案及有关资料发给市人民代表大会代表", .months, 1, false⟩
theorem rule_d7aad9c26b2b_27 (e : Evidence) :
    review check_d7aad9c26b2b_27 e = .met ↔ fulfilled check_d7aad9c26b2b_27 e :=
  met_iff check_d7aad9c26b2b_27 e
example : tests check_d7aad9c26b2b_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案及有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_d7aad9c26b2b_41 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案及有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_d7aad9c26b2b_41 (e : Evidence) :
    review check_d7aad9c26b2b_41 e = .met ↔ fulfilled check_d7aad9c26b2b_41 e :=
  met_iff check_d7aad9c26b2b_41 e
example : tests check_d7aad9c26b2b_41 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五十九条（节选）　常务委员会法制工作机构应当在省人民代表大会常务委员会会议举行十五日前，将报请批准地方性法规的书面报告、地方性法规文本及其说明和法律依据等有关材料报送省人民代表大会常务委员会。
日数提前量核对
-/
def check_d7aad9c26b2b_59 : Rule := ⟨"常务委员会法制工作机构", "省人民代表大会常务委员会会议举行", "将报请批准地方性法规的书面报告、地方性法规文本及其说明和法律依据等有关材料报送省人民代表大会常务委员会", .days, 15, false⟩
theorem rule_d7aad9c26b2b_59 (e : Evidence) :
    review check_d7aad9c26b2b_59 e = .met ↔ fulfilled check_d7aad9c26b2b_59 e :=
  met_iff check_d7aad9c26b2b_59 e
example : tests check_d7aad9c26b2b_59 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
