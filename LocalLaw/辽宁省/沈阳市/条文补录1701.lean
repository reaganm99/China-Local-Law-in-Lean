import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十五条（节选）　区、县（市）人民政府应当组织校长、教师交流，
组织活动
-/
def check_2f77d31f0e78_15 : Rule := ⟨"区、县（市）人民政府", .organize, "校长、教师交流"⟩
theorem rule_2f77d31f0e78_15 (e : Evidence) :
    review check_2f77d31f0e78_15 e = .missing ↔ gap check_2f77d31f0e78_15 e :=
  gap_iff check_2f77d31f0e78_15 e
example : tests check_2f77d31f0e78_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十七条（节选）　市和区、县（市）教育行政部门应当加强教师培训机构建设，
加强工作
-/
def check_2f77d31f0e78_17 : Rule := ⟨"市和区、县（市）教育行政部门", .strengthen, "教师培训机构建设"⟩
theorem rule_2f77d31f0e78_17 (e : Evidence) :
    review check_2f77d31f0e78_17 e = .missing ↔ gap check_2f77d31f0e78_17 e :=
  gap_iff check_2f77d31f0e78_17 e
example : tests check_2f77d31f0e78_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十六条（节选）　学校应当加强校园内饮食安全管理，
加强工作
-/
def check_2f77d31f0e78_26 : Rule := ⟨"学校", .strengthen, "校园内饮食安全管理"⟩
theorem rule_2f77d31f0e78_26 (e : Evidence) :
    review check_2f77d31f0e78_26 e = .missing ↔ gap check_2f77d31f0e78_26 e :=
  gap_iff check_2f77d31f0e78_26 e
example : tests check_2f77d31f0e78_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十一条（节选）　市和区、县（市）人民政府及其有关主管部门应当实施全国统一的市场准入负面清单制度。
实施事项
-/
def check_1374f146715e_11 : Rule := ⟨"市和区、县（市）人民政府及其有关主管部门", .implement, "全国统一的市场准入负面清单制度"⟩
theorem rule_1374f146715e_11 (e : Evidence) :
    review check_1374f146715e_11 e = .missing ↔ gap check_1374f146715e_11 e :=
  gap_iff check_1374f146715e_11 e
example : tests check_1374f146715e_11 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十三条（节选）　人民法院应当加强产权司法保护，
加强工作
-/
def check_1374f146715e_53 : Rule := ⟨"人民法院", .strengthen, "产权司法保护"⟩
theorem rule_1374f146715e_53 (e : Evidence) :
    review check_1374f146715e_53 e = .missing ↔ gap check_1374f146715e_53 e :=
  gap_iff check_1374f146715e_53 e
example : tests check_1374f146715e_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十八条（节选）　市和区、县（市）人民政府有关部门应当加强创业服务工作，
加强工作
-/
def check_47043b4c55d2_18 : Rule := ⟨"市和区、县（市）人民政府有关部门", .strengthen, "创业服务工作"⟩
theorem rule_47043b4c55d2_18 (e : Evidence) :
    review check_47043b4c55d2_18 e = .missing ↔ gap check_47043b4c55d2_18 e :=
  gap_iff check_47043b4c55d2_18 e
example : tests check_47043b4c55d2_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强对城市地下空间开发利用管理工作的领导，
加强工作
-/
def check_bb6f50f8b131_5 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对城市地下空间开发利用管理工作的领导"⟩
theorem rule_bb6f50f8b131_5 (e : Evidence) :
    review check_bb6f50f8b131_5 e = .missing ↔ gap check_bb6f50f8b131_5 e :=
  gap_iff check_bb6f50f8b131_5 e
example : tests check_bb6f50f8b131_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第七条（节选）　市和区、县（市）人民政府应当组织各机关、团体、部队、学校、企事业单位、街道办事处、社区组织等加强市容和环境卫生科学知识和法律知识的宣传教育，
组织活动
-/
def check_2f130a0cf90e_7 : Rule := ⟨"市和区、县（市）人民政府", .organize, "各机关、团体、部队、学校、企事业单位、街道办事处、社区组织等加强市容和环境卫生科学知识和法律知识的宣传教育"⟩
theorem rule_2f130a0cf90e_7 (e : Evidence) :
    review check_2f130a0cf90e_7 e = .missing ↔ gap check_2f130a0cf90e_7 e :=
  gap_iff check_2f130a0cf90e_7 e
