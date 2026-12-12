import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十四条（节选）　常务委员会决定提请自治区人民代表大会审议的法规案，应当在会议举行一个月前将法规案发给代表，
月数提前量核对
-/
def check_a43a4efdddf9_24 : Rule := ⟨"常务委员会决定提请自治区人民代表大会审议的法规案，", "会议举行", "将法规案发给代表", .months, 1, false⟩
theorem rule_a43a4efdddf9_24 (e : Evidence) :
    review check_a43a4efdddf9_24 e = .met ↔ fulfilled check_a43a4efdddf9_24 e :=
  met_iff check_a43a4efdddf9_24 e
example : tests check_a43a4efdddf9_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十三条（节选）　提请常务委员会会议审议的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_a43a4efdddf9_33 : Rule := ⟨"提请常务委员会会议审议的法规案，除特殊情况外，", "会议举行的", "将法规草案及有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_a43a4efdddf9_33 (e : Evidence) :
    review check_a43a4efdddf9_33 e = .met ↔ fulfilled check_a43a4efdddf9_33 e :=
  met_iff check_a43a4efdddf9_33 e
example : tests check_a43a4efdddf9_33 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
