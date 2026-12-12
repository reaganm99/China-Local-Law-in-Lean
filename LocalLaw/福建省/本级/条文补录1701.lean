import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强居家养老服务基层队伍建设，
加强工作
-/
def check_d74f3835b931_31 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "居家养老服务基层队伍建设"⟩
theorem rule_d74f3835b931_31 (e : Evidence) :
    review check_d74f3835b931_31 e = .missing ↔ gap check_d74f3835b931_31 e :=
  gap_iff check_d74f3835b931_31 e
example : tests check_d74f3835b931_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第二十条（节选）　县级以上地方人民政府管理专利工作的部门以及行业组织应当加强重点领域的专利预警研究，
加强工作
-/
def check_cb3d125c8f0f_20 : Rule := ⟨"县级以上地方人民政府管理专利工作的部门以及行业组织", .strengthen, "重点领域的专利预警研究"⟩
theorem rule_cb3d125c8f0f_20 (e : Evidence) :
    review check_cb3d125c8f0f_20 e = .missing ↔ gap check_cb3d125c8f0f_20 e :=
  gap_iff check_cb3d125c8f0f_20 e
example : tests check_cb3d125c8f0f_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第十条（节选）　县级以上地方人民政府应当加强人力资源服务机构培育，
加强工作
-/
def check_863a85107256_10 : Rule := ⟨"县级以上地方人民政府", .strengthen, "人力资源服务机构培育"⟩
theorem rule_863a85107256_10 (e : Evidence) :
    review check_863a85107256_10 e = .missing ↔ gap check_863a85107256_10 e :=
  gap_iff check_863a85107256_10 e
example : tests check_863a85107256_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第九条（节选）　省、设区的市人民政府应当组织气象主管机构和发展改革、科技、财政、农业农村、应急管理、水利等部门编制人工影响天气专项规划。
组织活动
-/
def check_a6343aa00a7a_9 : Rule := ⟨"省、设区的市人民政府", .organize, "气象主管机构和发展改革、科技、财政、农业农村、应急管理、水利等部门编制人工影响天气专项规划"⟩
theorem rule_a6343aa00a7a_9 (e : Evidence) :
    review check_a6343aa00a7a_9 e = .missing ↔ gap check_a6343aa00a7a_9 e :=
  gap_iff check_a6343aa00a7a_9 e
example : tests check_a6343aa00a7a_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十九条（节选）　司法机关应当加强对虚假诉讼和恶意诉讼的审查力度；
加强工作
-/
def check_88be323fca16_39 : Rule := ⟨"司法机关", .strengthen, "对虚假诉讼和恶意诉讼的审查力度"⟩
theorem rule_88be323fca16_39 (e : Evidence) :
    review check_88be323fca16_39 e = .missing ↔ gap check_88be323fca16_39 e :=
  gap_iff check_88be323fca16_39 e
example : tests check_88be323fca16_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第九条（节选）　政府及有关部门、企业事业单位、人民团体、社会组织应当加强传统风貌建筑文化的宣传教育，
加强工作
-/
def check_541ff0189d65_9 : Rule := ⟨"政府及有关部门、企业事业单位、人民团体、社会组织", .strengthen, "传统风貌建筑文化的宣传教育"⟩
theorem rule_541ff0189d65_9 (e : Evidence) :
    review check_541ff0189d65_9 e = .missing ↔ gap check_541ff0189d65_9 e :=
  gap_iff check_541ff0189d65_9 e
example : tests check_541ff0189d65_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第四十九条（节选）　行业协会、商会和其他中小企业行业组织应当加强行业自律管理，
加强工作
-/
def check_26a4d8af53d9_49 : Rule := ⟨"行业协会、商会和其他中小企业行业组织", .strengthen, "行业自律管理"⟩
theorem rule_26a4d8af53d9_49 (e : Evidence) :
    review check_26a4d8af53d9_49 e = .missing ↔ gap check_26a4d8af53d9_49 e :=
  gap_iff check_26a4d8af53d9_49 e
