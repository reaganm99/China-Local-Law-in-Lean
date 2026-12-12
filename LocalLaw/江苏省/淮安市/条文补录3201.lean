import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十条（节选）　常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的七日前将法规草案和说明以及必要的参阅资料发给代表，
日数提前量核对
-/
def check_979ba8366144_20 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的地方性法规案，", "会议举行的", "将法规草案和说明以及必要的参阅资料发给代表", .days, 7, false⟩
theorem rule_979ba8366144_20 (e : Evidence) :
    review check_979ba8366144_20 e = .met ↔ fulfilled check_979ba8366144_20 e :=
  met_iff check_979ba8366144_20 e
example : tests check_979ba8366144_20 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案和说明以及必要的参阅资料发给常务委员会组成人员。
日数提前量核对
-/
def check_979ba8366144_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将法规草案和说明以及必要的参阅资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_979ba8366144_30 (e : Evidence) :
    review check_979ba8366144_30 e = .met ↔ fulfilled check_979ba8366144_30 e :=
  met_iff check_979ba8366144_30 e
example : tests check_979ba8366144_30 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
