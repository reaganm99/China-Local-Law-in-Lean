import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第七条（节选）　县级以上人民政府及其管理专利工作的部门、负责专利执法的部门应当加强专利宣传教育工作，
加强工作
-/
def check_f7f5119d8a14_7 : Rule := ⟨"县级以上人民政府及其管理专利工作的部门、负责专利执法的部门", .strengthen, "专利宣传教育工作"⟩
theorem rule_f7f5119d8a14_7 (e : Evidence) :
    review check_f7f5119d8a14_7 e = .missing ↔ gap check_f7f5119d8a14_7 e :=
  gap_iff check_f7f5119d8a14_7 e
example : tests check_f7f5119d8a14_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第二十条（节选）　各级人民政府应当加强乡村法治宣传教育，
加强工作
-/
def check_7d7d74c86e4d_20 : Rule := ⟨"各级人民政府", .strengthen, "乡村法治宣传教育"⟩
theorem rule_7d7d74c86e4d_20 (e : Evidence) :
    review check_7d7d74c86e4d_20 e = .missing ↔ gap check_7d7d74c86e4d_20 e :=
  gap_iff check_7d7d74c86e4d_20 e
example : tests check_7d7d74c86e4d_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第十四条（节选）　乡镇（街道）、行政村（社区）基层公共人力资源社会保障工作机构应当开展就业援助服务，
开展活动
-/
def check_0d5e7ec4a0ea_14 : Rule := ⟨"乡镇（街道）、行政村（社区）基层公共人力资源社会保障工作机构", .conduct, "就业援助服务"⟩
theorem rule_0d5e7ec4a0ea_14 (e : Evidence) :
    review check_0d5e7ec4a0ea_14 e = .missing ↔ gap check_0d5e7ec4a0ea_14 e :=
  gap_iff check_0d5e7ec4a0ea_14 e
example : tests check_0d5e7ec4a0ea_14 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二十六条（节选）　劳动行政主管部门应当组织各方协调处理。
组织活动
-/
def check_2ad3164c83ee_26 : Rule := ⟨"劳动行政主管部门", .organize, "各方协调处理"⟩
theorem rule_2ad3164c83ee_26 (e : Evidence) :
    review check_2ad3164c83ee_26 e = .missing ↔ gap check_2ad3164c83ee_26 e :=
  gap_iff check_2ad3164c83ee_26 e
example : tests check_2ad3164c83ee_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十六条（节选）　县级以上食品药品监督管理部门、工商行政管理部门、质量技术监督部门应当加强保健用品监督管理协同执法，
加强工作
-/
def check_96f5d98f296a_36 : Rule := ⟨"县级以上食品药品监督管理部门、工商行政管理部门、质量技术监督部门", .strengthen, "保健用品监督管理协同执法"⟩
theorem rule_96f5d98f296a_36 (e : Evidence) :
    review check_96f5d98f296a_36 e = .missing ↔ gap check_96f5d98f296a_36 e :=
  gap_iff check_96f5d98f296a_36 e
example : tests check_96f5d98f296a_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二十九条（节选）　县级以上历史文化名城名镇名村保护主管部门应当组织专家对先予保护对象开展价值评估，
组织活动
-/
def check_d3e0ed22b841_29 : Rule := ⟨"县级以上历史文化名城名镇名村保护主管部门", .organize, "专家对先予保护对象开展价值评估"⟩
theorem rule_d3e0ed22b841_29 (e : Evidence) :
    review check_d3e0ed22b841_29 e = .missing ↔ gap check_d3e0ed22b841_29 e :=
  gap_iff check_d3e0ed22b841_29 e
example : tests check_d3e0ed22b841_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第四条（节选）　省、设区的市人大常委会应当加强联系指导下级人大常委会备案审查工作，
加强工作
-/
def check_94ecc577ad9b_4 : Rule := ⟨"省、设区的市人大常委会", .strengthen, "联系指导下级人大常委会备案审查工作"⟩
theorem rule_94ecc577ad9b_4 (e : Evidence) :
    review check_94ecc577ad9b_4 e = .missing ↔ gap check_94ecc577ad9b_4 e :=
  gap_iff check_94ecc577ad9b_4 e
