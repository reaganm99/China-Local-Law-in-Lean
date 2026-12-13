import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十九条（节选）　县级人民政府可以根据本条例制定具体的实施办法。
可选行为逐份记录核对
-/
def check_8cf4d2f42fa4_59 : Rule :=
  ⟨"县级人民政府", .permission, "根据本条例制定具体的实施办法"⟩
theorem rule_8cf4d2f42fa4_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_8cf4d2f42fa4_59 s allSeen xs = positive check_8cf4d2f42fa4_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8cf4d2f42fa4_59 x) ∧
    (review check_8cf4d2f42fa4_59 s allSeen xs = negative check_8cf4d2f42fa4_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8cf4d2f42fa4_59 xs = .no) :=
  ⟨positive_iff check_8cf4d2f42fa4_59 s allSeen xs, negative_iff check_8cf4d2f42fa4_59 s allSeen xs⟩
example : tests check_8cf4d2f42fa4_59 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第二十九条（节选）　国家机关、企业事业单位和其他组织，应当结合本单位实际，建设或者配置相应的体育设施，为职工参与全民健身活动创造条件。
义务履行逐份记录核对
-/
def check_754ec10b081f_29 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", .duty, "结合本单位实际，建设或者配置相应的体育设施，为职工参与全民健身活动创造条件"⟩
theorem rule_754ec10b081f_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_754ec10b081f_29 s allSeen xs = positive check_754ec10b081f_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_754ec10b081f_29 x) ∧
    (review check_754ec10b081f_29 s allSeen xs = negative check_754ec10b081f_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_754ec10b081f_29 xs = .no) :=
  ⟨positive_iff check_754ec10b081f_29 s allSeen xs, negative_iff check_754ec10b081f_29 s allSeen xs⟩
example : tests check_754ec10b081f_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十八条（节选）　公路管理机构、公路经营企业应当推行公路养护管理和养护作业分离，选择具有养护资质的单位承担公路养护作业，实行合同管理。
义务履行逐份记录核对
-/
def check_d932bb9df816_28 : Rule :=
  ⟨"公路管理机构、公路经营企业", .duty, "推行公路养护管理和养护作业分离，选择具有养护资质的单位承担公路养护作业，实行合同管理"⟩
theorem rule_d932bb9df816_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_d932bb9df816_28 s allSeen xs = positive check_d932bb9df816_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d932bb9df816_28 x) ∧
    (review check_d932bb9df816_28 s allSeen xs = negative check_d932bb9df816_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d932bb9df816_28 xs = .no) :=
  ⟨positive_iff check_d932bb9df816_28 s allSeen xs, negative_iff check_d932bb9df816_28 s allSeen xs⟩
example : tests check_d932bb9df816_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七条（节选）　居民委员会、村民委员会应当发挥自治功能和优势，依照法律和本条例规定做好居家社区养老服务及相关工作。
义务履行逐份记录核对
-/
def check_a2b3d4085241_7 : Rule :=
  ⟨"居民委员会、村民委员会", .duty, "发挥自治功能和优势，依照法律和本条例规定做好居家社区养老服务及相关工作"⟩
theorem rule_a2b3d4085241_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_a2b3d4085241_7 s allSeen xs = positive check_a2b3d4085241_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a2b3d4085241_7 x) ∧
    (review check_a2b3d4085241_7 s allSeen xs = negative check_a2b3d4085241_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a2b3d4085241_7 xs = .no) :=
  ⟨positive_iff check_a2b3d4085241_7 s allSeen xs, negative_iff check_a2b3d4085241_7 s allSeen xs⟩
example : tests check_a2b3d4085241_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第三条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位及其他组织（以下统称单位）和个人应当遵守本条例。
义务履行逐份记录核对
-/
def check_b07df037f05a_3 : Rule :=
  ⟨"本省行政区域内的国家机关、社会团体、企业事业单位及其他组织（以下统称单位）和个人", .duty, "遵守本条例"⟩
theorem rule_b07df037f05a_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_b07df037f05a_3 s allSeen xs = positive check_b07df037f05a_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b07df037f05a_3 x) ∧
    (review check_b07df037f05a_3 s allSeen xs = negative check_b07df037f05a_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b07df037f05a_3 xs = .no) :=
  ⟨positive_iff check_b07df037f05a_3 s allSeen xs, negative_iff check_b07df037f05a_3 s allSeen xs⟩
