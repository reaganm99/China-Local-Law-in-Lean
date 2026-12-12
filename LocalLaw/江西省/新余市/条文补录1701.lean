import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城乡供水工作的领导，
加强工作
-/
def check_869dfc596e89_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城乡供水工作的领导"⟩
theorem rule_869dfc596e89_4 (e : Evidence) :
    review check_869dfc596e89_4 e = .missing ↔ gap check_869dfc596e89_4 e :=
  gap_iff check_869dfc596e89_4 e
example : tests check_869dfc596e89_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十九条（节选）　市、县（区）人民政府及有关部门应当加强市政、交通等基础设施的规划、建设、管理，
加强工作
-/
def check_67b52c40a270_19 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "市政、交通等基础设施的规划、建设、管理"⟩
theorem rule_67b52c40a270_19 (e : Evidence) :
    review check_67b52c40a270_19 e = .missing ↔ gap check_67b52c40a270_19 e :=
  gap_iff check_67b52c40a270_19 e
example : tests check_67b52c40a270_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内爱国卫生工作的领导，
加强工作
-/
def check_433548f44201_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内爱国卫生工作的领导"⟩
theorem rule_433548f44201_4 (e : Evidence) :
    review check_433548f44201_4 e = .missing ↔ gap check_433548f44201_4 e :=
  gap_iff check_433548f44201_4 e
example : tests check_433548f44201_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十二条（节选）　市、县（区）人民政府应当组织开展健康教育和健康促进活动，
组织开展活动
-/
def check_433548f44201_12 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "健康教育和健康促进活动"⟩
theorem rule_433548f44201_12 (e : Evidence) :
    review check_433548f44201_12 e = .missing ↔ gap check_433548f44201_12 e :=
  gap_iff check_433548f44201_12 e
example : tests check_433548f44201_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十三条（节选）　市、县（区）人民政府卫生健康主管部门应当加强健康教育和健康促进相关知识的宣传，
加强工作
-/
def check_433548f44201_13 : Rule := ⟨"市、县（区）人民政府卫生健康主管部门", .strengthen, "健康教育和健康促进相关知识的宣传"⟩
theorem rule_433548f44201_13 (e : Evidence) :
    review check_433548f44201_13 e = .missing ↔ gap check_433548f44201_13 e :=
  gap_iff check_433548f44201_13 e
example : tests check_433548f44201_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