example : tests check_94ecc577ad9b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第五条（节选）　省人大常委会应当加强备案审查工作信息化建设，
加强工作
-/
def check_94ecc577ad9b_5 : Rule := ⟨"省人大常委会", .strengthen, "备案审查工作信息化建设"⟩
theorem rule_94ecc577ad9b_5 (e : Evidence) :
    review check_94ecc577ad9b_5 e = .missing ↔ gap check_94ecc577ad9b_5 e :=
  gap_iff check_94ecc577ad9b_5 e
example : tests check_94ecc577ad9b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十条（节选）　省、设区的市人民政府应当组织生态环境、发展改革、财政、工业和信息化、住房城乡建设、自然资源、卫生健康、商务、农业农村等有关主管部门，
组织活动
-/
def check_6f3bf14badb0_10 : Rule := ⟨"省、设区的市人民政府", .organize, "生态环境、发展改革、财政、工业和信息化、住房城乡建设、自然资源、卫生健康、商务、农业农村等有关主管部门"⟩
theorem rule_6f3bf14badb0_10 (e : Evidence) :
    review check_6f3bf14badb0_10 e = .missing ↔ gap check_6f3bf14badb0_10 e :=
  gap_iff check_6f3bf14badb0_10 e
example : tests check_6f3bf14badb0_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十条（节选）　县级以上水利、自然资源、生态环境等主管部门应当开展地下水动态监测，
开展活动
-/
def check_5cbe3c1717c0_40 : Rule := ⟨"县级以上水利、自然资源、生态环境等主管部门", .conduct, "地下水动态监测"⟩
theorem rule_5cbe3c1717c0_40 (e : Evidence) :
    review check_5cbe3c1717c0_40 e = .missing ↔ gap check_5cbe3c1717c0_40 e :=
  gap_iff check_5cbe3c1717c0_40 e
example : tests check_5cbe3c1717c0_40 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十六条（节选）　县级以上人民政府及其住房城乡建设、生态环境、交通运输、自然资源、水利、市政园林等主管部门应当加强对施工工程作业的监督管理。
加强工作
-/
def check_580eaeaf8397_56 : Rule := ⟨"县级以上人民政府及其住房城乡建设、生态环境、交通运输、自然资源、水利、市政园林等主管部门", .strengthen, "对施工工程作业的监督管理"⟩
theorem rule_580eaeaf8397_56 (e : Evidence) :
    review check_580eaeaf8397_56 e = .missing ↔ gap check_580eaeaf8397_56 e :=
  gap_iff check_580eaeaf8397_56 e
example : tests check_580eaeaf8397_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十七条（节选）　财政、审计行政主管部门应当加强资金使用的监督检查和审计，
加强工作
-/
def check_06f6b2a2872b_47 : Rule := ⟨"财政、审计行政主管部门", .strengthen, "资金使用的监督检查和审计"⟩
theorem rule_06f6b2a2872b_47 (e : Evidence) :
    review check_06f6b2a2872b_47 e = .missing ↔ gap check_06f6b2a2872b_47 e :=
  gap_iff check_06f6b2a2872b_47 e
example : tests check_06f6b2a2872b_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十五条（节选）　县级以上负责中小企业促进工作综合管理的部门以及教育、科技等部门应当组织本行政区域内的中小企业、科研机构和高等学校开展产学研项目交流合作，
组织活动
-/
def check_4bdb5d66fb2b_35 : Rule := ⟨"县级以上负责中小企业促进工作综合管理的部门以及教育、科技等部门", .organize, "本行政区域内的中小企业、科研机构和高等学校开展产学研项目交流合作"⟩
theorem rule_4bdb5d66fb2b_35 (e : Evidence) :
    review check_4bdb5d66fb2b_35 e = .missing ↔ gap check_4bdb5d66fb2b_35 e :=
  gap_iff check_4bdb5d66fb2b_35 e