example : tests check_26a4d8af53d9_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三十二条（节选）　县级以上地方人民政府农业农村、市场监管等有关行政管理部门应当加强对茶叶质量安全的监管工作，
加强工作
-/
def check_f3dcf22360fa_32 : Rule := ⟨"县级以上地方人民政府农业农村、市场监管等有关行政管理部门", .strengthen, "对茶叶质量安全的监管工作"⟩
theorem rule_f3dcf22360fa_32 (e : Evidence) :
    review check_f3dcf22360fa_32 e = .missing ↔ gap check_f3dcf22360fa_32 e :=
  gap_iff check_f3dcf22360fa_32 e
example : tests check_f3dcf22360fa_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十条（节选）　体育主管部门应当组织开展公益性的赛事活动、健身指导服务、健身知识讲座等主题活动；
组织开展活动
-/
def check_5c63d7728e3c_10 : Rule := ⟨"体育主管部门", .organizeConduct, "公益性的赛事活动、健身指导服务、健身知识讲座等主题活动"⟩
theorem rule_5c63d7728e3c_10 (e : Evidence) :
    review check_5c63d7728e3c_10 e = .missing ↔ gap check_5c63d7728e3c_10 e :=
  gap_iff check_5c63d7728e3c_10 e
example : tests check_5c63d7728e3c_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十二条（节选）　县级以上地方人民政府及其有关部门应当加强绿色优质农产品培育，
加强工作
-/
def check_7638779670e2_22 : Rule := ⟨"县级以上地方人民政府及其有关部门", .strengthen, "绿色优质农产品培育"⟩
theorem rule_7638779670e2_22 (e : Evidence) :
    review check_7638779670e2_22 e = .missing ↔ gap check_7638779670e2_22 e :=
  gap_iff check_7638779670e2_22 e
example : tests check_7638779670e2_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二十七条（节选）　城乡规划（建设）、文化（文物）和人力资源主管部门应当组织开展古建筑特色工种技术工人培训。
组织开展活动
-/
def check_87beb5c038b7_27 : Rule := ⟨"城乡规划（建设）、文化（文物）和人力资源主管部门", .organizeConduct, "古建筑特色工种技术工人培训"⟩
theorem rule_87beb5c038b7_27 (e : Evidence) :
    review check_87beb5c038b7_27 e = .missing ↔ gap check_87beb5c038b7_27 e :=
  gap_iff check_87beb5c038b7_27 e
example : tests check_87beb5c038b7_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第七条（节选）　县级以上地方人民政府反走私综合治理机构和相关部门应当加强反走私综合治理宣传教育，
加强工作
-/
def check_3f50f37c1f6e_7 : Rule := ⟨"县级以上地方人民政府反走私综合治理机构和相关部门", .strengthen, "反走私综合治理宣传教育"⟩
theorem rule_3f50f37c1f6e_7 (e : Evidence) :
    review check_3f50f37c1f6e_7 e = .missing ↔ gap check_3f50f37c1f6e_7 e :=
  gap_iff check_3f50f37c1f6e_7 e
example : tests check_3f50f37c1f6e_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第六条（节选）　上级人大常委会应当加强对下级人大常委会备案审查工作的指导。
加强工作
-/
def check_74d45ed4ac3e_6 : Rule := ⟨"上级人大常委会", .strengthen, "对下级人大常委会备案审查工作的指导"⟩
theorem rule_74d45ed4ac3e_6 (e : Evidence) :
    review check_74d45ed4ac3e_6 e = .missing ↔ gap check_74d45ed4ac3e_6 e :=
  gap_iff check_74d45ed4ac3e_6 e