example : tests check_b07df037f05a_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第六条（节选）　地方病病区内的一切单位和个人，应当协助、配合有关部门做好地方病防治工作。
义务履行逐份记录核对
-/
def check_b07df037f05a_6 : Rule :=
  ⟨"地方病病区内的一切单位和个人", .duty, "协助、配合有关部门做好地方病防治工作"⟩
theorem rule_b07df037f05a_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_b07df037f05a_6 s allSeen xs = positive check_b07df037f05a_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b07df037f05a_6 x) ∧
    (review check_b07df037f05a_6 s allSeen xs = negative check_b07df037f05a_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b07df037f05a_6 xs = .no) :=
  ⟨positive_iff check_b07df037f05a_6 s allSeen xs, negative_iff check_b07df037f05a_6 s allSeen xs⟩
example : tests check_b07df037f05a_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十五条（节选）　省人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构。
义务履行逐份记录核对
-/
def check_83bf6fcfef56_95 : Rule :=
  ⟨"省人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构"⟩
theorem rule_83bf6fcfef56_95 (s allSeen : Fact) (xs : List Entry) :
    (review check_83bf6fcfef56_95 s allSeen xs = positive check_83bf6fcfef56_95.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83bf6fcfef56_95 x) ∧
    (review check_83bf6fcfef56_95 s allSeen xs = negative check_83bf6fcfef56_95.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83bf6fcfef56_95 xs = .no) :=
  ⟨positive_iff check_83bf6fcfef56_95 s allSeen xs, negative_iff check_83bf6fcfef56_95 s allSeen xs⟩
example : tests check_83bf6fcfef56_95 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十九条（节选）　房地产交易服务机构和咨询、信息服务机构，应当为用户及时提供各类信息，帮助用户分析房地产市场情况，为用户决策提供服务。
义务履行逐份记录核对
-/
def check_08a127f5685d_39 : Rule :=
  ⟨"房地产交易服务机构和咨询、信息服务机构", .duty, "为用户及时提供各类信息，帮助用户分析房地产市场情况，为用户决策提供服务"⟩
theorem rule_08a127f5685d_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_08a127f5685d_39 s allSeen xs = positive check_08a127f5685d_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_08a127f5685d_39 x) ∧
    (review check_08a127f5685d_39 s allSeen xs = negative check_08a127f5685d_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_08a127f5685d_39 xs = .no) :=
  ⟨positive_iff check_08a127f5685d_39 s allSeen xs, negative_iff check_08a127f5685d_39 s allSeen xs⟩
example : tests check_08a127f5685d_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十五条（节选）　建设单位应当按照所缺的绿地面积缴纳绿地补偿费。
义务履行逐份记录核对
-/
def check_71781dd3b785_15 : Rule :=
  ⟨"建设单位", .duty, "按照所缺的绿地面积缴纳绿地补偿费"⟩
theorem rule_71781dd3b785_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_71781dd3b785_15 s allSeen xs = positive check_71781dd3b785_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_71781dd3b785_15 x) ∧
    (review check_71781dd3b785_15 s allSeen xs = negative check_71781dd3b785_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_71781dd3b785_15 xs = .no) :=
  ⟨positive_iff check_71781dd3b785_15 s allSeen xs, negative_iff check_71781dd3b785_15 s allSeen xs⟩
example : tests check_71781dd3b785_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十四条（节选）　国家机关、社会团体、企业、事业单位和其他组织，可以对本系统、本部门、本单位人员的见义勇为行为给予表彰和奖励。
可选行为逐份记录核对
-/
def check_4ca281ff9f8d_14 : Rule :=
  ⟨"国家机关、社会团体、企业、事业单位和其他组织", .permission, "对本系统、本部门、本单位人员的见义勇为行为给予表彰和奖励"⟩
theorem rule_4ca281ff9f8d_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_4ca281ff9f8d_14 s allSeen xs = positive check_4ca281ff9f8d_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4ca281ff9f8d_14 x) ∧
    (review check_4ca281ff9f8d_14 s allSeen xs = negative check_4ca281ff9f8d_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4ca281ff9f8d_14 xs = .no) :=
  ⟨positive_iff check_4ca281ff9f8d_14 s allSeen xs, negative_iff check_4ca281ff9f8d_14 s allSeen xs⟩
example : tests check_4ca281ff9f8d_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第十四条（节选）　各级财政部门应当会同有关部门把本省的中小银行为小型微型企业提供金融服务的情况纳入考核内容。
义务履行逐份记录核对
-/
def check_4bdb5d66fb2b_14 : Rule :=
  ⟨"各级财政部门", .duty, "会同有关部门把本省的中小银行为小型微型企业提供金融服务的情况纳入考核内容"⟩
