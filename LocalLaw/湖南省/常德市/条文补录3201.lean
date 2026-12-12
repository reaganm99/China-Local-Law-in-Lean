import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第九条（节选）　常务委员会决定提请市人民代表大会会议审议地方性法规案，应当在会议举行的一个月前将地方性法规草案发给市人大代表。
月数提前量核对
-/
def check_5754e60f6ea6_9 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议地方性法规案，", "会议举行的", "将地方性法规草案发给市人大代表", .months, 1, false⟩
theorem rule_5754e60f6ea6_9 (e : Evidence) :
    review check_5754e60f6ea6_9 e = .met ↔ fulfilled check_5754e60f6ea6_9 e :=
  met_iff check_5754e60f6ea6_9 e
example : tests check_5754e60f6ea6_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十八条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案发给常务委员会组成人员和邀请列席常务委员会会议的市人大代表。
日数提前量核对
-/
def check_5754e60f6ea6_18 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案发给常务委员会组成人员和邀请列席常务委员会会议的市人大代表", .days, 7, true⟩
theorem rule_5754e60f6ea6_18 (e : Evidence) :
    review check_5754e60f6ea6_18 e = .met ↔ fulfilled check_5754e60f6ea6_18 e :=
  met_iff check_5754e60f6ea6_18 e
example : tests check_5754e60f6ea6_18 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