example : tests check_74d45ed4ac3e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第十五条（节选）　县级以上地方各级人大常委会应当加强对规范性文件的主动审查工作，
加强工作
-/
def check_74d45ed4ac3e_15 : Rule := ⟨"县级以上地方各级人大常委会", .strengthen, "对规范性文件的主动审查工作"⟩
theorem rule_74d45ed4ac3e_15 (e : Evidence) :
    review check_74d45ed4ac3e_15 e = .missing ↔ gap check_74d45ed4ac3e_15 e :=
  gap_iff check_74d45ed4ac3e_15 e
example : tests check_74d45ed4ac3e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十条（节选）　县级以上地方人民政府应当加强国防动员指挥、防空阵地、人员掩蔽、疏散地域和物资储备工程设施建设；
加强工作
-/
def check_d3a595e3c30e_40 : Rule := ⟨"县级以上地方人民政府", .strengthen, "国防动员指挥、防空阵地、人员掩蔽、疏散地域和物资储备工程设施建设"⟩
theorem rule_d3a595e3c30e_40 (e : Evidence) :
    review check_d3a595e3c30e_40 e = .missing ↔ gap check_d3a595e3c30e_40 e :=
  gap_iff check_d3a595e3c30e_40 e
example : tests check_d3a595e3c30e_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第六条（节选）　省、设区的市、县（市）人民政府应当组织编制本行政区域国土空间总体规划，
组织活动
-/
def check_a6764ba02342_6 : Rule := ⟨"省、设区的市、县（市）人民政府", .organize, "编制本行政区域国土空间总体规划"⟩
theorem rule_a6764ba02342_6 (e : Evidence) :
    review check_a6764ba02342_6 e = .missing ↔ gap check_a6764ba02342_6 e :=
  gap_iff check_a6764ba02342_6 e
example : tests check_a6764ba02342_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十条（节选）　矿山企业应当加强对废弃矿场和矿业固体废物贮存设施的管理，
加强工作
-/
def check_6460a94dc013_20 : Rule := ⟨"矿山企业", .strengthen, "对废弃矿场和矿业固体废物贮存设施的管理"⟩
theorem rule_6460a94dc013_20 (e : Evidence) :
    review check_6460a94dc013_20 e = .missing ↔ gap check_6460a94dc013_20 e :=
  gap_iff check_6460a94dc013_20 e
example : tests check_6460a94dc013_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第四条（节选）　会计行业组织应当加强行业自律和职业道德教育，
加强工作
-/
def check_f07590512103_4 : Rule := ⟨"会计行业组织", .strengthen, "行业自律和职业道德教育"⟩
theorem rule_f07590512103_4 (e : Evidence) :
    review check_f07590512103_4 e = .missing ↔ gap check_f07590512103_4 e :=
  gap_iff check_f07590512103_4 e
example : tests check_f07590512103_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十条（节选）　县级以上的地方各级人民代表大会常务委员会应当加强对下级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团代表工作的指导。
加强工作
-/
def check_79188b42c64e_10 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会", .strengthen, "对下级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团代表工作的指导"⟩
theorem rule_79188b42c64e_10 (e : Evidence) :
    review check_79188b42c64e_10 e = .missing ↔ gap check_79188b42c64e_10 e :=
  gap_iff check_79188b42c64e_10 e
example : tests check_79188b42c64e_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十五条（节选）　医疗保健机构应当开展创建爱婴医院活动。
开展活动
-/
def check_66e0ce365311_15 : Rule := ⟨"医疗保健机构", .conduct, "创建爱婴医院活动"⟩
theorem rule_66e0ce365311_15 (e : Evidence) :
    review check_66e0ce365311_15 e = .missing ↔ gap check_66e0ce365311_15 e :=
  gap_iff check_66e0ce365311_15 e
example : tests check_66e0ce365311_15 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十二条（节选）　食品、餐饮、烹饪等行业协会应当加强行业自律，
加强工作
-/
def check_428e7be28098_22 : Rule := ⟨"食品、餐饮、烹饪等行业协会", .strengthen, "行业自律"⟩
theorem rule_428e7be28098_22 (e : Evidence) :
    review check_428e7be28098_22 e = .missing ↔ gap check_428e7be28098_22 e :=
  gap_iff check_428e7be28098_22 e
