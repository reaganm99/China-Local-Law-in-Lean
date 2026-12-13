import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第二条（节选）　本条例所称中原科技城总体规划，是指国土空间规划体系中针对科技创新特定区域、保障中原科技城发展的专项规划。
术语与末尾属类同一对象核对
-/
def check_118ab34e5335_2 : Rule :=
  ⟨"中原科技城总体规划", "国土空间规划体系中针对科技创新特定区域、保障中原科技城发展", "专项规划", none⟩
theorem rule_118ab34e5335_2 (e : Evidence) :
    positive (review check_118ab34e5335_2 e) ↔ confirmed check_118ab34e5335_2 e :=
  positive_iff check_118ab34e5335_2 e
example : tests check_118ab34e5335_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三条（节选）　本条例所称科技成果，是指通过科学研究与技术开发产生的具有实用价值的成果。
术语与末尾属类同一对象核对
-/
def check_42ea0b1b1720_3 : Rule :=
  ⟨"科技成果", "通过科学研究与技术开发产生的具有实用价值", "成果", none⟩
theorem rule_42ea0b1b1720_3 (e : Evidence) :
    positive (review check_42ea0b1b1720_3 e) ↔ confirmed check_42ea0b1b1720_3 e :=
  positive_iff check_42ea0b1b1720_3 e
example : tests check_42ea0b1b1720_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三条（节选）　本条例所称高新技术产业，是指具有知识密集、技术先进、高成长性、创新性等特征，能够推进新兴产业发展和促进传统产业改造升级，对国民经济和社会可持续发展产生重要作用的产业。
术语与末尾属类同一对象核对
-/
def check_5e5278600723_3 : Rule :=
  ⟨"高新技术产业", "具有知识密集、技术先进、高成长性、创新性等特征，能够推进新兴产业发展和促进传统产业改造升级，对国民经济和社会可持续发展产生重要作用", "产业", none⟩
theorem rule_5e5278600723_3 (e : Evidence) :
    positive (review check_5e5278600723_3 e) ↔ confirmed check_5e5278600723_3 e :=
  positive_iff check_5e5278600723_3 e
example : tests check_5e5278600723_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二条（节选）　本条例所称民营科技企业是指以科技人员为主体，以技术创新和科技成果转化为主要特征，实行自筹资金、自愿组合、自主经营、自负盈亏的经济实体。
术语与末尾属类同一对象核对
-/
def check_dbcb42a5546b_2 : Rule :=
  ⟨"民营科技企业", "以科技人员为主体，以技术创新和科技成果转化为主要特征，实行自筹资金、自愿组合、自主经营、自负盈亏", "经济实体", none⟩
theorem rule_dbcb42a5546b_2 (e : Evidence) :
    positive (review check_dbcb42a5546b_2 e) ↔ confirmed check_dbcb42a5546b_2 e :=
  positive_iff check_dbcb42a5546b_2 e
example : tests check_dbcb42a5546b_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第一条（节选）　本规定所称城镇国有土地是指市、县城、建制镇、工矿区范围内属于全民所有的土地。
术语与末尾属类同一对象核对
-/
def check_169e13b00238_1 : Rule :=
  ⟨"城镇国有土地", "市、县城、建制镇、工矿区范围内属于全民所有", "土地", none⟩
theorem rule_169e13b00238_1 (e : Evidence) :
    positive (review check_169e13b00238_1 e) ↔ confirmed check_169e13b00238_1 e :=
  positive_iff check_169e13b00238_1 e
example : tests check_169e13b00238_1 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第二条（节选）　本办法所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等，把应用于种植业、林业、畜牧业、渔业的科研成果和实用技术普及应用于农业生产产前、产中、产后过程中的活动。
术语与末尾属类同一对象核对
-/
def check_961dcc051eac_2 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等，把应用于种植业、林业、畜牧业、渔业的科研成果和实用技术普及应用于农业生产产前、产中、产后过程中", "活动", none⟩
theorem rule_961dcc051eac_2 (e : Evidence) :
    positive (review check_961dcc051eac_2 e) ↔ confirmed check_961dcc051eac_2 e :=
  positive_iff check_961dcc051eac_2 e
example : tests check_961dcc051eac_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第二条（节选）　本条例所称开封城墙，是指开封市现存的明清城墙，包括墙体、城门、附属建筑及其地下遗址等。
释义及其明列示例核对
-/
def check_56719b7be624_2 : Rule :=
  ⟨"开封城墙", "开封市现存", "明清城墙", some "墙体、城门、附属建筑及其地下遗址等"⟩
theorem rule_56719b7be624_2 (e : Evidence) :
    positive (review check_56719b7be624_2 e) ↔ confirmed check_56719b7be624_2 e :=
  positive_iff check_56719b7be624_2 e
