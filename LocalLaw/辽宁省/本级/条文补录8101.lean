import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十八条（节选）　乡、镇人民代表大会代表应当与原选区选民和人民群众保持密切联系，
与字限定与同案行为核对
-/
def check_645dd113abd4_28 : Rule :=
  ⟨"乡、镇人民代表大会代表", false, .withParty, "原选区选民和人民群众", "保持", "密切联系"⟩
theorem rule_645dd113abd4_28 (e : Evidence) :
    review check_645dd113abd4_28 e = .matched ↔ confirmed check_645dd113abd4_28 e :=
  matched_iff check_645dd113abd4_28 e
example : tests check_645dd113abd4_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九十条（节选）　省人民代表大会常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_98337048664b_90 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_98337048664b_90 (e : Evidence) :
    review check_98337048664b_90 e = .matched ↔ confirmed check_98337048664b_90 e :=
  matched_iff check_98337048664b_90 e
example : tests check_98337048664b_90 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十条（节选）　省、市、县人民政府及其有关部门在拟定与企业生产经营活动密切相关、涉及企业重大权益的地方性法规、政府规章和行政规范性文件时，应当通过召开座谈会、听证会等方式听取企业和行业协会、商会等社会组织的意见和建议，
通过字限定与同案行为核对
-/
def check_53e4e1419acc_10 : Rule :=
  ⟨"省、市、县人民政府及其有关部门在拟定与企业生产经营活动密切相关、涉及企业重大权益的地方性法规、政府规章和行政规范性文件时，", false, .channel, "召开座谈会、听证会等方式", "听取", "企业和行业协会、商会等社会组织的意见和建议"⟩
theorem rule_53e4e1419acc_10 (e : Evidence) :
    review check_53e4e1419acc_10 e = .matched ↔ confirmed check_53e4e1419acc_10 e :=
  matched_iff check_53e4e1419acc_10 e
example : tests check_53e4e1419acc_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第十五条（节选）　各级财政应当在预算中安排担保机构贷款担保风险补偿专项资金，
在字限定与同案行为核对
-/
def check_4a38d5e67beb_15 : Rule :=
  ⟨"各级财政", false, .setting, "预算中", "安排", "担保机构贷款担保风险补偿专项资金"⟩
theorem rule_4a38d5e67beb_15 (e : Evidence) :
    review check_4a38d5e67beb_15 e = .matched ↔ confirmed check_4a38d5e67beb_15 e :=
  matched_iff check_4a38d5e67beb_15 e
example : tests check_4a38d5e67beb_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第二十条（节选）　县级以上农业机械化行政主管部门可以在其职责范围内组织具有农业机械质量监督职能的机构，
在字限定与同案行为核对
-/
def check_fe950581c609_20 : Rule :=
  ⟨"县级以上农业机械化行政主管部门", true, .setting, "其职责范围内", "组织", "具有农业机械质量监督职能的机构"⟩
theorem rule_fe950581c609_20 (e : Evidence) :
    review check_fe950581c609_20 e = .matched ↔ confirmed check_fe950581c609_20 e :=
  matched_iff check_fe950581c609_20 e
example : tests check_fe950581c609_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三十一条（节选）　燃气汽车加气站经营者应当在加气场所的明显位置张贴安全须知，
在字限定与同案行为核对
-/
def check_94644be9d427_31 : Rule :=
  ⟨"燃气汽车加气站经营者", false, .setting, "加气场所的明显位置", "张贴", "安全须知"⟩
theorem rule_94644be9d427_31 (e : Evidence) :
    review check_94644be9d427_31 e = .matched ↔ confirmed check_94644be9d427_31 e :=
  matched_iff check_94644be9d427_31 e
example : tests check_94644be9d427_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三十五条（节选）　确因省以上重点工程项目或者大型基础设施建设等特殊需要迁移一、二级古树名木的，应当向市城镇绿化行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_6dc80aa549da_35 : Rule :=
  ⟨"确因省以上重点工程项目或者大型基础设施建设等特殊需要迁移一、二级古树名木的，", false, .toward, "市城镇绿化行政主管部门", "提出", "申请"⟩
theorem rule_6dc80aa549da_35 (e : Evidence) :
    review check_6dc80aa549da_35 e = .matched ↔ confirmed check_6dc80aa549da_35 e :=
  matched_iff check_6dc80aa549da_35 e
example : tests check_6dc80aa549da_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当对本行政区域内的环境质量负责，
对字限定与同案行为核对
-/
def check_c35d5f74b45e_4 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）人民政府", false, .regarding, "本行政区域内的环境质量", "负责", ""⟩
theorem rule_c35d5f74b45e_4 (e : Evidence) :
    review check_c35d5f74b45e_4 e = .matched ↔ confirmed check_c35d5f74b45e_4 e :=
  matched_iff check_c35d5f74b45e_4 e
