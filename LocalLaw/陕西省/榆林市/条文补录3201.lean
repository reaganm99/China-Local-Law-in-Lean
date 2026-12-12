import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第十三条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的三十日前将法规草案发给代表，并适时组织代表研读讨论，征求代表的意见建议。
日数提前量核对
-/
def check_ddab9aed31ca_13 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表，并适时组织代表研读讨论，征求代表的意见建议", .days, 30, false⟩
theorem rule_ddab9aed31ca_13 (e : Evidence) :
    review check_ddab9aed31ca_13 e = .met ↔ fulfilled check_ddab9aed31ca_13 e :=
  met_iff check_ddab9aed31ca_13 e
example : tests check_ddab9aed31ca_13 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十三条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_ddab9aed31ca_23 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_ddab9aed31ca_23 (e : Evidence) :
    review check_ddab9aed31ca_23 e = .met ↔ fulfilled check_ddab9aed31ca_23 e :=
  met_iff check_ddab9aed31ca_23 e
example : tests check_ddab9aed31ca_23 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