example : tests check_428e7be28098_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四条（节选）　县级以上地方人民政府应当加强对文物保护工作的领导，
加强工作
-/
def check_a0463a945a8f_4 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对文物保护工作的领导"⟩
theorem rule_a0463a945a8f_4 (e : Evidence) :
    review check_a0463a945a8f_4 e = .missing ↔ gap check_a0463a945a8f_4 e :=
  gap_iff check_a0463a945a8f_4 e
example : tests check_a0463a945a8f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第七条（节选）　地方各级人民政府及其有关部门应当开展旅游宣传教育，
开展活动
-/
def check_50df47bf24e8_7 : Rule := ⟨"地方各级人民政府及其有关部门", .conduct, "旅游宣传教育"⟩
theorem rule_50df47bf24e8_7 (e : Evidence) :
    review check_50df47bf24e8_7 e = .missing ↔ gap check_50df47bf24e8_7 e :=
  gap_iff check_50df47bf24e8_7 e
example : tests check_50df47bf24e8_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第七条（节选）　武夷山国家公园管理机构和国家公园所在地设区的市、县（市、区）人民政府及其有关部门应当加强国家公园保护的宣传教育工作，
加强工作
-/
def check_3111ea86d4ef_7 : Rule := ⟨"武夷山国家公园管理机构和国家公园所在地设区的市、县（市、区）人民政府及其有关部门", .strengthen, "国家公园保护的宣传教育工作"⟩
theorem rule_3111ea86d4ef_7 (e : Evidence) :
    review check_3111ea86d4ef_7 e = .missing ↔ gap check_3111ea86d4ef_7 e :=
  gap_iff check_3111ea86d4ef_7 e
example : tests check_3111ea86d4ef_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十六条（节选）　武夷山国家公园所在地设区的市、县（市、区）人民政府应当加强环武夷山国家公园保护发展带建设。
加强工作
-/
def check_3111ea86d4ef_36 : Rule := ⟨"武夷山国家公园所在地设区的市、县（市、区）人民政府", .strengthen, "环武夷山国家公园保护发展带建设"⟩
theorem rule_3111ea86d4ef_36 (e : Evidence) :
    review check_3111ea86d4ef_36 e = .missing ↔ gap check_3111ea86d4ef_36 e :=
  gap_iff check_3111ea86d4ef_36 e
example : tests check_3111ea86d4ef_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第四条（节选）　县级以上地方人民政府应当加强对水污染防治工作的领导，
加强工作
-/
def check_b68f96ee18c7_4 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对水污染防治工作的领导"⟩
theorem rule_b68f96ee18c7_4 (e : Evidence) :
    review check_b68f96ee18c7_4 e = .missing ↔ gap check_b68f96ee18c7_4 e :=
  gap_iff check_b68f96ee18c7_4 e
example : tests check_b68f96ee18c7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第四条（节选）　县级以上地方人民政府应当加强对河道保护管理工作的领导，
加强工作
-/
def check_798fa7fb70fa_4 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对河道保护管理工作的领导"⟩
theorem rule_798fa7fb70fa_4 (e : Evidence) :
    review check_798fa7fb70fa_4 e = .missing ↔ gap check_798fa7fb70fa_4 e :=
  gap_iff check_798fa7fb70fa_4 e
example : tests check_798fa7fb70fa_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十七条（节选）　县级以上地方人民政府应当加强城市配送货物运输车辆停靠接卸场地建设，
加强工作
-/
def check_a068e8f87dec_17 : Rule := ⟨"县级以上地方人民政府", .strengthen, "城市配送货物运输车辆停靠接卸场地建设"⟩
theorem rule_a068e8f87dec_17 (e : Evidence) :
    review check_a068e8f87dec_17 e = .missing ↔ gap check_a068e8f87dec_17 e :=
  gap_iff check_a068e8f87dec_17 e