example : tests check_c35d5f74b45e_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位和基层组织，可以对本系统、本部门、本单位的见义勇为人员给予奖励。
对字限定与同案行为核对
-/
def check_d780a4c143d3_13 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和基层组织，", true, .regarding, "本系统、本部门、本单位的见义勇为人员", "给予", "奖励"⟩
theorem rule_d780a4c143d3_13 (e : Evidence) :
    review check_d780a4c143d3_13 e = .matched ↔ confirmed check_d780a4c143d3_13 e :=
  matched_iff check_d780a4c143d3_13 e
example : tests check_d780a4c143d3_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十四条（节选）　幼儿园应当为儿童提供适宜的活动和生活环境，
为字限定与同案行为核对
-/
def check_c9f258317277_24 : Rule :=
  ⟨"幼儿园", false, .forParty, "儿童", "提供", "适宜的活动和生活环境"⟩
theorem rule_c9f258317277_24 (e : Evidence) :
    review check_c9f258317277_24 e = .matched ↔ confirmed check_c9f258317277_24 e :=
  matched_iff check_c9f258317277_24 e
example : tests check_c9f258317277_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第六条（节选）　省、市、县人民政府和民办学校的举办者应当对学校安全经费予以保障。
对字限定与同案行为核对
-/
def check_343cf70ce6f5_6 : Rule :=
  ⟨"省、市、县人民政府和民办学校的举办者", false, .regarding, "学校安全经费", "予以", "保障"⟩
theorem rule_343cf70ce6f5_6 (e : Evidence) :
    review check_343cf70ce6f5_6 e = .matched ↔ confirmed check_343cf70ce6f5_6 e :=
  matched_iff check_343cf70ce6f5_6 e
example : tests check_343cf70ce6f5_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十九条（节选）　省、市、县人民政府应当对享受最低生活保障待遇家庭的未成年人给予适当救助。
对字限定与同案行为核对
-/
def check_af323d6bc0c2_19 : Rule :=
  ⟨"省、市、县人民政府", false, .regarding, "享受最低生活保障待遇家庭的未成年人", "给予", "适当救助"⟩
theorem rule_af323d6bc0c2_19 (e : Evidence) :
    review check_af323d6bc0c2_19 e = .matched ↔ confirmed check_af323d6bc0c2_19 e :=
  matched_iff check_af323d6bc0c2_19 e
example : tests check_af323d6bc0c2_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第八条（节选）　地质勘探报告书应当为矿山设计提供符合国家安全规定的技术资料。
为字限定与同案行为核对
-/
def check_8b7aaf407bf8_8 : Rule :=
  ⟨"地质勘探报告书", false, .forParty, "矿山设计", "提供", "符合国家安全规定的技术资料"⟩
theorem rule_8b7aaf407bf8_8 (e : Evidence) :
    review check_8b7aaf407bf8_8 e = .matched ↔ confirmed check_8b7aaf407bf8_8 e :=
  matched_iff check_8b7aaf407bf8_8 e
example : tests check_8b7aaf407bf8_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十三条（节选）　建设工程质量检测单位应当对出具的检测数据和鉴定报告负责。
对字限定与同案行为核对
-/
def check_9b8b0c46fd08_23 : Rule :=
  ⟨"建设工程质量检测单位", false, .regarding, "出具的检测数据和鉴定报告", "负责", ""⟩
theorem rule_9b8b0c46fd08_23 (e : Evidence) :
    review check_9b8b0c46fd08_23 e = .matched ↔ confirmed check_9b8b0c46fd08_23 e :=
  matched_iff check_9b8b0c46fd08_23 e
example : tests check_9b8b0c46fd08_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十一条（节选）　省、市、县人民政府应当对本行政区域内开发区项目落地所需建设用地予以优先保障，
对字限定与同案行为核对
-/
def check_520b224087ac_21 : Rule :=
  ⟨"省、市、县人民政府", false, .regarding, "本行政区域内开发区项目落地所需建设用地", "予以", "优先保障"⟩
theorem rule_520b224087ac_21 (e : Evidence) :
    review check_520b224087ac_21 e = .matched ↔ confirmed check_520b224087ac_21 e :=
  matched_iff check_520b224087ac_21 e
example : tests check_520b224087ac_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十一条（节选）　需要志愿服务的组织或者个人可以向志愿服务组织提出申请，
向字限定与同案行为核对
-/
def check_64cbf5323ab4_21 : Rule :=
  ⟨"需要志愿服务的组织或者个人", true, .toward, "志愿服务组织", "提出", "申请"⟩
theorem rule_64cbf5323ab4_21 (e : Evidence) :
    review check_64cbf5323ab4_21 e = .matched ↔ confirmed check_64cbf5323ab4_21 e :=
  matched_iff check_64cbf5323ab4_21 e
