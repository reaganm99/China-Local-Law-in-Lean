import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十四条（节选）　巡游车客运经营权届满需要延续的，巡游车企业应当在经营权有效期届满六十日前，向交通运输主管部门提出申请，由交通运输主管部门根据经营权的取得条件和申请人的服务质量信誉考核结果等，决定是否准许延续。
日数提前量核对
-/
def check_402b60b11e76_14 : Rule := ⟨"巡游车客运经营权届满需要延续的，巡游车企业", "经营权有效期届满", "向交通运输主管部门提出申请，由交通运输主管部门根据经营权的取得条件和申请人的服务质量信誉考核结果等，决定是否准许延续", .days, 60, false⟩
theorem rule_402b60b11e76_14 (e : Evidence) :
    review check_402b60b11e76_14 e = .met ↔ fulfilled check_402b60b11e76_14 e :=
  met_iff check_402b60b11e76_14 e
example : tests check_402b60b11e76_14 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十七条（节选）　网约车客运经营许可期满需要延续的，网约车企业应当在经营许可有效期届满六十日前，向市交通运输主管部门提出申请，由市交通运输主管部门根据申请人的服务质量信誉考核结果等，决定是否准许延续。
日数提前量核对
-/
def check_402b60b11e76_17 : Rule := ⟨"网约车客运经营许可期满需要延续的，网约车企业", "经营许可有效期届满", "向市交通运输主管部门提出申请，由市交通运输主管部门根据申请人的服务质量信誉考核结果等，决定是否准许延续", .days, 60, false⟩
theorem rule_402b60b11e76_17 (e : Evidence) :
    review check_402b60b11e76_17 e = .met ↔ fulfilled check_402b60b11e76_17 e :=
  met_iff check_402b60b11e76_17 e
example : tests check_402b60b11e76_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十三条（节选）　市人民代表大会常务委员会决定提请市人民代表大会审议的法规案，应当在会议举行的一个月前，将法规草案及其相关材料发给代表，
月数提前量核对
-/
def check_1cf7b48db569_23 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会审议的法规案，", "会议举行的", "将法规草案及其相关材料发给代表", .months, 1, false⟩
theorem rule_1cf7b48db569_23 (e : Evidence) :
    review check_1cf7b48db569_23 e = .met ↔ fulfilled check_1cf7b48db569_23 e :=
  met_iff check_1cf7b48db569_23 e
example : tests check_1cf7b48db569_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，常务委员会办事机构应当在会议举行的七日前将法规案相关材料发给常务委员会组成人员。
日数提前量核对
-/
def check_1cf7b48db569_35 : Rule := ⟨"列入常务委员会会议议程的法规案，常务委员会办事机构", "会议举行的", "将法规案相关材料发给常务委员会组成人员", .days, 7, false⟩
theorem rule_1cf7b48db569_35 (e : Evidence) :
    review check_1cf7b48db569_35 e = .met ↔ fulfilled check_1cf7b48db569_35 e :=
  met_iff check_1cf7b48db569_35 e
example : tests check_1cf7b48db569_35 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
