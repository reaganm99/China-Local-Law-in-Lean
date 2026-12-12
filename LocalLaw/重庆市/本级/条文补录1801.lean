import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十四条（节选）　自贸试验区应当按照便利、高效、透明的原则，设立综合窗口，
依明示要求办理
-/
def check_13bb0ee18277_14 : Rule := ⟨"自贸试验区", .instruction, "按照便利、高效、透明的原则", "设立综合窗口"⟩
theorem rule_13bb0ee18277_14 (e : Evidence) :
    review check_13bb0ee18277_14 e = .missing ↔ gap check_13bb0ee18277_14 e :=
  gap_iff check_13bb0ee18277_14 e
example : tests check_13bb0ee18277_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五十条（节选）　开展中医药对外交流与合作，应当按照有关法律法规的规定，保护中医药资源和技术秘密，
依明示要求办理
-/
def check_d630eb2dfddc_50 : Rule := ⟨"开展中医药对外交流与合作，", .instruction, "按照有关法律法规的规定", "保护中医药资源和技术秘密"⟩
theorem rule_d630eb2dfddc_50 (e : Evidence) :
    review check_d630eb2dfddc_50 e = .missing ↔ gap check_d630eb2dfddc_50 e :=
  gap_iff check_d630eb2dfddc_50 e
example : tests check_d630eb2dfddc_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五条（节选）　市、区县（自治县）人民政府应当依据国民经济和社会发展规划，编制乡村振兴地方规划，
依明示要求办理
-/
def check_50f12768379e_5 : Rule := ⟨"市、区县（自治县）人民政府", .instruction, "依据国民经济和社会发展规划", "编制乡村振兴地方规划"⟩
theorem rule_50f12768379e_5 (e : Evidence) :
    review check_50f12768379e_5 e = .missing ↔ gap check_50f12768379e_5 e :=
  gap_iff check_50f12768379e_5 e
example : tests check_50f12768379e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十条（节选）　市、区县（自治县）人民政府应当根据人口发展规划，制定人口与计划生育实施方案并组织实施。
依明示要求办理
-/
def check_300e74380f35_10 : Rule := ⟨"市、区县（自治县）人民政府", .instruction, "根据人口发展规划", "制定人口与计划生育实施方案并组织实施"⟩
theorem rule_300e74380f35_10 (e : Evidence) :
    review check_300e74380f35_10 e = .missing ↔ gap check_300e74380f35_10 e :=
  gap_iff check_300e74380f35_10 e
example : tests check_300e74380f35_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第二十条（节选）　企业、事业单位应当按照国家法律、法规和有关规定，建立健全技术秘密保护制度，
依明示要求办理
-/
def check_a891e7501187_20 : Rule := ⟨"企业、事业单位", .instruction, "按照国家法律、法规和有关规定", "建立健全技术秘密保护制度"⟩
theorem rule_a891e7501187_20 (e : Evidence) :
    review check_a891e7501187_20 e = .missing ↔ gap check_a891e7501187_20 e :=
  gap_iff check_a891e7501187_20 e
example : tests check_a891e7501187_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十八条（节选）　组织群众体育比赛等大型全民健身活动，应当按照国家有关大型群众性活动安全管理的规定，做好安全工作，
依明示要求办理
-/
def check_324ff434fc20_38 : Rule := ⟨"组织群众体育比赛等大型全民健身活动，", .instruction, "按照国家有关大型群众性活动安全管理的规定", "做好安全工作"⟩
theorem rule_324ff434fc20_38 (e : Evidence) :
    review check_324ff434fc20_38 e = .missing ↔ gap check_324ff434fc20_38 e :=
  gap_iff check_324ff434fc20_38 e
example : tests check_324ff434fc20_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第二十四条（节选）　市、区县（自治县）人民政府应当结合公安工作特点，健全辅警优待抚恤制度。
结合特定情况办理
-/
def check_bbf1aaed97cc_24 : Rule := ⟨"市、区县（自治县）人民政府", .consider, "结合公安工作特点", "健全辅警优待抚恤制度"⟩
theorem rule_bbf1aaed97cc_24 (e : Evidence) :
    review check_bbf1aaed97cc_24 e = .missing ↔ gap check_bbf1aaed97cc_24 e :=
  gap_iff check_bbf1aaed97cc_24 e
example : tests check_bbf1aaed97cc_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十七条（节选）　新建住宅项目，区县（自治县）规划自然资源部门应当按照详细规划，明确配套建设养老服务设施的有关要求，
依明示要求办理
-/
def check_d1e863f783fb_17 : Rule := ⟨"新建住宅项目，区县（自治县）规划自然资源部门", .instruction, "按照详细规划", "明确配套建设养老服务设施的有关要求"⟩
theorem rule_d1e863f783fb_17 (e : Evidence) :
    review check_d1e863f783fb_17 e = .missing ↔ gap check_d1e863f783fb_17 e :=
  gap_iff check_d1e863f783fb_17 e
example : tests check_d1e863f783fb_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四十条（节选）　市、区县（自治县）人民政府应当根据实际情况，统筹推进兜底保障型养老机构、普惠支持型养老机构、完全市场型养老机构建设，
根据实际情况办理
-/
def check_d1e863f783fb_40 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据实际情况", "统筹推进兜底保障型养老机构、普惠支持型养老机构、完全市场型养老机构建设"⟩
theorem rule_d1e863f783fb_40 (e : Evidence) :
    review check_d1e863f783fb_40 e = .missing ↔ gap check_d1e863f783fb_40 e :=
  gap_iff check_d1e863f783fb_40 e
