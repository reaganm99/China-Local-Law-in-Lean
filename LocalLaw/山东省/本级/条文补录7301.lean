import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第三条（节选）　本条例所称的专业技术人员是指在专业技术岗位或者管理岗位上工作的人员。
定义的属类与限定语核对
-/
def check_b2caf5d37421_3 : Rule :=
  ⟨"专业技术人员", "在专业技术岗位或者管理岗位上工作", "人员", []⟩
theorem rule_b2caf5d37421_3 (e : Evidence) :
    review check_b2caf5d37421_3 e = .matched ↔ fits check_b2caf5d37421_3 e :=
  matched_iff check_b2caf5d37421_3 e
example : tests check_b2caf5d37421_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第五十条（节选）　本条例所称规模化供水工程，是指设计日供水一千立方米以上或者设计供水人口一万人以上的集中供水工程。
定义的属类与限定语核对
-/
def check_dc4831d2befc_50 : Rule :=
  ⟨"规模化供水工程", "设计日供水一千立方米以上或者设计供水人口一万人以上", "集中供水工程", []⟩
theorem rule_dc4831d2befc_50 (e : Evidence) :
    review check_dc4831d2befc_50 e = .matched ↔ fits check_dc4831d2befc_50 e :=
  matched_iff check_dc4831d2befc_50 e
example : tests check_dc4831d2befc_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第三条（节选）　本条例所称农村集体经济组织，是指乡（镇）、村农民以生产资料集体所有形式依法组建的经济组织。
定义的属类与限定语核对
-/
def check_d4b877a29718_3 : Rule :=
  ⟨"农村集体经济组织", "乡（镇）、村农民以生产资料集体所有形式依法组建", "经济组织", []⟩
theorem rule_d4b877a29718_3 (e : Evidence) :
    review check_d4b877a29718_3 e = .matched ↔ fits check_d4b877a29718_3 e :=
  matched_iff check_d4b877a29718_3 e
example : tests check_d4b877a29718_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二条（节选）　本条例所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
定义的属类与限定语核对
-/
def check_902dd3cdc014_2 : Rule :=
  ⟨"农民专业合作社", "在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理", "互助性经济组织", []⟩
theorem rule_902dd3cdc014_2 (e : Evidence) :
    review check_902dd3cdc014_2 e = .matched ↔ fits check_902dd3cdc014_2 e :=
  matched_iff check_902dd3cdc014_2 e
example : tests check_902dd3cdc014_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第三条（节选）　本条例所称劳动和社会保障监察，是指县级以上人民政府人力资源社会保障行政部门依法对用人单位遵守劳动和社会保障法律、法规的情况进行监督检查，并对违法行为依法作出处理的行政执法活动。
定义的属类与限定语核对
-/
def check_87fc29f19990_3 : Rule :=
  ⟨"劳动和社会保障监察", "县级以上人民政府人力资源社会保障行政部门依法对用人单位遵守劳动和社会保障法律、法规的情况进行监督检查，并对违法行为依法作出处理", "行政执法活动", []⟩
theorem rule_87fc29f19990_3 (e : Evidence) :
    review check_87fc29f19990_3 e = .matched ↔ fits check_87fc29f19990_3 e :=
  matched_iff check_87fc29f19990_3 e
example : tests check_87fc29f19990_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第三条（节选）　本条例所称厂务公开，是指采取职工代表大会或者其他形式，依照法定程序，向职工公开重大决策、生产经营管理重大事项、直接涉及职工切身利益的事项和经营管理人员廉洁从业的情况，并接受职工监督的民主管理制度。
定义的属类与限定语核对
-/
def check_fedf9fe73e64_3 : Rule :=
  ⟨"厂务公开", "采取职工代表大会或者其他形式，依照法定程序，向职工公开重大决策、生产经营管理重大事项、直接涉及职工切身利益的事项和经营管理人员廉洁从业的情况，并接受职工监督", "民主管理制度", []⟩
theorem rule_fedf9fe73e64_3 (e : Evidence) :
    review check_fedf9fe73e64_3 e = .matched ↔ fits check_fedf9fe73e64_3 e :=
  matched_iff check_fedf9fe73e64_3 e
example : tests check_fedf9fe73e64_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第三条（节选）　本条例所称台儿庄古城，是指枣庄市台儿庄区兰祺河以东、东城墙以西、北圩沟以南、古运河以北和康宁路以东、古运河以南、运河北大堤以北共三平方公里的区域。
定义的属类与限定语核对
-/
def check_8da92f8a6530_3 : Rule :=
  ⟨"台儿庄古城", "枣庄市台儿庄区兰祺河以东、东城墙以西、北圩沟以南、古运河以北和康宁路以东、古运河以南、运河北大堤以北共三平方公里", "区域", []⟩
theorem rule_8da92f8a6530_3 (e : Evidence) :
    review check_8da92f8a6530_3 e = .matched ↔ fits check_8da92f8a6530_3 e :=
  matched_iff check_8da92f8a6530_3 e
