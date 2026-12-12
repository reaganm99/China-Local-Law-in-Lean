import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_98337048664b_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_98337048664b_30 (e : Evidence) :
    review check_98337048664b_30 e = .met ↔ fulfilled check_98337048664b_30 e :=
  met_iff check_98337048664b_30 e
example : tests check_98337048664b_30 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十五条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，将专项工作报告送交有关专门委员会或者常务委员会有关工作机构征求意见。
日数提前量核对
-/
def check_2f9819b82902_15 : Rule := ⟨"人民政府、监察委员会、人民法院或者人民检察院", "常务委员会举行会议的", "将专项工作报告送交有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_2f9819b82902_15 (e : Evidence) :
    review check_2f9819b82902_15 e = .met ↔ fulfilled check_2f9819b82902_15 e :=
  met_iff check_2f9819b82902_15 e
example : tests check_2f9819b82902_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二十八条（节选）　采矿许可证有效期届满，需要继续采矿的，采矿权人应当在采矿许可证有效期届满的30日前，到原登记部门办理延续登记手续。
日数提前量核对
-/
def check_4d35f96b8c0c_28 : Rule := ⟨"采矿许可证有效期届满，需要继续采矿的，采矿权人", "采矿许可证有效期届满的", "到原登记部门办理延续登记手续", .days, 30, false⟩
theorem rule_4d35f96b8c0c_28 (e : Evidence) :
    review check_4d35f96b8c0c_28 e = .met ↔ fulfilled check_4d35f96b8c0c_28 e :=
  met_iff check_4d35f96b8c0c_28 e
example : tests check_4d35f96b8c0c_28 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十四条（节选）　省、市、县人民政府应当在本级人民代表大会常务委员会举行会议的二十日前，由其办事机构将审计工作报告、审计查出问题整改情况报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_1310e570443d_44 : Rule := ⟨"省、市、县人民政府", "本级人民代表大会常务委员会举行会议的", "由其办事机构将审计工作报告、审计查出问题整改情况报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_1310e570443d_44 (e : Evidence) :
    review check_1310e570443d_44 e = .met ↔ fulfilled check_1310e570443d_44 e :=
  met_iff check_1310e570443d_44 e
example : tests check_1310e570443d_44 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