example : tests check_d1e863f783fb_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十条（节选）　市、区县（自治县）人民政府应当根据老年人口数量和分布等情况，统筹医疗卫生、养老服务等资源，
根据实际情况办理
-/
def check_d1e863f783fb_50 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据老年人口数量和分布等情况", "统筹医疗卫生、养老服务等资源"⟩
theorem rule_d1e863f783fb_50 (e : Evidence) :
    review check_d1e863f783fb_50 e = .missing ↔ gap check_d1e863f783fb_50 e :=
  gap_iff check_d1e863f783fb_50 e
example : tests check_d1e863f783fb_50 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十九条（节选）　公安、交通等主管部门应当根据农业机械跨区作业的实际需要，提供相关保障和服务。
根据实际情况办理
-/
def check_546193f402a3_29 : Rule := ⟨"公安、交通等主管部门", .circumstance, "根据农业机械跨区作业的实际需要", "提供相关保障和服务"⟩
theorem rule_546193f402a3_29 (e : Evidence) :
    review check_546193f402a3_29 e = .missing ↔ gap check_546193f402a3_29 e :=
  gap_iff check_546193f402a3_29 e
example : tests check_546193f402a3_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第八条（节选）　市、区县（自治县）卫生健康主管部门应当根据本行政区域内的人口、医疗资源、医疗需求和现有医疗机构的分布状况，制定本行政区域医疗机构设置规划，
根据实际情况办理
-/
def check_7f757487f8e1_8 : Rule := ⟨"市、区县（自治县）卫生健康主管部门", .circumstance, "根据本行政区域内的人口、医疗资源、医疗需求和现有医疗机构的分布状况", "制定本行政区域医疗机构设置规划"⟩
theorem rule_7f757487f8e1_8 (e : Evidence) :
    review check_7f757487f8e1_8 e = .missing ↔ gap check_7f757487f8e1_8 e :=
  gap_iff check_7f757487f8e1_8 e
example : tests check_7f757487f8e1_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第十七条（节选）　国防动员潜力统计调查应当按照国家的统计标准，使用统一制发的提纲、表格和软件系统。
依明示要求办理
-/
def check_b2f111a027c4_17 : Rule := ⟨"国防动员潜力统计调查", .instruction, "按照国家的统计标准", "使用统一制发的提纲、表格和软件系统"⟩
theorem rule_b2f111a027c4_17 (e : Evidence) :
    review check_b2f111a027c4_17 e = .missing ↔ gap check_b2f111a027c4_17 e :=
  gap_iff check_b2f111a027c4_17 e
example : tests check_b2f111a027c4_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第四十条（节选）　新闻出版、广播影视、文化演艺等单位，应当按照国防动员的要求，做好国防动员的宣传教育和相关工作。
依明示要求办理
-/
def check_b2f111a027c4_40 : Rule := ⟨"新闻出版、广播影视、文化演艺等单位，", .instruction, "按照国防动员的要求", "做好国防动员的宣传教育和相关工作"⟩
theorem rule_b2f111a027c4_40 (e : Evidence) :
    review check_b2f111a027c4_40 e = .missing ↔ gap check_b2f111a027c4_40 e :=
  gap_iff check_b2f111a027c4_40 e
example : tests check_b2f111a027c4_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第四十一条（节选）　市、区县（自治县）人民政府应当按照平战结合、军民融合的原则，统筹国防动员和应急管理建设，
依明示要求办理
-/
def check_b2f111a027c4_41 : Rule := ⟨"市、区县（自治县）人民政府", .instruction, "按照平战结合、军民融合的原则", "统筹国防动员和应急管理建设"⟩
theorem rule_b2f111a027c4_41 (e : Evidence) :
    review check_b2f111a027c4_41 e = .missing ↔ gap check_b2f111a027c4_41 e :=
  gap_iff check_b2f111a027c4_41 e
example : tests check_b2f111a027c4_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十八条（节选）　本市各级人民政府有关职能部门和有关单位应当根据编制城乡规划的需要，及时提供有关基础资料。
根据实际情况办理
-/
def check_be7bfb6ca5d0_28 : Rule := ⟨"本市各级人民政府有关职能部门和有关单位", .circumstance, "根据编制城乡规划的需要", "及时提供有关基础资料"⟩
theorem rule_be7bfb6ca5d0_28 (e : Evidence) :
    review check_be7bfb6ca5d0_28 e = .missing ↔ gap check_be7bfb6ca5d0_28 e :=
  gap_iff check_be7bfb6ca5d0_28 e
example : tests check_be7bfb6ca5d0_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十一条（节选）　市、区县（自治县）生态环境主管部门应当按照国土空间规划、生态环境保护规划、大气环境质量限期达标规划的目标和要求，制定大气污染防治工作年度实施方案，
依明示要求办理
-/
def check_01c5111672d9_11 : Rule := ⟨"市、区县（自治县）生态环境主管部门", .instruction, "按照国土空间规划、生态环境保护规划、大气环境质量限期达标规划的目标和要求", "制定大气污染防治工作年度实施方案"⟩
theorem rule_01c5111672d9_11 (e : Evidence) :
    review check_01c5111672d9_11 e = .missing ↔ gap check_01c5111672d9_11 e :=
  gap_iff check_01c5111672d9_11 e
example : tests check_01c5111672d9_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十八条（节选）　推广农业技术应当根据农业和农村经济发展的需要，制定农业技术推广项目。
根据实际情况办理
-/
def check_103868b70616_18 : Rule := ⟨"推广农业技术", .circumstance, "根据农业和农村经济发展的需要", "制定农业技术推广项目"⟩
theorem rule_103868b70616_18 (e : Evidence) :
    review check_103868b70616_18 e = .missing ↔ gap check_103868b70616_18 e :=
  gap_iff check_103868b70616_18 e
