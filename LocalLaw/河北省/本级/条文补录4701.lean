import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十五条（节选）　省人民政府应当划定并向社会公布塞罕坝机械林场以及周边区域禁止旅游区，并实行全年封闭管理,禁止游客进入。
层级履行核对
-/
def check_53829ec33b70_45 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "划定并向社会公布塞罕坝机械林场以及周边区域禁止旅游区，并实行全年封闭管理,禁止游客进入"⟩
theorem rule_53829ec33b70_45 (e : Evidence) :
    review check_53829ec33b70_45 e = .differentLevel ↔
    (e check_53829ec33b70_45).area = .yes ∧ ∃ k, (e check_53829ec33b70_45).category = some k ∧
      k ∉ check_53829ec33b70_45.named := other_level_iff check_53829ec33b70_45 e
example : tests check_53829ec33b70_45 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第五条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利管理工作，其他有关部门在各自职责范围内，做好与专利相关的工作。
层级职责核对
-/
def check_d0d27f7af7c3_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "管理专利工作的部门"), false, .assignment, "本行政区域内的专利管理工作，其他有关部门在各自职责范围内，做好与专利相关的工作"⟩
theorem rule_d0d27f7af7c3_5 (e : Evidence) :
    review check_d0d27f7af7c3_5 e = .differentLevel ↔
    (e check_d0d27f7af7c3_5).area = .yes ∧ ∃ k, (e check_d0d27f7af7c3_5).category = some k ∧
      k ∉ check_d0d27f7af7c3_5.named := other_level_iff check_d0d27f7af7c3_5 e
example : tests check_d0d27f7af7c3_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当对本行政区域内的企业、研究开发机构、高等院校、中等职业学校等单位的专利工作进行指导，帮助其建立和完善专利管理制度；
层级履行核对
-/
def check_d0d27f7af7c3_38 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对本行政区域内的企业、研究开发机构、高等院校、中等职业学校等单位的专利工作进行指导，帮助其建立和完善专利管理制度"⟩
theorem rule_d0d27f7af7c3_38 (e : Evidence) :
    review check_d0d27f7af7c3_38 e = .differentLevel ↔
    (e check_d0d27f7af7c3_38).area = .yes ∧ ∃ k, (e check_d0d27f7af7c3_38).category = some k ∧
      k ∉ check_d0d27f7af7c3_38.named := other_level_iff check_d0d27f7af7c3_38 e
example : tests check_d0d27f7af7c3_38 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十八条（节选）　市、县人民政府应当科学评定建筑施工扬尘管理水平，实施差别化环境管控措施。
层级履行核对
-/
def check_3689c9359565_18 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "科学评定建筑施工扬尘管理水平，实施差别化环境管控措施"⟩
theorem rule_3689c9359565_18 (e : Evidence) :
    review check_3689c9359565_18 e = .differentLevel ↔
    (e check_3689c9359565_18).area = .yes ∧ ∃ k, (e check_3689c9359565_18).category = some k ∧
      k ∉ check_3689c9359565_18.named := other_level_iff check_3689c9359565_18 e
example : tests check_3689c9359565_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五条（节选）　省人民政府政务服务管理机构负责指导、协调全省行政审批制度改革工作，推进简政放权，建立健全促进行政审批标准化、规范化、便利化工作制度。
层级职责核对
-/
def check_cf896130120c_5 : Rule :=
  ⟨"省人民政府", [.province], (some "政务服务管理机构"), false, .assignment, "指导、协调全省行政审批制度改革工作，推进简政放权，建立健全促进行政审批标准化、规范化、便利化工作制度"⟩
theorem rule_cf896130120c_5 (e : Evidence) :
    review check_cf896130120c_5 e = .differentLevel ↔
    (e check_cf896130120c_5).area = .yes ∧ ∃ k, (e check_cf896130120c_5).category = some k ∧
      k ∉ check_cf896130120c_5.named := other_level_iff check_cf896130120c_5 e