example : tests check_2f130a0cf90e_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强对城建档案工作的领导，
加强工作
-/
def check_0567c9cbefc0_5 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对城建档案工作的领导"⟩
theorem rule_0567c9cbefc0_5 (e : Evidence) :
    review check_0567c9cbefc0_5 e = .missing ↔ gap check_0567c9cbefc0_5 e :=
  gap_iff check_0567c9cbefc0_5 e
example : tests check_0567c9cbefc0_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_a1efe5e31b9a_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_a1efe5e31b9a_4 (e : Evidence) :
    review check_a1efe5e31b9a_4 e = .missing ↔ gap check_a1efe5e31b9a_4 e :=
  gap_iff check_a1efe5e31b9a_4 e
example : tests check_a1efe5e31b9a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第八条（节选）　市和区、县（市）人民政府应当组织市政设施、城市规划、公安交通等部门，
组织活动
-/
def check_986a460e49dd_8 : Rule := ⟨"市和区、县（市）人民政府", .organize, "市政设施、城市规划、公安交通等部门"⟩
theorem rule_986a460e49dd_8 (e : Evidence) :
    review check_986a460e49dd_8 e = .missing ↔ gap check_986a460e49dd_8 e :=
  gap_iff check_986a460e49dd_8 e
example : tests check_986a460e49dd_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十一条（节选）　市和区、县（市）人民政府应当加强生产安全事故应急能力建设，
加强工作
-/
def check_0d54bd2d8dd6_41 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "生产安全事故应急能力建设"⟩
theorem rule_0d54bd2d8dd6_41 (e : Evidence) :
    review check_0d54bd2d8dd6_41 e = .missing ↔ gap check_0d54bd2d8dd6_41 e :=
  gap_iff check_0d54bd2d8dd6_41 e
example : tests check_0d54bd2d8dd6_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第六条（节选）　市和区、县（市）财政部门应当加强政府投资市政工程项目财政资金预算的监督管理，
加强工作
-/
def check_62c7126ac2c4_6 : Rule := ⟨"市和区、县（市）财政部门", .strengthen, "政府投资市政工程项目财政资金预算的监督管理"⟩
theorem rule_62c7126ac2c4_6 (e : Evidence) :
    review check_62c7126ac2c4_6 e = .missing ↔ gap check_62c7126ac2c4_6 e :=
  gap_iff check_62c7126ac2c4_6 e
example : tests check_62c7126ac2c4_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对控制吸烟工作的领导，
加强工作
-/
def check_2b3a1814a6e5_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对控制吸烟工作的领导"⟩
theorem rule_2b3a1814a6e5_4 (e : Evidence) :
    review check_2b3a1814a6e5_4 e = .missing ↔ gap check_2b3a1814a6e5_4 e :=
  gap_iff check_2b3a1814a6e5_4 e
example : tests check_2b3a1814a6e5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十五条（节选）　市和区、县（市）人民政府应当组织开展多种形式的控制吸烟宣传教育工作，
组织开展活动
-/
def check_2b3a1814a6e5_15 : Rule := ⟨"市和区、县（市）人民政府", .organizeConduct, "多种形式的控制吸烟宣传教育工作"⟩
theorem rule_2b3a1814a6e5_15 (e : Evidence) :
    review check_2b3a1814a6e5_15 e = .missing ↔ gap check_2b3a1814a6e5_15 e :=
  gap_iff check_2b3a1814a6e5_15 e
example : tests check_2b3a1814a6e5_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十六条（节选）　市和区、县（市）教育主管部门应当加强控制吸烟的宣传教育，
加强工作
-/
def check_2b3a1814a6e5_16 : Rule := ⟨"市和区、县（市）教育主管部门", .strengthen, "控制吸烟的宣传教育"⟩
theorem rule_2b3a1814a6e5_16 (e : Evidence) :
    review check_2b3a1814a6e5_16 e = .missing ↔ gap check_2b3a1814a6e5_16 e :=
  gap_iff check_2b3a1814a6e5_16 e