example : tests check_103868b70616_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十七条（节选）　区县（自治县）和乡、镇人民政府应当按照国家和市的规定，做好乡、镇农业技术推广机构的定员工作。
依明示要求办理
-/
def check_103868b70616_27 : Rule := ⟨"区县（自治县）和乡、镇人民政府", .instruction, "按照国家和市的规定", "做好乡、镇农业技术推广机构的定员工作"⟩
theorem rule_103868b70616_27 (e : Evidence) :
    review check_103868b70616_27 e = .missing ↔ gap check_103868b70616_27 e :=
  gap_iff check_103868b70616_27 e
example : tests check_103868b70616_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第九条（节选）　以家庭承包方式承包土地的，发包方应当按照对土地承包经营权确权到户到地的原则，确定承包地面积和四至边界。
依明示要求办理
-/
def check_209bd84f4ce5_9 : Rule := ⟨"以家庭承包方式承包土地的，发包方", .instruction, "按照对土地承包经营权确权到户到地的原则", "确定承包地面积和四至边界"⟩
theorem rule_209bd84f4ce5_9 (e : Evidence) :
    review check_209bd84f4ce5_9 e = .missing ↔ gap check_209bd84f4ce5_9 e :=
  gap_iff check_209bd84f4ce5_9 e
example : tests check_209bd84f4ce5_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十七条（节选）　农民专业合作社联合社应当按照法律、法规和章程的规定，开展生产经营服务活动，
依明示要求办理
-/
def check_e7d876fb22de_17 : Rule := ⟨"农民专业合作社联合社", .instruction, "按照法律、法规和章程的规定", "开展生产经营服务活动"⟩
theorem rule_e7d876fb22de_17 (e : Evidence) :
    review check_e7d876fb22de_17 e = .missing ↔ gap check_e7d876fb22de_17 e :=
  gap_iff check_e7d876fb22de_17 e
example : tests check_e7d876fb22de_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第九条（节选）　工会、共产主义青年团、残疾人联合会，依法设立的未成年人保护组织、老年人组织，企业事业单位等应当依照有关法律法规规定，协助开展反家庭暴力工作。
依明示要求办理
-/
def check_dc0456dfb0b0_9 : Rule := ⟨"工会、共产主义青年团、残疾人联合会，依法设立的未成年人保护组织、老年人组织，企业事业单位等", .instruction, "依照有关法律法规规定", "协助开展反家庭暴力工作"⟩
theorem rule_dc0456dfb0b0_9 (e : Evidence) :
    review check_dc0456dfb0b0_9 e = .missing ↔ gap check_dc0456dfb0b0_9 e :=
  gap_iff check_dc0456dfb0b0_9 e
example : tests check_dc0456dfb0b0_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第十一条（节选）　教育、公安、民政、司法行政、卫生健康等部门，人民法院、人民检察院、有关人民团体等应当按照各自职责，负责反家庭暴力信息数据的采集、统计监测和分析研判工作，
依明示要求办理
-/
def check_dc0456dfb0b0_11 : Rule := ⟨"教育、公安、民政、司法行政、卫生健康等部门，人民法院、人民检察院、有关人民团体等", .instruction, "按照各自职责", "负责反家庭暴力信息数据的采集、统计监测和分析研判工作"⟩
theorem rule_dc0456dfb0b0_11 (e : Evidence) :
    review check_dc0456dfb0b0_11 e = .missing ↔ gap check_dc0456dfb0b0_11 e :=
  gap_iff check_dc0456dfb0b0_11 e
example : tests check_dc0456dfb0b0_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十一条（节选）　人大常委会备案审查工作机构应当结合工作实际，推进备案审查信息平台的运用，
结合特定情况办理
-/
def check_5da8a2c44507_41 : Rule := ⟨"人大常委会备案审查工作机构", .consider, "结合工作实际", "推进备案审查信息平台的运用"⟩
theorem rule_5da8a2c44507_41 (e : Evidence) :
    review check_5da8a2c44507_41 e = .missing ↔ gap check_5da8a2c44507_41 e :=
  gap_iff check_5da8a2c44507_41 e
example : tests check_5da8a2c44507_41 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二条（节选）　赔偿义务机关应当依照国家赔偿法及本办法的规定，及时履行赔偿义务。
依明示要求办理
-/
def check_c9128369c006_2 : Rule := ⟨"赔偿义务机关", .instruction, "依照国家赔偿法及本办法的规定", "及时履行赔偿义务"⟩
theorem rule_c9128369c006_2 (e : Evidence) :
    review check_c9128369c006_2 e = .missing ↔ gap check_c9128369c006_2 e :=
  gap_iff check_c9128369c006_2 e
example : tests check_c9128369c006_2 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第五条（节选）　市人民政府应当根据经济社会发展、产业结构、就业需求、人口变化等实际情况，开展职业学校整合优化工作，
根据实际情况办理
-/
def check_7886f47ea6fe_5 : Rule := ⟨"市人民政府", .circumstance, "根据经济社会发展、产业结构、就业需求、人口变化等实际情况", "开展职业学校整合优化工作"⟩
theorem rule_7886f47ea6fe_5 (e : Evidence) :
    review check_7886f47ea6fe_5 e = .missing ↔ gap check_7886f47ea6fe_5 e :=
  gap_iff check_7886f47ea6fe_5 e
example : tests check_7886f47ea6fe_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十二条（节选）　原有城市排水设施应当按照城市排水规划要求，逐步进行雨污分流改造。
依明示要求办理
-/
def check_c13323a40263_42 : Rule := ⟨"原有城市排水设施", .instruction, "按照城市排水规划要求", "逐步进行雨污分流改造"⟩
theorem rule_c13323a40263_42 (e : Evidence) :
    review check_c13323a40263_42 e = .missing ↔ gap check_c13323a40263_42 e :=
  gap_iff check_c13323a40263_42 e
