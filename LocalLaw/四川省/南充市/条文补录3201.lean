import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第三十一条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，常务委员会办公室应当在会议举行的一个月前将法规草案发给代表，
月数提前量核对
-/
def check_d463517bf8b4_31 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，常务委员会办公室", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_d463517bf8b4_31 (e : Evidence) :
    review check_d463517bf8b4_31 e = .met ↔ fulfilled check_d463517bf8b4_31 e :=
  met_iff check_d463517bf8b4_31 e
example : tests check_d463517bf8b4_31 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在常务委员会会议举行七日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
日数提前量核对
-/
def check_d463517bf8b4_43 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "常务委员会会议举行", "将法规草案及其说明、必要的参阅资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_d463517bf8b4_43 (e : Evidence) :
    review check_d463517bf8b4_43 e = .met ↔ fulfilled check_d463517bf8b4_43 e :=
  met_iff check_d463517bf8b4_43 e
example : tests check_d463517bf8b4_43 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
