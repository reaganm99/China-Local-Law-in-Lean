import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十七条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将报告送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_69b9fa6a7fff_27 : Rule := ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院", "常务委员会举行会议的", "由其办事机构将报告送交市人民代表大会有关的专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_69b9fa6a7fff_27 (e : Evidence) :
    review check_69b9fa6a7fff_27 e = .met ↔ fulfilled check_69b9fa6a7fff_27 e :=
  met_iff check_69b9fa6a7fff_27 e
example : tests check_69b9fa6a7fff_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十九条（节选）　财政经济工作机构（预算工作委员会）应当在常务委员会会议举行四十五日前，听取市财政部门介绍政府债务管理情况报告的主要内容，对报告进行预先审议，提出修改意见。
日数提前量核对
-/
def check_c1a93b6a9d2c_69 : Rule := ⟨"财政经济工作机构（预算工作委员会）", "常务委员会会议举行", "听取市财政部门介绍政府债务管理情况报告的主要内容，对报告进行预先审议，提出修改意见", .days, 45, false⟩
theorem rule_c1a93b6a9d2c_69 (e : Evidence) :
    review check_c1a93b6a9d2c_69 e = .met ↔ fulfilled check_c1a93b6a9d2c_69 e :=
  met_iff check_c1a93b6a9d2c_69 e
example : tests check_c1a93b6a9d2c_69 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十七条（节选）　人民政府、监察委员会、人民法院、人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_40a96db71e92_17 : Rule := ⟨"人民政府、监察委员会、人民法院、人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_40a96db71e92_17 (e : Evidence) :
    review check_40a96db71e92_17 e = .met ↔ fulfilled check_40a96db71e92_17 e :=
  met_iff check_40a96db71e92_17 e
example : tests check_40a96db71e92_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