example : tests check_c13323a40263_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第九条（节选）　市、区县（自治县）人民政府应当根据国民经济和社会发展规划、国土空间规划以及相关专项规划的需要，开展开发区整合优化工作，
根据实际情况办理
-/
def check_319d75fe0530_9 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据国民经济和社会发展规划、国土空间规划以及相关专项规划的需要", "开展开发区整合优化工作"⟩
theorem rule_319d75fe0530_9 (e : Evidence) :
    review check_319d75fe0530_9 e = .missing ↔ gap check_319d75fe0530_9 e :=
  gap_iff check_319d75fe0530_9 e
example : tests check_319d75fe0530_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十八条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当根据国土空间规划，开展开发区内的道路、能源、信息、供排水、治污、消防等基础设施和学校、医院、公园等公共服务设施建设。
依明示要求办理
-/
def check_319d75fe0530_28 : Rule := ⟨"市、区县（自治县）人民政府以及开发区管理机构", .instruction, "根据国土空间规划", "开展开发区内的道路、能源、信息、供排水、治污、消防等基础设施和学校、医院、公园等公共服务设施建设"⟩
theorem rule_319d75fe0530_28 (e : Evidence) :
    review check_319d75fe0530_28 e = .missing ↔ gap check_319d75fe0530_28 e :=
  gap_iff check_319d75fe0530_28 e
example : tests check_319d75fe0530_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第八条（节选）　各级计划、财政、工商、税务、金融等部门，应当按照各自的职责，协同做好技术市场管理工作，
依明示要求办理
-/
def check_a3e27370ee86_8 : Rule := ⟨"各级计划、财政、工商、税务、金融等部门，", .instruction, "按照各自的职责", "协同做好技术市场管理工作"⟩
theorem rule_a3e27370ee86_8 (e : Evidence) :
    review check_a3e27370ee86_8 e = .missing ↔ gap check_a3e27370ee86_8 e :=
  gap_iff check_a3e27370ee86_8 e
example : tests check_a3e27370ee86_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十五条（节选）　新闻出版、文学艺术、广播影视等部门应当根据法律、法规和民族政策，做好民族宣传工作。
依明示要求办理
-/
def check_e64bb3ae9cd4_25 : Rule := ⟨"新闻出版、文学艺术、广播影视等部门", .instruction, "根据法律、法规和民族政策", "做好民族宣传工作"⟩
theorem rule_e64bb3ae9cd4_25 (e : Evidence) :
    review check_e64bb3ae9cd4_25 e = .missing ↔ gap check_e64bb3ae9cd4_25 e :=
  gap_iff check_e64bb3ae9cd4_25 e
example : tests check_e64bb3ae9cd4_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第七条（节选）　市、区县（自治县）人民政府及有关部门应当按照新时代西部大开发、长江经济带发展、成渝地区双城经济圈建设等国家战略要求，加强数字经济发展区域合作，
依明示要求办理
-/
def check_99ba332f51f2_7 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", .instruction, "按照新时代西部大开发、长江经济带发展、成渝地区双城经济圈建设等国家战略要求", "加强数字经济发展区域合作"⟩
theorem rule_99ba332f51f2_7 (e : Evidence) :
    review check_99ba332f51f2_7 e = .missing ↔ gap check_99ba332f51f2_7 e :=
  gap_iff check_99ba332f51f2_7 e
example : tests check_99ba332f51f2_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十五条（节选）　市、区县（自治县）人民政府及有关部门应当结合本地实际，统筹规划数字产业空间布局、功能定位和发展方向，
结合特定情况办理
-/
def check_99ba332f51f2_15 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", .consider, "结合本地实际", "统筹规划数字产业空间布局、功能定位和发展方向"⟩
theorem rule_99ba332f51f2_15 (e : Evidence) :
    review check_99ba332f51f2_15 e = .missing ↔ gap check_99ba332f51f2_15 e :=
  gap_iff check_99ba332f51f2_15 e
example : tests check_99ba332f51f2_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十五条（节选）　行业主管部门应当按照本行业、本领域的数据分类分级标准规范，指导数据处理者开展数据分类分级工作，
依明示要求办理
-/
def check_6bd4072b5580_15 : Rule := ⟨"行业主管部门", .instruction, "按照本行业、本领域的数据分类分级标准规范", "指导数据处理者开展数据分类分级工作"⟩
theorem rule_6bd4072b5580_15 (e : Evidence) :
    review check_6bd4072b5580_15 e = .missing ↔ gap check_6bd4072b5580_15 e :=
  gap_iff check_6bd4072b5580_15 e
example : tests check_6bd4072b5580_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十八条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_5d1e7e210deb_48 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_5d1e7e210deb_48 (e : Evidence) :
    review check_5d1e7e210deb_48 e = .missing ↔ gap check_5d1e7e210deb_48 e :=
  gap_iff check_5d1e7e210deb_48 e
example : tests check_5d1e7e210deb_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十七条（节选）　旅游经营者应当按照国家和本市有关规定，设置无障碍设施、标志，
依明示要求办理
-/
def check_f9de6045d20c_47 : Rule := ⟨"旅游经营者", .instruction, "按照国家和本市有关规定", "设置无障碍设施、标志"⟩
theorem rule_f9de6045d20c_47 (e : Evidence) :
    review check_f9de6045d20c_47 e = .missing ↔ gap check_f9de6045d20c_47 e :=
  gap_iff check_f9de6045d20c_47 e
