import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当在市人大常委会举行会议的二十日前，由其办事机构将有关重大事项的议案、报告送交市人大有关专门委员会或者市人大常委会有关工作机构征求意见；
日数提前量核对
-/
def check_e38eebb4a9e8_11 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院", "市人大常委会举行会议的", "由其办事机构将有关重大事项的议案、报告送交市人大有关专门委员会或者市人大常委会有关工作机构征求意见", .days, 20, false⟩
theorem rule_e38eebb4a9e8_11 (e : Evidence) :
    review check_e38eebb4a9e8_11 e = .met ↔ fulfilled check_e38eebb4a9e8_11 e :=
  met_iff check_e38eebb4a9e8_11 e
example : tests check_e38eebb4a9e8_11 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