theorem rule_4bdb5d66fb2b_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_4bdb5d66fb2b_14 s allSeen xs = positive check_4bdb5d66fb2b_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4bdb5d66fb2b_14 x) ∧
    (review check_4bdb5d66fb2b_14 s allSeen xs = negative check_4bdb5d66fb2b_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4bdb5d66fb2b_14 xs = .no) :=
  ⟨positive_iff check_4bdb5d66fb2b_14 s allSeen xs, negative_iff check_4bdb5d66fb2b_14 s allSeen xs⟩
example : tests check_4bdb5d66fb2b_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三十四条（节选）　学校和教师应当按照国家确定的教育教学内容和课程设置开展教育教学活动，保证达到国家规定的教育教学基本质量要求，培养学生独立思考能力、创新能力和实践能力。
义务履行逐份记录核对
-/
def check_d267e6151080_34 : Rule :=
  ⟨"学校和教师", .duty, "按照国家确定的教育教学内容和课程设置开展教育教学活动，保证达到国家规定的教育教学基本质量要求，培养学生独立思考能力、创新能力和实践能力"⟩
theorem rule_d267e6151080_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_d267e6151080_34 s allSeen xs = positive check_d267e6151080_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d267e6151080_34 x) ∧
    (review check_d267e6151080_34 s allSeen xs = negative check_d267e6151080_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d267e6151080_34 xs = .no) :=
  ⟨positive_iff check_d267e6151080_34 s allSeen xs, negative_iff check_d267e6151080_34 s allSeen xs⟩
example : tests check_d267e6151080_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十二条（节选）　村民委员会和村集体经济组织，应当支持、帮助村农业技术推广服务组织和农民技术人员开展工作。
义务履行逐份记录核对
-/
def check_62363bf19671_12 : Rule :=
  ⟨"村民委员会和村集体经济组织", .duty, "支持、帮助村农业技术推广服务组织和农民技术人员开展工作"⟩
theorem rule_62363bf19671_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_62363bf19671_12 s allSeen xs = positive check_62363bf19671_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_62363bf19671_12 x) ∧
    (review check_62363bf19671_12 s allSeen xs = negative check_62363bf19671_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_62363bf19671_12 xs = .no) :=
  ⟨positive_iff check_62363bf19671_12 s allSeen xs, negative_iff check_62363bf19671_12 s allSeen xs⟩
example : tests check_62363bf19671_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十九条（节选）　各级农业技术推广机构应根据当地实际情况，选定农业技术推广项目组织实施。
义务履行逐份记录核对
-/
def check_62363bf19671_19 : Rule :=
  ⟨"各级农业技术推广机构", .duty, "根据当地实际情况，选定农业技术推广项目组织实施"⟩
theorem rule_62363bf19671_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_62363bf19671_19 s allSeen xs = positive check_62363bf19671_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_62363bf19671_19 x) ∧
    (review check_62363bf19671_19 s allSeen xs = negative check_62363bf19671_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_62363bf19671_19 xs = .no) :=
  ⟨positive_iff check_62363bf19671_19 s allSeen xs, negative_iff check_62363bf19671_19 s allSeen xs⟩
example : tests check_62363bf19671_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十一条（节选）　人民政府、监察委员会、人民法院、人民检察院应当在决议规定的期限内，向常务委员会报告决议的执行情况。
义务履行逐份记录核对
-/
def check_221747cf4789_61 : Rule :=
  ⟨"人民政府、监察委员会、人民法院、人民检察院", .duty, "在决议规定的期限内，向常务委员会报告决议的执行情况"⟩
theorem rule_221747cf4789_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_221747cf4789_61 s allSeen xs = positive check_221747cf4789_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_221747cf4789_61 x) ∧
    (review check_221747cf4789_61 s allSeen xs = negative check_221747cf4789_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_221747cf4789_61 xs = .no) :=
  ⟨positive_iff check_221747cf4789_61 s allSeen xs, negative_iff check_221747cf4789_61 s allSeen xs⟩
example : tests check_221747cf4789_61 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第七条（节选）　工会、共产主义青年团、残疾人联合会等群团组织应当在各自的工作范围内做好维护妇女权益工作。
义务履行逐份记录核对
-/
def check_14f4b20b85f3_7 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等群团组织", .duty, "在各自的工作范围内做好维护妇女权益工作"⟩
theorem rule_14f4b20b85f3_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_14f4b20b85f3_7 s allSeen xs = positive check_14f4b20b85f3_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14f4b20b85f3_7 x) ∧
    (review check_14f4b20b85f3_7 s allSeen xs = negative check_14f4b20b85f3_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14f4b20b85f3_7 xs = .no) :=
  ⟨positive_iff check_14f4b20b85f3_7 s allSeen xs, negative_iff check_14f4b20b85f3_7 s allSeen xs⟩