example : tests check_f9de6045d20c_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十九条（节选）　智能网联汽车基础设施所有人、管理人应当按照有关技术规范，及时开展维护保养和升级改造，
依明示要求办理
-/
def check_9b47cd5a9146_19 : Rule := ⟨"智能网联汽车基础设施所有人、管理人", .instruction, "按照有关技术规范", "及时开展维护保养和升级改造"⟩
theorem rule_9b47cd5a9146_19 (e : Evidence) :
    review check_9b47cd5a9146_19 e = .missing ↔ gap check_9b47cd5a9146_19 e :=
  gap_iff check_9b47cd5a9146_19 e
example : tests check_9b47cd5a9146_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十条（节选）　市、区县（自治县）人民政府应当按照安全优先、循序渐进、创新驱动的原则，有序推进智能网联汽车全域、多场景应用，
依明示要求办理
-/
def check_9b47cd5a9146_20 : Rule := ⟨"市、区县（自治县）人民政府", .instruction, "按照安全优先、循序渐进、创新驱动的原则", "有序推进智能网联汽车全域、多场景应用"⟩
theorem rule_9b47cd5a9146_20 (e : Evidence) :
    review check_9b47cd5a9146_20 e = .missing ↔ gap check_9b47cd5a9146_20 e :=
  gap_iff check_9b47cd5a9146_20 e
example : tests check_9b47cd5a9146_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第七条（节选）　文化、教育、工商、公安、通信、食品药品、价格等主管部门、文化执法机构以及人民法院、人民检察院等司法机关应当按照各自职责分工，建立信息共享、联合执法、责任倒查等工作机制，
依明示要求办理
-/
def check_3319b6f498f7_7 : Rule := ⟨"文化、教育、工商、公安、通信、食品药品、价格等主管部门、文化执法机构以及人民法院、人民检察院等司法机关", .instruction, "按照各自职责分工", "建立信息共享、联合执法、责任倒查等工作机制"⟩
theorem rule_3319b6f498f7_7 (e : Evidence) :
    review check_3319b6f498f7_7 e = .missing ↔ gap check_3319b6f498f7_7 e :=
  gap_iff check_3319b6f498f7_7 e
example : tests check_3319b6f498f7_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十三条（节选）　机关、群团组织、国有企业事业单位应当按照有关规定，明确本单位归档范围和档案保管期限，
依明示要求办理
-/
def check_c2fc4ef72123_13 : Rule := ⟨"机关、群团组织、国有企业事业单位", .instruction, "按照有关规定", "明确本单位归档范围和档案保管期限"⟩
theorem rule_c2fc4ef72123_13 (e : Evidence) :
    review check_c2fc4ef72123_13 e = .missing ↔ gap check_c2fc4ef72123_13 e :=
  gap_iff check_c2fc4ef72123_13 e
example : tests check_c2fc4ef72123_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十九条（节选）　普通教育机构应当根据实际需要，配备具有特殊教育知识和技能的教师，
根据实际情况办理
-/
def check_f2bf49c1e2d0_19 : Rule := ⟨"普通教育机构", .circumstance, "根据实际需要", "配备具有特殊教育知识和技能的教师"⟩
theorem rule_f2bf49c1e2d0_19 (e : Evidence) :
    review check_f2bf49c1e2d0_19 e = .missing ↔ gap check_f2bf49c1e2d0_19 e :=
  gap_iff check_f2bf49c1e2d0_19 e
example : tests check_f2bf49c1e2d0_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十八条（节选）　传播气象信息获得收益的媒体，应当按照国家或市有关部门的规定，提取部分收益专项用于气象事业发展。
依明示要求办理
-/
def check_bedca01ab4e9_18 : Rule := ⟨"传播气象信息获得收益的媒体，", .instruction, "按照国家或市有关部门的规定", "提取部分收益专项用于气象事业发展"⟩
theorem rule_bedca01ab4e9_18 (e : Evidence) :
    review check_bedca01ab4e9_18 e = .missing ↔ gap check_bedca01ab4e9_18 e :=
  gap_iff check_bedca01ab4e9_18 e
example : tests check_bedca01ab4e9_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十一条（节选）　市、区县（自治县）人民政府及有关部门应当根据本地气象灾害发生情况和气象灾害防御规划，加强气象灾害预防、监测、预报、预警、信息发布与传播等气象灾害防御基础设施和信息系统的建设，
依明示要求办理
-/
def check_655ed2704514_11 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", .instruction, "根据本地气象灾害发生情况和气象灾害防御规划", "加强气象灾害预防、监测、预报、预警、信息发布与传播等气象灾害防御基础设施和信息系统的建设"⟩
theorem rule_655ed2704514_11 (e : Evidence) :
    review check_655ed2704514_11 e = .missing ↔ gap check_655ed2704514_11 e :=
  gap_iff check_655ed2704514_11 e
example : tests check_655ed2704514_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十五条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，建设综合利用和无害化处理设施；
根据实际情况办理
-/
def check_a2ce1adef102_45 : Rule := ⟨"畜禽养殖场", .circumstance, "根据养殖规模和污染防治需要", "建设综合利用和无害化处理设施"⟩
theorem rule_a2ce1adef102_45 (e : Evidence) :
    review check_a2ce1adef102_45 e = .missing ↔ gap check_a2ce1adef102_45 e :=
  gap_iff check_a2ce1adef102_45 e
example : tests check_a2ce1adef102_45 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十六条（节选）　养殖专业户应当根据养殖污染防治要求，实行雨水、污水分流，
依明示要求办理
-/
def check_a2ce1adef102_46 : Rule := ⟨"养殖专业户", .instruction, "根据养殖污染防治要求", "实行雨水、污水分流"⟩
theorem rule_a2ce1adef102_46 (e : Evidence) :
    review check_a2ce1adef102_46 e = .missing ↔ gap check_a2ce1adef102_46 e :=
  gap_iff check_a2ce1adef102_46 e