example : tests check_64cbf5323ab4_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十三条（节选）　散居少数民族人口较多的市、县人民政府在安排教育经费、配备师资力量和改善办学条件等方面，应当对散居少数民族给予照顾。
对字限定与同案行为核对
-/
def check_9c78eff26d9c_13 : Rule :=
  ⟨"散居少数民族人口较多的市、县人民政府在安排教育经费、配备师资力量和改善办学条件等方面，", false, .regarding, "散居少数民族", "给予", "照顾"⟩
theorem rule_9c78eff26d9c_13 (e : Evidence) :
    review check_9c78eff26d9c_13 e = .matched ↔ confirmed check_9c78eff26d9c_13 e :=
  matched_iff check_9c78eff26d9c_13 e
example : tests check_9c78eff26d9c_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十六条（节选）　国家机关、企业事业单位、社会团体和其他组织在开展先进典型评选表彰活动中，应当将文明行为表现情况纳入评选标准和推选条件。
将字限定与同案行为核对
-/
def check_20b8f0a91543_26 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织在开展先进典型评选表彰活动中，", false, .object, "文明行为表现情况", "纳入", "评选标准和推选条件"⟩
theorem rule_20b8f0a91543_26 (e : Evidence) :
    review check_20b8f0a91543_26 e = .matched ↔ confirmed check_20b8f0a91543_26 e :=
  matched_iff check_20b8f0a91543_26 e
example : tests check_20b8f0a91543_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当将机动车污染防治工作纳入本行政区域生态环境保护规划和环保目标责任制。
将字限定与同案行为核对
-/
def check_0d77b392756f_4 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）人民政府", false, .object, "机动车污染防治工作", "纳入", "本行政区域生态环境保护规划和环保目标责任制"⟩
theorem rule_0d77b392756f_4 (e : Evidence) :
    review check_0d77b392756f_4 e = .matched ↔ confirmed check_0d77b392756f_4 e :=
  matched_iff check_0d77b392756f_4 e
example : tests check_0d77b392756f_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十四条（节选）　档案馆应当与有关单位建立合作共享机制，
与字限定与同案行为核对
-/
def check_d721387f8041_14 : Rule :=
  ⟨"档案馆", false, .withParty, "有关单位", "建立", "合作共享机制"⟩
theorem rule_d721387f8041_14 (e : Evidence) :
    review check_d721387f8041_14 e = .matched ↔ confirmed check_d721387f8041_14 e :=
  matched_iff check_d721387f8041_14 e
example : tests check_d721387f8041_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十七条（节选）　省、市、县气象主管机构应当在气象灾害监测设施、预警信息传播设施的显著位置设置保护标志，
在字限定与同案行为核对
-/
def check_bb2b6795256d_17 : Rule :=
  ⟨"省、市、县气象主管机构", false, .setting, "气象灾害监测设施、预警信息传播设施的显著位置", "设置", "保护标志"⟩
theorem rule_bb2b6795256d_17 (e : Evidence) :
    review check_bb2b6795256d_17 e = .matched ↔ confirmed check_bb2b6795256d_17 e :=
  matched_iff check_bb2b6795256d_17 e
example : tests check_bb2b6795256d_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十八条（节选）　省、市、县人民政府应当在财政预算中安排水土保持资金，
在字限定与同案行为核对
-/
def check_f7223c0aa50d_28 : Rule :=
  ⟨"省、市、县人民政府", false, .setting, "财政预算中", "安排", "水土保持资金"⟩
theorem rule_f7223c0aa50d_28 (e : Evidence) :
    review check_f7223c0aa50d_28 e = .matched ↔ confirmed check_f7223c0aa50d_28 e :=
  matched_iff check_f7223c0aa50d_28 e
example : tests check_f7223c0aa50d_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十四条（节选）　省、市、县人民政府应当将污泥处置规划纳入本级人民政府城镇污水处理和再生利用设施建设规划，
将字限定与同案行为核对
-/
def check_759fe2726129_24 : Rule :=
  ⟨"省、市、县人民政府", false, .object, "污泥处置规划", "纳入", "本级人民政府城镇污水处理和再生利用设施建设规划"⟩
theorem rule_759fe2726129_24 (e : Evidence) :
    review check_759fe2726129_24 e = .matched ↔ confirmed check_759fe2726129_24 e :=
  matched_iff check_759fe2726129_24 e
example : tests check_759fe2726129_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第三十三条（节选）　省、市、县人民政府及其有关部门应当对地理信息产业新技术、新业态、新模式等采取包容审慎的监督管理方式，
对字限定与同案行为核对
-/
def check_fa85c2912a87_33 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", false, .regarding, "地理信息产业新技术、新业态、新模式等", "采取", "包容审慎的监督管理方式"⟩
theorem rule_fa85c2912a87_33 (e : Evidence) :
    review check_fa85c2912a87_33 e = .matched ↔ confirmed check_fa85c2912a87_33 e :=
  matched_iff check_fa85c2912a87_33 e