example : tests check_2b3a1814a6e5_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对数字经济发展工作的领导，
加强工作
-/
def check_290cf068bc0e_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对数字经济发展工作的领导"⟩
theorem rule_290cf068bc0e_4 (e : Evidence) :
    review check_290cf068bc0e_4 e = .missing ↔ gap check_290cf068bc0e_4 e :=
  gap_iff check_290cf068bc0e_4 e
example : tests check_290cf068bc0e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第六条（节选）　市和区、县（市）人民政府应当加强数字经济发展的对外开放与区域合作，
加强工作
-/
def check_290cf068bc0e_6 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "数字经济发展的对外开放与区域合作"⟩
theorem rule_290cf068bc0e_6 (e : Evidence) :
    review check_290cf068bc0e_6 e = .missing ↔ gap check_290cf068bc0e_6 e :=
  gap_iff check_290cf068bc0e_6 e
example : tests check_290cf068bc0e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第七条（节选）　市和区、县（市）人民政府应当加强促进数字经济发展的宣传，
加强工作
-/
def check_290cf068bc0e_7 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "促进数字经济发展的宣传"⟩
theorem rule_290cf068bc0e_7 (e : Evidence) :
    review check_290cf068bc0e_7 e = .missing ↔ gap check_290cf068bc0e_7 e :=
  gap_iff check_290cf068bc0e_7 e
example : tests check_290cf068bc0e_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十三条（节选）　市和区、县（市）人民政府应当加强数据资源开发利用和安全保护，
加强工作
-/
def check_290cf068bc0e_13 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "数据资源开发利用和安全保护"⟩
theorem rule_290cf068bc0e_13 (e : Evidence) :
    review check_290cf068bc0e_13 e = .missing ↔ gap check_290cf068bc0e_13 e :=
  gap_iff check_290cf068bc0e_13 e
example : tests check_290cf068bc0e_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十七条（节选）　市和区、县（市）、乡（镇）人民政府应当加强对林地的保护、合理开发和科学利用，
加强工作
-/
def check_ea5a2d1917e1_17 : Rule := ⟨"市和区、县（市）、乡（镇）人民政府", .strengthen, "对林地的保护、合理开发和科学利用"⟩
theorem rule_ea5a2d1917e1_17 (e : Evidence) :
    review check_ea5a2d1917e1_17 e = .missing ↔ gap check_ea5a2d1917e1_17 e :=
  gap_iff check_ea5a2d1917e1_17 e
example : tests check_ea5a2d1917e1_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十七条（节选）　市和区、县（市）人民政府应当开展农村残疾人生产实用技术培训，
开展活动
-/
def check_b8507bae058c_17 : Rule := ⟨"市和区、县（市）人民政府", .conduct, "农村残疾人生产实用技术培训"⟩
theorem rule_b8507bae058c_17 (e : Evidence) :
    review check_b8507bae058c_17 e = .missing ↔ gap check_b8507bae058c_17 e :=
  gap_iff check_b8507bae058c_17 e
example : tests check_b8507bae058c_17 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第十七条（节选）　建设工程质量监督机构应当加强对民用建筑节能标准执行情况的监督检查，
加强工作
-/
def check_55810b30d087_17 : Rule := ⟨"建设工程质量监督机构", .strengthen, "对民用建筑节能标准执行情况的监督检查"⟩
theorem rule_55810b30d087_17 (e : Evidence) :
    review check_55810b30d087_17 e = .missing ↔ gap check_55810b30d087_17 e :=
  gap_iff check_55810b30d087_17 e
example : tests check_55810b30d087_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十八条（节选）　市和区、县（市）气象主管机构应当组织对重大灾害性天气的跨地区、跨部门的联合监测、预报工作，
组织活动
-/
def check_2fdd046dfc54_28 : Rule := ⟨"市和区、县（市）气象主管机构", .organize, "对重大灾害性天气的跨地区、跨部门的联合监测、预报工作"⟩
theorem rule_2fdd046dfc54_28 (e : Evidence) :
    review check_2fdd046dfc54_28 e = .missing ↔ gap check_2fdd046dfc54_28 e :=
  gap_iff check_2fdd046dfc54_28 e
