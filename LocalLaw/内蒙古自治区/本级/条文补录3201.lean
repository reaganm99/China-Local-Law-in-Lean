import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十条（节选）　常务委员会决定提请自治区人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_da16ed88b4cb_20 : Rule := ⟨"常务委员会决定提请自治区人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_da16ed88b4cb_20 (e : Evidence) :
    review check_da16ed88b4cb_20 e = .met ↔ fulfilled check_da16ed88b4cb_20 e :=
  met_iff check_da16ed88b4cb_20 e
example : tests check_da16ed88b4cb_20 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第八条（节选）　常务委员会举行会议，应当在会议举行十五日前，将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员；
日数提前量核对
-/
def check_b034799a37f9_8 : Rule := ⟨"常务委员会举行会议，", "会议举行", "将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员", .days, 15, false⟩
theorem rule_b034799a37f9_8 (e : Evidence) :
    review check_b034799a37f9_8 e = .met ↔ fulfilled check_b034799a37f9_8 e :=
  met_iff check_b034799a37f9_8 e
example : tests check_b034799a37f9_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十七条（节选）　自治区人民政府、监察委员会、高级人民法院、人民检察院向常务委员会所作的专项工作报告，应当在常务委员会会议举行十日前，送交常务委员会办公厅。
日数提前量核对
-/
def check_b034799a37f9_27 : Rule := ⟨"自治区人民政府、监察委员会、高级人民法院、人民检察院向常务委员会所作的专项工作报告，", "常务委员会会议举行", "送交常务委员会办公厅", .days, 10, false⟩
theorem rule_b034799a37f9_27 (e : Evidence) :
    review check_b034799a37f9_27 e = .met ↔ fulfilled check_b034799a37f9_27 e :=
  met_iff check_b034799a37f9_27 e
example : tests check_b034799a37f9_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二十六条（节选）　有意愿参选嘎查村民委员会成员的嘎查村民，应当在正式选举日十日前向嘎查村民选举委员会书面提出参选意愿。
日数提前量核对
-/
def check_701d4899eb57_26 : Rule := ⟨"有意愿参选嘎查村民委员会成员的嘎查村民，", "正式选举日", "向嘎查村民选举委员会书面提出参选意愿", .days, 10, false⟩
theorem rule_701d4899eb57_26 (e : Evidence) :
    review check_701d4899eb57_26 e = .met ↔ fulfilled check_701d4899eb57_26 e :=
  met_iff check_701d4899eb57_26 e
example : tests check_701d4899eb57_26 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十一条（节选）　主管机关应当在举行日期的二日前，将许可或者不许可的决定书面通知其负责人。
日数提前量核对
-/
def check_c1c170cfee18_11 : Rule := ⟨"主管机关", "举行日期的", "将许可或者不许可的决定书面通知其负责人", .days, 2, false⟩
theorem rule_c1c170cfee18_11 (e : Evidence) :
    review check_c1c170cfee18_11 e = .met ↔ fulfilled check_c1c170cfee18_11 e :=
  met_iff check_c1c170cfee18_11 e
example : tests check_c1c170cfee18_11 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
