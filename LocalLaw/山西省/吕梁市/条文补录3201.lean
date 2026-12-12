import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第十五条（节选）　常务委员会决定提请市人民代表大会审议的法规案，应当在市人民代表大会举行会议的三十日前，将法规草案发给代表。
日数提前量核对
-/
def check_d5f91d80b5c7_15 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的法规案，", "市人民代表大会举行会议的", "将法规草案发给代表", .days, 30, false⟩
theorem rule_d5f91d80b5c7_15 (e : Evidence) :
    review check_d5f91d80b5c7_15 e = .met ↔ fulfilled check_d5f91d80b5c7_15 e :=
  met_iff check_d5f91d80b5c7_15 e
example : tests check_d5f91d80b5c7_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十五条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_d5f91d80b5c7_25 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_d5f91d80b5c7_25 (e : Evidence) :
    review check_d5f91d80b5c7_25 e = .met ↔ fulfilled check_d5f91d80b5c7_25 e :=
  met_iff check_d5f91d80b5c7_25 e
example : tests check_d5f91d80b5c7_25 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
