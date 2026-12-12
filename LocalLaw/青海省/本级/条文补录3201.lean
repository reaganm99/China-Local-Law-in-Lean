import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第四条（节选）　省人民政府财政部门应当在每年省人民代表大会会议召开的三十日前，将省本级预算草案初步方案及有关文件材料提交省人大财经委。
日数提前量核对
-/
def check_534bc7be58d3_4 : Rule := ⟨"省人民政府财政部门", "每年省人民代表大会会议召开的", "将省本级预算草案初步方案及有关文件材料提交省人大财经委", .days, 30, false⟩
theorem rule_534bc7be58d3_4 (e : Evidence) :
    review check_534bc7be58d3_4 e = .met ↔ fulfilled check_534bc7be58d3_4 e :=
  met_iff check_534bc7be58d3_4 e
example : tests check_534bc7be58d3_4 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十九条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将地方性法规草案及其说明发给代表，
日数提前量核对
-/
def check_e847b4816944_19 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案及其说明发给代表", .days, 30, false⟩
theorem rule_e847b4816944_19 (e : Evidence) :
    review check_e847b4816944_19 e = .met ↔ fulfilled check_e847b4816944_19 e :=
  met_iff check_e847b4816944_19 e
example : tests check_e847b4816944_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，提案人应当在常务委员会会议举行的三十日前，将地方性法规草案及有关材料送交常务委员会办公厅。
日数提前量核对
-/
def check_e847b4816944_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，提案人", "常务委员会会议举行的", "将地方性法规草案及有关材料送交常务委员会办公厅", .days, 30, false⟩
theorem rule_e847b4816944_30 (e : Evidence) :
    review check_e847b4816944_30 e = .met ↔ fulfilled check_e847b4816944_30 e :=
  met_iff check_e847b4816944_30 e
example : tests check_e847b4816944_30 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第九条（节选）　常务委员会举行会议，应当在会议举行的七日前，将会议日期、会议议程草案等事项，通知常务委员会组成人员和列席会议的有关部门及人员；
日数提前量核对
-/
def check_e2000a668a9f_9 : Rule := ⟨"常务委员会举行会议，", "会议举行的", "将会议日期、会议议程草案等事项，通知常务委员会组成人员和列席会议的有关部门及人员", .days, 7, false⟩
theorem rule_e2000a668a9f_9 (e : Evidence) :
    review check_e2000a668a9f_9 e = .met ↔ fulfilled check_e2000a668a9f_9 e :=
  met_iff check_e2000a668a9f_9 e
example : tests check_e2000a668a9f_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十二条（节选）　人民政府、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会工作机构征求意见。
日数提前量核对
-/
def check_29cdf146ee94_12 : Rule := ⟨"人民政府、人民法院或者人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会工作机构征求意见", .days, 20, false⟩
theorem rule_29cdf146ee94_12 (e : Evidence) :
    review check_29cdf146ee94_12 e = .met ↔ fulfilled check_29cdf146ee94_12 e :=
  met_iff check_29cdf146ee94_12 e
example : tests check_29cdf146ee94_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十二条（节选）　决算草案、国民经济和社会发展计划及预算执行情况的报告、国民经济和社会发展计划及预算调整初步方案应当在本级人民代表大会常务委员会举行会议的一个月前，提交本级人民代表大会有关专门委员会进行初步审查或者交由常务委员会有关工作机构征求意见。
月数提前量核对
-/
def check_29cdf146ee94_22 : Rule := ⟨"决算草案、国民经济和社会发展计划及预算执行情况的报告、国民经济和社会发展计划及预算调整初步方案", "本级人民代表大会常务委员会举行会议的", "提交本级人民代表大会有关专门委员会进行初步审查或者交由常务委员会有关工作机构征求意见", .months, 1, false⟩
theorem rule_29cdf146ee94_22 (e : Evidence) :
    review check_29cdf146ee94_22 e = .met ↔ fulfilled check_29cdf146ee94_22 e :=
  met_iff check_29cdf146ee94_22 e
example : tests check_29cdf146ee94_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