example : tests check_4bdb5d66fb2b_35 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第五条（节选）　县级以上教育行政部门应当加强对中小学校、幼儿园家庭教育工作的指导、服务和管理；
加强工作
-/
def check_46d9e6c60d7d_5 : Rule := ⟨"县级以上教育行政部门", .strengthen, "对中小学校、幼儿园家庭教育工作的指导、服务和管理"⟩
theorem rule_46d9e6c60d7d_5 (e : Evidence) :
    review check_46d9e6c60d7d_5 e = .missing ↔ gap check_46d9e6c60d7d_5 e :=
  gap_iff check_46d9e6c60d7d_5 e
example : tests check_46d9e6c60d7d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第十四条（节选）　学校、幼儿园和托育机构应当加强对工作人员的安全教育管理，
加强工作
-/
def check_22c5cd8c48b6_14 : Rule := ⟨"学校、幼儿园和托育机构", .strengthen, "对工作人员的安全教育管理"⟩
theorem rule_22c5cd8c48b6_14 (e : Evidence) :
    review check_22c5cd8c48b6_14 e = .missing ↔ gap check_22c5cd8c48b6_14 e :=
  gap_iff check_22c5cd8c48b6_14 e
example : tests check_22c5cd8c48b6_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十八条（节选）　网信部门及公安、教育、文化和旅游、市场监督管理、广播电视、新闻出版、电影、通信管理、卫生健康等部门应当加强对未成年人网络保护工作的监督检查，
加强工作
-/
def check_22c5cd8c48b6_38 : Rule := ⟨"网信部门及公安、教育、文化和旅游、市场监督管理、广播电视、新闻出版、电影、通信管理、卫生健康等部门", .strengthen, "对未成年人网络保护工作的监督检查"⟩
theorem rule_22c5cd8c48b6_38 (e : Evidence) :
    review check_22c5cd8c48b6_38 e = .missing ↔ gap check_22c5cd8c48b6_38 e :=
  gap_iff check_22c5cd8c48b6_38 e
example : tests check_22c5cd8c48b6_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府有关部门应当组织实施城乡老旧供水设施和管网改造，
组织实施事项
-/
def check_c8ac1cd755d4_36 : Rule := ⟨"设区的市、县（市、区）人民政府有关部门", .organizeImplement, "城乡老旧供水设施和管网改造"⟩
theorem rule_c8ac1cd755d4_36 (e : Evidence) :
    review check_c8ac1cd755d4_36 e = .missing ↔ gap check_c8ac1cd755d4_36 e :=
  gap_iff check_c8ac1cd755d4_36 e
example : tests check_c8ac1cd755d4_36 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十八条（节选）　各级各类学校、幼儿园和面向未成年人的公益事业单位应当开展突发事件应对知识教育，
开展活动
-/
def check_8aee92e0b832_28 : Rule := ⟨"各级各类学校、幼儿园和面向未成年人的公益事业单位", .conduct, "突发事件应对知识教育"⟩
theorem rule_8aee92e0b832_28 (e : Evidence) :
    review check_8aee92e0b832_28 e = .missing ↔ gap check_8aee92e0b832_28 e :=
  gap_iff check_8aee92e0b832_28 e
example : tests check_8aee92e0b832_28 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第五条（节选）　县级以上发展改革、自然资源、农业农村、粮食和储备等主管部门应当组织编制粮食安全保障相关专项规划，
组织活动
-/
def check_835ba899f1a9_5 : Rule := ⟨"县级以上发展改革、自然资源、农业农村、粮食和储备等主管部门", .organize, "编制粮食安全保障相关专项规划"⟩
theorem rule_835ba899f1a9_5 (e : Evidence) :
    review check_835ba899f1a9_5 e = .missing ↔ gap check_835ba899f1a9_5 e :=
  gap_iff check_835ba899f1a9_5 e
