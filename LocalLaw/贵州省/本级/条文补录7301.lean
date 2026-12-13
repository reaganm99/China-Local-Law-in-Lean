import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二条（节选）　本条例所称产品是指经过开采、加工、制作，用于销售的产品。
定义的属类与限定语核对
-/
def check_aa7ebbb6ff91_2 : Rule :=
  ⟨"产品", "经过开采、加工、制作，用于销售", "产品", []⟩
theorem rule_aa7ebbb6ff91_2 (e : Evidence) :
    review check_aa7ebbb6ff91_2 e = .matched ↔ fits check_aa7ebbb6ff91_2 e :=
  matched_iff check_aa7ebbb6ff91_2 e
example : tests check_aa7ebbb6ff91_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二条（节选）　本条例所称人力资源服务机构，是指为人力资源供给方和需求方提供就业择业、人力资源开发配置以及相关服务的组织。
定义的属类与限定语核对
-/
def check_2b19ec6605ac_2 : Rule :=
  ⟨"人力资源服务机构", "为人力资源供给方和需求方提供就业择业、人力资源开发配置以及相关服务", "组织", []⟩
theorem rule_2b19ec6605ac_2 (e : Evidence) :
    review check_2b19ec6605ac_2 e = .matched ↔ fits check_2b19ec6605ac_2 e :=
  matched_iff check_2b19ec6605ac_2 e
example : tests check_2b19ec6605ac_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三条（节选）　本条例所称人民调解，是指人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷的活动。
定义的属类与限定语核对
-/
def check_b073536c1d8f_3 : Rule :=
  ⟨"人民调解", "人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷", "活动", []⟩
theorem rule_b073536c1d8f_3 (e : Evidence) :
    review check_b073536c1d8f_3 e = .matched ↔ fits check_b073536c1d8f_3 e :=
  matched_iff check_b073536c1d8f_3 e
example : tests check_b073536c1d8f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三条（节选）　本条例所称企业民主管理，是指企业依照有关法律、法规的规定，通过职工代表大会和其他民主形式，组织职工实行民主选举、民主决策、民主管理和民主监督等有组织的规范性活动。
定义的属类与限定语核对
-/
def check_4217b32fbe9f_3 : Rule :=
  ⟨"企业民主管理", "企业依照有关法律、法规的规定，通过职工代表大会和其他民主形式，组织职工实行民主选举、民主决策、民主管理和民主监督等有组织", "规范性活动", []⟩
theorem rule_4217b32fbe9f_3 (e : Evidence) :
    review check_4217b32fbe9f_3 e = .matched ↔ fits check_4217b32fbe9f_3 e :=
  matched_iff check_4217b32fbe9f_3 e
example : tests check_4217b32fbe9f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第四十三条（节选）　本条例所称的规模化供水工程，是指设计日供水规模一千立方米以上或者设计供水人口一万人以上的集中式供水工程。
定义的属类与限定语核对
-/
def check_3d1bfafba0a0_43 : Rule :=
  ⟨"规模化供水工程", "设计日供水规模一千立方米以上或者设计供水人口一万人以上", "集中式供水工程", []⟩
theorem rule_3d1bfafba0a0_43 (e : Evidence) :
    review check_3d1bfafba0a0_43 e = .matched ↔ fits check_3d1bfafba0a0_43 e :=
  matched_iff check_3d1bfafba0a0_43 e
example : tests check_3d1bfafba0a0_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三条（节选）　本条例所称古树，是指树龄100年以上的树木。
定义的属类与限定语核对
-/
def check_e79eae5b1b8a_3 : Rule :=
  ⟨"古树", "树龄100年以上", "树木", []⟩
theorem rule_e79eae5b1b8a_3 (e : Evidence) :
    review check_e79eae5b1b8a_3 e = .matched ↔ fits check_e79eae5b1b8a_3 e :=
  matched_iff check_e79eae5b1b8a_3 e
example : tests check_e79eae5b1b8a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
定义的属类与限定语核对
-/
def check_7c4598d5db53_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动", []⟩
theorem rule_7c4598d5db53_3 (e : Evidence) :
    review check_7c4598d5db53_3 e = .matched ↔ fits check_7c4598d5db53_3 e :=
  matched_iff check_7c4598d5db53_3 e
example : tests check_7c4598d5db53_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第二条（节选）　本条例所称规范性文件，是指本行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利、义务，具有普遍约束力，在一定时期内反复适用的文件。
定义的属类与限定语核对
-/
def check_934a29169caa_2 : Rule :=
  ⟨"规范性文件", "本行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利、义务，具有普遍约束力，在一定时期内反复适用", "文件", []⟩
theorem rule_934a29169caa_2 (e : Evidence) :
    review check_934a29169caa_2 e = .matched ↔ fits check_934a29169caa_2 e :=
  matched_iff check_934a29169caa_2 e
