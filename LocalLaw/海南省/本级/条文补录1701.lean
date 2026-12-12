import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第四条（节选）　省人民政府及市、县、自治县人民政府应当加强对海南国际旅游岛建设发展工作的领导，
加强工作
-/
def check_9227e2f3ffe9_4 : Rule := ⟨"省人民政府及市、县、自治县人民政府", .strengthen, "对海南国际旅游岛建设发展工作的领导"⟩
theorem rule_9227e2f3ffe9_4 (e : Evidence) :
    review check_9227e2f3ffe9_4 e = .missing ↔ gap check_9227e2f3ffe9_4 e :=
  gap_iff check_9227e2f3ffe9_4 e
example : tests check_9227e2f3ffe9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十四条（节选）　国家公园管理机构应当加强海南热带雨林生态系统保护与修复，
加强工作
-/
def check_498efbd5e64d_14 : Rule := ⟨"国家公园管理机构", .strengthen, "海南热带雨林生态系统保护与修复"⟩
theorem rule_498efbd5e64d_14 (e : Evidence) :
    review check_498efbd5e64d_14 e = .missing ↔ gap check_498efbd5e64d_14 e :=
  gap_iff check_498efbd5e64d_14 e
example : tests check_498efbd5e64d_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十三条（节选）　省和海南热带雨林国家公园所在地市、县、自治县人民政府应当加强海南热带雨林国家公园文化建设，
加强工作
-/
def check_498efbd5e64d_33 : Rule := ⟨"省和海南热带雨林国家公园所在地市、县、自治县人民政府", .strengthen, "海南热带雨林国家公园文化建设"⟩
theorem rule_498efbd5e64d_33 (e : Evidence) :
    review check_498efbd5e64d_33 e = .missing ↔ gap check_498efbd5e64d_33 e :=
  gap_iff check_498efbd5e64d_33 e
example : tests check_498efbd5e64d_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第七条（节选）　省和相关市、县、自治县人民政府应当加强东坡文化保护队伍建设，
加强工作
-/
def check_bdd693a2f082_7 : Rule := ⟨"省和相关市、县、自治县人民政府", .strengthen, "东坡文化保护队伍建设"⟩
theorem rule_bdd693a2f082_7 (e : Evidence) :
    review check_bdd693a2f082_7 e = .missing ↔ gap check_bdd693a2f082_7 e :=
  gap_iff check_bdd693a2f082_7 e
example : tests check_bdd693a2f082_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第二十五条（节选）　各级人民政府应当加强农村人居环境整治，
加强工作
-/
def check_06db1280a219_25 : Rule := ⟨"各级人民政府", .strengthen, "农村人居环境整治"⟩
theorem rule_06db1280a219_25 (e : Evidence) :
    review check_06db1280a219_25 e = .missing ↔ gap check_06db1280a219_25 e :=
  gap_iff check_06db1280a219_25 e
example : tests check_06db1280a219_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第三条（节选）　省、市、县、自治县人民代表大会常务委员会及其代表工作机构应当加强组织和协调工作，
加强工作
-/
def check_a51730f02f87_3 : Rule := ⟨"省、市、县、自治县人民代表大会常务委员会及其代表工作机构", .strengthen, "组织和协调工作"⟩
theorem rule_a51730f02f87_3 (e : Evidence) :
    review check_a51730f02f87_3 e = .missing ↔ gap check_a51730f02f87_3 e :=
  gap_iff check_a51730f02f87_3 e
example : tests check_a51730f02f87_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十一条（节选）　各级人民政府应当组织公安、交通运输、农业机械化等部门维护跨行政区域的农业机械作业秩序，
组织活动
-/
def check_3f7d5215997a_21 : Rule := ⟨"各级人民政府", .organize, "公安、交通运输、农业机械化等部门维护跨行政区域的农业机械作业秩序"⟩
theorem rule_3f7d5215997a_21 (e : Evidence) :
    review check_3f7d5215997a_21 e = .missing ↔ gap check_3f7d5215997a_21 e :=
  gap_iff check_3f7d5215997a_21 e