example : tests check_8da92f8a6530_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第三条（节选）　本条例所称规范性文件，是指本行政区域内有关国家机关制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力并可以反复适用的文件。
定义的属类与限定语核对
-/
def check_3e603cd6703c_3 : Rule :=
  ⟨"规范性文件", "本行政区域内有关国家机关制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力并可以反复适用", "文件", []⟩
theorem rule_3e603cd6703c_3 (e : Evidence) :
    review check_3e603cd6703c_3 e = .matched ↔ fits check_3e603cd6703c_3 e :=
  matched_iff check_3e603cd6703c_3 e
example : tests check_3e603cd6703c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三条（节选）　本条例所称商品房预售，是指房地产开发企业将正在建设中的商品房预先出售给买受人，并由买受人支付定金或者房价款的行为。
定义的属类与限定语核对
-/
def check_7ee3cbba4920_3 : Rule :=
  ⟨"商品房预售", "房地产开发企业将正在建设中的商品房预先出售给买受人，并由买受人支付定金或者房价款", "行为", []⟩
theorem rule_7ee3cbba4920_3 (e : Evidence) :
    review check_7ee3cbba4920_3 e = .matched ↔ fits check_7ee3cbba4920_3 e :=
  matched_iff check_7ee3cbba4920_3 e
example : tests check_7ee3cbba4920_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第三条（节选）　本条例所称地震观测环境保护范围，是指依据国家标准划定或者按照国家有关标准规定实测确定的保证地震监测设施正常发挥效能的区域。
定义的属类与限定语核对
-/
def check_ea48909bb21a_3 : Rule :=
  ⟨"地震观测环境保护范围", "依据国家标准划定或者按照国家有关标准规定实测确定的保证地震监测设施正常发挥效能", "区域", []⟩
theorem rule_ea48909bb21a_3 (e : Evidence) :
    review check_ea48909bb21a_3 e = .matched ↔ fits check_ea48909bb21a_3 e :=
  matched_iff check_ea48909bb21a_3 e
example : tests check_ea48909bb21a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三条（节选）　本条例所称城市建设管理，是指对城市市政工程、公用事业、园林绿化、市容环境卫生的建设管理。
定义的属类与限定语核对
-/
def check_64e2ab4459f9_3 : Rule :=
  ⟨"城市建设管理", "对城市市政工程、公用事业、园林绿化、市容环境卫生", "建设管理", []⟩
theorem rule_64e2ab4459f9_3 (e : Evidence) :
    review check_64e2ab4459f9_3 e = .matched ↔ fits check_64e2ab4459f9_3 e :=
  matched_iff check_64e2ab4459f9_3 e
example : tests check_64e2ab4459f9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二条（节选）　本条例所称房地产开发经营，是指房地产开发企业在国有土地上进行基础设施建设、房屋建设，并转让房地产开发项目或者销售、出租商品房的行为。
定义的属类与限定语核对
-/
def check_3bf4cc48da8f_2 : Rule :=
  ⟨"房地产开发经营", "房地产开发企业在国有土地上进行基础设施建设、房屋建设，并转让房地产开发项目或者销售、出租商品房", "行为", []⟩
theorem rule_3bf4cc48da8f_2 (e : Evidence) :
    review check_3bf4cc48da8f_2 e = .matched ↔ fits check_3bf4cc48da8f_2 e :=
  matched_iff check_3bf4cc48da8f_2 e
example : tests check_3bf4cc48da8f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三条（节选）　本条例所称建设工程勘察，是指根据建设工程的要求，查明、分析、评价建设场地的地质地理环境特征和岩土工程条件，编制建设工程勘察文件的活动。
定义的属类与限定语核对
-/
def check_a1f0a083c243_3 : Rule :=
  ⟨"建设工程勘察", "根据建设工程的要求，查明、分析、评价建设场地的地质地理环境特征和岩土工程条件，编制建设工程勘察文件", "活动", []⟩
theorem rule_a1f0a083c243_3 (e : Evidence) :
    review check_a1f0a083c243_3 e = .matched ↔ fits check_a1f0a083c243_3 e :=
  matched_iff check_a1f0a083c243_3 e
example : tests check_a1f0a083c243_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三条（节选）　本条例所称抗震设防，是指根据抗震设防要求和抗震设防技术标准，对建设工程进行抗震设计、施工等提高建设工程抗震性能的活动。
定义的属类与限定语核对
-/
def check_6d8e39b17234_3 : Rule :=
  ⟨"抗震设防", "根据抗震设防要求和抗震设防技术标准，对建设工程进行抗震设计、施工等提高建设工程抗震性能", "活动", []⟩
theorem rule_6d8e39b17234_3 (e : Evidence) :
    review check_6d8e39b17234_3 e = .matched ↔ fits check_6d8e39b17234_3 e :=
  matched_iff check_6d8e39b17234_3 e