example : tests check_cf896130120c_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第五条（节选）　县级以上人民政府负责管理、指导和协调本行政区域内的科技成果转化工作，将促进科技成果转化工作纳入国民经济和社会发展计划，加大财政资金支持力度，构建政府引导、企业主导、金融支撑的多元化投入机制和部门联动、多方协同的推进机制，形成以企业技术创新需求为导向、市场化交易平台为载体、专业化服务机构为支撑的科技成果转化格局。
层级职责核对
-/
def check_71bf86719977_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "管理、指导和协调本行政区域内的科技成果转化工作，将促进科技成果转化工作纳入国民经济和社会发展计划，加大财政资金支持力度，构建政府引导、企业主导、金融支撑的多元化投入机制和部门联动、多方协同的推进机制，形成以企业技术创新需求为导向、市场化交易平台为载体、专业化服务机构为支撑的科技成果转化格局"⟩
theorem rule_71bf86719977_5 (e : Evidence) :
    review check_71bf86719977_5 e = .differentLevel ↔
    (e check_71bf86719977_5).area = .yes ∧ ∃ k, (e check_71bf86719977_5).category = some k ∧
      k ∉ check_71bf86719977_5.named := other_level_iff check_71bf86719977_5 e
example : tests check_71bf86719977_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第二十九条（节选）　省、设区的市人民政府应当依法有序推进公共数据开放，编制公共数据开放目录，建立和完善公共数据开放平台，推动与民生紧密相关、社会迫切需要、商业增值潜力显著的公共数据向社会开放，并依法为社会提供服务。
层级履行核对
-/
def check_c9b994ca9f88_29 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "依法有序推进公共数据开放，编制公共数据开放目录，建立和完善公共数据开放平台，推动与民生紧密相关、社会迫切需要、商业增值潜力显著的公共数据向社会开放，并依法为社会提供服务"⟩
theorem rule_c9b994ca9f88_29 (e : Evidence) :
    review check_c9b994ca9f88_29 e = .differentLevel ↔
    (e check_c9b994ca9f88_29).area = .yes ∧ ∃ k, (e check_c9b994ca9f88_29).category = some k ∧
      k ∉ check_c9b994ca9f88_29.named := other_level_iff check_c9b994ca9f88_29 e
example : tests check_c9b994ca9f88_29 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十八条（节选）　乡、镇人民政府应当建立农村土地承包经营权流转情况登记册，及时准确记载农村土地承包经营权流转情况。
层级履行核对
-/
def check_178af47c225c_28 : Rule :=
  ⟨"乡、镇人民政府", [.township, .town], none, false, .duty, "建立农村土地承包经营权流转情况登记册，及时准确记载农村土地承包经营权流转情况"⟩
theorem rule_178af47c225c_28 (e : Evidence) :
    review check_178af47c225c_28 e = .differentLevel ↔
    (e check_178af47c225c_28).area = .yes ∧ ∃ k, (e check_178af47c225c_28).category = some k ∧
      k ∉ check_178af47c225c_28.named := other_level_iff check_178af47c225c_28 e
example : tests check_178af47c225c_28 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二十六条（节选）　县级以上人民政府人力资源和社会保障行政部门负责工资保证金制度的组织实施和监督管理，建立健全工资支付监控制度，加强对建筑、矿山、装备制造、餐饮服务等行业农民工工资支付情况的监控。
层级职责核对
-/
def check_452f45bcf5e9_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "人力资源和社会保障行政部门"), false, .assignment, "工资保证金制度的组织实施和监督管理，建立健全工资支付监控制度，加强对建筑、矿山、装备制造、餐饮服务等行业农民工工资支付情况的监控"⟩
theorem rule_452f45bcf5e9_26 (e : Evidence) :
    review check_452f45bcf5e9_26 e = .differentLevel ↔
    (e check_452f45bcf5e9_26).area = .yes ∧ ∃ k, (e check_452f45bcf5e9_26).category = some k ∧
      k ∉ check_452f45bcf5e9_26.named := other_level_iff check_452f45bcf5e9_26 e
example : tests check_452f45bcf5e9_26 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第四十七条（节选）　县级以上人民政府应当采取措施支持保险机构开展与动物疫病相关的保险业务，逐步扩大承保的动物疫病种类和范围；
层级履行核对
-/
def check_91cccdceef71_47 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "采取措施支持保险机构开展与动物疫病相关的保险业务，逐步扩大承保的动物疫病种类和范围"⟩
theorem rule_91cccdceef71_47 (e : Evidence) :
    review check_91cccdceef71_47 e = .differentLevel ↔
    (e check_91cccdceef71_47).area = .yes ∧ ∃ k, (e check_91cccdceef71_47).category = some k ∧
      k ∉ check_91cccdceef71_47.named := other_level_iff check_91cccdceef71_47 e