example : tests check_3f7d5215997a_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二十三条（节选）　县级以上人民政府农业农村、林业、市场监督管理、生态环境、商务、综合行政执法等部门与公安机关、人民检察院、人民法院应当加强农产品质量安全行政执法与刑事司法衔接，
加强工作
-/
def check_bd1d39290ad4_23 : Rule := ⟨"县级以上人民政府农业农村、林业、市场监督管理、生态环境、商务、综合行政执法等部门与公安机关、人民检察院、人民法院", .strengthen, "农产品质量安全行政执法与刑事司法衔接"⟩
theorem rule_bd1d39290ad4_23 (e : Evidence) :
    review check_bd1d39290ad4_23 e = .missing ↔ gap check_bd1d39290ad4_23 e :=
  gap_iff check_bd1d39290ad4_23 e
example : tests check_bd1d39290ad4_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第四十四条（节选）　县级以上人大常委会应当加强备案审查工作信息化建设。
加强工作
-/
def check_df5c3177541b_44 : Rule := ⟨"县级以上人大常委会", .strengthen, "备案审查工作信息化建设"⟩
theorem rule_df5c3177541b_44 (e : Evidence) :
    review check_df5c3177541b_44 e = .missing ↔ gap check_df5c3177541b_44 e :=
  gap_iff check_df5c3177541b_44 e
example : tests check_df5c3177541b_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第二十一条（节选）　失业保险经办机构应当加强失业保险金和其他费用发放的管理，
加强工作
-/
def check_5be887f8ce9a_21 : Rule := ⟨"失业保险经办机构", .strengthen, "失业保险金和其他费用发放的管理"⟩
theorem rule_5be887f8ce9a_21 (e : Evidence) :
    review check_5be887f8ce9a_21 e = .missing ↔ gap check_5be887f8ce9a_21 e :=
  gap_iff check_5be887f8ce9a_21 e
example : tests check_5be887f8ce9a_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十四条（节选）　县级以上人民政府农业、林业、土地等主管部门和乡（镇）人民政府应当加强对承包土地保护和合理利用的监督。
加强工作
-/
def check_12f4262db827_34 : Rule := ⟨"县级以上人民政府农业、林业、土地等主管部门和乡（镇）人民政府", .strengthen, "对承包土地保护和合理利用的监督"⟩
theorem rule_12f4262db827_34 (e : Evidence) :
    review check_12f4262db827_34 e = .missing ↔ gap check_12f4262db827_34 e :=
  gap_iff check_12f4262db827_34 e
example : tests check_12f4262db827_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十二条（节选）　财政部门应当加强对采购人、集中采购机构、社会代理机构、供应商和评审专家的监督检查，
加强工作
-/
def check_fcd4a79e07d1_32 : Rule := ⟨"财政部门", .strengthen, "对采购人、集中采购机构、社会代理机构、供应商和评审专家的监督检查"⟩
theorem rule_fcd4a79e07d1_32 (e : Evidence) :
    review check_fcd4a79e07d1_32 e = .missing ↔ gap check_fcd4a79e07d1_32 e :=
  gap_iff check_fcd4a79e07d1_32 e
example : tests check_fcd4a79e07d1_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第三十一条（节选）　省人民政府应当加强对市、县、自治县人民政府水土保持工作的监督和考核。
加强工作
-/
def check_1a0fea2e80a9_31 : Rule := ⟨"省人民政府", .strengthen, "对市、县、自治县人民政府水土保持工作的监督和考核"⟩
theorem rule_1a0fea2e80a9_31 (e : Evidence) :
    review check_1a0fea2e80a9_31 e = .missing ↔ gap check_1a0fea2e80a9_31 e :=
  gap_iff check_1a0fea2e80a9_31 e
example : tests check_1a0fea2e80a9_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第十六条（节选）　城市人民政府应当加强城市民族工作，
加强工作
-/
def check_3922394558f4_16 : Rule := ⟨"城市人民政府", .strengthen, "城市民族工作"⟩
theorem rule_3922394558f4_16 (e : Evidence) :
    review check_3922394558f4_16 e = .missing ↔ gap check_3922394558f4_16 e :=
  gap_iff check_3922394558f4_16 e
example : tests check_3922394558f4_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三十二条（节选）　网信部门、公安机关应当加强网络空间治理，
加强工作
-/
def check_d75aef215379_32 : Rule := ⟨"网信部门、公安机关", .strengthen, "网络空间治理"⟩
theorem rule_d75aef215379_32 (e : Evidence) :
    review check_d75aef215379_32 e = .missing ↔ gap check_d75aef215379_32 e :=
  gap_iff check_d75aef215379_32 e
