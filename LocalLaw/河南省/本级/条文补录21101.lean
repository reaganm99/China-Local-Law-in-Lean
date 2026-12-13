import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第六十七条（节选）　发挥工会、共青团、妇联、科协、残联等群团组织的优势和力量，发挥各民主党派、工商联、无党派人士的积极作用，发展农村社会工作和志愿服务，鼓励、支持社会组织等各方面参与乡村振兴促进相关活动。
地方治理明确措施的记录
-/
def check_5f8b6588fa94_67 : Rule :=
  ⟨"发挥工会、共青团、妇联、科协、残联等群团组织的优势和力量，发挥各民主党派、工商联、无党派人士的积极作用，", ["发展"], "农村社会工作和志愿服务"⟩
theorem rule_5f8b6588fa94_67 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_67 e).1 = .recorded ↔
      check_5f8b6588fa94_67.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_67.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_67.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_67.verbs, e.measure v check_5f8b6588fa94_67.subject = .yes) ∧
    review check_5f8b6588fa94_67 {e with outcome := f} = ((review check_5f8b6588fa94_67 e).1, f check_5f8b6588fa94_67.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_67 e, outcome_independent check_5f8b6588fa94_67 e f⟩
example : tests check_5f8b6588fa94_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十五条（节选）　省设立的工业结构调整资金、高新技术产业化资金、扶持企业自主创新资金、中小企业发展资金等专项资金，优先支持产业集聚区内的高新技术产业发展项目。
鼓励和支持措施的记录
-/
def check_5e5278600723_25 : Rule :=
  ⟨"省设立的工业结构调整资金、高新技术产业化资金、扶持企业自主创新资金、中小企业发展资金等专项资金，优先", ["支持"], "产业集聚区内的高新技术产业发展项目"⟩
theorem rule_5e5278600723_25 (e : Evidence) (f : String → Fact) :
    ((review check_5e5278600723_25 e).1 = .recorded ↔
      check_5e5278600723_25.verbs ≠ [] ∧ e.scope check_5e5278600723_25.context = .yes ∧
      e.sameSubject check_5e5278600723_25.subject = .yes ∧
      ∀ v ∈ check_5e5278600723_25.verbs, e.measure v check_5e5278600723_25.subject = .yes) ∧
    review check_5e5278600723_25 {e with outcome := f} = ((review check_5e5278600723_25 e).1, f check_5e5278600723_25.subject) :=
  ⟨recorded_iff check_5e5278600723_25 e, outcome_independent check_5e5278600723_25 e f⟩
example : tests check_5e5278600723_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十二条（节选）　省医学科学院院长全面负责省医学科学院业务工作和日常管理，执行理事会决议，对理事会负责，具体职责由省医学科学院章程规定。
地方治理明确措施的记录
-/
def check_724feb0f9d73_12 : Rule :=
  ⟨"省医学科学院院长全面负责省医学科学院业务工作和日常管理，", ["执行"], "理事会决议"⟩
theorem rule_724feb0f9d73_12 (e : Evidence) (f : String → Fact) :
    ((review check_724feb0f9d73_12 e).1 = .recorded ↔
      check_724feb0f9d73_12.verbs ≠ [] ∧ e.scope check_724feb0f9d73_12.context = .yes ∧
      e.sameSubject check_724feb0f9d73_12.subject = .yes ∧
      ∀ v ∈ check_724feb0f9d73_12.verbs, e.measure v check_724feb0f9d73_12.subject = .yes) ∧
    review check_724feb0f9d73_12 {e with outcome := f} = ((review check_724feb0f9d73_12 e).1, f check_724feb0f9d73_12.subject) :=
  ⟨recorded_iff check_724feb0f9d73_12 e, outcome_independent check_724feb0f9d73_12 e f⟩
example : tests check_724feb0f9d73_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三条（节选）　规划工作坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，全面贯彻落实党的路线方针政策和党中央决策部署，认真贯彻落实习近平总书记关于河南工作的重要论述，坚持以人民为中心的发展思想，践行全过程人民民主，树立和践行正确政绩观，坚持完整准确全面贯彻新发展理念，坚持科学决策、民主决策、依法决策，着力推动高质量发展，统筹发展和安全，全面深化改革，充分发挥市场在资源配置中的决定性作用，更好发挥政府作用，持续推进治理体系和治理能力现代化，奋力谱写中原大地推进中国式现代化新篇章。
方针原则的适用记录
-/
def check_d8803f276de1_3 : Rule :=
  ⟨"规划工作坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，全面", ["贯彻"], "落实党的路线方针政策和党中央决策部署"⟩
theorem rule_d8803f276de1_3 (e : Evidence) (f : String → Fact) :
    ((review check_d8803f276de1_3 e).1 = .recorded ↔
      check_d8803f276de1_3.verbs ≠ [] ∧ e.scope check_d8803f276de1_3.context = .yes ∧
      e.sameSubject check_d8803f276de1_3.subject = .yes ∧
      ∀ v ∈ check_d8803f276de1_3.verbs, e.measure v check_d8803f276de1_3.subject = .yes) ∧
    review check_d8803f276de1_3 {e with outcome := f} = ((review check_d8803f276de1_3 e).1, f check_d8803f276de1_3.subject) :=
  ⟨recorded_iff check_d8803f276de1_3 e, outcome_independent check_d8803f276de1_3 e f⟩
example : tests check_d8803f276de1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第四条（节选）　规范性文件备案审查工作坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，为推进中国式现代化建设河南实践提供坚实法治保障。
方针原则的适用记录
-/
def check_d76a9909748f_4 : Rule :=
  ⟨"规范性文件备案审查工作坚持以习近平新时代中国特色社会主义思想为指导，", ["贯彻"], "习近平法治思想"⟩
theorem rule_d76a9909748f_4 (e : Evidence) (f : String → Fact) :
    ((review check_d76a9909748f_4 e).1 = .recorded ↔
      check_d76a9909748f_4.verbs ≠ [] ∧ e.scope check_d76a9909748f_4.context = .yes ∧
      e.sameSubject check_d76a9909748f_4.subject = .yes ∧
      ∀ v ∈ check_d76a9909748f_4.verbs, e.measure v check_d76a9909748f_4.subject = .yes) ∧
    review check_d76a9909748f_4 {e with outcome := f} = ((review check_d76a9909748f_4 e).1, f check_d76a9909748f_4.subject) :=
  ⟨recorded_iff check_d76a9909748f_4 e, outcome_independent check_d76a9909748f_4 e f⟩
example : tests check_d76a9909748f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六十条（节选）　鼓励单位和个人购买、使用综合利用产品和可重复使用产品，鼓励在城乡基础设施建设、生态修复等领域使用符合标准要求的固体废物综合利用产品。
鼓励和支持措施的记录
-/
def check_044d9136fc0b_60 : Rule :=
  ⟨"鼓励单位和个人购买、使用综合利用产品和可重复使用产品，", ["鼓励"], "在城乡基础设施建设、生态修复等领域使用符合标准要求的固体废物综合利用产品"⟩
theorem rule_044d9136fc0b_60 (e : Evidence) (f : String → Fact) :
    ((review check_044d9136fc0b_60 e).1 = .recorded ↔
      check_044d9136fc0b_60.verbs ≠ [] ∧ e.scope check_044d9136fc0b_60.context = .yes ∧
      e.sameSubject check_044d9136fc0b_60.subject = .yes ∧
      ∀ v ∈ check_044d9136fc0b_60.verbs, e.measure v check_044d9136fc0b_60.subject = .yes) ∧
    review check_044d9136fc0b_60 {e with outcome := f} = ((review check_044d9136fc0b_60 e).1, f check_044d9136fc0b_60.subject) :=
  ⟨recorded_iff check_044d9136fc0b_60 e, outcome_independent check_044d9136fc0b_60 e f⟩
example : tests check_044d9136fc0b_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二条（节选）　地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_e172c3ca7463_2 : Rule :=
  ⟨"地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_e172c3ca7463_2 (e : Evidence) (f : String → Fact) :
    ((review check_e172c3ca7463_2 e).1 = .recorded ↔
      check_e172c3ca7463_2.verbs ≠ [] ∧ e.scope check_e172c3ca7463_2.context = .yes ∧
      e.sameSubject check_e172c3ca7463_2.subject = .yes ∧
      ∀ v ∈ check_e172c3ca7463_2.verbs, e.measure v check_e172c3ca7463_2.subject = .yes) ∧
    review check_e172c3ca7463_2 {e with outcome := f} = ((review check_e172c3ca7463_2 e).1, f check_e172c3ca7463_2.subject) :=
  ⟨recorded_iff check_e172c3ca7463_2 e, outcome_independent check_e172c3ca7463_2 e f⟩
example : tests check_e172c3ca7463_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第八条（节选）　村农业技术推广服务组织和农民技术人员，在农业技术推广机构的指导下，宣传农业科技知识，落实农业技术推广措施，为农业劳动者的生产经营提供技术服务。
地方治理明确措施的记录
-/
def check_961dcc051eac_8 : Rule :=
  ⟨"村农业技术推广服务组织和农民技术人员，在农业技术推广机构的指导下，", ["宣传"], "农业科技知识"⟩
theorem rule_961dcc051eac_8 (e : Evidence) (f : String → Fact) :
    ((review check_961dcc051eac_8 e).1 = .recorded ↔
      check_961dcc051eac_8.verbs ≠ [] ∧ e.scope check_961dcc051eac_8.context = .yes ∧
      e.sameSubject check_961dcc051eac_8.subject = .yes ∧
      ∀ v ∈ check_961dcc051eac_8.verbs, e.measure v check_961dcc051eac_8.subject = .yes) ∧
    review check_961dcc051eac_8 {e with outcome := f} = ((review check_961dcc051eac_8 e).1, f check_961dcc051eac_8.subject) :=
  ⟨recorded_iff check_961dcc051eac_8 e, outcome_independent check_961dcc051eac_8 e f⟩
example : tests check_961dcc051eac_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十条（节选）　常务委员会运用现代信息技术开展联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。
地方治理明确措施的记录
-/
def check_139da42093eb_40 : Rule :=
  ⟨"常务委员会运用现代信息技术开展联网监督，", ["建立"], "健全信息共享和工作贯通协调机制"⟩
theorem rule_139da42093eb_40 (e : Evidence) (f : String → Fact) :
    ((review check_139da42093eb_40 e).1 = .recorded ↔
      check_139da42093eb_40.verbs ≠ [] ∧ e.scope check_139da42093eb_40.context = .yes ∧
      e.sameSubject check_139da42093eb_40.subject = .yes ∧
      ∀ v ∈ check_139da42093eb_40.verbs, e.measure v check_139da42093eb_40.subject = .yes) ∧
    review check_139da42093eb_40 {e with outcome := f} = ((review check_139da42093eb_40 e).1, f check_139da42093eb_40.subject) :=
  ⟨recorded_iff check_139da42093eb_40 e, outcome_independent check_139da42093eb_40 e f⟩
example : tests check_139da42093eb_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十四条（节选）　严格落实国家规定的土地调查和土地统计制度，并依法公布调查成果和定期发布土地统计资料。
地方治理明确措施的记录
-/
def check_c587b7d92cc5_14 : Rule :=
  ⟨"严格", ["落实"], "国家规定的土地调查和土地统计制度"⟩
theorem rule_c587b7d92cc5_14 (e : Evidence) (f : String → Fact) :
    ((review check_c587b7d92cc5_14 e).1 = .recorded ↔
      check_c587b7d92cc5_14.verbs ≠ [] ∧ e.scope check_c587b7d92cc5_14.context = .yes ∧
      e.sameSubject check_c587b7d92cc5_14.subject = .yes ∧
      ∀ v ∈ check_c587b7d92cc5_14.verbs, e.measure v check_c587b7d92cc5_14.subject = .yes) ∧
    review check_c587b7d92cc5_14 {e with outcome := f} = ((review check_c587b7d92cc5_14 e).1, f check_c587b7d92cc5_14.subject) :=
  ⟨recorded_iff check_c587b7d92cc5_14 e, outcome_independent check_c587b7d92cc5_14 e f⟩
example : tests check_c587b7d92cc5_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第六条（节选）　省红十字会根据独立、平等、互相尊重的原则，发展同香港特别行政区、澳门特别行政区、台湾地区红十字会以及外国地方红十字会和红新月会的交流和合作关系。
地方治理明确措施的记录
-/
def check_43d84fba478b_6 : Rule :=
  ⟨"省红十字会根据独立、平等、互相尊重的原则，", ["发展"], "同香港特别行政区、澳门特别行政区、台湾地区红十字会以及外国地方红十字会和红新月会的交流和合作关系"⟩
theorem rule_43d84fba478b_6 (e : Evidence) (f : String → Fact) :
    ((review check_43d84fba478b_6 e).1 = .recorded ↔
      check_43d84fba478b_6.verbs ≠ [] ∧ e.scope check_43d84fba478b_6.context = .yes ∧
      e.sameSubject check_43d84fba478b_6.subject = .yes ∧
      ∀ v ∈ check_43d84fba478b_6.verbs, e.measure v check_43d84fba478b_6.subject = .yes) ∧
    review check_43d84fba478b_6 {e with outcome := f} = ((review check_43d84fba478b_6 e).1, f check_43d84fba478b_6.subject) :=
  ⟨recorded_iff check_43d84fba478b_6 e, outcome_independent check_43d84fba478b_6 e f⟩
example : tests check_43d84fba478b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三条（节选）　黄河流域生态保护和高质量发展，坚持中国共产党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则。
地方治理明确措施的记录
-/
def check_4cc19201a494_3 : Rule :=
  ⟨"黄河流域生态保护和高质量发展，坚持中国共产党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，", ["统筹"], "谋划、协同推进的原则"⟩
theorem rule_4cc19201a494_3 (e : Evidence) (f : String → Fact) :
    ((review check_4cc19201a494_3 e).1 = .recorded ↔
      check_4cc19201a494_3.verbs ≠ [] ∧ e.scope check_4cc19201a494_3.context = .yes ∧
      e.sameSubject check_4cc19201a494_3.subject = .yes ∧
      ∀ v ∈ check_4cc19201a494_3.verbs, e.measure v check_4cc19201a494_3.subject = .yes) ∧
    review check_4cc19201a494_3 {e with outcome := f} = ((review check_4cc19201a494_3 e).1, f check_4cc19201a494_3.subject) :=
  ⟨recorded_iff check_4cc19201a494_3 e, outcome_independent check_4cc19201a494_3 e f⟩
example : tests check_4cc19201a494_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三十三条（节选）　交接新兵依法采取兵役机关送兵、新兵自行报到以及部队派人领兵、接兵等方式进行。
地方治理明确措施的记录
-/
def check_84b20201eed3_33 : Rule :=
  ⟨"交接新兵依法", ["采取"], "兵役机关送兵、新兵自行报到以及部队派人领兵、接兵等方式进行"⟩
theorem rule_84b20201eed3_33 (e : Evidence) (f : String → Fact) :
    ((review check_84b20201eed3_33 e).1 = .recorded ↔
      check_84b20201eed3_33.verbs ≠ [] ∧ e.scope check_84b20201eed3_33.context = .yes ∧
      e.sameSubject check_84b20201eed3_33.subject = .yes ∧
      ∀ v ∈ check_84b20201eed3_33.verbs, e.measure v check_84b20201eed3_33.subject = .yes) ∧
    review check_84b20201eed3_33 {e with outcome := f} = ((review check_84b20201eed3_33 e).1, f check_84b20201eed3_33.subject) :=
  ⟨recorded_iff check_84b20201eed3_33 e, outcome_independent check_84b20201eed3_33 e f⟩
example : tests check_84b20201eed3_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第五十五条（节选）　本省对孤儿、残疾未成年人、困难家庭未成年人、事实无人抚养未成年人等困境未成年人和留守未成年人实行特殊保护。
地方治理明确措施的记录
-/
def check_fdb00678f43a_55 : Rule :=
  ⟨"本省对孤儿、残疾未成年人、困难家庭未成年人、事实无人抚养未成年人等困境未成年人和留守未成年人", ["实行"], "特殊保护"⟩
theorem rule_fdb00678f43a_55 (e : Evidence) (f : String → Fact) :
    ((review check_fdb00678f43a_55 e).1 = .recorded ↔
      check_fdb00678f43a_55.verbs ≠ [] ∧ e.scope check_fdb00678f43a_55.context = .yes ∧
      e.sameSubject check_fdb00678f43a_55.subject = .yes ∧
      ∀ v ∈ check_fdb00678f43a_55.verbs, e.measure v check_fdb00678f43a_55.subject = .yes) ∧
    review check_fdb00678f43a_55 {e with outcome := f} = ((review check_fdb00678f43a_55 e).1, f check_fdb00678f43a_55.subject) :=
  ⟨recorded_iff check_fdb00678f43a_55 e, outcome_independent check_fdb00678f43a_55 e f⟩
example : tests check_fdb00678f43a_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第二十二条（节选）　严格落实生态环境保护督察制度。
地方治理明确措施的记录
-/
def check_59572cad7cb7_22 : Rule :=
  ⟨"严格", ["落实"], "生态环境保护督察制度"⟩
theorem rule_59572cad7cb7_22 (e : Evidence) (f : String → Fact) :
    ((review check_59572cad7cb7_22 e).1 = .recorded ↔
      check_59572cad7cb7_22.verbs ≠ [] ∧ e.scope check_59572cad7cb7_22.context = .yes ∧
      e.sameSubject check_59572cad7cb7_22.subject = .yes ∧
      ∀ v ∈ check_59572cad7cb7_22.verbs, e.measure v check_59572cad7cb7_22.subject = .yes) ∧
    review check_59572cad7cb7_22 {e with outcome := f} = ((review check_59572cad7cb7_22 e).1, f check_59572cad7cb7_22.subject) :=
  ⟨recorded_iff check_59572cad7cb7_22 e, outcome_independent check_59572cad7cb7_22 e f⟩
example : tests check_59572cad7cb7_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十八条（节选）　基础测绘属于公益性事业，实行分级管理。
地方治理明确措施的记录
-/
def check_8d56befcd458_18 : Rule :=
  ⟨"基础测绘属于公益性事业，", ["实行"], "分级管理"⟩
theorem rule_8d56befcd458_18 (e : Evidence) (f : String → Fact) :
    ((review check_8d56befcd458_18 e).1 = .recorded ↔
      check_8d56befcd458_18.verbs ≠ [] ∧ e.scope check_8d56befcd458_18.context = .yes ∧
      e.sameSubject check_8d56befcd458_18.subject = .yes ∧
      ∀ v ∈ check_8d56befcd458_18.verbs, e.measure v check_8d56befcd458_18.subject = .yes) ∧
    review check_8d56befcd458_18 {e with outcome := f} = ((review check_8d56befcd458_18 e).1, f check_8d56befcd458_18.subject) :=
  ⟨recorded_iff check_8d56befcd458_18 e, outcome_independent check_8d56befcd458_18 e f⟩
example : tests check_8d56befcd458_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三条（节选）　社会治理坚持中国共产党的领导，坚持以人民为中心，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，强化系统治理、依法治理、综合治理、源头治理，以高效能治理保障高质量发展。
方针原则的适用记录
-/
def check_414b8e932f98_3 : Rule :=
  ⟨"社会治理坚持中国共产党的领导，", ["坚持"], "以人民为中心"⟩
theorem rule_414b8e932f98_3 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_3 e).1 = .recorded ↔
      check_414b8e932f98_3.verbs ≠ [] ∧ e.scope check_414b8e932f98_3.context = .yes ∧
      e.sameSubject check_414b8e932f98_3.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_3.verbs, e.measure v check_414b8e932f98_3.subject = .yes) ∧
    review check_414b8e932f98_3 {e with outcome := f} = ((review check_414b8e932f98_3 e).1, f check_414b8e932f98_3.subject) :=
  ⟨recorded_iff check_414b8e932f98_3 e, outcome_independent check_414b8e932f98_3 e f⟩
