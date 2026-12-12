import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十二条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的三十日前将地方性法规草案发给代表，并适时组织代表研读讨论，征求代表的意见建议。
日数提前量核对
-/
def check_00137d7bc0d4_12 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将地方性法规草案发给代表，并适时组织代表研读讨论，征求代表的意见建议", .days, 30, false⟩
theorem rule_00137d7bc0d4_12 (e : Evidence) :
    review check_00137d7bc0d4_12 e = .met ↔ fulfilled check_00137d7bc0d4_12 e :=
  met_iff check_00137d7bc0d4_12 e
example : tests check_00137d7bc0d4_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十九条（节选）　排水户应当在有效期届满三十日前，向城市排水主管部门提出延续申请。
日数提前量核对
-/
def check_25738959af5e_19 : Rule := ⟨"排水户", "有效期届满", "向城市排水主管部门提出延续申请", .days, 30, false⟩
theorem rule_25738959af5e_19 (e : Evidence) :
    review check_25738959af5e_19 e = .met ↔ fulfilled check_25738959af5e_19 e :=
  met_iff check_25738959af5e_19 e
example : tests check_25738959af5e_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