example : tests check_a2ce1adef102_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十五条（节选）　市、区县（自治县）水行政主管部门应当根据流域规划和水中长期供求规划，编制水量分配方案和旱情等紧急情况下的水量调度预案，
依明示要求办理
-/
def check_53a67d8c3adb_25 : Rule := ⟨"市、区县（自治县）水行政主管部门", .instruction, "根据流域规划和水中长期供求规划", "编制水量分配方案和旱情等紧急情况下的水量调度预案"⟩
theorem rule_53a67d8c3adb_25 (e : Evidence) :
    review check_53a67d8c3adb_25 e = .missing ↔ gap check_53a67d8c3adb_25 e :=
  gap_iff check_53a67d8c3adb_25 e
example : tests check_53a67d8c3adb_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第二十一条（节选）　申请新增客运船舶、危险品船运力，根据运力供求情况需要对数量进行限制的，交通运输主管部门应当依据经营者的经营规模、管理水平、安全记录、诚信经营记录等情况，公开竞争，
根据实际情况办理
-/
def check_fe14586dbbc0_21 : Rule := ⟨"申请新增客运船舶、危险品船运力，根据运力供求情况需要对数量进行限制的，交通运输主管部门", .circumstance, "依据经营者的经营规模、管理水平、安全记录、诚信经营记录等情况", "公开竞争"⟩
theorem rule_fe14586dbbc0_21 (e : Evidence) :
    review check_fe14586dbbc0_21 e = .missing ↔ gap check_fe14586dbbc0_21 e :=
  gap_iff check_fe14586dbbc0_21 e
example : tests check_fe14586dbbc0_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十条（节选）　按照河长办公室统筹分工确定的河长制责任单位应当根据经济社会发展需要，坚持问题导向、因地制宜、科学合理的原则，
根据实际情况办理
-/
def check_f39c581669da_20 : Rule := ⟨"按照河长办公室统筹分工确定的河长制责任单位", .circumstance, "根据经济社会发展需要", "坚持问题导向、因地制宜、科学合理的原则"⟩
theorem rule_f39c581669da_20 (e : Evidence) :
    review check_f39c581669da_20 e = .missing ↔ gap check_f39c581669da_20 e :=
  gap_iff check_f39c581669da_20 e
example : tests check_f39c581669da_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十二条（节选）　市、区县（自治县）河长办公室应当根据工作需要，组织召开河长制责任单位联席会议，
根据实际情况办理
-/
def check_f39c581669da_22 : Rule := ⟨"市、区县（自治县）河长办公室", .circumstance, "根据工作需要", "组织召开河长制责任单位联席会议"⟩
theorem rule_f39c581669da_22 (e : Evidence) :
    review check_f39c581669da_22 e = .missing ↔ gap check_f39c581669da_22 e :=
  gap_iff check_f39c581669da_22 e
example : tests check_f39c581669da_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十五条（节选）　市、区县（自治县）人民政府及相关部门应当根据本地实际，加强对住宅小区内开展民宿等住宿服务活动的管理和监督。
根据实际情况办理
-/
def check_53b44a05d5c7_75 : Rule := ⟨"市、区县（自治县）人民政府及相关部门", .circumstance, "根据本地实际", "加强对住宅小区内开展民宿等住宿服务活动的管理和监督"⟩
theorem rule_53b44a05d5c7_75 (e : Evidence) :
    review check_53b44a05d5c7_75 e = .missing ↔ gap check_53b44a05d5c7_75 e :=
  gap_iff check_53b44a05d5c7_75 e
example : tests check_53b44a05d5c7_75 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第七条（节选）　在全国生态日、全国低碳日、全国节能宣传周等主题活动期间，有关国家机关、企业事业单位、群团组织和其他社会组织应当按照国家和本市有关规定，开展生态文明宣传教育活动，
依明示要求办理
-/
def check_37dd5b3ab33a_7 : Rule := ⟨"在全国生态日、全国低碳日、全国节能宣传周等主题活动期间，有关国家机关、企业事业单位、群团组织和其他社会组织", .instruction, "按照国家和本市有关规定", "开展生态文明宣传教育活动"⟩
theorem rule_37dd5b3ab33a_7 (e : Evidence) :
    review check_37dd5b3ab33a_7 e = .missing ↔ gap check_37dd5b3ab33a_7 e :=
  gap_iff check_37dd5b3ab33a_7 e
example : tests check_37dd5b3ab33a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第三十条（节选）　市、区县（自治县）人民政府应当按照国家和本市有关规定，推动环境监测设施、城市污水处理设施、城市生活垃圾处理设施、危险废物和废弃电器电子产品处理设施等环境保护设施向公众开放。
依明示要求办理
-/
def check_37dd5b3ab33a_30 : Rule := ⟨"市、区县（自治县）人民政府", .instruction, "按照国家和本市有关规定", "推动环境监测设施、城市污水处理设施、城市生活垃圾处理设施、危险废物和废弃电器电子产品处理设施等环境保护设施向公众开放"⟩
theorem rule_37dd5b3ab33a_30 (e : Evidence) :
    review check_37dd5b3ab33a_30 e = .missing ↔ gap check_37dd5b3ab33a_30 e :=
  gap_iff check_37dd5b3ab33a_30 e
example : tests check_37dd5b3ab33a_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第五条（节选）　从事公用电信网、广播电视传输网建设的单位，应当根据本市行业规划要求，编制本单位电信发展规划（含传输网专题规划）并报市电信主管部门备案。
依明示要求办理
-/
def check_e02e0e62e5fa_5 : Rule := ⟨"从事公用电信网、广播电视传输网建设的单位，", .instruction, "根据本市行业规划要求", "编制本单位电信发展规划（含传输网专题规划）并报市电信主管部门备案"⟩
theorem rule_e02e0e62e5fa_5 (e : Evidence) :
    review check_e02e0e62e5fa_5 e = .missing ↔ gap check_e02e0e62e5fa_5 e :=
  gap_iff check_e02e0e62e5fa_5 e