example : tests check_14f4b20b85f3_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二条（节选）　本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会，应当遵守本办法。
义务履行逐份记录核对
-/
def check_1e5dcf0eaa52_2 : Rule :=
  ⟨"本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会", .duty, "遵守本办法"⟩
theorem rule_1e5dcf0eaa52_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_1e5dcf0eaa52_2 s allSeen xs = positive check_1e5dcf0eaa52_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1e5dcf0eaa52_2 x) ∧
    (review check_1e5dcf0eaa52_2 s allSeen xs = negative check_1e5dcf0eaa52_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1e5dcf0eaa52_2 xs = .no) :=
  ⟨positive_iff check_1e5dcf0eaa52_2 s allSeen xs, negative_iff check_1e5dcf0eaa52_2 s allSeen xs⟩
example : tests check_1e5dcf0eaa52_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十八条（节选）　科技、工业信息等部门应当鼓励和扶持无障碍辅助设备的研发和推广使用。
义务履行逐份记录核对
-/
def check_bed25dc007e5_48 : Rule :=
  ⟨"科技、工业信息等部门", .duty, "鼓励和扶持无障碍辅助设备的研发和推广使用"⟩
theorem rule_bed25dc007e5_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_bed25dc007e5_48 s allSeen xs = positive check_bed25dc007e5_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bed25dc007e5_48 x) ∧
    (review check_bed25dc007e5_48 s allSeen xs = negative check_bed25dc007e5_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bed25dc007e5_48 xs = .no) :=
  ⟨positive_iff check_bed25dc007e5_48 s allSeen xs, negative_iff check_bed25dc007e5_48 s allSeen xs⟩
example : tests check_bed25dc007e5_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第四十四条（节选）　乡（镇）人民政府、街道办事处和社区以及居民委员会、村民委员会应当为老年人交流和心理服务提供场所，组织做好老年人特别是单独居住的老年人的心理关爱工作。
义务履行逐份记录核对
-/
def check_d8db80da7842_44 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和社区以及居民委员会、村民委员会", .duty, "为老年人交流和心理服务提供场所，组织做好老年人特别是单独居住的老年人的心理关爱工作"⟩
theorem rule_d8db80da7842_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_d8db80da7842_44 s allSeen xs = positive check_d8db80da7842_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d8db80da7842_44 x) ∧
    (review check_d8db80da7842_44 s allSeen xs = negative check_d8db80da7842_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d8db80da7842_44 xs = .no) :=
  ⟨positive_iff check_d8db80da7842_44 s allSeen xs, negative_iff check_d8db80da7842_44 s allSeen xs⟩
example : tests check_d8db80da7842_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十五条（节选）　临时占用草原的单位或者个人应当与草原所有者、使用者或者承包经营者签订补偿协议。
义务履行逐份记录核对
-/
def check_f7d01ea47b07_35 : Rule :=
  ⟨"临时占用草原的单位或者个人", .duty, "与草原所有者、使用者或者承包经营者签订补偿协议"⟩
theorem rule_f7d01ea47b07_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_f7d01ea47b07_35 s allSeen xs = positive check_f7d01ea47b07_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f7d01ea47b07_35 x) ∧
    (review check_f7d01ea47b07_35 s allSeen xs = negative check_f7d01ea47b07_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f7d01ea47b07_35 xs = .no) :=
  ⟨positive_iff check_f7d01ea47b07_35 s allSeen xs, negative_iff check_f7d01ea47b07_35 s allSeen xs⟩
example : tests check_f7d01ea47b07_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十条（节选）　有关机关或者单位应当在三日以内将协商情况和结果告知主管机关。
义务履行逐份记录核对
-/
def check_a67d45cffd37_10 : Rule :=
  ⟨"有关机关或者单位", .duty, "在三日以内将协商情况和结果告知主管机关"⟩
theorem rule_a67d45cffd37_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_a67d45cffd37_10 s allSeen xs = positive check_a67d45cffd37_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a67d45cffd37_10 x) ∧
    (review check_a67d45cffd37_10 s allSeen xs = negative check_a67d45cffd37_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a67d45cffd37_10 xs = .no) :=
  ⟨positive_iff check_a67d45cffd37_10 s allSeen xs, negative_iff check_a67d45cffd37_10 s allSeen xs⟩
