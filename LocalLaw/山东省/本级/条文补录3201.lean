import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十四条（节选）　向常务委员会提出的议案，应当在常务委员会举行会议三十日前，送交常务委员会办公厅或者其他有关工作机构。
日数提前量核对
-/
def check_0328901fc30f_14 : Rule := ⟨"向常务委员会提出的议案，", "常务委员会举行会议", "送交常务委员会办公厅或者其他有关工作机构", .days, 30, false⟩
theorem rule_0328901fc30f_14 (e : Evidence) :
    review check_0328901fc30f_14 e = .met ↔ fulfilled check_0328901fc30f_14 e :=
  met_iff check_0328901fc30f_14 e
example : tests check_0328901fc30f_14 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十二条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当在常务委员会举行会议二十日前，由其办事机构将专项工作报告送交省人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见。
日数提前量核对
-/
def check_0328901fc30f_22 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", "常务委员会举行会议", "由其办事机构将专项工作报告送交省人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_0328901fc30f_22 (e : Evidence) :
    review check_0328901fc30f_22 e = .met ↔ fulfilled check_0328901fc30f_22 e :=
  met_iff check_0328901fc30f_22 e
example : tests check_0328901fc30f_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十三条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_0a3ad8d73c99_23 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_0a3ad8d73c99_23 (e : Evidence) :
    review check_0a3ad8d73c99_23 e = .met ↔ fulfilled check_0a3ad8d73c99_23 e :=
  met_iff check_0a3ad8d73c99_23 e
example : tests check_0a3ad8d73c99_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十六条（节选）　提请常务委员会会议第一次审议的地方性法规案，提案人应当在会议举行的一个月前，将提请审议的地方性法规案送交常务委员会。
月数提前量核对
-/
def check_0a3ad8d73c99_36 : Rule := ⟨"提请常务委员会会议第一次审议的地方性法规案，提案人", "会议举行的", "将提请审议的地方性法规案送交常务委员会", .months, 1, false⟩
theorem rule_0a3ad8d73c99_36 (e : Evidence) :
    review check_0a3ad8d73c99_36 e = .met ↔ fulfilled check_0a3ad8d73c99_36 e :=
  met_iff check_0a3ad8d73c99_36 e
example : tests check_0a3ad8d73c99_36 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_0a3ad8d73c99_38 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_0a3ad8d73c99_38 (e : Evidence) :
    review check_0a3ad8d73c99_38 e = .met ↔ fulfilled check_0a3ad8d73c99_38 e :=
  met_iff check_0a3ad8d73c99_38 e
example : tests check_0a3ad8d73c99_38 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