example : tests check_d75aef215379_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十四条（节选）　省人民政府旅游主管部门和市、县、自治县人民政府应当加强旅游信息化建设，
加强工作
-/
def check_1b2cdf90fd3b_34 : Rule := ⟨"省人民政府旅游主管部门和市、县、自治县人民政府", .strengthen, "旅游信息化建设"⟩
theorem rule_1b2cdf90fd3b_34 (e : Evidence) :
    review check_1b2cdf90fd3b_34 e = .missing ↔ gap check_1b2cdf90fd3b_34 e :=
  gap_iff check_1b2cdf90fd3b_34 e
example : tests check_1b2cdf90fd3b_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第四条（节选）　县级以上人民政府及其有关部门应当加强未成年人社会支持体系建设，
加强工作
-/
def check_211c1696d7b9_4 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "未成年人社会支持体系建设"⟩
theorem rule_211c1696d7b9_4 (e : Evidence) :
    review check_211c1696d7b9_4 e = .missing ↔ gap check_211c1696d7b9_4 e :=
  gap_iff check_211c1696d7b9_4 e
example : tests check_211c1696d7b9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第七条（节选）　省人民政府和有关市、县、自治县人民政府应当加强松涛水库库区土地管理和移民后期扶持工作，
加强工作
-/
def check_112288aac7f6_7 : Rule := ⟨"省人民政府和有关市、县、自治县人民政府", .strengthen, "松涛水库库区土地管理和移民后期扶持工作"⟩
theorem rule_112288aac7f6_7 (e : Evidence) :
    review check_112288aac7f6_7 e = .missing ↔ gap check_112288aac7f6_7 e :=
  gap_iff check_112288aac7f6_7 e
example : tests check_112288aac7f6_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十二条（节选）　国家机关、社会团体、企业事业单位和其他组织应当加强建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档，
加强工作
-/
def check_68bc4ca3ed03_12 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .strengthen, "建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档"⟩
theorem rule_68bc4ca3ed03_12 (e : Evidence) :
    review check_68bc4ca3ed03_12 e = .missing ↔ gap check_68bc4ca3ed03_12 e :=
  gap_iff check_68bc4ca3ed03_12 e
example : tests check_68bc4ca3ed03_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十条（节选）　大雾多发区域的各级人民政府、有关部门和单位应当加强对机场、港口、高速公路、航道、海峡、铁路、渔场等重要场所和交通要道的大雾监测设施建设，
加强工作
-/
def check_8dff7c4621df_20 : Rule := ⟨"大雾多发区域的各级人民政府、有关部门和单位", .strengthen, "对机场、港口、高速公路、航道、海峡、铁路、渔场等重要场所和交通要道的大雾监测设施建设"⟩
theorem rule_8dff7c4621df_20 (e : Evidence) :
    review check_8dff7c4621df_20 e = .missing ↔ gap check_8dff7c4621df_20 e :=
  gap_iff check_8dff7c4621df_20 e
example : tests check_8dff7c4621df_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十四条（节选）　县级以上气象主管机构应当组织对国土空间规划、国家和本省重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证，
组织活动
-/
def check_8dff7c4621df_24 : Rule := ⟨"县级以上气象主管机构", .organize, "对国土空间规划、国家和本省重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_8dff7c4621df_24 (e : Evidence) :
    review check_8dff7c4621df_24 e = .missing ↔ gap check_8dff7c4621df_24 e :=
  gap_iff check_8dff7c4621df_24 e
example : tests check_8dff7c4621df_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十一条（节选）　省、市、县、自治县人民政府应当加强对永久基本农田内的水利、水土保持、防护林、道路等基础设施的建设，
加强工作
-/
def check_64607af8c7d6_21 : Rule := ⟨"省、市、县、自治县人民政府", .strengthen, "对永久基本农田内的水利、水土保持、防护林、道路等基础设施的建设"⟩
theorem rule_64607af8c7d6_21 (e : Evidence) :
    review check_64607af8c7d6_21 e = .missing ↔ gap check_64607af8c7d6_21 e :=
  gap_iff check_64607af8c7d6_21 e
