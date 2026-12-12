import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十四条（节选）　常务委员会决定提请省人民代表大会会议审议的法规案，应当在会议举行的十五日前将法规草案发给代表，
日数提前量核对
-/
def check_52bf21deac90_24 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表", .days, 15, false⟩
theorem rule_52bf21deac90_24 (e : Evidence) :
    review check_52bf21deac90_24 e = .met ↔ fulfilled check_52bf21deac90_24 e :=
  met_iff check_52bf21deac90_24 e
example : tests check_52bf21deac90_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十五条（节选）　主任会议建议列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_52bf21deac90_35 : Rule := ⟨"主任会议建议列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_52bf21deac90_35 (e : Evidence) :
    review check_52bf21deac90_35 e = .met ↔ fulfilled check_52bf21deac90_35 e :=
  met_iff check_52bf21deac90_35 e
example : tests check_52bf21deac90_35 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十九条（节选）　常委会有关办事机构应当在常委会举行会议的七日前，将报告发送常委会组成人员。
日数提前量核对
-/
def check_38997af1f283_29 : Rule := ⟨"常委会有关办事机构", "常委会举行会议的", "将报告发送常委会组成人员", .days, 7, false⟩
theorem rule_38997af1f283_29 (e : Evidence) :
    review check_38997af1f283_29 e = .met ↔ fulfilled check_38997af1f283_29 e :=
  met_iff check_38997af1f283_29 e
example : tests check_38997af1f283_29 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