example : tests check_91cccdceef71_47 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第三十四条（节选）　县级以上人民政府环境卫生主管部门负责建筑垃圾污染环境防治工作，建立建筑垃圾全过程管理制度，规范建筑垃圾产生、收集、贮存、运输、利用、处置行为，推进综合利用，加强建筑垃圾处置设施、场所建设，保障处置安全，防止污染环境。
层级职责核对
-/
def check_9283ed4b6456_34 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "环境卫生主管部门"), false, .assignment, "建筑垃圾污染环境防治工作，建立建筑垃圾全过程管理制度，规范建筑垃圾产生、收集、贮存、运输、利用、处置行为，推进综合利用，加强建筑垃圾处置设施、场所建设，保障处置安全，防止污染环境"⟩
theorem rule_9283ed4b6456_34 (e : Evidence) :
    review check_9283ed4b6456_34 e = .differentLevel ↔
    (e check_9283ed4b6456_34).area = .yes ∧ ∃ k, (e check_9283ed4b6456_34).category = some k ∧
      k ∉ check_9283ed4b6456_34.named := other_level_iff check_9283ed4b6456_34 e
example : tests check_9283ed4b6456_34 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第十四条（节选）　县级以上人民政府应当根据上级主体功能区规划，按照资源环境承载能力、开发强度和发展潜力，统筹人口分布、经济布局、国土利用和城镇化格局，确定本行政区域内的优化开发、重点开发、限制开发和禁止开发区域。
层级履行核对
-/
def check_205d0eab00a0_14 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "根据上级主体功能区规划，按照资源环境承载能力、开发强度和发展潜力，统筹人口分布、经济布局、国土利用和城镇化格局，确定本行政区域内的优化开发、重点开发、限制开发和禁止开发区域"⟩
theorem rule_205d0eab00a0_14 (e : Evidence) :
    review check_205d0eab00a0_14 e = .differentLevel ↔
    (e check_205d0eab00a0_14).area = .yes ∧ ∃ k, (e check_205d0eab00a0_14).category = some k ∧
      k ∉ check_205d0eab00a0_14.named := other_level_iff check_205d0eab00a0_14 e
example : tests check_205d0eab00a0_14 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第三十四条（节选）　省人民政府应当将研究处理情况由其办事机构送交省人民代表大会财政经济委员会征求意见后，向省人民代表大会常务委员会提出书面报告。
层级履行核对
-/
def check_d0deee9a156b_34 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "将研究处理情况由其办事机构送交省人民代表大会财政经济委员会征求意见后，向省人民代表大会常务委员会提出书面报告"⟩
theorem rule_d0deee9a156b_34 (e : Evidence) :
    review check_d0deee9a156b_34 e = .differentLevel ↔
    (e check_d0deee9a156b_34).area = .yes ∧ ∃ k, (e check_d0deee9a156b_34).category = some k ∧
      k ∉ check_d0deee9a156b_34.named := other_level_iff check_d0deee9a156b_34 e
example : tests check_d0deee9a156b_34 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第六十二条（节选）　省人民政府生态环境主管部门可以会同有关设区的市人民政府，制定重点区域大气污染联合防治行动计划实施方案，明确协同控制目标，提出重点防治任务和措施，促进区域大气环境质量改善。
层级权限核对
-/
def check_72943cdb3206_62 : Rule :=
  ⟨"省人民政府", [.province], (some "生态环境主管部门"), false, .power, "会同有关设区的市人民政府，制定重点区域大气污染联合防治行动计划实施方案，明确协同控制目标，提出重点防治任务和措施，促进区域大气环境质量改善"⟩
theorem rule_72943cdb3206_62 (e : Evidence) :
    review check_72943cdb3206_62 e = .differentLevel ↔
    (e check_72943cdb3206_62).area = .yes ∧ ∃ k, (e check_72943cdb3206_62).category = some k ∧
      k ∉ check_72943cdb3206_62.named := other_level_iff check_72943cdb3206_62 e
