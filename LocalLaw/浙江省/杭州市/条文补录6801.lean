import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第二十八条（节选）　生态环境主管部门负责统筹推进生态环境风险防控和环境健康管理，
分工和事项分别核对
-/
def check_f7979d994ea1_28 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "统筹推进生态环境风险防控和环境健康管理"⟩
theorem rule_f7979d994ea1_28 (e : Evidence) :
    review check_f7979d994ea1_28 e = .matched ↔ confirmed check_f7979d994ea1_28 e :=
  matched_iff check_f7979d994ea1_28 e
example : tests check_f7979d994ea1_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第九条（节选）　各级体育行政部门负责组织实施国家全民健身计划纲要和本地区实施方案，
分工和事项分别核对
-/
def check_30e8f663053d_9 : Rule :=
  ⟨"各级体育行政部门", "", .responsible, none, "组织实施国家全民健身计划纲要和本地区实施方案"⟩
theorem rule_30e8f663053d_9 (e : Evidence) :
    review check_30e8f663053d_9 e = .matched ↔ confirmed check_30e8f663053d_9 e :=
  matched_iff check_30e8f663053d_9 e
example : tests check_30e8f663053d_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第十九条（节选）　市人民政府依法组织编制杭州历史文化名城保护规划，
分工和事项分别核对
-/
def check_f480ea87c881_19 : Rule :=
  ⟨"市人民政府", "依法", .organize, none, "编制杭州历史文化名城保护规划"⟩
theorem rule_f480ea87c881_19 (e : Evidence) :
    review check_f480ea87c881_19 e = .matched ↔ confirmed check_f480ea87c881_19 e :=
  matched_iff check_f480ea87c881_19 e
example : tests check_f480ea87c881_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十三条（节选）　市人民政府组织编制市域总体规划，
分工和事项分别核对
-/
def check_6e1d1f706004_13 : Rule :=
  ⟨"市人民政府", "", .organize, none, "编制市域总体规划"⟩
theorem rule_6e1d1f706004_13 (e : Evidence) :
    review check_6e1d1f706004_13 e = .matched ↔ confirmed check_6e1d1f706004_13 e :=
  matched_iff check_6e1d1f706004_13 e
example : tests check_6e1d1f706004_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第八条（节选）　市市政公用事业行政主管部门负责组织实施本条例。
分工和事项分别核对
-/
def check_e7856c8760e3_8 : Rule :=
  ⟨"市市政公用事业行政主管部门", "", .responsible, none, "组织实施本条例"⟩
theorem rule_e7856c8760e3_8 (e : Evidence) :
    review check_e7856c8760e3_8 e = .matched ↔ confirmed check_e7856c8760e3_8 e :=
  matched_iff check_e7856c8760e3_8 e
example : tests check_e7856c8760e3_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第六条（节选）　市经济与信息化主管部门负责组织拟定并实施智慧经济发展战略、规划和相关政策，
分工和事项分别核对
-/
def check_f7d7a0ce10e0_6 : Rule :=
  ⟨"市经济与信息化主管部门", "", .responsible, none, "组织拟定并实施智慧经济发展战略、规划和相关政策"⟩
theorem rule_f7d7a0ce10e0_6 (e : Evidence) :
    review check_f7d7a0ce10e0_6 e = .matched ↔ confirmed check_f7d7a0ce10e0_6 e :=
  matched_iff check_f7d7a0ce10e0_6 e
example : tests check_f7d7a0ce10e0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第七条（节选）　市大数据管理机构负责研究编制全市大数据战略、规划和政策措施并组织实施，
分工和事项分别核对
-/
def check_f7d7a0ce10e0_7 : Rule :=
  ⟨"市大数据管理机构", "", .responsible, none, "研究编制全市大数据战略、规划和政策措施并组织实施"⟩