example : tests check_934a29169caa_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二条（节选）　本条例所称基本农田保护区，是指各级人民政府为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定的特定保护区域。
定义的属类与限定语核对
-/
def check_a5f4787c5811_2 : Rule :=
  ⟨"基本农田保护区", "各级人民政府为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定", "特定保护区域", []⟩
theorem rule_a5f4787c5811_2 (e : Evidence) :
    review check_a5f4787c5811_2 e = .matched ↔ fits check_a5f4787c5811_2 e :=
  matched_iff check_a5f4787c5811_2 e
example : tests check_a5f4787c5811_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第三十四条（节选）　本办法所称水能资源，是指利用江河、湖泊等水体的能量进行水力发电的水资源。
定义的属类与限定语核对
-/
def check_76fa98a93921_34 : Rule :=
  ⟨"水能资源", "利用江河、湖泊等水体的能量进行水力发电", "水资源", []⟩
theorem rule_76fa98a93921_34 (e : Evidence) :
    review check_76fa98a93921_34 e = .matched ↔ fits check_76fa98a93921_34 e :=
  matched_iff check_76fa98a93921_34 e
example : tests check_76fa98a93921_34 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三条（节选）　本条例所称市政公用事业特许经营，是指有权授予特许经营权的政府按照有关法律、法规规定，通过市场竞争机制选择市政公用事业投资者或者经营者，授权其在一定期限和范围内经营某项市政公用事业产品或者提供某项服务的制度。
定义的属类与限定语核对
-/
def check_68dfe638cb55_3 : Rule :=
  ⟨"市政公用事业特许经营", "有权授予特许经营权的政府按照有关法律、法规规定，通过市场竞争机制选择市政公用事业投资者或者经营者，授权其在一定期限和范围内经营某项市政公用事业产品或者提供某项服务", "制度", []⟩
theorem rule_68dfe638cb55_3 (e : Evidence) :
    review check_68dfe638cb55_3 e = .matched ↔ fits check_68dfe638cb55_3 e :=
  matched_iff check_68dfe638cb55_3 e
example : tests check_68dfe638cb55_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第七十二条（节选）　本条例所称有形建筑市场，是指经政府主管部门批准，为建设工程交易活动提供服务的场所。
定义的属类与限定语核对
-/
def check_314e16b7b217_72 : Rule :=
  ⟨"有形建筑市场", "经政府主管部门批准，为建设工程交易活动提供服务", "场所", []⟩
theorem rule_314e16b7b217_72 (e : Evidence) :
    review check_314e16b7b217_72 e = .matched ↔ fits check_314e16b7b217_72 e :=
  matched_iff check_314e16b7b217_72 e
example : tests check_314e16b7b217_72 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三条（节选）　本条例所称的政府数据共享，是指行政机关因履行职责需要使用其他行政机关政府数据和为其他行政机关提供政府数据的行为。
定义的属类与限定语核对
-/
def check_edf5d9e01731_3 : Rule :=
  ⟨"政府数据共享", "行政机关因履行职责需要使用其他行政机关政府数据和为其他行政机关提供政府数据", "行为", []⟩
theorem rule_edf5d9e01731_3 (e : Evidence) :
    review check_edf5d9e01731_3 e = .matched ↔ fits check_edf5d9e01731_3 e :=
  matched_iff check_edf5d9e01731_3 e
example : tests check_edf5d9e01731_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_0b7bbd2bd614_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", []⟩
theorem rule_0b7bbd2bd614_3 (e : Evidence) :
    review check_0b7bbd2bd614_3 e = .matched ↔ fits check_0b7bbd2bd614_3 e :=
  matched_iff check_0b7bbd2bd614_3 e
example : tests check_0b7bbd2bd614_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第三条（节选）　本条例所称新型墙体材料是指国家和省新型墙体材料目录确定范围内的，以非粘土为原料生产的，具有保护土地、节约能源、综合利用固体废物、改善建筑功能等特点，满足建筑安全和质量、环保标准的建筑墙体材料。
定义的属类与限定语核对
-/
def check_4a6f1fae5f98_3 : Rule :=
  ⟨"新型墙体材料", "国家和省新型墙体材料目录确定范围内的，以非粘土为原料生产的，具有保护土地、节约能源、综合利用固体废物、改善建筑功能等特点，满足建筑安全和质量、环保标准", "建筑墙体材料", []⟩
theorem rule_4a6f1fae5f98_3 (e : Evidence) :
    review check_4a6f1fae5f98_3 e = .matched ↔ fits check_4a6f1fae5f98_3 e :=
  matched_iff check_4a6f1fae5f98_3 e
example : tests check_4a6f1fae5f98_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第三条（节选）　本条例所称民族乡是指经省人民政府批准，在少数民族聚居的地方建立的乡级行政区域。
定义的属类与限定语核对
-/
def check_ed8ac5f24ffd_3 : Rule :=
  ⟨"民族乡", "经省人民政府批准，在少数民族聚居的地方建立", "乡级行政区域", []⟩
