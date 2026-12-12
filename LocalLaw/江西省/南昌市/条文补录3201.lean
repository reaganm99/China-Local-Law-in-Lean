import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十五条（节选）　市人民政府向常务委员会提出预算调整方案的议案，市人民政府有关部门应当在常务委员会举行会议的一个月前，将预算调整初步方案送市人民代表大会财政经济委员会进行初步审查或者征求意见。
月数提前量核对
-/
def check_07f4f70e32f7_15 : Rule := ⟨"市人民政府向常务委员会提出预算调整方案的议案，市人民政府有关部门", "常务委员会举行会议的", "将预算调整初步方案送市人民代表大会财政经济委员会进行初步审查或者征求意见", .months, 1, false⟩
theorem rule_07f4f70e32f7_15 (e : Evidence) :
    review check_07f4f70e32f7_15 e = .met ↔ fulfilled check_07f4f70e32f7_15 e :=
  met_iff check_07f4f70e32f7_15 e
example : tests check_07f4f70e32f7_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十七条（节选）　常务委员会听取和审议的报告，有关部门应当在常务委员会举行会议的10日前，送交常务委员会办公厅。
日数提前量核对
-/
def check_07f4f70e32f7_27 : Rule := ⟨"常务委员会听取和审议的报告，有关部门", "常务委员会举行会议的", "送交常务委员会办公厅", .days, 10, false⟩
theorem rule_07f4f70e32f7_27 (e : Evidence) :
    review check_07f4f70e32f7_27 e = .met ↔ fulfilled check_07f4f70e32f7_27 e :=
  met_iff check_07f4f70e32f7_27 e
example : tests check_07f4f70e32f7_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十八条（节选）　常务委员会办公厅应当在常务委员会举行会议的7日前，将报告发给常务委员会组成人员。
日数提前量核对
-/
def check_07f4f70e32f7_28 : Rule := ⟨"常务委员会办公厅", "常务委员会举行会议的", "将报告发给常务委员会组成人员", .days, 7, false⟩
theorem rule_07f4f70e32f7_28 (e : Evidence) :
    review check_07f4f70e32f7_28 e = .met ↔ fulfilled check_07f4f70e32f7_28 e :=
  met_iff check_07f4f70e32f7_28 e
example : tests check_07f4f70e32f7_28 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第六条（节选）　申请举行集会、游行、示威，其负责人必须在举行日期的五日前向主管机关递交书面申请。
日数提前量核对
-/
def check_372f3d8903c5_6 : Rule := ⟨"申请举行集会、游行、示威，其负责人", "举行日期的", "向主管机关递交书面申请", .days, 5, false⟩
theorem rule_372f3d8903c5_6 (e : Evidence) :
    review check_372f3d8903c5_6 e = .met ↔ fulfilled check_372f3d8903c5_6 e :=
  met_iff check_372f3d8903c5_6 e
example : tests check_372f3d8903c5_6 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