theorem rule_f7d7a0ce10e0_7 (e : Evidence) :
    review check_f7d7a0ce10e0_7 e = .matched ↔ confirmed check_f7d7a0ce10e0_7 e :=
  matched_iff check_f7d7a0ce10e0_7 e
example : tests check_f7d7a0ce10e0_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第四条（节选）　市建设行政主管部门负责本市民用建筑节能的监督管理工作，
分工和事项分别核对
-/
def check_847d4b1e5572_4 : Rule :=
  ⟨"市建设行政主管部门", "", .responsible, none, "本市民用建筑节能的监督管理工作"⟩
theorem rule_847d4b1e5572_4 (e : Evidence) :
    review check_847d4b1e5572_4 e = .matched ↔ confirmed check_847d4b1e5572_4 e :=
  matched_iff check_847d4b1e5572_4 e
example : tests check_847d4b1e5572_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十四条（节选）　交通运输主管部门负责燃气的道路运输、水路运输管理工作，
分工和事项分别核对
-/
def check_3538b5e4481e_34 : Rule :=
  ⟨"交通运输主管部门", "", .responsible, none, "燃气的道路运输、水路运输管理工作"⟩
theorem rule_3538b5e4481e_34 (e : Evidence) :
    review check_3538b5e4481e_34 e = .matched ↔ confirmed check_3538b5e4481e_34 e :=
  matched_iff check_3538b5e4481e_34 e
example : tests check_3538b5e4481e_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十八条（节选）　生活垃圾处理单位负责生活垃圾的称重计量，
分工和事项分别核对
-/
def check_29d522835563_48 : Rule :=
  ⟨"生活垃圾处理单位", "", .responsible, none, "生活垃圾的称重计量"⟩
theorem rule_29d522835563_48 (e : Evidence) :
    review check_29d522835563_48 e = .matched ↔ confirmed check_29d522835563_48 e :=
  matched_iff check_29d522835563_48 e
example : tests check_29d522835563_48 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第五条（节选）　平安建设组织协调机构负责统筹协调、督促推进本行政区域内矛盾纠纷预防和多元化解工作，
分工和事项分别核对
-/
def check_903ecd00d8eb_5 : Rule :=
  ⟨"平安建设组织协调机构", "", .responsible, none, "统筹协调、督促推进本行政区域内矛盾纠纷预防和多元化解工作"⟩
theorem rule_903ecd00d8eb_5 (e : Evidence) :
    review check_903ecd00d8eb_5 e = .matched ↔ confirmed check_903ecd00d8eb_5 e :=
  matched_iff check_903ecd00d8eb_5 e
example : tests check_903ecd00d8eb_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第八条（节选）　千岛湖配水供水工程建设管理单位负责千岛湖配水供水工程的日常管理、工程设施运行维护和水质监测等工作。
分工和事项分别核对
-/
def check_85b8c9d86de7_8 : Rule :=
  ⟨"千岛湖配水供水工程建设管理单位", "", .responsible, none, "千岛湖配水供水工程的日常管理、工程设施运行维护和水质监测等工作"⟩
theorem rule_85b8c9d86de7_8 (e : Evidence) :
    review check_85b8c9d86de7_8 e = .matched ↔ confirmed check_85b8c9d86de7_8 e :=
  matched_iff check_85b8c9d86de7_8 e
example : tests check_85b8c9d86de7_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第二十八条（节选）　绩效管理机构组织专家和第三方机构对绩效责任单位申报的特色项目、创新项目和创优项目进行特色评估。
分工和事项分别核对
-/
def check_1fa10459c64f_28 : Rule :=
  ⟨"绩效管理机构", "", .organize, none, "专家和第三方机构对绩效责任单位申报的特色项目、创新项目和创优项目进行特色评估"⟩
theorem rule_1fa10459c64f_28 (e : Evidence) :
    review check_1fa10459c64f_28 e = .matched ↔ confirmed check_1fa10459c64f_28 e :=
  matched_iff check_1fa10459c64f_28 e
example : tests check_1fa10459c64f_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