example : tests check_64607af8c7d6_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十四条（节选）　公安、民政、人力资源和社会保障等部门应当加强对流动人口、失业人员、进城务工人员的法制宣传教育，
加强工作
-/
def check_5f1c1849c1ef_14 : Rule := ⟨"公安、民政、人力资源和社会保障等部门", .strengthen, "对流动人口、失业人员、进城务工人员的法制宣传教育"⟩
theorem rule_5f1c1849c1ef_14 (e : Evidence) :
    review check_5f1c1849c1ef_14 e = .missing ↔ gap check_5f1c1849c1ef_14 e :=
  gap_iff check_5f1c1849c1ef_14 e
example : tests check_5f1c1849c1ef_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第八条（节选）　红树林资源所在地市、县、自治县人民政府应当开展珍稀濒危红树植物调查、监测和评估，
开展活动
-/
def check_81c924884f23_8 : Rule := ⟨"红树林资源所在地市、县、自治县人民政府", .conduct, "珍稀濒危红树植物调查、监测和评估"⟩
theorem rule_81c924884f23_8 (e : Evidence) :
    review check_81c924884f23_8 e = .missing ↔ gap check_81c924884f23_8 e :=
  gap_iff check_81c924884f23_8 e
example : tests check_81c924884f23_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十六条（节选）　海事管理机构和县级以上人民政府交通运输、生态环境主管部门应当加强船舶污染动态监测，
加强工作
-/
def check_3ea86ae5dc84_26 : Rule := ⟨"海事管理机构和县级以上人民政府交通运输、生态环境主管部门", .strengthen, "船舶污染动态监测"⟩
theorem rule_3ea86ae5dc84_26 (e : Evidence) :
    review check_3ea86ae5dc84_26 e = .missing ↔ gap check_3ea86ae5dc84_26 e :=
  gap_iff check_3ea86ae5dc84_26 e
example : tests check_3ea86ae5dc84_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第四十三条（节选）　负有船舶污染防治监管职责的部门应当加强协调配合，
加强工作
-/
def check_3ea86ae5dc84_43 : Rule := ⟨"负有船舶污染防治监管职责的部门", .strengthen, "协调配合"⟩
theorem rule_3ea86ae5dc84_43 (e : Evidence) :
    review check_3ea86ae5dc84_43 e = .missing ↔ gap check_3ea86ae5dc84_43 e :=
  gap_iff check_3ea86ae5dc84_43 e
example : tests check_3ea86ae5dc84_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十一条（节选）　财政、发展和改革、审计、邮政管理等相关部门应当加强对资金使用情况的监督。
加强工作
-/
def check_54f7ec134c97_21 : Rule := ⟨"财政、发展和改革、审计、邮政管理等相关部门", .strengthen, "对资金使用情况的监督"⟩
theorem rule_54f7ec134c97_21 (e : Evidence) :
    review check_54f7ec134c97_21 e = .missing ↔ gap check_54f7ec134c97_21 e :=
  gap_iff check_54f7ec134c97_21 e
example : tests check_54f7ec134c97_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第六条（节选）　地震重点监视防御区的市、县、自治县人民政府地震工作主管部门应当加强地震、火山监测工作，
加强工作
-/
def check_eb04e487786f_6 : Rule := ⟨"地震重点监视防御区的市、县、自治县人民政府地震工作主管部门", .strengthen, "地震、火山监测工作"⟩
theorem rule_eb04e487786f_6 (e : Evidence) :
    review check_eb04e487786f_6 e = .missing ↔ gap check_eb04e487786f_6 e :=
  gap_iff check_eb04e487786f_6 e
example : tests check_eb04e487786f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十条（节选）　供水单位应当加强对饮用水水源取水口的水质监测工作，
加强工作
-/
def check_b5843ebd5bd0_30 : Rule := ⟨"供水单位", .strengthen, "对饮用水水源取水口的水质监测工作"⟩
theorem rule_b5843ebd5bd0_30 (e : Evidence) :
    review check_b5843ebd5bd0_30 e = .missing ↔ gap check_b5843ebd5bd0_30 e :=
  gap_iff check_b5843ebd5bd0_30 e
example : tests check_b5843ebd5bd0_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