example : tests check_a068e8f87dec_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第七条（节选）　沿海县级以上渔业行政主管部门应当加强浅海、滩涂水产增养殖容量的调查评估工作；
加强工作
-/
def check_c9b5488f0aca_7 : Rule := ⟨"沿海县级以上渔业行政主管部门", .strengthen, "浅海、滩涂水产增养殖容量的调查评估工作"⟩
theorem rule_c9b5488f0aca_7 (e : Evidence) :
    review check_c9b5488f0aca_7 e = .missing ↔ gap check_c9b5488f0aca_7 e :=
  gap_iff check_c9b5488f0aca_7 e
example : tests check_c9b5488f0aca_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第五十八条（节选）　县级以上地方人民政府测绘地理信息主管部门应当加强测绘地理信息行业的信用体系建设，
加强工作
-/
def check_5ca802163610_58 : Rule := ⟨"县级以上地方人民政府测绘地理信息主管部门", .strengthen, "测绘地理信息行业的信用体系建设"⟩
theorem rule_5ca802163610_58 (e : Evidence) :
    review check_5ca802163610_58 e = .missing ↔ gap check_5ca802163610_58 e :=
  gap_iff check_5ca802163610_58 e
example : tests check_5ca802163610_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府应当加强对海岸带保护与利用管理工作的统一领导，
加强工作
-/
def check_f2574a4b8563_4 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府", .strengthen, "对海岸带保护与利用管理工作的统一领导"⟩
theorem rule_f2574a4b8563_4 (e : Evidence) :
    review check_f2574a4b8563_4 e = .missing ↔ gap check_f2574a4b8563_4 e :=
  gap_iff check_f2574a4b8563_4 e
example : tests check_f2574a4b8563_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十三条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府海洋与渔业行政主管部门及相关部门应当开展围海填海现场巡查，
开展活动
-/
def check_f2574a4b8563_23 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府海洋与渔业行政主管部门及相关部门", .conduct, "围海填海现场巡查"⟩
theorem rule_f2574a4b8563_23 (e : Evidence) :
    review check_f2574a4b8563_23 e = .missing ↔ gap check_f2574a4b8563_23 e :=
  gap_iff check_f2574a4b8563_23 e
example : tests check_f2574a4b8563_23 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十四条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府及其国土资源、海洋与渔业等行政主管部门应当加强对海砂开采的监督管理。
加强工作
-/
def check_f2574a4b8563_24 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府及其国土资源、海洋与渔业等行政主管部门", .strengthen, "对海砂开采的监督管理"⟩
theorem rule_f2574a4b8563_24 (e : Evidence) :
    review check_f2574a4b8563_24 e = .missing ↔ gap check_f2574a4b8563_24 e :=
  gap_iff check_f2574a4b8563_24 e
example : tests check_f2574a4b8563_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十一条（节选）　省人民政府交通主管部门、港口行政管理部门应当加强对港口建设工程质量的监督检查。
加强工作
-/
def check_5ab1fd097ab2_21 : Rule := ⟨"省人民政府交通主管部门、港口行政管理部门", .strengthen, "对港口建设工程质量的监督检查"⟩
theorem rule_5ab1fd097ab2_21 (e : Evidence) :
    review check_5ab1fd097ab2_21 e = .missing ↔ gap check_5ab1fd097ab2_21 e :=
  gap_iff check_5ab1fd097ab2_21 e
example : tests check_5ab1fd097ab2_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第六十九条（节选）　县级以上地方人民政府城市管理、公安、应急管理、市场监督管理、生态环境、卫生健康、自然资源、消防以及其他有关部门应当加强物业服务区域公共秩序、治安、消防安全、环境卫生、房屋使用、物业服务收费等方面的监督管理，
加强工作
-/
def check_52156570acf2_69 : Rule := ⟨"县级以上地方人民政府城市管理、公安、应急管理、市场监督管理、生态环境、卫生健康、自然资源、消防以及其他有关部门", .strengthen, "物业服务区域公共秩序、治安、消防安全、环境卫生、房屋使用、物业服务收费等方面的监督管理"⟩
theorem rule_52156570acf2_69 (e : Evidence) :
    review check_52156570acf2_69 e = .missing ↔ gap check_52156570acf2_69 e :=
  gap_iff check_52156570acf2_69 e