example : tests check_e02e0e62e5fa_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十条（节选）　供电企业应当按照国家和本市有关规定，做好电动自行车充换电设施接电服务工作。
依明示要求办理
-/
def check_f728c9b64678_10 : Rule := ⟨"供电企业", .instruction, "按照国家和本市有关规定", "做好电动自行车充换电设施接电服务工作"⟩
theorem rule_f728c9b64678_10 (e : Evidence) :
    review check_f728c9b64678_10 e = .missing ↔ gap check_f728c9b64678_10 e :=
  gap_iff check_f728c9b64678_10 e
example : tests check_f728c9b64678_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三十九条（节选）　探矿权人、采矿权人应当按照国家和本市相关规定、技术规范，履行矿山地质环境保护与土地复垦义务。
依明示要求办理
-/
def check_6a8481b08d26_39 : Rule := ⟨"探矿权人、采矿权人", .instruction, "按照国家和本市相关规定、技术规范", "履行矿山地质环境保护与土地复垦义务"⟩
theorem rule_6a8481b08d26_39 (e : Evidence) :
    review check_6a8481b08d26_39 e = .missing ↔ gap check_6a8481b08d26_39 e :=
  gap_iff check_6a8481b08d26_39 e
example : tests check_6a8481b08d26_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十七条（节选）　市、区县（自治县）人民政府应当根据信用服务业务的不同特点，依法实施分类监管，
根据实际情况办理
-/
def check_380fb232551f_47 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据信用服务业务的不同特点", "依法实施分类监管"⟩
theorem rule_380fb232551f_47 (e : Evidence) :
    review check_380fb232551f_47 e = .missing ↔ gap check_380fb232551f_47 e :=
  gap_iff check_380fb232551f_47 e
example : tests check_380fb232551f_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十七条（节选）　工会、共青团、妇联等应当结合职工、青少年和妇女的特点，发挥自身优势，
结合特定情况办理
-/
def check_2d5068a3b091_17 : Rule := ⟨"工会、共青团、妇联等", .consider, "结合职工、青少年和妇女的特点", "发挥自身优势"⟩
theorem rule_2d5068a3b091_17 (e : Evidence) :
    review check_2d5068a3b091_17 e = .missing ↔ gap check_2d5068a3b091_17 e :=
  gap_iff check_2d5068a3b091_17 e
example : tests check_2d5068a3b091_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十一条（节选）　居民委员会、村民委员会、企业事业单位、社会组织应当结合实际情况，开展面向居民、村民、职工等的应急知识宣传普及活动。
结合特定情况办理
-/
def check_423c1931157d_11 : Rule := ⟨"居民委员会、村民委员会、企业事业单位、社会组织", .consider, "结合实际情况", "开展面向居民、村民、职工等的应急知识宣传普及活动"⟩
theorem rule_423c1931157d_11 (e : Evidence) :
    review check_423c1931157d_11 e = .missing ↔ gap check_423c1931157d_11 e :=
  gap_iff check_423c1931157d_11 e
example : tests check_423c1931157d_11 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当根据情况变化，及时调整危险源、危险区域的登记。
根据实际情况办理
-/
def check_423c1931157d_26 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据情况变化", "及时调整危险源、危险区域的登记"⟩
theorem rule_423c1931157d_26 (e : Evidence) :
    review check_423c1931157d_26 e = .missing ↔ gap check_423c1931157d_26 e :=
  gap_iff check_423c1931157d_26 e
example : tests check_423c1931157d_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十四条（节选）　市、区县（自治县）人民政府应当根据精神卫生工作需要，加大财政投入力度，
根据实际情况办理
-/
def check_a2c7177e9fd0_44 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据精神卫生工作需要", "加大财政投入力度"⟩
theorem rule_a2c7177e9fd0_44 (e : Evidence) :
    review check_a2c7177e9fd0_44 e = .missing ↔ gap check_a2c7177e9fd0_44 e :=
  gap_iff check_a2c7177e9fd0_44 e
example : tests check_a2c7177e9fd0_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第九条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当结合自身职能和实际，做好老年人权益保障工作。
结合特定情况办理
-/
def check_829fc067c267_9 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .consider, "结合自身职能和实际", "做好老年人权益保障工作"⟩
theorem rule_829fc067c267_9 (e : Evidence) :
    review check_829fc067c267_9 e = .missing ↔ gap check_829fc067c267_9 e :=
  gap_iff check_829fc067c267_9 e
example : tests check_829fc067c267_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十三条（节选）　商业银行应当按照国家有关规定，减免养老金异地取现手续费。
依明示要求办理
-/
def check_829fc067c267_53 : Rule := ⟨"商业银行", .instruction, "按照国家有关规定", "减免养老金异地取现手续费"⟩
theorem rule_829fc067c267_53 (e : Evidence) :
    review check_829fc067c267_53 e = .missing ↔ gap check_829fc067c267_53 e :=
  gap_iff check_829fc067c267_53 e
example : tests check_829fc067c267_53 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十二条（节选）　海关、教育、科技、公安等部门和单位应当按照规定，加强管理，
依明示要求办理
-/
def check_bf2be12d91e4_32 : Rule := ⟨"海关、教育、科技、公安等部门和单位", .instruction, "按照规定", "加强管理"⟩
theorem rule_bf2be12d91e4_32 (e : Evidence) :
    review check_bf2be12d91e4_32 e = .missing ↔ gap check_bf2be12d91e4_32 e :=
  gap_iff check_bf2be12d91e4_32 e