example : tests check_6d8e39b17234_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第六十九条（节选）　本条例所称旅游业，是指从事组织、招徕、接待旅游者，为旅游者提供交通、游览、住宿、餐饮、购物、娱乐、休闲、度假、信息等服务的行业。
定义的属类与限定语核对
-/
def check_09bd5585ebde_69 : Rule :=
  ⟨"旅游业", "从事组织、招徕、接待旅游者，为旅游者提供交通、游览、住宿、餐饮、购物、娱乐、休闲、度假、信息等服务", "行业", []⟩
theorem rule_09bd5585ebde_69 (e : Evidence) :
    review check_09bd5585ebde_69 e = .matched ↔ fits check_09bd5585ebde_69 e :=
  matched_iff check_09bd5585ebde_69 e
example : tests check_09bd5585ebde_69 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第二条（节选）　本条例所称物业管理，是指业主通过自治管理，选聘物业服务人，按照物业服务合同约定，对物业进行维修、养护、管理，维护物业服务区域内的环境卫生及相关秩序的活动。
定义的属类与限定语核对
-/
def check_4a45af942e52_2 : Rule :=
  ⟨"物业管理", "业主通过自治管理，选聘物业服务人，按照物业服务合同约定，对物业进行维修、养护、管理，维护物业服务区域内的环境卫生及相关秩序", "活动", []⟩
theorem rule_4a45af942e52_2 (e : Evidence) :
    review check_4a45af942e52_2 e = .matched ↔ fits check_4a45af942e52_2 e :=
  matched_iff check_4a45af942e52_2 e
example : tests check_4a45af942e52_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三条（节选）　本条例所称社会科学普及，是指采取公众易于理解、接受和应用的方式，普及社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神和人文精神的活动。
定义的属类与限定语核对
-/
def check_43925676c8d7_3 : Rule :=
  ⟨"社会科学普及", "采取公众易于理解、接受和应用的方式，普及社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神和人文精神", "活动", []⟩
theorem rule_43925676c8d7_3 (e : Evidence) :
    review check_43925676c8d7_3 e = .matched ↔ fits check_43925676c8d7_3 e :=
  matched_iff check_43925676c8d7_3 e
example : tests check_43925676c8d7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第三条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_e3e16226b9ab_3 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_e3e16226b9ab_3 (e : Evidence) :
    review check_e3e16226b9ab_3 e = .matched ↔ fits check_e3e16226b9ab_3 e :=
  matched_iff check_e3e16226b9ab_3 e
example : tests check_e3e16226b9ab_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二条（节选）　本条例所称见义勇为，是指在法定职责或者特定义务之外的人员，挺身而出，保护国家利益、公共利益、集体利益或者他人人身、财产安全的行为。
定义的属类与限定语核对
-/
def check_0e08a8f891a9_2 : Rule :=
  ⟨"见义勇为", "在法定职责或者特定义务之外的人员，挺身而出，保护国家利益、公共利益、集体利益或者他人人身、财产安全", "行为", []⟩
theorem rule_0e08a8f891a9_2 (e : Evidence) :
    review check_0e08a8f891a9_2 e = .matched ↔ fits check_0e08a8f891a9_2 e :=
  matched_iff check_0e08a8f891a9_2 e
example : tests check_0e08a8f891a9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第三条（节选）　本条例所称高新技术，是指列入国家和省高新技术发展领域的技术。
定义的属类与限定语核对
-/
def check_320154dd1bad_3 : Rule :=
  ⟨"高新技术", "列入国家和省高新技术发展领域", "技术", []⟩
theorem rule_320154dd1bad_3 (e : Evidence) :
    review check_320154dd1bad_3 e = .matched ↔ fits check_320154dd1bad_3 e :=
  matched_iff check_320154dd1bad_3 e
example : tests check_320154dd1bad_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第二十七条（节选）　本条例所称高新技术企业，是指符合国家规定的高新技术企业条件，并经国家授权的科学技术行政部门认定的企业。
定义的属类与限定语核对
-/
def check_320154dd1bad_27 : Rule :=
  ⟨"高新技术企业", "符合国家规定的高新技术企业条件，并经国家授权的科学技术行政部门认定", "企业", []⟩
theorem rule_320154dd1bad_27 (e : Evidence) :
    review check_320154dd1bad_27 e = .matched ↔ fits check_320154dd1bad_27 e :=
  matched_iff check_320154dd1bad_27 e
example : tests check_320154dd1bad_27 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第二条（节选）　本条例所称黄河三角洲，是指以东营市垦利区宁海为顶点，北起徒骇河口、南至支脉沟河口的扇形区域。
定义的属类与限定语核对
-/
def check_f5922f2417db_2 : Rule :=
  ⟨"黄河三角洲", "以东营市垦利区宁海为顶点，北起徒骇河口、南至支脉沟河口", "扇形区域", []⟩
theorem rule_f5922f2417db_2 (e : Evidence) :
    review check_f5922f2417db_2 e = .matched ↔ fits check_f5922f2417db_2 e :=
  matched_iff check_f5922f2417db_2 e
example : tests check_f5922f2417db_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
