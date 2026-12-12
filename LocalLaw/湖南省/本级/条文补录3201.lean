import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十八条（节选）　向常务委员会提出的议案，应当在常务委员会举行会议十五日前，送交常务委员会办事机构。
日数提前量核对
-/
def check_6c4c3da238b9_18 : Rule := ⟨"向常务委员会提出的议案，", "常务委员会举行会议", "送交常务委员会办事机构", .days, 15, false⟩
theorem rule_6c4c3da238b9_18 (e : Evidence) :
    review check_6c4c3da238b9_18 e = .met ↔ fulfilled check_6c4c3da238b9_18 e :=
  met_iff check_6c4c3da238b9_18 e
example : tests check_6c4c3da238b9_18 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十二条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_937e2cef25da_12 : Rule := ⟨"人民政府、监察委员会、人民法院或者人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_937e2cef25da_12 (e : Evidence) :
    review check_937e2cef25da_12 e = .met ↔ fulfilled check_937e2cef25da_12 e :=
  met_iff check_937e2cef25da_12 e
example : tests check_937e2cef25da_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