example : tests check_2fdd046dfc54_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十条（节选）　市和区、县（市）人民政府应当组织气象主管机构和应急管理等部门建立和完善临灾预警叫应机制，
组织活动
-/
def check_2fdd046dfc54_30 : Rule := ⟨"市和区、县（市）人民政府", .organize, "气象主管机构和应急管理等部门建立和完善临灾预警叫应机制"⟩
theorem rule_2fdd046dfc54_30 (e : Evidence) :
    review check_2fdd046dfc54_30 e = .missing ↔ gap check_2fdd046dfc54_30 e :=
  gap_iff check_2fdd046dfc54_30 e
example : tests check_2fdd046dfc54_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十六条（节选）　市和区、县（市）人民政府应当加强灾前预估、灾中跟踪评估，
加强工作
-/
def check_2fdd046dfc54_36 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "灾前预估、灾中跟踪评估"⟩
theorem rule_2fdd046dfc54_36 (e : Evidence) :
    review check_2fdd046dfc54_36 e = .missing ↔ gap check_2fdd046dfc54_36 e :=
  gap_iff check_2fdd046dfc54_36 e
example : tests check_2fdd046dfc54_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十五条（节选）　生态环境主管部门应当加强对饮用水水源保护区范围内污染物排放情况的监督检查，
加强工作
-/
def check_f52b376657da_25 : Rule := ⟨"生态环境主管部门", .strengthen, "对饮用水水源保护区范围内污染物排放情况的监督检查"⟩
theorem rule_f52b376657da_25 (e : Evidence) :
    review check_f52b376657da_25 e = .missing ↔ gap check_f52b376657da_25 e :=
  gap_iff check_f52b376657da_25 e
example : tests check_f52b376657da_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当组织编制饮用水安全突发事件应急预案，
组织活动
-/
def check_f52b376657da_27 : Rule := ⟨"市和区、县（市）人民政府", .organize, "编制饮用水安全突发事件应急预案"⟩
theorem rule_f52b376657da_27 (e : Evidence) :
    review check_f52b376657da_27 e = .missing ↔ gap check_f52b376657da_27 e :=
  gap_iff check_f52b376657da_27 e
example : tests check_f52b376657da_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十四条（节选）　市城市管理行政执法、水务等主管部门和有关区、县（市）人民政府应当加强城市河道的管理，
加强工作
-/
def check_f52b376657da_34 : Rule := ⟨"市城市管理行政执法、水务等主管部门和有关区、县（市）人民政府", .strengthen, "城市河道的管理"⟩
theorem rule_f52b376657da_34 (e : Evidence) :
    review check_f52b376657da_34 e = .missing ↔ gap check_f52b376657da_34 e :=
  gap_iff check_f52b376657da_34 e
example : tests check_f52b376657da_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十七条（节选）　市和区、县（市）人民政府应当组织编制城镇污水处理及再生利用设施建设规划。
组织活动
-/
def check_f52b376657da_47 : Rule := ⟨"市和区、县（市）人民政府", .organize, "编制城镇污水处理及再生利用设施建设规划"⟩
theorem rule_f52b376657da_47 (e : Evidence) :
    review check_f52b376657da_47 e = .missing ↔ gap check_f52b376657da_47 e :=
  gap_iff check_f52b376657da_47 e
example : tests check_f52b376657da_47 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_0c4013472330_5 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_0c4013472330_5 (e : Evidence) :
    review check_0c4013472330_5 e = .missing ↔ gap check_0c4013472330_5 e :=
  gap_iff check_0c4013472330_5 e
example : tests check_0c4013472330_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对献血工作的领导，
加强工作
-/
def check_ba83d0091929_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对献血工作的领导"⟩
theorem rule_ba83d0091929_4 (e : Evidence) :
    review check_ba83d0091929_4 e = .missing ↔ gap check_ba83d0091929_4 e :=
  gap_iff check_ba83d0091929_4 e
example : tests check_ba83d0091929_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当加强生活垃圾管理的宣传教育，
加强工作
-/
def check_06c0477e609c_28 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "生活垃圾管理的宣传教育"⟩
theorem rule_06c0477e609c_28 (e : Evidence) :
    review check_06c0477e609c_28 e = .missing ↔ gap check_06c0477e609c_28 e :=
  gap_iff check_06c0477e609c_28 e