example : tests check_835ba899f1a9_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第十四条（节选）　县级以上农业农村主管部门应当加强示范基地建设，
加强工作
-/
def check_835ba899f1a9_14 : Rule := ⟨"县级以上农业农村主管部门", .strengthen, "示范基地建设"⟩
theorem rule_835ba899f1a9_14 (e : Evidence) :
    review check_835ba899f1a9_14 e = .missing ↔ gap check_835ba899f1a9_14 e :=
  gap_iff check_835ba899f1a9_14 e
example : tests check_835ba899f1a9_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第四十九条（节选）　市场监督管理部门应当加强监督管理工作，
加强工作
-/
def check_d8db80da7842_49 : Rule := ⟨"市场监督管理部门", .strengthen, "监督管理工作"⟩
theorem rule_d8db80da7842_49 (e : Evidence) :
    review check_d8db80da7842_49 e = .missing ↔ gap check_d8db80da7842_49 e :=
  gap_iff check_d8db80da7842_49 e
example : tests check_d8db80da7842_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十九条（节选）　省、设区的市草原行政主管部门应当加强草畜平衡的指导和监督检查。
加强工作
-/
def check_f7d01ea47b07_39 : Rule := ⟨"省、设区的市草原行政主管部门", .strengthen, "草畜平衡的指导和监督检查"⟩
theorem rule_f7d01ea47b07_39 (e : Evidence) :
    review check_f7d01ea47b07_39 e = .missing ↔ gap check_f7d01ea47b07_39 e :=
  gap_iff check_f7d01ea47b07_39 e
example : tests check_f7d01ea47b07_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十三条（节选）　食品、餐饮、烹饪等行业协会应当加强行业自律，
加强工作
-/
def check_0c9f6a7a60d7_23 : Rule := ⟨"食品、餐饮、烹饪等行业协会", .strengthen, "行业自律"⟩
theorem rule_0c9f6a7a60d7_23 (e : Evidence) :
    review check_0c9f6a7a60d7_23 e = .missing ↔ gap check_0c9f6a7a60d7_23 e :=
  gap_iff check_0c9f6a7a60d7_23 e
example : tests check_0c9f6a7a60d7_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十一条（节选）　林业行政主管部门应当加强对营利性治沙活动的监督检查，
加强工作
-/
def check_b330a62c6896_21 : Rule := ⟨"林业行政主管部门", .strengthen, "对营利性治沙活动的监督检查"⟩
theorem rule_b330a62c6896_21 (e : Evidence) :
    review check_b330a62c6896_21 e = .missing ↔ gap check_b330a62c6896_21 e :=
  gap_iff check_b330a62c6896_21 e
example : tests check_b330a62c6896_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第九条（节选）　各级人民政府应当加强封山禁牧宣传，
加强工作
-/
def check_75cde207c4a6_9 : Rule := ⟨"各级人民政府", .strengthen, "封山禁牧宣传"⟩
theorem rule_75cde207c4a6_9 (e : Evidence) :
    review check_75cde207c4a6_9 e = .missing ↔ gap check_75cde207c4a6_9 e :=
  gap_iff check_75cde207c4a6_9 e
example : tests check_75cde207c4a6_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第四十三条（节选）　教育行政部门、人力资源和社会保障行政部门应当加强高等院校、职业学校在校生的就业服务和就业指导工作。
加强工作
-/
def check_561be661a124_43 : Rule := ⟨"教育行政部门、人力资源和社会保障行政部门", .strengthen, "高等院校、职业学校在校生的就业服务和就业指导工作"⟩
theorem rule_561be661a124_43 (e : Evidence) :
    review check_561be661a124_43 e = .missing ↔ gap check_561be661a124_43 e :=
  gap_iff check_561be661a124_43 e