example : tests check_414b8e932f98_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十九条（节选）　各级人民政府通过政府购买、项目补贴或者奖励等方式，支持社会组织和个人参与社会科学普及活动，鼓励和扶持社会科学普及产业发展。
鼓励和支持措施的记录
-/
def check_6dc7fcfb8e83_29 : Rule :=
  ⟨"各级人民政府通过政府购买、项目补贴或者奖励等方式，", ["支持"], "社会组织和个人参与社会科学普及活动"⟩
theorem rule_6dc7fcfb8e83_29 (e : Evidence) (f : String → Fact) :
    ((review check_6dc7fcfb8e83_29 e).1 = .recorded ↔
      check_6dc7fcfb8e83_29.verbs ≠ [] ∧ e.scope check_6dc7fcfb8e83_29.context = .yes ∧
      e.sameSubject check_6dc7fcfb8e83_29.subject = .yes ∧
      ∀ v ∈ check_6dc7fcfb8e83_29.verbs, e.measure v check_6dc7fcfb8e83_29.subject = .yes) ∧
    review check_6dc7fcfb8e83_29 {e with outcome := f} = ((review check_6dc7fcfb8e83_29 e).1, f check_6dc7fcfb8e83_29.subject) :=
  ⟨recorded_iff check_6dc7fcfb8e83_29 e, outcome_independent check_6dc7fcfb8e83_29 e f⟩