example : tests check_bf2be12d91e4_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第五条（节选）　市、区县（自治县）人民政府应当根据防汛抗旱的需要，设立防汛抗旱专项资金，
根据实际情况办理
-/
def check_fc6ab9ce9327_5 : Rule := ⟨"市、区县（自治县）人民政府", .circumstance, "根据防汛抗旱的需要", "设立防汛抗旱专项资金"⟩
theorem rule_fc6ab9ce9327_5 (e : Evidence) :
    review check_fc6ab9ce9327_5 e = .missing ↔ gap check_fc6ab9ce9327_5 e :=
  gap_iff check_fc6ab9ce9327_5 e
example : tests check_fc6ab9ce9327_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十八条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当根据兴利与除害相结合的原则，统筹兼顾防汛安全与抗旱用水需要，
依明示要求办理
-/
def check_fc6ab9ce9327_28 : Rule := ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构", .instruction, "根据兴利与除害相结合的原则", "统筹兼顾防汛安全与抗旱用水需要"⟩
theorem rule_fc6ab9ce9327_28 (e : Evidence) :
    review check_fc6ab9ce9327_28 e = .missing ↔ gap check_fc6ab9ce9327_28 e :=
  gap_iff check_fc6ab9ce9327_28 e
example : tests check_fc6ab9ce9327_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十三条（节选）　公安消防、国土资源、林业、卫生等行政主管部门应当根据法律、法规的规定，做好洪旱次生灾害的监测、预报和应急处置工作。
依明示要求办理
-/
def check_fc6ab9ce9327_33 : Rule := ⟨"公安消防、国土资源、林业、卫生等行政主管部门", .instruction, "根据法律、法规的规定", "做好洪旱次生灾害的监测、预报和应急处置工作"⟩
theorem rule_fc6ab9ce9327_33 (e : Evidence) :
    review check_fc6ab9ce9327_33 e = .missing ↔ gap check_fc6ab9ce9327_33 e :=
  gap_iff check_fc6ab9ce9327_33 e
example : tests check_fc6ab9ce9327_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十二条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当根据当地防汛抗旱的需要，加强防汛抗旱抢险救灾物资储备，
根据实际情况办理
-/
def check_fc6ab9ce9327_42 : Rule := ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构", .circumstance, "根据当地防汛抗旱的需要", "加强防汛抗旱抢险救灾物资储备"⟩
theorem rule_fc6ab9ce9327_42 (e : Evidence) :
    review check_fc6ab9ce9327_42 e = .missing ↔ gap check_fc6ab9ce9327_42 e :=
  gap_iff check_fc6ab9ce9327_42 e
example : tests check_fc6ab9ce9327_42 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十一条（节选）　大数据发展、人力社保、教育、科技、市场监管等部门和共青团组织应当按照数字重庆建设要求，统筹开发支持青年创业的数字化场景应用，
依明示要求办理
-/
def check_ea51b41c1ea1_11 : Rule := ⟨"大数据发展、人力社保、教育、科技、市场监管等部门和共青团组织", .instruction, "按照数字重庆建设要求", "统筹开发支持青年创业的数字化场景应用"⟩
theorem rule_ea51b41c1ea1_11 (e : Evidence) :
    review check_ea51b41c1ea1_11 e = .missing ↔ gap check_ea51b41c1ea1_11 e :=
  gap_iff check_ea51b41c1ea1_11 e
example : tests check_ea51b41c1ea1_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十四条（节选）　税务部门应当按照国家有关规定，落实创业投资税收优惠政策。
依明示要求办理
-/
def check_ea51b41c1ea1_14 : Rule := ⟨"税务部门", .instruction, "按照国家有关规定", "落实创业投资税收优惠政策"⟩
theorem rule_ea51b41c1ea1_14 (e : Evidence) :
    review check_ea51b41c1ea1_14 e = .missing ↔ gap check_ea51b41c1ea1_14 e :=
  gap_iff check_ea51b41c1ea1_14 e
example : tests check_ea51b41c1ea1_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十一条（节选）　公安、教育、民政、司法行政、人力资源和社会保障等有关部门，人民检察院、人民法院以及共产主义青年团、妇女联合会、残疾人联合会等人民团体，应当根据预防未成年人犯罪工作需要，加强未成年人司法社会工作专业人才、志愿者服务队伍建设，
根据实际情况办理
-/
def check_da9d7d22325c_51 : Rule := ⟨"公安、教育、民政、司法行政、人力资源和社会保障等有关部门，人民检察院、人民法院以及共产主义青年团、妇女联合会、残疾人联合会等人民团体，", .circumstance, "根据预防未成年人犯罪工作需要", "加强未成年人司法社会工作专业人才、志愿者服务队伍建设"⟩
theorem rule_da9d7d22325c_51 (e : Evidence) :
    review check_da9d7d22325c_51 e = .missing ↔ gap check_da9d7d22325c_51 e :=
  gap_iff check_da9d7d22325c_51 e
example : tests check_da9d7d22325c_51 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第四条（节选）　建委、市政、公用、电力、电讯、石油等部门，应当按照各自的职责分工，协助公路主管部门实施本部门职责范围内的有关管线工程。
依明示要求办理
-/
def check_6a3a61f06dc8_4 : Rule := ⟨"建委、市政、公用、电力、电讯、石油等部门，", .instruction, "按照各自的职责分工", "协助公路主管部门实施本部门职责范围内的有关管线工程"⟩
theorem rule_6a3a61f06dc8_4 (e : Evidence) :
    review check_6a3a61f06dc8_4 e = .missing ↔ gap check_6a3a61f06dc8_4 e :=
  gap_iff check_6a3a61f06dc8_4 e
example : tests check_6a3a61f06dc8_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