example : tests check_72943cdb3206_62 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五条（节选）　县级以上人民政府应当保障公办学校安全工作所必需的经费；
层级履行核对
-/
def check_e731cc5329d4_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "保障公办学校安全工作所必需的经费"⟩
theorem rule_e731cc5329d4_5 (e : Evidence) :
    review check_e731cc5329d4_5 e = .differentLevel ↔
    (e check_e731cc5329d4_5).area = .yes ∧ ∃ k, (e check_e731cc5329d4_5).category = some k ∧
      k ∉ check_e731cc5329d4_5.named := other_level_iff check_e731cc5329d4_5 e
example : tests check_e731cc5329d4_5 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六十五条（节选）　省、设区的市人民政府有关部门应当为符合条件的残疾人办理驾驶机动车证照提供便利，完善有关服务。
层级履行核对
-/
def check_cfdf99c13294_65 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "有关部门"), false, .duty, "为符合条件的残疾人办理驾驶机动车证照提供便利，完善有关服务"⟩
theorem rule_cfdf99c13294_65 (e : Evidence) :
    review check_cfdf99c13294_65 e = .differentLevel ↔
    (e check_cfdf99c13294_65).area = .yes ∧ ∃ k, (e check_cfdf99c13294_65).category = some k ∧
      k ∉ check_cfdf99c13294_65.named := other_level_iff check_cfdf99c13294_65 e
example : tests check_cfdf99c13294_65 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第十七条（节选）　县级人民政府应当完善农村生活污水收集、处理设施建设，采取集中处理与分散治理相结合等方式，消除散乱排放，有效管控农村污水。
层级履行核对
-/
def check_35e914854612_17 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "完善农村生活污水收集、处理设施建设，采取集中处理与分散治理相结合等方式，消除散乱排放，有效管控农村污水"⟩
theorem rule_35e914854612_17 (e : Evidence) :
    review check_35e914854612_17 e = .differentLevel ↔
    (e check_35e914854612_17).area = .yes ∧ ∃ k, (e check_35e914854612_17).category = some k ∧
      k ∉ check_35e914854612_17.named := other_level_iff check_35e914854612_17 e
example : tests check_35e914854612_17 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十条（节选）　县级以上人民政府渔业行政主管部门可以向在海上或者内陆水域从事捕捞生产或者捕捞增殖的渔业资源品种受益的单位和个人，征收渔业资源增殖保护费，专门用于增殖和保护渔业资源。
层级权限核对
-/
def check_02a90266dee8_40 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "渔业行政主管部门"), false, .power, "向在海上或者内陆水域从事捕捞生产或者捕捞增殖的渔业资源品种受益的单位和个人，征收渔业资源增殖保护费，专门用于增殖和保护渔业资源"⟩
theorem rule_02a90266dee8_40 (e : Evidence) :
    review check_02a90266dee8_40 e = .differentLevel ↔
    (e check_02a90266dee8_40).area = .yes ∧ ∃ k, (e check_02a90266dee8_40).category = some k ∧
      k ∉ check_02a90266dee8_40.named := other_level_iff check_02a90266dee8_40 e
example : tests check_02a90266dee8_40 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第五十六条（节选）　省、设区的市人民政府应当将现代商贸物流发展促进情况纳入国民经济和社会发展规划评估报告，依照程序向本级人民代表大会或者人民代表大会常务委员会报告。
层级履行核对
-/
def check_6271251644c5_56 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "将现代商贸物流发展促进情况纳入国民经济和社会发展规划评估报告，依照程序向本级人民代表大会或者人民代表大会常务委员会报告"⟩
theorem rule_6271251644c5_56 (e : Evidence) :
    review check_6271251644c5_56 e = .differentLevel ↔
    (e check_6271251644c5_56).area = .yes ∧ ∃ k, (e check_6271251644c5_56).category = some k ∧
      k ∉ check_6271251644c5_56.named := other_level_iff check_6271251644c5_56 e