example : tests check_06c0477e609c_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第九条（节选）　市和区、县（市）人民政府有关主管部门应当加强电梯安全知识的宣传，
加强工作
-/
def check_14b30ad9922a_9 : Rule := ⟨"市和区、县（市）人民政府有关主管部门", .strengthen, "电梯安全知识的宣传"⟩
theorem rule_14b30ad9922a_9 (e : Evidence) :
    review check_14b30ad9922a_9 e = .missing ↔ gap check_14b30ad9922a_9 e :=
  gap_iff check_14b30ad9922a_9 e
example : tests check_14b30ad9922a_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强对知识产权保护和促进工作的领导，
加强工作
-/
def check_e39de1ad2ede_5 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对知识产权保护和促进工作的领导"⟩
theorem rule_e39de1ad2ede_5 (e : Evidence) :
    review check_e39de1ad2ede_5 e = .missing ↔ gap check_e39de1ad2ede_5 e :=
  gap_iff check_e39de1ad2ede_5 e
example : tests check_e39de1ad2ede_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十七条（节选）　市和区、县（市）知识产权主管部门和有关部门应当加强老字号、中医药、非物质文化遗产等产业和领域的知识产权保护和促进，
加强工作
-/
def check_e39de1ad2ede_27 : Rule := ⟨"市和区、县（市）知识产权主管部门和有关部门", .strengthen, "老字号、中医药、非物质文化遗产等产业和领域的知识产权保护和促进"⟩
theorem rule_e39de1ad2ede_27 (e : Evidence) :
    review check_e39de1ad2ede_27 e = .missing ↔ gap check_e39de1ad2ede_27 e :=
  gap_iff check_e39de1ad2ede_27 e
example : tests check_e39de1ad2ede_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第九条（节选）　市和区、县（市）人民政府应当加强社会信用体系建设的宣传，
加强工作
-/
def check_7964b1f8de6f_9 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "社会信用体系建设的宣传"⟩
theorem rule_7964b1f8de6f_9 (e : Evidence) :
    review check_7964b1f8de6f_9 e = .missing ↔ gap check_7964b1f8de6f_9 e :=
  gap_iff check_7964b1f8de6f_9 e
example : tests check_7964b1f8de6f_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第四条（节选）　各级人民政府应当加强对科普工作的领导和管理，
加强工作
-/
def check_8911e70accc4_4 : Rule := ⟨"各级人民政府", .strengthen, "对科普工作的领导和管理"⟩
theorem rule_8911e70accc4_4 (e : Evidence) :
    review check_8911e70accc4_4 e = .missing ↔ gap check_8911e70accc4_4 e :=
  gap_iff check_8911e70accc4_4 e
example : tests check_8911e70accc4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十二条（节选）　宣传部门应当加强科普宣传，
加强工作
-/
def check_8911e70accc4_22 : Rule := ⟨"宣传部门", .strengthen, "科普宣传"⟩
theorem rule_8911e70accc4_22 (e : Evidence) :
    review check_8911e70accc4_22 e = .missing ↔ gap check_8911e70accc4_22 e :=
  gap_iff check_8911e70accc4_22 e
example : tests check_8911e70accc4_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强对科学技术进步工作的组织领导，
加强工作
-/
def check_c66ead70a2b7_5 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对科学技术进步工作的组织领导"⟩
theorem rule_c66ead70a2b7_5 (e : Evidence) :
    review check_c66ead70a2b7_5 e = .missing ↔ gap check_c66ead70a2b7_5 e :=
  gap_iff check_c66ead70a2b7_5 e
example : tests check_c66ead70a2b7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十一条（节选）　市和区、县（市）人民政府应当组织相关部门制定扶持政策，
组织活动
-/
def check_cc8bf1ee6755_11 : Rule := ⟨"市和区、县（市）人民政府", .organize, "相关部门制定扶持政策"⟩
theorem rule_cc8bf1ee6755_11 (e : Evidence) :
    review check_cc8bf1ee6755_11 e = .missing ↔ gap check_cc8bf1ee6755_11 e :=
  gap_iff check_cc8bf1ee6755_11 e
