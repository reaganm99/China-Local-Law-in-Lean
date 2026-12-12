import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第十条（节选）　常务委员会决定提请自治州人民代表大会会议审议的自治条例、单行条例、地方性法规案，应当在会议举行的三十日前将自治条例、单行条例、地方性法规草案发给人大代表，
日数提前量核对
-/
def check_236d998a8ac7_10 : Rule := ⟨"常务委员会决定提请自治州人民代表大会会议审议的自治条例、单行条例、地方性法规案，", "会议举行的", "将自治条例、单行条例、地方性法规草案发给人大代表", .days, 30, false⟩
theorem rule_236d998a8ac7_10 (e : Evidence) :
    review check_236d998a8ac7_10 e = .met ↔ fulfilled check_236d998a8ac7_10 e :=
  met_iff check_236d998a8ac7_10 e
example : tests check_236d998a8ac7_10 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第十九条（节选）　向常务委员会提出地方性法规案，提案人应当在常务委员会会议召开的三十日前将地方性法规案提交常务委员会。
日数提前量核对
-/
def check_236d998a8ac7_19 : Rule := ⟨"向常务委员会提出地方性法规案，提案人", "常务委员会会议召开的", "将地方性法规案提交常务委员会", .days, 30, false⟩
theorem rule_236d998a8ac7_19 (e : Evidence) :
    review check_236d998a8ac7_19 e = .met ↔ fulfilled check_236d998a8ac7_19 e :=
  met_iff check_236d998a8ac7_19 e
example : tests check_236d998a8ac7_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第二十一条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_236d998a8ac7_21 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_236d998a8ac7_21 (e : Evidence) :
    review check_236d998a8ac7_21 e = .met ↔ fulfilled check_236d998a8ac7_21 e :=
  met_iff check_236d998a8ac7_21 e
example : tests check_236d998a8ac7_21 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