example : tests check_52156570acf2_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第三十七条（节选）　县级以上地方人民政府及其有关部门应当加强电梯安全监管队伍建设和人员、装备保障，
加强工作
-/
def check_28cf3d04b0e9_37 : Rule := ⟨"县级以上地方人民政府及其有关部门", .strengthen, "电梯安全监管队伍建设和人员、装备保障"⟩
theorem rule_28cf3d04b0e9_37 (e : Evidence) :
    review check_28cf3d04b0e9_37 e = .missing ↔ gap check_28cf3d04b0e9_37 e :=
  gap_iff check_28cf3d04b0e9_37 e
example : tests check_28cf3d04b0e9_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十四条（节选）　司法机关应当加强司法公信建设，
加强工作
-/
def check_57dff31da651_14 : Rule := ⟨"司法机关", .strengthen, "司法公信建设"⟩
theorem rule_57dff31da651_14 (e : Evidence) :
    review check_57dff31da651_14 e = .missing ↔ gap check_57dff31da651_14 e :=
  gap_iff check_57dff31da651_14 e
example : tests check_57dff31da651_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十七条（节选）　信用服务机构应当加强对从业人员的教育、培训和管理。
加强工作
-/
def check_57dff31da651_37 : Rule := ⟨"信用服务机构", .strengthen, "对从业人员的教育、培训和管理"⟩
theorem rule_57dff31da651_37 (e : Evidence) :
    review check_57dff31da651_37 e = .missing ↔ gap check_57dff31da651_37 e :=
  gap_iff check_57dff31da651_37 e
example : tests check_57dff31da651_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十七条（节选）　省、设区的市社会信用综合管理部门应当加强对信用服务机构信息更新情况的督促指导；
加强工作
-/
def check_57dff31da651_47 : Rule := ⟨"省、设区的市社会信用综合管理部门", .strengthen, "对信用服务机构信息更新情况的督促指导"⟩
theorem rule_57dff31da651_47 (e : Evidence) :
    review check_57dff31da651_47 e = .missing ↔ gap check_57dff31da651_47 e :=
  gap_iff check_57dff31da651_47 e
example : tests check_57dff31da651_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第六条（节选）　各级地方人民政府应当加强对科普工作的领导，
加强工作
-/
def check_d253e906b541_6 : Rule := ⟨"各级地方人民政府", .strengthen, "对科普工作的领导"⟩
theorem rule_d253e906b541_6 (e : Evidence) :
    review check_d253e906b541_6 e = .missing ↔ gap check_d253e906b541_6 e :=
  gap_iff check_d253e906b541_6 e
example : tests check_d253e906b541_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第五条（节选）　县级以上地方人民政府应当加强对粮食安全保障工作的领导，
加强工作
-/
def check_3eec6a90b5bc_5 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对粮食安全保障工作的领导"⟩
theorem rule_3eec6a90b5bc_5 (e : Evidence) :
    review check_3eec6a90b5bc_5 e = .missing ↔ gap check_3eec6a90b5bc_5 e :=
  gap_iff check_3eec6a90b5bc_5 e
example : tests check_3eec6a90b5bc_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第五十七条（节选）　县级以上地方人民政府粮食和储备主管部门应当加强对粮食收购、储存、运输和政策性粮食购销活动，
加强工作
-/
def check_3eec6a90b5bc_57 : Rule := ⟨"县级以上地方人民政府粮食和储备主管部门", .strengthen, "对粮食收购、储存、运输和政策性粮食购销活动"⟩
theorem rule_3eec6a90b5bc_57 (e : Evidence) :
    review check_3eec6a90b5bc_57 e = .missing ↔ gap check_3eec6a90b5bc_57 e :=
  gap_iff check_3eec6a90b5bc_57 e
