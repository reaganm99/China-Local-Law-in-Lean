import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十六条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_8f72b9c1c125_26 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_8f72b9c1c125_26 (e : Evidence) :
    review check_8f72b9c1c125_26 e = .met ↔ fulfilled check_8f72b9c1c125_26 e :=
  met_iff check_8f72b9c1c125_26 e
example : tests check_8f72b9c1c125_26 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_139da42093eb_20 : Rule := ⟨"人民政府、监察委员会、人民法院或者人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_139da42093eb_20 (e : Evidence) :
    review check_139da42093eb_20 e = .met ↔ fulfilled check_139da42093eb_20 e :=
  met_iff check_139da42093eb_20 e
example : tests check_139da42093eb_20 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
