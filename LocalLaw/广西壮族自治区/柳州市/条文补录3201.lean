import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第二十一条（节选）　常务委员会决定提请市人民代表大会会议审议法规案，应当在会议举行的三十日前将法规草案及其说明、必要的参阅资料发给代表，
日数提前量核对
-/
def check_625dff11d637_21 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议法规案，", "会议举行的", "将法规草案及其说明、必要的参阅资料发给代表", .days, 30, false⟩
theorem rule_625dff11d637_21 (e : Evidence) :
    review check_625dff11d637_21 e = .met ↔ fulfilled check_625dff11d637_21 e :=
  met_iff check_625dff11d637_21 e
example : tests check_625dff11d637_21 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十二条（节选）　向常务委员会提出法规案，应当在常务委员会会议举行的三十日前向常务委员会报送法规草案。
日数提前量核对
-/
def check_625dff11d637_32 : Rule := ⟨"向常务委员会提出法规案，", "常务委员会会议举行的", "向常务委员会报送法规草案", .days, 30, false⟩
theorem rule_625dff11d637_32 (e : Evidence) :
    review check_625dff11d637_32 e = .met ↔ fulfilled check_625dff11d637_32 e :=
  met_iff check_625dff11d637_32 e
example : tests check_625dff11d637_32 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_625dff11d637_33 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_625dff11d637_33 (e : Evidence) :
    review check_625dff11d637_33 e = .met ↔ fulfilled check_625dff11d637_33 e :=
  met_iff check_625dff11d637_33 e
example : tests check_625dff11d637_33 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
