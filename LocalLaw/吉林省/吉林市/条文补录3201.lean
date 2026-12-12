import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十六条（节选）　常务委员会决定提请市人民代表大会审议的法规案，应当在会议举行的十五日前将法规草案发给代表。
日数提前量核对
-/
def check_e18200e5f990_16 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的法规案，", "会议举行的", "将法规草案发给代表", .days, 15, false⟩
theorem rule_e18200e5f990_16 (e : Evidence) :
    review check_e18200e5f990_16 e = .met ↔ fulfilled check_e18200e5f990_16 e :=
  met_iff check_e18200e5f990_16 e
example : tests check_e18200e5f990_16 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_e18200e5f990_27 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_e18200e5f990_27 (e : Evidence) :
    review check_e18200e5f990_27 e = .met ↔ fulfilled check_e18200e5f990_27 e :=
  met_iff check_e18200e5f990_27 e
example : tests check_e18200e5f990_27 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
