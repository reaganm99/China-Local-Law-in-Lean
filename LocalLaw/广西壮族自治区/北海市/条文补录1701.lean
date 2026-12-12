import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第六条（节选）　市、县（区）人民政府市容环境卫生行政主管部门应当加强市容和环境卫生法律、法规和科学知识的宣传教育，
加强工作
-/
def check_1a2c3b94b74e_6 : Rule := ⟨"市、县（区）人民政府市容环境卫生行政主管部门", .strengthen, "市容和环境卫生法律、法规和科学知识的宣传教育"⟩
theorem rule_1a2c3b94b74e_6 (e : Evidence) :
    review check_1a2c3b94b74e_6 e = .missing ↔ gap check_1a2c3b94b74e_6 e :=
  gap_iff check_1a2c3b94b74e_6 e
example : tests check_1a2c3b94b74e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第四条（节选）　市、区人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_5beb8b9688e2_4 : Rule := ⟨"市、区人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_5beb8b9688e2_4 (e : Evidence) :
    review check_5beb8b9688e2_4 e = .missing ↔ gap check_5beb8b9688e2_4 e :=
  gap_iff check_5beb8b9688e2_4 e
example : tests check_5beb8b9688e2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十三条（节选）　民宿经营者应当加强日常维护，
加强工作
-/
def check_81b656b923e3_13 : Rule := ⟨"民宿经营者", .strengthen, "日常维护"⟩
theorem rule_81b656b923e3_13 (e : Evidence) :
    review check_81b656b923e3_13 e = .missing ↔ gap check_81b656b923e3_13 e :=
  gap_iff check_81b656b923e3_13 e
example : tests check_81b656b923e3_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，
加强工作
-/
def check_321b9ca12ad7_5 : Rule := ⟨"市人民代表大会及其常务委员会", .strengthen, "对立法工作的组织协调"⟩
theorem rule_321b9ca12ad7_5 (e : Evidence) :
    review check_321b9ca12ad7_5 e = .missing ↔ gap check_321b9ca12ad7_5 e :=
  gap_iff check_321b9ca12ad7_5 e
example : tests check_321b9ca12ad7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十六条（节选）　市、县（区）人民政府应当加强非物质文化遗产传承场所和传承基地建设，
加强工作
-/
def check_167d3175d0d2_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "非物质文化遗产传承场所和传承基地建设"⟩
theorem rule_167d3175d0d2_16 (e : Evidence) :
    review check_167d3175d0d2_16 e = .missing ↔ gap check_167d3175d0d2_16 e :=
  gap_iff check_167d3175d0d2_16 e
example : tests check_167d3175d0d2_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十八条（节选）　博物馆、图书馆、文化馆等公共文化机构应当开展非物质文化遗产相关培训、展览、讲座、学术交流等活动。
开展活动
-/
def check_167d3175d0d2_18 : Rule := ⟨"博物馆、图书馆、文化馆等公共文化机构", .conduct, "非物质文化遗产相关培训、展览、讲座、学术交流等活动"⟩
theorem rule_167d3175d0d2_18 (e : Evidence) :
    review check_167d3175d0d2_18 e = .missing ↔ gap check_167d3175d0d2_18 e :=
  gap_iff check_167d3175d0d2_18 e
example : tests check_167d3175d0d2_18 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
