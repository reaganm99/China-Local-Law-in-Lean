import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十四条（节选）　市人大常委会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的1个月前将法规草案发送代表，
月数提前量核对
-/
def check_79d7e9ae22cb_24 : Rule := ⟨"市人大常委会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将法规草案发送代表", .months, 1, false⟩
theorem rule_79d7e9ae22cb_24 (e : Evidence) :
    review check_79d7e9ae22cb_24 e = .met ↔ fulfilled check_79d7e9ae22cb_24 e :=
  met_iff check_79d7e9ae22cb_24 e
example : tests check_79d7e9ae22cb_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十八条（节选）　列入市人大常委会会议议程的地方性法规案，除特殊情况外，应当在会议举行的7日前将该法规草案及说明发送市人大常委会组成人员。
日数提前量核对
-/
def check_79d7e9ae22cb_38 : Rule := ⟨"列入市人大常委会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将该法规草案及说明发送市人大常委会组成人员", .days, 7, true⟩
theorem rule_79d7e9ae22cb_38 (e : Evidence) :
    review check_79d7e9ae22cb_38 e = .met ↔ fulfilled check_79d7e9ae22cb_38 e :=
  met_iff check_79d7e9ae22cb_38 e
example : tests check_79d7e9ae22cb_38 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
