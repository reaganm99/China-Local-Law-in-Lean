import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十八条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将地方性法规草案发给代表，
日数提前量核对
-/
def check_c36d7bfedabb_18 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .days, 30, false⟩
theorem rule_c36d7bfedabb_18 (e : Evidence) :
    review check_c36d7bfedabb_18 e = .met ↔ fulfilled check_c36d7bfedabb_18 e :=
  met_iff check_c36d7bfedabb_18 e
example : tests check_c36d7bfedabb_18 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十九条（节选）　省人民政府应当在常务委员会会议举行的三十日前，将拟提请会议审议的地方性法规案送交常务委员会。
日数提前量核对
-/
def check_c36d7bfedabb_29 : Rule := ⟨"省人民政府", "常务委员会会议举行的", "将拟提请会议审议的地方性法规案送交常务委员会", .days, 30, false⟩
theorem rule_c36d7bfedabb_29 (e : Evidence) :
    review check_c36d7bfedabb_29 e = .met ↔ fulfilled check_c36d7bfedabb_29 e :=
  met_iff check_c36d7bfedabb_29 e
example : tests check_c36d7bfedabb_29 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
