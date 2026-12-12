import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十六条（节选）　自治州人民代表大会常务委员会决定提请自治州人民代表大会审议的法规案，应当在会议举行一个月前将法规案发给代表，
月数提前量核对
-/
def check_de809fdb6188_16 : Rule := ⟨"自治州人民代表大会常务委员会决定提请自治州人民代表大会审议的法规案，", "会议举行", "将法规案发给代表", .months, 1, false⟩
theorem rule_de809fdb6188_16 (e : Evidence) :
    review check_de809fdb6188_16 e = .met ↔ fulfilled check_de809fdb6188_16 e :=
  met_iff check_de809fdb6188_16 e
example : tests check_de809fdb6188_16 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十六条（节选）　提请常务委员会会议审议的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及有关资料印发常务委员会组成人员。
日数提前量核对
-/
def check_de809fdb6188_26 : Rule := ⟨"提请常务委员会会议审议的法规案，除特殊情况外，", "会议举行的", "将法规草案及有关资料印发常务委员会组成人员", .days, 7, true⟩
theorem rule_de809fdb6188_26 (e : Evidence) :
    review check_de809fdb6188_26 e = .met ↔ fulfilled check_de809fdb6188_26 e :=
  met_iff check_de809fdb6188_26 e
example : tests check_de809fdb6188_26 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