example : tests check_56719b7be624_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第四十五条（节选）　（一）行政事业性收费是指国家机关、事业单位、代行政府职能的社会团体及其他组织根据法律、法规等有关规定，依照国务院规定程序批准，在向公民、法人提供特定服务的过程中，按照成本补偿和非营利原则向特定服务对象收取的费用；
分项释义同一对象核对
-/
def check_f9862573d194_45 : Rule :=
  ⟨"行政事业性收费", "国家机关、事业单位、代行政府职能的社会团体及其他组织根据法律、法规等有关规定，依照国务院规定程序批准，在向公民、法人提供特定服务的过程中，按照成本补偿和非营利原则向特定服务对象收取", "费用", none⟩
theorem rule_f9862573d194_45 (e : Evidence) :
    positive (review check_f9862573d194_45 e) ↔ confirmed check_f9862573d194_45 e :=
  positive_iff check_f9862573d194_45 e
example : tests check_f9862573d194_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第十九条（节选）　公共数据资源，是指国家机关、法律法规授权的具有管理公共事务职能的组织，在依法履行公共管理和服务职责过程中形成的数据资源。
术语与末尾属类同一对象核对
-/
def check_377cd21f679c_19 : Rule :=
  ⟨"公共数据资源", "国家机关、法律法规授权的具有管理公共事务职能的组织，在依法履行公共管理和服务职责过程中形成", "数据资源", none⟩
theorem rule_377cd21f679c_19 (e : Evidence) :
    positive (review check_377cd21f679c_19 e) ↔ confirmed check_377cd21f679c_19 e :=
  positive_iff check_377cd21f679c_19 e
example : tests check_377cd21f679c_19 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第四十条（节选）　本条例所称的红色档案，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育功能、纪念意义的档案。
术语与末尾属类同一对象核对
-/
def check_072672fd3846_40 : Rule :=
  ⟨"红色档案", "中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育功能、纪念意义", "档案", none⟩
theorem rule_072672fd3846_40 (e : Evidence) :
    positive (review check_072672fd3846_40 e) ↔ confirmed check_072672fd3846_40 e :=
  positive_iff check_072672fd3846_40 e
example : tests check_072672fd3846_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第三条（节选）　专业专项气象服务产品，是指为了满足不同行业个性化、定制化需求而提供的气象服务产品。
术语与末尾属类同一对象核对
-/
def check_f6cfb5b52b2d_3 : Rule :=
  ⟨"专业专项气象服务产品", "为了满足不同行业个性化、定制化需求而提供", "气象服务产品", none⟩
theorem rule_f6cfb5b52b2d_3 (e : Evidence) :
    positive (review check_f6cfb5b52b2d_3 e) ↔ confirmed check_f6cfb5b52b2d_3 e :=
  positive_iff check_f6cfb5b52b2d_3 e
example : tests check_f6cfb5b52b2d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第三条（节选）　本条例所称盐或盐产品，是指固体氯化钠、液体氯化钠以及以氯化钠含量为主要成份的盐制品，包括食盐和工业用盐。
释义及其明列示例核对
-/
def check_8dffd0848354_3 : Rule :=
  ⟨"盐或盐产品", "固体氯化钠、液体氯化钠以及以氯化钠含量为主要成份", "盐制品", some "食盐和工业用盐"⟩
theorem rule_8dffd0848354_3 (e : Evidence) :
    positive (review check_8dffd0848354_3 e) ↔ confirmed check_8dffd0848354_3 e :=
  positive_iff check_8dffd0848354_3 e
example : tests check_8dffd0848354_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在社会和经济活动中履行法定义务或者约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_d26d6050f7b1_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在社会和经济活动中履行法定义务或者约定义务", "状态", none⟩
theorem rule_d26d6050f7b1_3 (e : Evidence) :
    positive (review check_d26d6050f7b1_3 e) ↔ confirmed check_d26d6050f7b1_3 e :=
  positive_iff check_d26d6050f7b1_3 e
example : tests check_d26d6050f7b1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二条（节选）　本条例所称高标准粮田，是指在粮食生产核心区内依据国家和省规定标准建设，并经验收合格，用于小麦、玉米、水稻等主要粮食作物生产，亩生产能力达到吨粮以上的农田。
术语与末尾属类同一对象核对
-/
def check_5a858afb2679_2 : Rule :=
  ⟨"高标准粮田", "在粮食生产核心区内依据国家和省规定标准建设，并经验收合格，用于小麦、玉米、水稻等主要粮食作物生产，亩生产能力达到吨粮以上", "农田", none⟩
theorem rule_5a858afb2679_2 (e : Evidence) :
    positive (review check_5a858afb2679_2 e) ↔ confirmed check_5a858afb2679_2 e :=
  positive_iff check_5a858afb2679_2 e
example : tests check_5a858afb2679_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