example : tests check_561be661a124_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十五条（节选）　财政部门、人力资源和社会保障行政部门应当加强就业专项资金的使用管理，
加强工作
-/
def check_561be661a124_55 : Rule := ⟨"财政部门、人力资源和社会保障行政部门", .strengthen, "就业专项资金的使用管理"⟩
theorem rule_561be661a124_55 (e : Evidence) :
    review check_561be661a124_55 e = .missing ↔ gap check_561be661a124_55 e :=
  gap_iff check_561be661a124_55 e
example : tests check_561be661a124_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第七条（节选）　无线电领域有关行业协会应当加强行业自律，
加强工作
-/
def check_7b73e7fdc556_7 : Rule := ⟨"无线电领域有关行业协会", .strengthen, "行业自律"⟩
theorem rule_7b73e7fdc556_7 (e : Evidence) :
    review check_7b73e7fdc556_7 e = .missing ↔ gap check_7b73e7fdc556_7 e :=
  gap_iff check_7b73e7fdc556_7 e
example : tests check_7b73e7fdc556_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十四条（节选）　县级以上人民政府及其果业、商务等有关行政主管部门应当加强国际果品市场研究，
加强工作
-/
def check_b0d0a0fc89a5_44 : Rule := ⟨"县级以上人民政府及其果业、商务等有关行政主管部门", .strengthen, "国际果品市场研究"⟩
theorem rule_b0d0a0fc89a5_44 (e : Evidence) :
    review check_b0d0a0fc89a5_44 e = .missing ↔ gap check_b0d0a0fc89a5_44 e :=
  gap_iff check_b0d0a0fc89a5_44 e
example : tests check_b0d0a0fc89a5_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十条（节选）　县级以上住房城乡建设主管部门应当组织编制本行政区域建筑节能和绿色建筑发展专项规划和年度计划，
组织活动
-/
def check_60dc079f50f2_10 : Rule := ⟨"县级以上住房城乡建设主管部门", .organize, "编制本行政区域建筑节能和绿色建筑发展专项规划和年度计划"⟩
theorem rule_60dc079f50f2_10 (e : Evidence) :
    review check_60dc079f50f2_10 e = .missing ↔ gap check_60dc079f50f2_10 e :=
  gap_iff check_60dc079f50f2_10 e
example : tests check_60dc079f50f2_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第二十七条（节选）　县级以上气象主管机构应当加强本行政区域内气象监测站点的行业管理、业务指导和监督。
加强工作
-/
def check_12e4d23439a2_27 : Rule := ⟨"县级以上气象主管机构", .strengthen, "本行政区域内气象监测站点的行业管理、业务指导和监督"⟩
theorem rule_12e4d23439a2_27 (e : Evidence) :
    review check_12e4d23439a2_27 e = .missing ↔ gap check_12e4d23439a2_27 e :=
  gap_iff check_12e4d23439a2_27 e
example : tests check_12e4d23439a2_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十六条（节选）　汉江、丹江流域设区的市、县（市、区）人民政府应当加强生态环境综合治理，
加强工作
-/
def check_57107dad1d56_16 : Rule := ⟨"汉江、丹江流域设区的市、县（市、区）人民政府", .strengthen, "生态环境综合治理"⟩
theorem rule_57107dad1d56_16 (e : Evidence) :
    review check_57107dad1d56_16 e = .missing ↔ gap check_57107dad1d56_16 e :=
  gap_iff check_57107dad1d56_16 e
example : tests check_57107dad1d56_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十二条（节选）　消防救援部门、有关部门应当加强对消防安全重点单位的管理和监督检查。
加强工作
-/
def check_a983eb2c3aed_32 : Rule := ⟨"消防救援部门、有关部门", .strengthen, "对消防安全重点单位的管理和监督检查"⟩
theorem rule_a983eb2c3aed_32 (e : Evidence) :
    review check_a983eb2c3aed_32 e = .missing ↔ gap check_a983eb2c3aed_32 e :=
  gap_iff check_a983eb2c3aed_32 e