example : tests check_a67d45cffd37_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第七条（节选）　用人单位应当依照本条例以及法律、法规的规定，保障劳动者的合法权益，承担促进就业的社会责任。
义务履行逐份记录核对
-/
def check_561be661a124_7 : Rule :=
  ⟨"用人单位", .duty, "依照本条例以及法律、法规的规定，保障劳动者的合法权益，承担促进就业的社会责任"⟩
theorem rule_561be661a124_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_561be661a124_7 s allSeen xs = positive check_561be661a124_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_561be661a124_7 x) ∧
    (review check_561be661a124_7 s allSeen xs = negative check_561be661a124_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_561be661a124_7 xs = .no) :=
  ⟨positive_iff check_561be661a124_7 s allSeen xs, negative_iff check_561be661a124_7 s allSeen xs⟩
example : tests check_561be661a124_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第二十六条（节选）　县级以上人力资源和社会保障、教育等行政部门应当根据本行政区域的就业形势和特点，组织公共就业服务机构、学校定期举办面向大中专院校毕业生、失业人员、进城或者返乡农村劳动者等的各类招聘活动，为劳动者提供免费集中就业指导服务。
义务履行逐份记录核对
-/
def check_561be661a124_26 : Rule :=
  ⟨"县级以上人力资源和社会保障、教育等行政部门", .duty, "根据本行政区域的就业形势和特点，组织公共就业服务机构、学校定期举办面向大中专院校毕业生、失业人员、进城或者返乡农村劳动者等的各类招聘活动，为劳动者提供免费集中就业指导服务"⟩
theorem rule_561be661a124_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_561be661a124_26 s allSeen xs = positive check_561be661a124_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_561be661a124_26 x) ∧
    (review check_561be661a124_26 s allSeen xs = negative check_561be661a124_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_561be661a124_26 xs = .no) :=
  ⟨positive_iff check_561be661a124_26 s allSeen xs, negative_iff check_561be661a124_26 s allSeen xs⟩
example : tests check_561be661a124_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十七条（节选）　金融行政管理部门、县级以上人力资源和社会保障行政部门、财政部门应当相互配合，加强对小额担保贷款业务的指导、监督和管理，推进小额担保贷款工作。
义务履行逐份记录核对
-/
def check_561be661a124_57 : Rule :=
  ⟨"金融行政管理部门、县级以上人力资源和社会保障行政部门、财政部门", .duty, "相互配合，加强对小额担保贷款业务的指导、监督和管理，推进小额担保贷款工作"⟩
theorem rule_561be661a124_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_561be661a124_57 s allSeen xs = positive check_561be661a124_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_561be661a124_57 x) ∧
    (review check_561be661a124_57 s allSeen xs = negative check_561be661a124_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_561be661a124_57 xs = .no) :=
  ⟨positive_iff check_561be661a124_57 s allSeen xs, negative_iff check_561be661a124_57 s allSeen xs⟩
example : tests check_561be661a124_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十条（节选）　会员不足二十五人的基层工会，可以在职工中推选工会劳动法律监督员，承担本单位工会劳动法律监督具体工作。
可选行为逐份记录核对
-/
def check_30978083a6d0_10 : Rule :=
  ⟨"会员不足二十五人的基层工会", .permission, "在职工中推选工会劳动法律监督员，承担本单位工会劳动法律监督具体工作"⟩
theorem rule_30978083a6d0_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_30978083a6d0_10 s allSeen xs = positive check_30978083a6d0_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_30978083a6d0_10 x) ∧
    (review check_30978083a6d0_10 s allSeen xs = negative check_30978083a6d0_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_30978083a6d0_10 xs = .no) :=
  ⟨positive_iff check_30978083a6d0_10 s allSeen xs, negative_iff check_30978083a6d0_10 s allSeen xs⟩
example : tests check_30978083a6d0_10 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十五条（节选）　延安市、县（市、区）文物行政主管部门应当对延安革命旧址的迁移、拆除、修缮等情况，建立记录档案。
义务履行逐份记录核对
-/
def check_d3a5f625d69f_25 : Rule :=
  ⟨"延安市、县（市、区）文物行政主管部门", .duty, "对延安革命旧址的迁移、拆除、修缮等情况，建立记录档案"⟩
theorem rule_d3a5f625d69f_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3a5f625d69f_25 s allSeen xs = positive check_d3a5f625d69f_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3a5f625d69f_25 x) ∧
    (review check_d3a5f625d69f_25 s allSeen xs = negative check_d3a5f625d69f_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3a5f625d69f_25 xs = .no) :=
  ⟨positive_iff check_d3a5f625d69f_25 s allSeen xs, negative_iff check_d3a5f625d69f_25 s allSeen xs⟩