example : tests check_6271251644c5_56 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第二十六条（节选）　省人民政府应当以共建共享、受益者补偿和损害者赔偿为原则，建立健全市场化、多元化生态保护补偿制度，鼓励、指导受益地区和生态保护地区、流域下游与上游人民政府通过协商或者按照市场规则，采取资金补偿、对口协作、产业转移、人才培训、共建园区等方式建立横向补偿关系，改善重要生态功能区、重要水源地、重要湿地和自然保护地等重点区域的生态环境质量。
层级履行核对
-/
def check_11bc839b1335_26 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "以共建共享、受益者补偿和损害者赔偿为原则，建立健全市场化、多元化生态保护补偿制度，鼓励、指导受益地区和生态保护地区、流域下游与上游人民政府通过协商或者按照市场规则，采取资金补偿、对口协作、产业转移、人才培训、共建园区等方式建立横向补偿关系，改善重要生态功能区、重要水源地、重要湿地和自然保护地等重点区域的生态环境质量"⟩
theorem rule_11bc839b1335_26 (e : Evidence) :
    review check_11bc839b1335_26 e = .differentLevel ↔
    (e check_11bc839b1335_26).area = .yes ∧ ∃ k, (e check_11bc839b1335_26).category = some k ∧
      k ∉ check_11bc839b1335_26.named := other_level_iff check_11bc839b1335_26 e
example : tests check_11bc839b1335_26 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第十二条（节选）　县级以上人民政府发展改革行政主管部门负责拟订高技术产业、战略性新兴产业、产业技术进步的发展战略、规划和重大政策措施，推动创新能力建设和高新技术产业化，组织实施重大产业化示范工程、重大科技基础设施建设。
层级职责核对
-/
def check_cbd3cffa2f55_12 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "发展改革行政主管部门"), false, .assignment, "拟订高技术产业、战略性新兴产业、产业技术进步的发展战略、规划和重大政策措施，推动创新能力建设和高新技术产业化，组织实施重大产业化示范工程、重大科技基础设施建设"⟩
theorem rule_cbd3cffa2f55_12 (e : Evidence) :
    review check_cbd3cffa2f55_12 e = .differentLevel ↔
    (e check_cbd3cffa2f55_12).area = .yes ∧ ∃ k, (e check_cbd3cffa2f55_12).category = some k ∧
      k ∉ check_cbd3cffa2f55_12.named := other_level_iff check_cbd3cffa2f55_12 e
example : tests check_cbd3cffa2f55_12 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第十四条（节选）　县级以上人民政府工业和信息化行政主管部门负责指导行业技术创新和技术进步，以先进适用技术改造提升传统产业，推进实施有关科技重大专项，推进相关科研成果产业化。
层级职责核对
-/
def check_cbd3cffa2f55_14 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "工业和信息化行政主管部门"), false, .assignment, "指导行业技术创新和技术进步，以先进适用技术改造提升传统产业，推进实施有关科技重大专项，推进相关科研成果产业化"⟩
theorem rule_cbd3cffa2f55_14 (e : Evidence) :
    review check_cbd3cffa2f55_14 e = .differentLevel ↔
    (e check_cbd3cffa2f55_14).area = .yes ∧ ∃ k, (e check_cbd3cffa2f55_14).category = some k ∧
      k ∉ check_cbd3cffa2f55_14.named := other_level_iff check_cbd3cffa2f55_14 e
example : tests check_cbd3cffa2f55_14 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责本行政区域内终身教育工作的统筹协调和综合管理，其他有关部门和组织在各自职责范围内开展终身教育工作。
层级职责核对
-/
def check_1b439d67e303_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "教育行政部门"), false, .assignment, "本行政区域内终身教育工作的统筹协调和综合管理，其他有关部门和组织在各自职责范围内开展终身教育工作"⟩
theorem rule_1b439d67e303_5 (e : Evidence) :
    review check_1b439d67e303_5 e = .differentLevel ↔
    (e check_1b439d67e303_5).area = .yes ∧ ∃ k, (e check_1b439d67e303_5).category = some k ∧
      k ∉ check_1b439d67e303_5.named := other_level_iff check_1b439d67e303_5 e
example : tests check_1b439d67e303_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第十条（节选）　县级以上人民政府人力资源社会保障等部门负责失业人员、农民工的教育培训，使其掌握就业知识，提高就业创业技能。
层级职责核对
-/
def check_1b439d67e303_10 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "人力资源社会保障等部门"), false, .assignment, "失业人员、农民工的教育培训，使其掌握就业知识，提高就业创业技能"⟩
theorem rule_1b439d67e303_10 (e : Evidence) :
    review check_1b439d67e303_10 e = .differentLevel ↔
    (e check_1b439d67e303_10).area = .yes ∧ ∃ k, (e check_1b439d67e303_10).category = some k ∧
      k ∉ check_1b439d67e303_10.named := other_level_iff check_1b439d67e303_10 e
example : tests check_1b439d67e303_10 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