example : tests check_cc8bf1ee6755_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十二条（节选）　市和区、县（市）人民政府应当组织相关部门采取工程、生物、农机和农艺等措施，
组织活动
-/
def check_cc8bf1ee6755_12 : Rule := ⟨"市和区、县（市）人民政府", .organize, "相关部门采取工程、生物、农机和农艺等措施"⟩
theorem rule_cc8bf1ee6755_12 (e : Evidence) :
    review check_cc8bf1ee6755_12 e = .missing ↔ gap check_cc8bf1ee6755_12 e :=
  gap_iff check_cc8bf1ee6755_12 e
example : tests check_cc8bf1ee6755_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十七条（节选）　市和区、县（市）农业农村主管部门应当开展耕地土壤污染防治宣传和技术培训活动，
开展活动
-/
def check_cc8bf1ee6755_17 : Rule := ⟨"市和区、县（市）农业农村主管部门", .conduct, "耕地土壤污染防治宣传和技术培训活动"⟩
theorem rule_cc8bf1ee6755_17 (e : Evidence) :
    review check_cc8bf1ee6755_17 e = .missing ↔ gap check_cc8bf1ee6755_17 e :=
  gap_iff check_cc8bf1ee6755_17 e
example : tests check_cc8bf1ee6755_17 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对职业病防治工作的领导，
加强工作
-/
def check_2510e7210ace_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对职业病防治工作的领导"⟩
theorem rule_2510e7210ace_4 (e : Evidence) :
    review check_2510e7210ace_4 e = .missing ↔ gap check_2510e7210ace_4 e :=
  gap_iff check_2510e7210ace_4 e
example : tests check_2510e7210ace_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第二十九条（节选）　邮政管理部门、公安机关交通管理部门及交通运输管理部门应当加强对带有邮政专用标志车辆和带有快递服务专用标识车辆的管理。
加强工作
-/
def check_b4208d65eeef_29 : Rule := ⟨"邮政管理部门、公安机关交通管理部门及交通运输管理部门", .strengthen, "对带有邮政专用标志车辆和带有快递服务专用标识车辆的管理"⟩
theorem rule_b4208d65eeef_29 (e : Evidence) :
    review check_b4208d65eeef_29 e = .missing ↔ gap check_b4208d65eeef_29 e :=
  gap_iff check_b4208d65eeef_29 e
example : tests check_b4208d65eeef_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第七条（节选）　市和区、县（市）人民政府应当加强本行政区域内雷电监测与预警系统的建设；
加强工作
-/
def check_1a042d6476bf_7 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "本行政区域内雷电监测与预警系统的建设"⟩
theorem rule_1a042d6476bf_7 (e : Evidence) :
    review check_1a042d6476bf_7 e = .missing ↔ gap check_1a042d6476bf_7 e :=
  gap_iff check_1a042d6476bf_7 e
example : tests check_1a042d6476bf_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第八条（节选）　市和区、县（市）气象主管机构应当加强雷电监测、预报预警，
加强工作
-/
def check_1a042d6476bf_8 : Rule := ⟨"市和区、县（市）气象主管机构", .strengthen, "雷电监测、预报预警"⟩
theorem rule_1a042d6476bf_8 (e : Evidence) :
    review check_1a042d6476bf_8 e = .missing ↔ gap check_1a042d6476bf_8 e :=
  gap_iff check_1a042d6476bf_8 e
example : tests check_1a042d6476bf_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第七条（节选）　学校应当组织开展急救知识教育活动。
组织开展活动
-/
def check_12142d42b192_7 : Rule := ⟨"学校", .organizeConduct, "急救知识教育活动"⟩
theorem rule_12142d42b192_7 (e : Evidence) :
    review check_12142d42b192_7 e = .missing ↔ gap check_12142d42b192_7 e :=
  gap_iff check_12142d42b192_7 e
example : tests check_12142d42b192_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十五条（节选）　市和区、县（市）人民政府应当加强院前医疗急救人员队伍建设。
加强工作
-/
def check_12142d42b192_15 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "院前医疗急救人员队伍建设"⟩
theorem rule_12142d42b192_15 (e : Evidence) :
    review check_12142d42b192_15 e = .missing ↔ gap check_12142d42b192_15 e :=
  gap_iff check_12142d42b192_15 e
example : tests check_12142d42b192_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
