import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交专门委员会或者常务委员会工作机构征求意见；
日数提前量核对
-/
def check_bc010170df86_31 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交专门委员会或者常务委员会工作机构征求意见", .days, 20, false⟩
theorem rule_bc010170df86_31 (e : Evidence) :
    review check_bc010170df86_31 e = .met ↔ fulfilled check_bc010170df86_31 e :=
  met_iff check_bc010170df86_31 e
example : tests check_bc010170df86_31 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十九条（节选）　提案人应当在常务委员会会议举行的三十日前将提请审议的法规案送交常务委员会。
日数提前量核对
-/
def check_93fd6904b1ab_29 : Rule := ⟨"提案人", "常务委员会会议举行的", "将提请审议的法规案送交常务委员会", .days, 30, false⟩
theorem rule_93fd6904b1ab_29 (e : Evidence) :
    review check_93fd6904b1ab_29 e = .met ↔ fulfilled check_93fd6904b1ab_29 e :=
  met_iff check_93fd6904b1ab_29 e
example : tests check_93fd6904b1ab_29 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十一条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的五日前将法规案文件发给常务委员会组成人员。
日数提前量核对
-/
def check_93fd6904b1ab_31 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规案文件发给常务委员会组成人员", .days, 5, true⟩
theorem rule_93fd6904b1ab_31 (e : Evidence) :
    review check_93fd6904b1ab_31 e = .met ↔ fulfilled check_93fd6904b1ab_31 e :=
  met_iff check_93fd6904b1ab_31 e
example : tests check_93fd6904b1ab_31 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