example : tests check_d3a5f625d69f_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十六条（节选）　延安市、县（市、区）人民政府应当在保证革命旧址安全和历史风貌完整的前提下，创新革命旧址展示与利用方式，推动集中连片保护利用。
义务履行逐份记录核对
-/
def check_d3a5f625d69f_26 : Rule :=
  ⟨"延安市、县（市、区）人民政府", .duty, "在保证革命旧址安全和历史风貌完整的前提下，创新革命旧址展示与利用方式，推动集中连片保护利用"⟩
theorem rule_d3a5f625d69f_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3a5f625d69f_26 s allSeen xs = positive check_d3a5f625d69f_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3a5f625d69f_26 x) ∧
    (review check_d3a5f625d69f_26 s allSeen xs = negative check_d3a5f625d69f_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3a5f625d69f_26 xs = .no) :=
  ⟨positive_iff check_d3a5f625d69f_26 s allSeen xs, negative_iff check_d3a5f625d69f_26 s allSeen xs⟩
example : tests check_d3a5f625d69f_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十五条（节选）　省住房和城乡建设主管部门应根据国家有关规定和建筑材料的价格以及人工、机械费用的变化情况，定期调整建设工程的价格预测系数、价格结算系数、预算定额、费用定额以及计价办法。
义务履行逐份记录核对
-/
def check_7e62a9b07b49_25 : Rule :=
  ⟨"省住房和城乡建设主管部门", .duty, "根据国家有关规定和建筑材料的价格以及人工、机械费用的变化情况，定期调整建设工程的价格预测系数、价格结算系数、预算定额、费用定额以及计价办法"⟩
theorem rule_7e62a9b07b49_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_7e62a9b07b49_25 s allSeen xs = positive check_7e62a9b07b49_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7e62a9b07b49_25 x) ∧
    (review check_7e62a9b07b49_25 s allSeen xs = negative check_7e62a9b07b49_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7e62a9b07b49_25 xs = .no) :=
  ⟨positive_iff check_7e62a9b07b49_25 s allSeen xs, negative_iff check_7e62a9b07b49_25 s allSeen xs⟩
example : tests check_7e62a9b07b49_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十二条（节选）　发展和改革、生态环境等行政主管部门应当为企业开展节能量交易、排污权交易提供公共服务。
义务履行逐份记录核对
-/
def check_3d8e0b707c23_22 : Rule :=
  ⟨"发展和改革、生态环境等行政主管部门", .duty, "为企业开展节能量交易、排污权交易提供公共服务"⟩
theorem rule_3d8e0b707c23_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_3d8e0b707c23_22 s allSeen xs = positive check_3d8e0b707c23_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3d8e0b707c23_22 x) ∧
    (review check_3d8e0b707c23_22 s allSeen xs = negative check_3d8e0b707c23_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3d8e0b707c23_22 xs = .no) :=
  ⟨positive_iff check_3d8e0b707c23_22 s allSeen xs, negative_iff check_3d8e0b707c23_22 s allSeen xs⟩
example : tests check_3d8e0b707c23_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十九条（节选）　标准化行政主管部门可以根据有关主管部门的建议等，作出项目变更或者终止决定。
可选行为逐份记录核对
-/
def check_68fd06760ad0_19 : Rule :=
  ⟨"标准化行政主管部门", .permission, "根据有关主管部门的建议等，作出项目变更或者终止决定"⟩
theorem rule_68fd06760ad0_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_68fd06760ad0_19 s allSeen xs = positive check_68fd06760ad0_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68fd06760ad0_19 x) ∧
    (review check_68fd06760ad0_19 s allSeen xs = negative check_68fd06760ad0_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68fd06760ad0_19 xs = .no) :=
  ⟨positive_iff check_68fd06760ad0_19 s allSeen xs, negative_iff check_68fd06760ad0_19 s allSeen xs⟩
example : tests check_68fd06760ad0_19 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十三条（节选）　企业可以根据需要自行制定企业标准，或者与其他企业联合制定企业标准。
可选行为逐份记录核对
-/
def check_68fd06760ad0_23 : Rule :=
  ⟨"企业", .permission, "根据需要自行制定企业标准，或者与其他企业联合制定企业标准"⟩
