import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第八条（节选）　常务委员会举行会议，应当在会议举行七日前，将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席人员；
日数提前量核对
-/
def check_f389d2a4726d_8 : Rule := ⟨"常务委员会举行会议，", "会议举行", "将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席人员", .days, 7, false⟩
theorem rule_f389d2a4726d_8 (e : Evidence) :
    review check_f389d2a4726d_8 e = .met ↔ fulfilled check_f389d2a4726d_8 e :=
  met_iff check_f389d2a4726d_8 e
example : tests check_f389d2a4726d_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十二条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的一个月前将法规草案发给代表。
月数提前量核对
-/
def check_1eeca84e8c15_22 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_1eeca84e8c15_22 (e : Evidence) :
    review check_1eeca84e8c15_22 e = .met ↔ fulfilled check_1eeca84e8c15_22 e :=
  met_iff check_1eeca84e8c15_22 e
example : tests check_1eeca84e8c15_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_1eeca84e8c15_33 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_1eeca84e8c15_33 (e : Evidence) :
    review check_1eeca84e8c15_33 e = .met ↔ fulfilled check_1eeca84e8c15_33 e :=
  met_iff check_1eeca84e8c15_33 e
example : tests check_1eeca84e8c15_33 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
