import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十四条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将法规草案发给代表，
日数提前量核对
-/
def check_46784262d050_14 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将法规草案发给代表", .days, 30, false⟩
theorem rule_46784262d050_14 (e : Evidence) :
    review check_46784262d050_14 e = .met ↔ fulfilled check_46784262d050_14 e :=
  met_iff check_46784262d050_14 e
example : tests check_46784262d050_14 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十七条（节选）　决定提请常务委员会会议审议的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案印发给常务委员会组成人员。
日数提前量核对
-/
def check_46784262d050_27 : Rule := ⟨"决定提请常务委员会会议审议的地方性法规案，除特殊情况外，", "会议举行的", "将法规草案印发给常务委员会组成人员", .days, 7, true⟩
theorem rule_46784262d050_27 (e : Evidence) :
    review check_46784262d050_27 e = .met ↔ fulfilled check_46784262d050_27 e :=
  met_iff check_46784262d050_27 e
example : tests check_46784262d050_27 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十一条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交有关专门委员会或者常务委员会有关工作机构征求意见。
日数提前量核对
-/
def check_c63def2813fc_21 : Rule := ⟨"人民政府、监察委员会、人民法院或者人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_c63def2813fc_21 (e : Evidence) :
    review check_c63def2813fc_21 e = .met ↔ fulfilled check_c63def2813fc_21 e :=
  met_iff check_c63def2813fc_21 e
example : tests check_c63def2813fc_21 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十五条（节选）　市、区政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人大财经委进行初步审查。
日数提前量核对
-/
def check_9b22b1f1488f_25 : Rule := ⟨"市、区政府财政部门", "本级人民代表大会会议举行的", "将本级预算草案的初步方案提交本级人大财经委进行初步审查", .days, 30, false⟩
theorem rule_9b22b1f1488f_25 (e : Evidence) :
    review check_9b22b1f1488f_25 e = .met ↔ fulfilled check_9b22b1f1488f_25 e :=
  met_iff check_9b22b1f1488f_25 e
example : tests check_9b22b1f1488f_25 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
