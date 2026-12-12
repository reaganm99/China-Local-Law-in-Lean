import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十三条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案及说明发给代表，
月数提前量核对
-/
def check_6d9f1df4566d_23 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案及说明发给代表", .months, 1, false⟩
theorem rule_6d9f1df4566d_23 (e : Evidence) :
    review check_6d9f1df4566d_23 e = .met ↔ fulfilled check_6d9f1df4566d_23 e :=
  met_iff check_6d9f1df4566d_23 e
example : tests check_6d9f1df4566d_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十四条（节选）　决定提请常务委员会会议审议的地方性法规案，应当在会议举行的七日前将地方性法规草案及说明和有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_6d9f1df4566d_34 : Rule := ⟨"决定提请常务委员会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案及说明和有关资料发给常务委员会组成人员", .days, 7, false⟩
theorem rule_6d9f1df4566d_34 (e : Evidence) :
    review check_6d9f1df4566d_34 e = .met ↔ fulfilled check_6d9f1df4566d_34 e :=
  met_iff check_6d9f1df4566d_34 e
example : tests check_6d9f1df4566d_34 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第八条（节选）　常务委员会举行会议，应当在会议举行七日前，将开会日期、议程草案通知常务委员会组成人员和列席会议的人员。
日数提前量核对
-/
def check_225dcff0277c_8 : Rule := ⟨"常务委员会举行会议，", "会议举行", "将开会日期、议程草案通知常务委员会组成人员和列席会议的人员", .days, 7, false⟩
theorem rule_225dcff0277c_8 (e : Evidence) :
    review check_225dcff0277c_8 e = .met ↔ fulfilled check_225dcff0277c_8 e :=
  met_iff check_225dcff0277c_8 e
example : tests check_225dcff0277c_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十四条（节选）　污水排入排水管网许可证有效期为五年，排水户应当在期满三十日前申请延期。
日数提前量核对
-/
def check_8b736f9ce5ff_24 : Rule := ⟨"污水排入排水管网许可证有效期为五年，排水户", "期满", "申请延期", .days, 30, false⟩
theorem rule_8b736f9ce5ff_24 (e : Evidence) :
    review check_8b736f9ce5ff_24 e = .met ↔ fulfilled check_8b736f9ce5ff_24 e :=
  met_iff check_8b736f9ce5ff_24 e
example : tests check_8b736f9ce5ff_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
