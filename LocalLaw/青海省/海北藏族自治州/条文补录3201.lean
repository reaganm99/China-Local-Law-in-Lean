import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第十六条（节选）　常务委员会决定提请州人民代表大会会议审议的自治条例、单行条例、地方性法规案，常务委员会办公室应当在会议举行的三十日前将自治条例、单行条例、地方性法规草案及其说明印发给州人大代表，
日数提前量核对
-/
def check_8a2adb595eb6_16 : Rule := ⟨"常务委员会决定提请州人民代表大会会议审议的自治条例、单行条例、地方性法规案，常务委员会办公室", "会议举行的", "将自治条例、单行条例、地方性法规草案及其说明印发给州人大代表", .days, 30, false⟩
theorem rule_8a2adb595eb6_16 (e : Evidence) :
    review check_8a2adb595eb6_16 e = .met ↔ fulfilled check_8a2adb595eb6_16 e :=
  met_iff check_8a2adb595eb6_16 e
example : tests check_8a2adb595eb6_16 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第二十七条（节选）　列入常务委员会会议议程的地方性法规案，提案人应当在常务委员会会议举行的三十日前，将地方性法规草案及有关材料送交常务委员会办公室。
日数提前量核对
-/
def check_8a2adb595eb6_27 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，提案人", "常务委员会会议举行的", "将地方性法规草案及有关材料送交常务委员会办公室", .days, 30, false⟩
theorem rule_8a2adb595eb6_27 (e : Evidence) :
    review check_8a2adb595eb6_27 e = .met ↔ fulfilled check_8a2adb595eb6_27 e :=
  met_iff check_8a2adb595eb6_27 e
example : tests check_8a2adb595eb6_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