example : tests check_a983eb2c3aed_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第六条（节选）　各级人民政府和县级以上林业、教育等有关部门、学校和其他相关社会组织应当加强湿地保护宣传教育和科学知识普及工作，
加强工作
-/
def check_ec8e9484c4d5_6 : Rule := ⟨"各级人民政府和县级以上林业、教育等有关部门、学校和其他相关社会组织", .strengthen, "湿地保护宣传教育和科学知识普及工作"⟩
theorem rule_ec8e9484c4d5_6 (e : Evidence) :
    review check_ec8e9484c4d5_6 e = .missing ↔ gap check_ec8e9484c4d5_6 e :=
  gap_iff check_ec8e9484c4d5_6 e
example : tests check_ec8e9484c4d5_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十七条（节选）　县级以上人民政府应当组织生态环境、应急管理主管部门，
组织活动
-/
def check_92a292533651_17 : Rule := ⟨"县级以上人民政府", .organize, "生态环境、应急管理主管部门"⟩
theorem rule_92a292533651_17 (e : Evidence) :
    review check_92a292533651_17 e = .missing ↔ gap check_92a292533651_17 e :=
  gap_iff check_92a292533651_17 e
example : tests check_92a292533651_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十七条（节选）　县级以上发展改革、工业和信息化、商务、市场监管、文化和旅游、邮政等有关部门和单位应当加强产品生产和流通过程管理，
加强工作
-/
def check_8c4495325ef9_17 : Rule := ⟨"县级以上发展改革、工业和信息化、商务、市场监管、文化和旅游、邮政等有关部门和单位", .strengthen, "产品生产和流通过程管理"⟩
theorem rule_8c4495325ef9_17 (e : Evidence) :
    review check_8c4495325ef9_17 e = .missing ↔ gap check_8c4495325ef9_17 e :=
  gap_iff check_8c4495325ef9_17 e
example : tests check_8c4495325ef9_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三十条（节选）　村（居）民委员会应当组织村民、居民接受科普教育；
组织活动
-/
def check_e3264b2340ff_30 : Rule := ⟨"村（居）民委员会", .organize, "村民、居民接受科普教育"⟩
theorem rule_e3264b2340ff_30 (e : Evidence) :
    review check_e3264b2340ff_30 e = .missing ↔ gap check_e3264b2340ff_30 e :=
  gap_iff check_e3264b2340ff_30 e
example : tests check_e3264b2340ff_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第十九条（节选）　公安、司法行政部门应当加强对看守所、拘留所、强制戒毒所和监狱、劳动教养所等监管场所内被监管人员的艾滋病防治知识教育。
加强工作
-/
def check_cd25b39cb4e5_19 : Rule := ⟨"公安、司法行政部门", .strengthen, "对看守所、拘留所、强制戒毒所和监狱、劳动教养所等监管场所内被监管人员的艾滋病防治知识教育"⟩
theorem rule_cd25b39cb4e5_19 (e : Evidence) :
    review check_cd25b39cb4e5_19 e = .missing ↔ gap check_cd25b39cb4e5_19 e :=
  gap_iff check_cd25b39cb4e5_19 e
example : tests check_cd25b39cb4e5_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第十条（节选）　汉中、安康、商洛等市人民政府应当加强区域协作，
加强工作
-/
def check_d0ebfe740a93_10 : Rule := ⟨"汉中、安康、商洛等市人民政府", .strengthen, "区域协作"⟩
theorem rule_d0ebfe740a93_10 (e : Evidence) :
    review check_d0ebfe740a93_10 e = .missing ↔ gap check_d0ebfe740a93_10 e :=
  gap_iff check_d0ebfe740a93_10 e