example : tests check_fa85c2912a87_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第七条（节选）　集中式供水单位、二次供水设施管理单位（以下简称供水单位）和涉及生活饮用水卫生安全产品（以下简称涉水产品）的生产经营者，应当对生活饮用水卫生安全负责，
对字限定与同案行为核对
-/
def check_cbdfd8f27e8b_7 : Rule :=
  ⟨"集中式供水单位、二次供水设施管理单位（以下简称供水单位）和涉及生活饮用水卫生安全产品（以下简称涉水产品）的生产经营者，", false, .regarding, "生活饮用水卫生安全", "负责", ""⟩
theorem rule_cbdfd8f27e8b_7 (e : Evidence) :
    review check_cbdfd8f27e8b_7 e = .matched ↔ confirmed check_cbdfd8f27e8b_7 e :=
  matched_iff check_cbdfd8f27e8b_7 e
example : tests check_cbdfd8f27e8b_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十八条（节选）　在国家一、二级微波干线通道净空控制范围内和移动、寻呼天线的周围，新建可能影响通信的建筑物、构筑物的，应当向规划管理部门申报，
向字限定与同案行为核对
-/
def check_d7c453eee350_38 : Rule :=
  ⟨"在国家一、二级微波干线通道净空控制范围内和移动、寻呼天线的周围，新建可能影响通信的建筑物、构筑物的，", false, .toward, "规划管理部门", "申报", ""⟩
theorem rule_d7c453eee350_38 (e : Evidence) :
    review check_d7c453eee350_38 e = .matched ↔ confirmed check_d7c453eee350_38 e :=
  matched_iff check_d7c453eee350_38 e
example : tests check_d7c453eee350_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第二十二条（节选）　被限期治理的单位应当在限期内完成治理任务。
在字限定与同案行为核对
-/
def check_3003a132e844_22 : Rule :=
  ⟨"被限期治理的单位", false, .setting, "限期内", "完成", "治理任务"⟩
theorem rule_3003a132e844_22 (e : Evidence) :
    review check_3003a132e844_22 e = .matched ↔ confirmed check_3003a132e844_22 e :=
  matched_iff check_3003a132e844_22 e
example : tests check_3003a132e844_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二十九条（节选）　停办或者关闭矿山企业，应当向原登记部门提出申请，
向字限定与同案行为核对
-/
def check_4d35f96b8c0c_29 : Rule :=
  ⟨"停办或者关闭矿山企业，", false, .toward, "原登记部门", "提出", "申请"⟩
theorem rule_4d35f96b8c0c_29 (e : Evidence) :
    review check_4d35f96b8c0c_29 e = .matched ↔ confirmed check_4d35f96b8c0c_29 e :=
  matched_iff check_4d35f96b8c0c_29 e
example : tests check_4d35f96b8c0c_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第三条（节选）　上级财政部门应当对下级财政部门的财政监督工作予以指导，
对字限定与同案行为核对
-/
def check_3a5c9980dd4d_3 : Rule :=
  ⟨"上级财政部门", false, .regarding, "下级财政部门的财政监督工作", "予以", "指导"⟩
theorem rule_3a5c9980dd4d_3 (e : Evidence) :
    review check_3a5c9980dd4d_3 e = .matched ↔ confirmed check_3a5c9980dd4d_3 e :=
  matched_iff check_3a5c9980dd4d_3 e
example : tests check_3a5c9980dd4d_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十八条（节选）　公民、法人和其他组织均可以向所在地的县、市文化主管部门推荐代表性传承人，
向字限定与同案行为核对
-/
def check_2465e5b3a339_18 : Rule :=
  ⟨"公民、法人和其他组织均", true, .toward, "所在地的县、市文化主管部门", "推荐", "代表性传承人"⟩
theorem rule_2465e5b3a339_18 (e : Evidence) :
    review check_2465e5b3a339_18 e = .matched ↔ confirmed check_2465e5b3a339_18 e :=
  matched_iff check_2465e5b3a339_18 e
example : tests check_2465e5b3a339_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十一条（节选）　国有农场应当对其经营管理范围内的黑土地加强保护，
对字限定与同案行为核对
-/
def check_84b33b841b09_21 : Rule :=
  ⟨"国有农场", false, .regarding, "其经营管理范围内的黑土地", "加强", "保护"⟩
theorem rule_84b33b841b09_21 (e : Evidence) :
    review check_84b33b841b09_21 e = .matched ↔ confirmed check_84b33b841b09_21 e :=
  matched_iff check_84b33b841b09_21 e
example : tests check_84b33b841b09_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