theorem rule_68fd06760ad0_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_68fd06760ad0_23 s allSeen xs = positive check_68fd06760ad0_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68fd06760ad0_23 x) ∧
    (review check_68fd06760ad0_23 s allSeen xs = negative check_68fd06760ad0_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68fd06760ad0_23 xs = .no) :=
  ⟨positive_iff check_68fd06760ad0_23 s allSeen xs, negative_iff check_68fd06760ad0_23 s allSeen xs⟩
example : tests check_68fd06760ad0_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十三条（节选）　省、设区的市有关主管部门应当对本部门、本行业的地方标准提出继续有效、修订或者废止的复审建议，报本级标准化行政主管部门确定。
义务履行逐份记录核对
-/
def check_68fd06760ad0_33 : Rule :=
  ⟨"省、设区的市有关主管部门", .duty, "对本部门、本行业的地方标准提出继续有效、修订或者废止的复审建议，报本级标准化行政主管部门确定"⟩
theorem rule_68fd06760ad0_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_68fd06760ad0_33 s allSeen xs = positive check_68fd06760ad0_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68fd06760ad0_33 x) ∧
    (review check_68fd06760ad0_33 s allSeen xs = negative check_68fd06760ad0_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68fd06760ad0_33 xs = .no) :=
  ⟨positive_iff check_68fd06760ad0_33 s allSeen xs, negative_iff check_68fd06760ad0_33 s allSeen xs⟩
example : tests check_68fd06760ad0_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十四条（节选）　本级人民政府应当指定专人听取意见，回答询问，并根据代表团或者代表小组的要求介绍有关情况。
义务履行逐份记录核对
-/
def check_5eb254539494_14 : Rule :=
  ⟨"本级人民政府", .duty, "指定专人听取意见，回答询问，并根据代表团或者代表小组的要求介绍有关情况"⟩
theorem rule_5eb254539494_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_5eb254539494_14 s allSeen xs = positive check_5eb254539494_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5eb254539494_14 x) ∧
    (review check_5eb254539494_14 s allSeen xs = negative check_5eb254539494_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5eb254539494_14 xs = .no) :=
  ⟨positive_iff check_5eb254539494_14 s allSeen xs, negative_iff check_5eb254539494_14 s allSeen xs⟩
example : tests check_5eb254539494_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第三十八条（节选）　公证机构、司法鉴定机构应当对受援人减收或者免收公证费、鉴定费。
义务履行逐份记录核对
-/
def check_2567c2f6331b_38 : Rule :=
  ⟨"公证机构、司法鉴定机构", .duty, "对受援人减收或者免收公证费、鉴定费"⟩
theorem rule_2567c2f6331b_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_2567c2f6331b_38 s allSeen xs = positive check_2567c2f6331b_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2567c2f6331b_38 x) ∧
    (review check_2567c2f6331b_38 s allSeen xs = negative check_2567c2f6331b_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2567c2f6331b_38 xs = .no) :=
  ⟨positive_iff check_2567c2f6331b_38 s allSeen xs, negative_iff check_2567c2f6331b_38 s allSeen xs⟩
example : tests check_2567c2f6331b_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十九条（节选）　电子商务、寄递、外卖等行业经营者，应当减少包装物的使用，优先使用电子运单和可重复使用、易回收利用的包装箱（袋）等包装产品，主动回收利用包装物。
义务履行逐份记录核对
-/
def check_8c4495325ef9_19 : Rule :=
  ⟨"电子商务、寄递、外卖等行业经营者", .duty, "减少包装物的使用，优先使用电子运单和可重复使用、易回收利用的包装箱（袋）等包装产品，主动回收利用包装物"⟩
theorem rule_8c4495325ef9_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_8c4495325ef9_19 s allSeen xs = positive check_8c4495325ef9_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8c4495325ef9_19 x) ∧
    (review check_8c4495325ef9_19 s allSeen xs = negative check_8c4495325ef9_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8c4495325ef9_19 xs = .no) :=
  ⟨positive_iff check_8c4495325ef9_19 s allSeen xs, negative_iff check_8c4495325ef9_19 s allSeen xs⟩
example : tests check_8c4495325ef9_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十六条（节选）　工会、共青团、妇联等群众团体应当发挥各自的组织优势，开展多种形式的群众性科普活动。
义务履行逐份记录核对
-/
def check_e3264b2340ff_16 : Rule :=
  ⟨"工会、共青团、妇联等群众团体", .duty, "发挥各自的组织优势，开展多种形式的群众性科普活动"⟩