example : tests check_d0ebfe740a93_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第八条（节选）　县级以上林业、农业农村、住房城乡建设等主管部门应当组织开展野生植物保护的宣传教育，
组织开展活动
-/
def check_dfa9e110d150_8 : Rule := ⟨"县级以上林业、农业农村、住房城乡建设等主管部门", .organizeConduct, "野生植物保护的宣传教育"⟩
theorem rule_dfa9e110d150_8 (e : Evidence) :
    review check_dfa9e110d150_8 e = .missing ↔ gap check_dfa9e110d150_8 e :=
  gap_iff check_dfa9e110d150_8 e
example : tests check_dfa9e110d150_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第六十三条（节选）　县（市、区）市场监督管理部门应当加强对中小学生校外托餐场所、社区老年人日间照料餐厅、农村宴席聚餐等其他餐饮服务业态的食品安全监督管理，
加强工作
-/
def check_24bcf4fbd2f5_63 : Rule := ⟨"县（市、区）市场监督管理部门", .strengthen, "对中小学生校外托餐场所、社区老年人日间照料餐厅、农村宴席聚餐等其他餐饮服务业态的食品安全监督管理"⟩
theorem rule_24bcf4fbd2f5_63 (e : Evidence) :
    review check_24bcf4fbd2f5_63 e = .missing ↔ gap check_24bcf4fbd2f5_63 e :=
  gap_iff check_24bcf4fbd2f5_63 e
example : tests check_24bcf4fbd2f5_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第三条（节选）　县级以上人民政府应当加强对食盐专营工作的领导，
加强工作
-/
def check_3dbf31db2e1d_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对食盐专营工作的领导"⟩
theorem rule_3dbf31db2e1d_3 (e : Evidence) :
    review check_3dbf31db2e1d_3 e = .missing ↔ gap check_3dbf31db2e1d_3 e :=
  gap_iff check_3dbf31db2e1d_3 e
example : tests check_3dbf31db2e1d_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第六条（节选）　县级以上盐业、卫生健康、市场监督管理等部门应当组织开展科学用盐、消除碘缺乏危害等方面的科学研究和先进技术推广工作。
组织开展活动
-/
def check_3dbf31db2e1d_6 : Rule := ⟨"县级以上盐业、卫生健康、市场监督管理等部门", .organizeConduct, "科学用盐、消除碘缺乏危害等方面的科学研究和先进技术推广工作"⟩
theorem rule_3dbf31db2e1d_6 (e : Evidence) :
    review check_3dbf31db2e1d_6 e = .missing ↔ gap check_3dbf31db2e1d_6 e :=
  gap_iff check_3dbf31db2e1d_6 e
example : tests check_3dbf31db2e1d_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十八条（节选）　县级以上盐业、市场监督管理、卫生健康等部门应当加强对食盐行业管理、食盐质量安全的监督检查和执法协作，
加强工作
-/
def check_3dbf31db2e1d_28 : Rule := ⟨"县级以上盐业、市场监督管理、卫生健康等部门", .strengthen, "对食盐行业管理、食盐质量安全的监督检查和执法协作"⟩
theorem rule_3dbf31db2e1d_28 (e : Evidence) :
    review check_3dbf31db2e1d_28 e = .missing ↔ gap check_3dbf31db2e1d_28 e :=
  gap_iff check_3dbf31db2e1d_28 e
example : tests check_3dbf31db2e1d_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四十一条（节选）　设区的市、县（市、区）人民政府应当组织应急管理、生态环境、水利等主管部门排查水源地环境风险，
组织活动
-/
def check_0d6822fc71dd_41 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "应急管理、生态环境、水利等主管部门排查水源地环境风险"⟩
theorem rule_0d6822fc71dd_41 (e : Evidence) :
    review check_0d6822fc71dd_41 e = .missing ↔ gap check_0d6822fc71dd_41 e :=
  gap_iff check_0d6822fc71dd_41 e
example : tests check_0d6822fc71dd_41 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