theorem rule_ed8ac5f24ffd_3 (e : Evidence) :
    review check_ed8ac5f24ffd_3 e = .matched ↔ fits check_ed8ac5f24ffd_3 e :=
  matched_iff check_ed8ac5f24ffd_3 e
example : tests check_ed8ac5f24ffd_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二条（节选）　本条例所称爱国卫生，是指人民群众参与，强化公共卫生意识，改善城乡卫生面貌，除害防病，提高环境卫生质量和人民健康水平的群众性卫生活动。
定义的属类与限定语核对
-/
def check_75633743746a_2 : Rule :=
  ⟨"爱国卫生", "人民群众参与，强化公共卫生意识，改善城乡卫生面貌，除害防病，提高环境卫生质量和人民健康水平", "群众性卫生活动", []⟩
theorem rule_75633743746a_2 (e : Evidence) :
    review check_75633743746a_2 e = .matched ↔ fits check_75633743746a_2 e :=
  matched_iff check_75633743746a_2 e
example : tests check_75633743746a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第三十九条（节选）　本条例所称管道高后果区，是指管道泄漏后可能对公众和环境造成较大不良影响的区域。
定义的属类与限定语核对
-/
def check_6e85c9b5517a_39 : Rule :=
  ⟨"管道高后果区", "管道泄漏后可能对公众和环境造成较大不良影响", "区域", []⟩
theorem rule_6e85c9b5517a_39 (e : Evidence) :
    review check_6e85c9b5517a_39 e = .matched ↔ fits check_6e85c9b5517a_39 e :=
  matched_iff check_6e85c9b5517a_39 e
example : tests check_6e85c9b5517a_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第四十三条（节选）　本条例所称信用服务机构是指依法设立，从事信用管理、信用咨询、信用风险控制等相关经营性活动的中介服务机构。
定义的属类与限定语核对
-/
def check_12718b360098_43 : Rule :=
  ⟨"信用服务机构", "依法设立，从事信用管理、信用咨询、信用风险控制等相关经营性活动", "中介服务机构", []⟩
theorem rule_12718b360098_43 (e : Evidence) :
    review check_12718b360098_43 e = .matched ↔ fits check_12718b360098_43 e :=
  matched_iff check_12718b360098_43 e
example : tests check_12718b360098_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第八条（节选）　本条例所称学会，是指按照自然科学、技术科学、工程技术及相关科学的学科领域依法组建或者以促进科学技术发展和普及为宗旨依法建立的社会团体。
定义的属类与限定语核对
-/
def check_bd5939e331e1_8 : Rule :=
  ⟨"学会", "按照自然科学、技术科学、工程技术及相关科学的学科领域依法组建或者以促进科学技术发展和普及为宗旨依法建立", "社会团体", []⟩
theorem rule_bd5939e331e1_8 (e : Evidence) :
    review check_bd5939e331e1_8 e = .matched ↔ fits check_bd5939e331e1_8 e :=
  matched_iff check_bd5939e331e1_8 e
example : tests check_bd5939e331e1_8 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第二条（节选）　本条例所称老年人是指60周岁以上的公民。
定义的属类与限定语核对
-/
def check_cf0eaed83d48_2 : Rule :=
  ⟨"老年人", "60周岁以上", "公民", []⟩
theorem rule_cf0eaed83d48_2 (e : Evidence) :
    review check_cf0eaed83d48_2 e = .matched ↔ fits check_cf0eaed83d48_2 e :=
  matched_iff check_cf0eaed83d48_2 e
example : tests check_cf0eaed83d48_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第五十七条（节选）　本条例所称道路运输经营，是指以营利为目的，利用客货车辆为社会公众提供道路运输服务的行为。
定义的属类与限定语核对
-/
def check_af7c70afe5e8_57 : Rule :=
  ⟨"道路运输经营", "以营利为目的，利用客货车辆为社会公众提供道路运输服务", "行为", []⟩
theorem rule_af7c70afe5e8_57 (e : Evidence) :
    review check_af7c70afe5e8_57 e = .matched ↔ fits check_af7c70afe5e8_57 e :=
  matched_iff check_af7c70afe5e8_57 e
example : tests check_af7c70afe5e8_57 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三十九条（节选）　本条例所称风景名胜区内项目特许经营，是指公民、法人或者其他组织按照法定程序、标准和条件，在一定期限和范围内，有偿取得从事风景名胜区内整体或者单个项目投资、经营权利的活动。
定义的属类与限定语核对
-/
def check_5398ec2875e1_39 : Rule :=
  ⟨"风景名胜区内项目特许经营", "公民、法人或者其他组织按照法定程序、标准和条件，在一定期限和范围内，有偿取得从事风景名胜区内整体或者单个项目投资、经营权利", "活动", []⟩
theorem rule_5398ec2875e1_39 (e : Evidence) :
    review check_5398ec2875e1_39 e = .matched ↔ fits check_5398ec2875e1_39 e :=
  matched_iff check_5398ec2875e1_39 e
example : tests check_5398ec2875e1_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
