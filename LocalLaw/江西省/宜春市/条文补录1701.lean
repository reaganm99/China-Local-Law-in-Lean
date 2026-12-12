import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对物业管理活动的监督管理工作的组织领导，
加强工作
-/
def check_a7d2d527fada_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对物业管理活动的监督管理工作的组织领导"⟩
theorem rule_a7d2d527fada_4 (e : Evidence) :
    review check_a7d2d527fada_4 e = .missing ↔ gap check_a7d2d527fada_4 e :=
  gap_iff check_a7d2d527fada_4 e
example : tests check_a7d2d527fada_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生法律、法规、科学知识的宣传教育，
加强工作
-/
def check_55eb2ab81a46_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市市容和环境卫生法律、法规、科学知识的宣传教育"⟩
theorem rule_55eb2ab81a46_7 (e : Evidence) :
    review check_55eb2ab81a46_7 e = .missing ↔ gap check_55eb2ab81a46_7 e :=
  gap_iff check_55eb2ab81a46_7 e
example : tests check_55eb2ab81a46_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第十四条（节选）　明月山管委会环境保护主管部门应当加强温汤地热水污水处理的监督和管理。
加强工作
-/
def check_5d64c4002b64_14 : Rule := ⟨"明月山管委会环境保护主管部门", .strengthen, "温汤地热水污水处理的监督和管理"⟩
theorem rule_5d64c4002b64_14 (e : Evidence) :
    review check_5d64c4002b64_14 e = .missing ↔ gap check_5d64c4002b64_14 e :=
  gap_iff check_5d64c4002b64_14 e
example : tests check_5d64c4002b64_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_1657d9fc1d42_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_1657d9fc1d42_4 (e : Evidence) :
    review check_1657d9fc1d42_4 e = .missing ↔ gap check_1657d9fc1d42_4 e :=
  gap_iff check_1657d9fc1d42_4 e
example : tests check_1657d9fc1d42_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十条（节选）　市、县（市、区）人民政府卫生健康主管部门应当加强健康教育与健康促进相关知识的宣传，
加强工作
-/
def check_1657d9fc1d42_10 : Rule := ⟨"市、县（市、区）人民政府卫生健康主管部门", .strengthen, "健康教育与健康促进相关知识的宣传"⟩
theorem rule_1657d9fc1d42_10 (e : Evidence) :
    review check_1657d9fc1d42_10 e = .missing ↔ gap check_1657d9fc1d42_10 e :=
  gap_iff check_1657d9fc1d42_10 e
example : tests check_1657d9fc1d42_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十三条（节选）　机关、团体、企业事业单位和其他组织应当开展工间（前）操和业余健身活动。
开展活动
-/
def check_1657d9fc1d42_13 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .conduct, "工间（前）操和业余健身活动"⟩
theorem rule_1657d9fc1d42_13 (e : Evidence) :
    review check_1657d9fc1d42_13 e = .missing ↔ gap check_1657d9fc1d42_13 e :=
  gap_iff check_1657d9fc1d42_13 e
example : tests check_1657d9fc1d42_13 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
