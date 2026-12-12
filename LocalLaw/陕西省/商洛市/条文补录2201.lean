import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第四十七条（节选）　物业服务收费项目、收费标准由市价格主管部门制定具体的实施细则。
制定编制主体
-/
def check_fce4f4cb8ec2_47 : Rule := ⟨"物业服务收费项目、收费标准", "市价格主管部门", .prepare, "制定具体的实施细则", false, false⟩
theorem rule_fce4f4cb8ec2_47 (e : Evidence) :
    review check_fce4f4cb8ec2_47 e = .missing ↔ gap check_fce4f4cb8ec2_47 e :=
  gap_iff check_fce4f4cb8ec2_47 e
example : tests check_fce4f4cb8ec2_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第三十一条（节选）　国家投资为主建设的供水设施，由县（区）人民政府核定水价。
决定审批主体
-/
def check_fa45f9e20bd7_31 : Rule := ⟨"国家投资为主建设的供水设施，", "县（区）人民政府", .decide, "核定水价", false, false⟩
theorem rule_fa45f9e20bd7_31 (e : Evidence) :
    review check_fa45f9e20bd7_31 e = .missing ↔ gap check_fa45f9e20bd7_31 e :=
  gap_iff check_fa45f9e20bd7_31 e
example : tests check_fa45f9e20bd7_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十条（节选）　市人民代表大会主席团提出的法规案，由市人民代表大会会议审议。
决定审批主体
-/
def check_00137d7bc0d4_10 : Rule := ⟨"市人民代表大会主席团提出的法规案，", "市人民代表大会会议", .decide, "审议", false, false⟩
theorem rule_00137d7bc0d4_10 (e : Evidence) :
    review check_00137d7bc0d4_10 e = .missing ↔ gap check_00137d7bc0d4_10 e :=
  gap_iff check_00137d7bc0d4_10 e
example : tests check_00137d7bc0d4_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
决定审批主体
-/
def check_00137d7bc0d4_17 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_00137d7bc0d4_17 (e : Evidence) :
    review check_00137d7bc0d4_17 e = .missing ↔ gap check_00137d7bc0d4_17 e :=
  gap_iff check_00137d7bc0d4_17 e
example : tests check_00137d7bc0d4_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十条（节选）　市人民代表大会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_00137d7bc0d4_20 : Rule := ⟨"市人民代表大会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_00137d7bc0d4_20 (e : Evidence) :
    review check_00137d7bc0d4_20 e = .missing ↔ gap check_00137d7bc0d4_20 e :=
  gap_iff check_00137d7bc0d4_20 e
example : tests check_00137d7bc0d4_20 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十八条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_00137d7bc0d4_38 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_00137d7bc0d4_38 (e : Evidence) :
    review check_00137d7bc0d4_38 e = .missing ↔ gap check_00137d7bc0d4_38 e :=
  gap_iff check_00137d7bc0d4_38 e
example : tests check_00137d7bc0d4_38 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十五条（节选）　地方性法规解释草案由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_00137d7bc0d4_45 : Rule := ⟨"地方性法规解释草案", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_00137d7bc0d4_45 (e : Evidence) :
    review check_00137d7bc0d4_45 e = .missing ↔ gap check_00137d7bc0d4_45 e :=
  gap_iff check_00137d7bc0d4_45 e
example : tests check_00137d7bc0d4_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十七条（节选）　市人民代表大会常务委员会的地方性法规解释由常务委员会发布公告予以公布。
公告发布主体
-/
def check_00137d7bc0d4_47 : Rule := ⟨"市人民代表大会常务委员会的地方性法规解释", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_00137d7bc0d4_47 (e : Evidence) :
    review check_00137d7bc0d4_47 e = .missing ↔ gap check_00137d7bc0d4_47 e :=
  gap_iff check_00137d7bc0d4_47 e
example : tests check_00137d7bc0d4_47 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十六条（节选）　立法规划和立法计划，由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_00137d7bc0d4_56 : Rule := ⟨"立法规划和立法计划，", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_00137d7bc0d4_56 (e : Evidence) :
    review check_00137d7bc0d4_56 e = .missing ↔ gap check_00137d7bc0d4_56 e :=
  gap_iff check_00137d7bc0d4_56 e
example : tests check_00137d7bc0d4_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十六条（节选）　未办理移交手续前，城市公共排水设施由建设单位负责维护管理。
办理管理主体
-/
def check_25738959af5e_16 : Rule := ⟨"未办理移交手续前，城市公共排水设施", "建设单位", .administer, "负责维护管理", false, false⟩
theorem rule_25738959af5e_16 (e : Evidence) :
    review check_25738959af5e_16 e = .missing ↔ gap check_25738959af5e_16 e :=
  gap_iff check_25738959af5e_16 e
example : tests check_25738959af5e_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第六条（节选）　补助标准由市、县（区）人民政府确定。
决定审批主体
-/
def check_3a9cfdb4771e_6 : Rule := ⟨"补助标准", "市、县（区）人民政府", .decide, "确定", false, false⟩
theorem rule_3a9cfdb4771e_6 (e : Evidence) :
    review check_3a9cfdb4771e_6 e = .missing ↔ gap check_3a9cfdb4771e_6 e :=
  gap_iff check_3a9cfdb4771e_6 e
example : tests check_3a9cfdb4771e_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十一条（节选）　市、县（区）非物质文化遗产项目保护单位、代表性传承人的申报条件和认定程序，由同级人民政府制定。
制定编制主体
-/
def check_3a9cfdb4771e_11 : Rule := ⟨"市、县（区）非物质文化遗产项目保护单位、代表性传承人的申报条件和认定程序，", "同级人民政府", .prepare, "制定", false, false⟩
theorem rule_3a9cfdb4771e_11 (e : Evidence) :
    review check_3a9cfdb4771e_11 e = .missing ↔ gap check_3a9cfdb4771e_11 e :=
  gap_iff check_3a9cfdb4771e_11 e
example : tests check_3a9cfdb4771e_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