example : tests check_3eec6a90b5bc_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第八条（节选）　县级以上人民政府应当加强对苗种、亲体自然生长繁殖场所的保护和管理，
加强工作
-/
def check_5620425e5eb3_8 : Rule := ⟨"县级以上人民政府", .strengthen, "对苗种、亲体自然生长繁殖场所的保护和管理"⟩
theorem rule_5620425e5eb3_8 (e : Evidence) :
    review check_5620425e5eb3_8 e = .missing ↔ gap check_5620425e5eb3_8 e :=
  gap_iff check_5620425e5eb3_8 e
example : tests check_5620425e5eb3_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十条（节选）　闽江、九龙江流域县级以上地方人民政府应当加强流域饮用水水源地保护，
加强工作
-/
def check_c69bb6a47609_20 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .strengthen, "流域饮用水水源地保护"⟩
theorem rule_c69bb6a47609_20 (e : Evidence) :
    review check_c69bb6a47609_20 e = .missing ↔ gap check_c69bb6a47609_20 e :=
  gap_iff check_c69bb6a47609_20 e
example : tests check_c69bb6a47609_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十条（节选）　闽江、九龙江流域县级以上地方人民政府应当组织开展对所辖区域富营养化水库库区的生态系统修复。
组织开展活动
-/
def check_c69bb6a47609_30 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .organizeConduct, "对所辖区域富营养化水库库区的生态系统修复"⟩
theorem rule_c69bb6a47609_30 (e : Evidence) :
    review check_c69bb6a47609_30 e = .missing ↔ gap check_c69bb6a47609_30 e :=
  gap_iff check_c69bb6a47609_30 e
example : tests check_c69bb6a47609_30 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十三条（节选）　财政、审计等有关部门应当加强对抗震救灾、恢复重建资金和物资的监督和检查。
加强工作
-/
def check_184ed64d7549_43 : Rule := ⟨"财政、审计等有关部门", .strengthen, "对抗震救灾、恢复重建资金和物资的监督和检查"⟩
theorem rule_184ed64d7549_43 (e : Evidence) :
    review check_184ed64d7549_43 e = .missing ↔ gap check_184ed64d7549_43 e :=
  gap_iff check_184ed64d7549_43 e
example : tests check_184ed64d7549_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第六条（节选）　县级以上人大常委会应当加强对财政政策措施的审查监督。
加强工作
-/
def check_d4eef2272051_6 : Rule := ⟨"县级以上人大常委会", .strengthen, "对财政政策措施的审查监督"⟩
theorem rule_d4eef2272051_6 (e : Evidence) :
    review check_d4eef2272051_6 e = .missing ↔ gap check_d4eef2272051_6 e :=
  gap_iff check_d4eef2272051_6 e
example : tests check_d4eef2272051_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十条（节选）　县级以上人大常委会应当加强对本级预算公开情况的监督。
加强工作
-/
def check_d4eef2272051_10 : Rule := ⟨"县级以上人大常委会", .strengthen, "对本级预算公开情况的监督"⟩
theorem rule_d4eef2272051_10 (e : Evidence) :
    review check_d4eef2272051_10 e = .missing ↔ gap check_d4eef2272051_10 e :=
  gap_iff check_d4eef2272051_10 e
example : tests check_d4eef2272051_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第四十三条（节选）　地方各级人民政府应当加强对退役军人就业创业的指导和服务，
加强工作
-/
def check_b5b6bf305be7_43 : Rule := ⟨"地方各级人民政府", .strengthen, "对退役军人就业创业的指导和服务"⟩
theorem rule_b5b6bf305be7_43 (e : Evidence) :
    review check_b5b6bf305be7_43 e = .missing ↔ gap check_b5b6bf305be7_43 e :=
  gap_iff check_b5b6bf305be7_43 e
example : tests check_b5b6bf305be7_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