example : tests check_6dc7fcfb8e83_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第二条（节选）　是国家创新体系的重要组成部分，科学技术普及的主要社会力量，推动科学技术事业发展的重要力量。
地方治理明确措施的记录
-/
def check_4fce27b38f0f_2 : Rule :=
  ⟨"是国家创新体系的重要组成部分，科学技术普及的主要社会力量，", ["推动"], "科学技术事业发展的重要力量"⟩
theorem rule_4fce27b38f0f_2 (e : Evidence) (f : String → Fact) :
    ((review check_4fce27b38f0f_2 e).1 = .recorded ↔
      check_4fce27b38f0f_2.verbs ≠ [] ∧ e.scope check_4fce27b38f0f_2.context = .yes ∧
      e.sameSubject check_4fce27b38f0f_2.subject = .yes ∧
      ∀ v ∈ check_4fce27b38f0f_2.verbs, e.measure v check_4fce27b38f0f_2.subject = .yes) ∧
    review check_4fce27b38f0f_2 {e with outcome := f} = ((review check_4fce27b38f0f_2 e).1, f check_4fce27b38f0f_2.subject) :=
  ⟨recorded_iff check_4fce27b38f0f_2 e, outcome_independent check_4fce27b38f0f_2 e f⟩
example : tests check_4fce27b38f0f_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十二条（节选）　经国务院和省人民政府批准建立的高新技术产业开发区，实行符合国际规范的管理制度。
地方治理明确措施的记录
-/
def check_5f8c0b41b568_22 : Rule :=
  ⟨"经国务院和省人民政府批准建立的高新技术产业开发区，", ["实行"], "符合国际规范的管理制度"⟩