theorem rule_e3264b2340ff_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3264b2340ff_16 s allSeen xs = positive check_e3264b2340ff_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3264b2340ff_16 x) ∧
    (review check_e3264b2340ff_16 s allSeen xs = negative check_e3264b2340ff_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3264b2340ff_16 xs = .no) :=
  ⟨positive_iff check_e3264b2340ff_16 s allSeen xs, negative_iff check_e3264b2340ff_16 s allSeen xs⟩
example : tests check_e3264b2340ff_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十一条（节选）　各级人民政府、有关部门和企业事业单位应当采取措施，逐步改善科普工作条件。
义务履行逐份记录核对
-/
def check_e3264b2340ff_21 : Rule :=
  ⟨"各级人民政府、有关部门和企业事业单位", .duty, "采取措施，逐步改善科普工作条件"⟩
theorem rule_e3264b2340ff_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3264b2340ff_21 s allSeen xs = positive check_e3264b2340ff_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3264b2340ff_21 x) ∧
    (review check_e3264b2340ff_21 s allSeen xs = negative check_e3264b2340ff_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3264b2340ff_21 xs = .no) :=
  ⟨positive_iff check_e3264b2340ff_21 s allSeen xs, negative_iff check_e3264b2340ff_21 s allSeen xs⟩
example : tests check_e3264b2340ff_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十七条（节选）　企业应当向职工普及与生产经营、劳动保护等有关的科技知识；
义务履行逐份记录核对
-/
def check_e3264b2340ff_27 : Rule :=
  ⟨"企业", .duty, "向职工普及与生产经营、劳动保护等有关的科技知识"⟩
theorem rule_e3264b2340ff_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3264b2340ff_27 s allSeen xs = positive check_e3264b2340ff_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3264b2340ff_27 x) ∧
    (review check_e3264b2340ff_27 s allSeen xs = negative check_e3264b2340ff_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3264b2340ff_27 xs = .no) :=
  ⟨positive_iff check_e3264b2340ff_27 s allSeen xs, negative_iff check_e3264b2340ff_27 s allSeen xs⟩
example : tests check_e3264b2340ff_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第三条（节选）　县级以上人民政府有关部门和机构应当协助计量行政管理部门实施本条例。
义务履行逐份记录核对
-/
def check_8f2b8b2069c3_3 : Rule :=
  ⟨"县级以上人民政府有关部门和机构", .duty, "协助计量行政管理部门实施本条例"⟩
theorem rule_8f2b8b2069c3_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_8f2b8b2069c3_3 s allSeen xs = positive check_8f2b8b2069c3_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8f2b8b2069c3_3 x) ∧
    (review check_8f2b8b2069c3_3 s allSeen xs = negative check_8f2b8b2069c3_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8f2b8b2069c3_3 xs = .no) :=
  ⟨positive_iff check_8f2b8b2069c3_3 s allSeen xs, negative_iff check_8f2b8b2069c3_3 s allSeen xs⟩
example : tests check_8f2b8b2069c3_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十三条（节选）　制造、修理计量器具的企业事业单位，应当具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备。
义务履行逐份记录核对
-/
def check_8f2b8b2069c3_13 : Rule :=
  ⟨"制造、修理计量器具的企业事业单位", .duty, "具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备"⟩
theorem rule_8f2b8b2069c3_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_8f2b8b2069c3_13 s allSeen xs = positive check_8f2b8b2069c3_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8f2b8b2069c3_13 x) ∧
    (review check_8f2b8b2069c3_13 s allSeen xs = negative check_8f2b8b2069c3_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8f2b8b2069c3_13 xs = .no) :=
  ⟨positive_iff check_8f2b8b2069c3_13 s allSeen xs, negative_iff check_8f2b8b2069c3_13 s allSeen xs⟩
example : tests check_8f2b8b2069c3_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十四条（节选）　国家机关、社会团体、企业事业单位、住宅区物业服务企业以及其他组织，应当为邮政企业、快递企业投递邮件、快件提供便利，保障邮件、快件的正常投递。
义务履行逐份记录核对
-/
def check_1dd78c77459d_54 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、住宅区物业服务企业以及其他组织", .duty, "为邮政企业、快递企业投递邮件、快件提供便利，保障邮件、快件的正常投递"⟩
theorem rule_1dd78c77459d_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_1dd78c77459d_54 s allSeen xs = positive check_1dd78c77459d_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1dd78c77459d_54 x) ∧
    (review check_1dd78c77459d_54 s allSeen xs = negative check_1dd78c77459d_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1dd78c77459d_54 xs = .no) :=
  ⟨positive_iff check_1dd78c77459d_54 s allSeen xs, negative_iff check_1dd78c77459d_54 s allSeen xs⟩
example : tests check_1dd78c77459d_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
