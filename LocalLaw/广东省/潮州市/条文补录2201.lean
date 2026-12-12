import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二条（节选）　具体范围由潮州市人民政府确定并公布。
决定审批主体
-/
def check_fcdadaa00a97_2 : Rule := ⟨"具体范围", "潮州市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_fcdadaa00a97_2 (e : Evidence) :
    review check_fcdadaa00a97_2 e = .missing ↔ gap check_fcdadaa00a97_2 e :=
  gap_iff check_fcdadaa00a97_2 e
example : tests check_fcdadaa00a97_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十八条（节选）　立法规划和年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作委员会提出调整意见，
制定编制主体
-/
def check_03071e0ac407_18 : Rule := ⟨"立法规划和年度立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作委员会", .prepare, "提出调整意见", false, false⟩
theorem rule_03071e0ac407_18 (e : Evidence) :
    review check_03071e0ac407_18 e = .missing ↔ gap check_03071e0ac407_18 e :=
  gap_iff check_03071e0ac407_18 e
example : tests check_03071e0ac407_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第八条（节选）　专家组日常工作由市人民政府绿化委员会办事机构负责。
办理管理主体
-/
def check_c1244ccf90f3_8 : Rule := ⟨"专家组日常工作", "市人民政府绿化委员会办事机构", .administer, "负责", false, false⟩
theorem rule_c1244ccf90f3_8 (e : Evidence) :
    review check_c1244ccf90f3_8 e = .missing ↔ gap check_c1244ccf90f3_8 e :=
  gap_iff check_c1244ccf90f3_8 e
example : tests check_c1244ccf90f3_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第十条（节选）　实行二级保护古茶树由市人民政府林业主管部门组织鉴定，
组织实施主体
-/
def check_c1244ccf90f3_10 : Rule := ⟨"实行二级保护古茶树", "市人民政府林业主管部门", .organize, "组织鉴定", false, false⟩
theorem rule_c1244ccf90f3_10 (e : Evidence) :
    review check_c1244ccf90f3_10 e = .missing ↔ gap check_c1244ccf90f3_10 e :=
  gap_iff check_c1244ccf90f3_10 e
example : tests check_c1244ccf90f3_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十条（节选）　潮州市工艺美术证标的式样和具体使用管理办法由市工艺美术主管部门制定并对外公布。
制定编制主体
-/
def check_bf899bf67042_10 : Rule := ⟨"潮州市工艺美术证标的式样和具体使用管理办法", "市工艺美术主管部门", .prepare, "制定并对外公布", false, false⟩
theorem rule_bf899bf67042_10 (e : Evidence) :
    review check_bf899bf67042_10 e = .missing ↔ gap check_bf899bf67042_10 e :=
  gap_iff check_bf899bf67042_10 e
example : tests check_bf899bf67042_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第九条（节选）　专项资金使用和管理的具体办法由市人民政府制定。
制定编制主体
-/
def check_87f4c2b0d161_9 : Rule := ⟨"专项资金使用和管理的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_87f4c2b0d161_9 (e : Evidence) :
    review check_87f4c2b0d161_9 e = .missing ↔ gap check_87f4c2b0d161_9 e :=
  gap_iff check_87f4c2b0d161_9 e
example : tests check_87f4c2b0d161_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十二条（节选）　畲族文化活动周的时间及活动内容由市人民政府确定并予以公布。
决定审批主体
-/
def check_87f4c2b0d161_12 : Rule := ⟨"畲族文化活动周的时间及活动内容", "市人民政府", .decide, "确定并予以公布", false, false⟩
theorem rule_87f4c2b0d161_12 (e : Evidence) :
    review check_87f4c2b0d161_12 e = .missing ↔ gap check_87f4c2b0d161_12 e :=
  gap_iff check_87f4c2b0d161_12 e
example : tests check_87f4c2b0d161_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十七条（节选）　市文化主管部门在普查中发现并列入畲族文化保护名录的项目，保护管理责任人由市文化主管部门确定。
决定审批主体
-/
def check_87f4c2b0d161_17 : Rule := ⟨"市文化主管部门在普查中发现并列入畲族文化保护名录的项目，保护管理责任人", "市文化主管部门", .decide, "确定", false, false⟩
theorem rule_87f4c2b0d161_17 (e : Evidence) :
    review check_87f4c2b0d161_17 e = .missing ↔ gap check_87f4c2b0d161_17 e :=
  gap_iff check_87f4c2b0d161_17 e
example : tests check_87f4c2b0d161_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第九条（节选）　专家咨询委员会日常工作由市人民政府文化主管部门负责。
办理管理主体
-/
def check_c27a8ab3f674_9 : Rule := ⟨"专家咨询委员会日常工作", "市人民政府文化主管部门", .administer, "负责", false, false⟩
theorem rule_c27a8ab3f674_9 (e : Evidence) :
    review check_c27a8ab3f674_9 e = .missing ↔ gap check_c27a8ab3f674_9 e :=
  gap_iff check_c27a8ab3f674_9 e
example : tests check_c27a8ab3f674_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第八条（节选）　联席会议日常工作由市生态环境主管部门负责。
办理管理主体
-/
def check_2c098f55f5e7_8 : Rule := ⟨"联席会议日常工作", "市生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_2c098f55f5e7_8 (e : Evidence) :
    review check_2c098f55f5e7_8 e = .missing ↔ gap check_2c098f55f5e7_8 e :=
  gap_iff check_2c098f55f5e7_8 e
example : tests check_2c098f55f5e7_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第十条（节选）　河（段）长及其管理的河段由各级人民政府决定并向社会公布。
决定审批主体
-/
def check_2c098f55f5e7_10 : Rule := ⟨"河（段）长及其管理的河段", "各级人民政府", .decide, "决定并向社会公布", false, false⟩
theorem rule_2c098f55f5e7_10 (e : Evidence) :
    review check_2c098f55f5e7_10 e = .missing ↔ gap check_2c098f55f5e7_10 e :=
  gap_iff check_2c098f55f5e7_10 e
example : tests check_2c098f55f5e7_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第八条（节选）　联席会议日常工作由县生态环境主管部门负责。
办理管理主体
-/
def check_e2c06bf84c40_8 : Rule := ⟨"联席会议日常工作", "县生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_e2c06bf84c40_8 (e : Evidence) :
    review check_e2c06bf84c40_8 e = .missing ↔ gap check_e2c06bf84c40_8 e :=
  gap_iff check_e2c06bf84c40_8 e
example : tests check_e2c06bf84c40_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第十条（节选）　河（库）长及其管理的河段、水库由各级人民政府决定并向社会公布。
决定审批主体
-/
def check_e2c06bf84c40_10 : Rule := ⟨"河（库）长及其管理的河段、水库", "各级人民政府", .decide, "决定并向社会公布", false, false⟩
theorem rule_e2c06bf84c40_10 (e : Evidence) :
    review check_e2c06bf84c40_10 e = .missing ↔ gap check_e2c06bf84c40_10 e :=
  gap_iff check_e2c06bf84c40_10 e
example : tests check_e2c06bf84c40_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