theorem rule_5f8c0b41b568_22 (e : Evidence) (f : String → Fact) :
    ((review check_5f8c0b41b568_22 e).1 = .recorded ↔
      check_5f8c0b41b568_22.verbs ≠ [] ∧ e.scope check_5f8c0b41b568_22.context = .yes ∧
      e.sameSubject check_5f8c0b41b568_22.subject = .yes ∧
      ∀ v ∈ check_5f8c0b41b568_22.verbs, e.measure v check_5f8c0b41b568_22.subject = .yes) ∧
    review check_5f8c0b41b568_22 {e with outcome := f} = ((review check_5f8c0b41b568_22 e).1, f check_5f8c0b41b568_22.subject) :=
  ⟨recorded_iff check_5f8c0b41b568_22 e, outcome_independent check_5f8c0b41b568_22 e f⟩
example : tests check_5f8c0b41b568_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十四条（节选）　河南省科学院院长由理事会聘任，执行理事会决议，对理事会负责，全面负责科研业务和日常管理工作。
地方治理明确措施的记录
-/
def check_beedab703199_14 : Rule :=
  ⟨"河南省科学院院长由理事会聘任，", ["执行"], "理事会决议"⟩
theorem rule_beedab703199_14 (e : Evidence) (f : String → Fact) :
    ((review check_beedab703199_14 e).1 = .recorded ↔
      check_beedab703199_14.verbs ≠ [] ∧ e.scope check_beedab703199_14.context = .yes ∧
      e.sameSubject check_beedab703199_14.subject = .yes ∧
      ∀ v ∈ check_beedab703199_14.verbs, e.measure v check_beedab703199_14.subject = .yes) ∧
    review check_beedab703199_14 {e with outcome := f} = ((review check_beedab703199_14 e).1, f check_beedab703199_14.subject) :=
  ⟨recorded_iff check_beedab703199_14 e, outcome_independent check_beedab703199_14 e f⟩
example : tests check_beedab703199_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第四条（节选）　职业病防治贯彻预防为主的方针，防治结合，综合治理。
方针原则的适用记录
-/
def check_4b98b7353f48_4 : Rule :=
  ⟨"职业病防治", ["贯彻"], "预防为主的方针"⟩
theorem rule_4b98b7353f48_4 (e : Evidence) (f : String → Fact) :
    ((review check_4b98b7353f48_4 e).1 = .recorded ↔
      check_4b98b7353f48_4.verbs ≠ [] ∧ e.scope check_4b98b7353f48_4.context = .yes ∧
      e.sameSubject check_4b98b7353f48_4.subject = .yes ∧
      ∀ v ∈ check_4b98b7353f48_4.verbs, e.measure v check_4b98b7353f48_4.subject = .yes) ∧
    review check_4b98b7353f48_4 {e with outcome := f} = ((review check_4b98b7353f48_4 e).1, f check_4b98b7353f48_4.subject) :=
  ⟨recorded_iff check_4b98b7353f48_4 e, outcome_independent check_4b98b7353f48_4 e f⟩
example : tests check_4b98b7353f48_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第三条（节选）　豫剧的保护传承发展坚持中国共产党的领导，贯彻习近平文化思想，坚持以社会主义核心价值观为引领，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，坚持守正创新，坚持政府主导、部门协同、社会参与。
方针原则的适用记录
-/
def check_53b46cfad359_3 : Rule :=
  ⟨"豫剧的保护传承发展坚持中国共产党的领导，", ["贯彻"], "习近平文化思想"⟩
theorem rule_53b46cfad359_3 (e : Evidence) (f : String → Fact) :
    ((review check_53b46cfad359_3 e).1 = .recorded ↔
      check_53b46cfad359_3.verbs ≠ [] ∧ e.scope check_53b46cfad359_3.context = .yes ∧
      e.sameSubject check_53b46cfad359_3.subject = .yes ∧
      ∀ v ∈ check_53b46cfad359_3.verbs, e.measure v check_53b46cfad359_3.subject = .yes) ∧
    review check_53b46cfad359_3 {e with outcome := f} = ((review check_53b46cfad359_3 e).1, f check_53b46cfad359_3.subject) :=
  ⟨recorded_iff check_53b46cfad359_3 e, outcome_independent check_53b46cfad359_3 e f⟩
example : tests check_53b46cfad359_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
