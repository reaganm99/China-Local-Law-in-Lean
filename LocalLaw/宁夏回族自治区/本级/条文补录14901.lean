import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十一条（节选）　县级以上人民政府医疗保障部门应当按照法定价格管理权限，合理确定中医医疗服务收费项目和标准，并实行动态调整。
明示主体的整句履行义务
-/
def check_76a53ed93c63_51 : Rule :=
  ⟨"县级以上人民政府医疗保障部门", "县级以上人民政府医疗保障部门", "", "按照法定价格管理权限，合理确定中医医疗服务收费项目和标准，并实行动态调整", .duty⟩
theorem rule_76a53ed93c63_51 (e : Evidence) :
    review check_76a53ed93c63_51 e = outcome check_76a53ed93c63_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_51.context = .yes ∧ e.party check_76a53ed93c63_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_51.action = .yes ∧ qualification check_76a53ed93c63_51 e = .yes :=
  review_iff check_76a53ed93c63_51 e
example : tests check_76a53ed93c63_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十九条（节选）　各级人民政府及科技、农业农村等部门应当培养农技推广人才，稳定公益性农技推广队伍，支持科技特派员、农技推广人员等为农户、家庭农场、农民专业合作社和农业企业等提供技术服务，按照规定保障科技特派员、农技推广人员岗位竞聘、培训考核、获取报酬等权益。
明示主体的整句履行义务
-/
def check_c19e42ea53c4_29 : Rule :=
  ⟨"各级人民政府及科技、农业农村等部门", "各级人民政府及科技、农业农村等部门", "", "培养农技推广人才，稳定公益性农技推广队伍，支持科技特派员、农技推广人员等为农户、家庭农场、农民专业合作社和农业企业等提供技术服务，按照规定保障科技特派员、农技推广人员岗位竞聘、培训考核、获取报酬等权益", .duty⟩
theorem rule_c19e42ea53c4_29 (e : Evidence) :
    review check_c19e42ea53c4_29 e = outcome check_c19e42ea53c4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_29.context = .yes ∧ e.party check_c19e42ea53c4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_29.action = .yes ∧ qualification check_c19e42ea53c4_29 e = .yes :=
  review_iff check_c19e42ea53c4_29 e
example : tests check_c19e42ea53c4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十五条（节选）　交通运输主管部门应当加强与公安、自然资源、生态环境、住房城乡建设、文化和旅游等相关部门的协作配合，建立健全跨部门执法协作和综合监管工作机制。
明示主体的整句履行义务
-/
def check_8c9d85b768dd_25 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "", "加强与公安、自然资源、生态环境、住房城乡建设、文化和旅游等相关部门的协作配合，建立健全跨部门执法协作和综合监管工作机制", .duty⟩
theorem rule_8c9d85b768dd_25 (e : Evidence) :
    review check_8c9d85b768dd_25 e = outcome check_8c9d85b768dd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9d85b768dd_25.context = .yes ∧ e.party check_8c9d85b768dd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9d85b768dd_25.action = .yes ∧ qualification check_8c9d85b768dd_25 e = .yes :=
  review_iff check_8c9d85b768dd_25 e
example : tests check_8c9d85b768dd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十七条（节选）　交通运输主管部门应当加强与人民法院、人民检察院和公安机关的协调配合，建立健全信息共享、案情通报、案件移送等制度，推动交通运输综合行政执法与刑事司法双向衔接。
明示主体的整句履行义务
-/
def check_8c9d85b768dd_27 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "", "加强与人民法院、人民检察院和公安机关的协调配合，建立健全信息共享、案情通报、案件移送等制度，推动交通运输综合行政执法与刑事司法双向衔接", .duty⟩
theorem rule_8c9d85b768dd_27 (e : Evidence) :
    review check_8c9d85b768dd_27 e = outcome check_8c9d85b768dd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9d85b768dd_27.context = .yes ∧ e.party check_8c9d85b768dd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9d85b768dd_27.action = .yes ∧ qualification check_8c9d85b768dd_27 e = .yes :=
  review_iff check_8c9d85b768dd_27 e
example : tests check_8c9d85b768dd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十条（节选）　县级以上人民政府应当建立健全出生人口监测和预警机制，及时对公民的婚姻、家庭、出生、迁移、死亡变动情况进行登记，科学预测出生人口变动趋势。
明示主体的整句履行义务
-/
def check_d5e54530b5b8_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全出生人口监测和预警机制，及时对公民的婚姻、家庭、出生、迁移、死亡变动情况进行登记，科学预测出生人口变动趋势", .duty⟩
theorem rule_d5e54530b5b8_10 (e : Evidence) :
    review check_d5e54530b5b8_10 e = outcome check_d5e54530b5b8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_10.context = .yes ∧ e.party check_d5e54530b5b8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_10.action = .yes ∧ qualification check_d5e54530b5b8_10 e = .yes :=
  review_iff check_d5e54530b5b8_10 e
example : tests check_d5e54530b5b8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十七条（节选）　景区、车站、机场、公园、商场等公共场所和女职工比较多的用人单位应当配置母婴设施，为婴幼儿照护、哺乳提供便利条件。
明示主体的整句履行义务
-/
def check_d5e54530b5b8_17 : Rule :=
  ⟨"景区、车站、机场、公园、商场等公共场所和女职工比较多的用人单位", "景区、车站、机场、公园、商场等公共场所和女职工比较多的用人单位", "", "配置母婴设施，为婴幼儿照护、哺乳提供便利条件", .duty⟩
theorem rule_d5e54530b5b8_17 (e : Evidence) :
    review check_d5e54530b5b8_17 e = outcome check_d5e54530b5b8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_17.context = .yes ∧ e.party check_d5e54530b5b8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_17.action = .yes ∧ qualification check_d5e54530b5b8_17 e = .yes :=
  review_iff check_d5e54530b5b8_17 e
example : tests check_d5e54530b5b8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十二条（节选）　从事计划生育技术服务的医疗卫生机构应当公示免费技术服务项目。
明示主体的整句履行义务
-/
def check_d5e54530b5b8_32 : Rule :=
  ⟨"从事计划生育技术服务的医疗卫生机构", "从事计划生育技术服务的医疗卫生机构", "", "公示免费技术服务项目", .duty⟩
theorem rule_d5e54530b5b8_32 (e : Evidence) :
    review check_d5e54530b5b8_32 e = outcome check_d5e54530b5b8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_32.context = .yes ∧ e.party check_d5e54530b5b8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_32.action = .yes ∧ qualification check_d5e54530b5b8_32 e = .yes :=
  review_iff check_d5e54530b5b8_32 e
example : tests check_d5e54530b5b8_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十六条（节选）　县级以上人民政府应当合理设置教育、医疗、养老、托育等服务机构，健全公共服务体系，提高公共服务水平。
明示主体的整句履行义务
-/
def check_5c38f80eb4a8_46 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "合理设置教育、医疗、养老、托育等服务机构，健全公共服务体系，提高公共服务水平", .duty⟩
theorem rule_5c38f80eb4a8_46 (e : Evidence) :
    review check_5c38f80eb4a8_46 e = outcome check_5c38f80eb4a8_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_46.context = .yes ∧ e.party check_5c38f80eb4a8_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_46.action = .yes ∧ qualification check_5c38f80eb4a8_46 e = .yes :=
  review_iff check_5c38f80eb4a8_46 e
example : tests check_5c38f80eb4a8_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十五条（节选）　县级以上人民政府有关部门应当整合律师、公证、司法鉴定、调解、法律援助等公共法律服务资源，加大涉外法律人才的培养，为市场主体提供高质量法律服务。
明示主体的整句履行义务
-/
def check_5c38f80eb4a8_65 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "整合律师、公证、司法鉴定、调解、法律援助等公共法律服务资源，加大涉外法律人才的培养，为市场主体提供高质量法律服务", .duty⟩
theorem rule_5c38f80eb4a8_65 (e : Evidence) :
    review check_5c38f80eb4a8_65 e = outcome check_5c38f80eb4a8_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_65.context = .yes ∧ e.party check_5c38f80eb4a8_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_65.action = .yes ∧ qualification check_5c38f80eb4a8_65 e = .yes :=
  review_iff check_5c38f80eb4a8_65 e
example : tests check_5c38f80eb4a8_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十八条（节选）　县级以上人民政府应当加强竞技体育后备人才的选拔、培养和引进，鼓励和支持体育组织、学校、企业事业单位等组建高水平运动队，培养和输送优秀的竞技体育后备人才。
明示主体的整句履行义务
-/
def check_d998ad322815_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强竞技体育后备人才的选拔、培养和引进，鼓励和支持体育组织、学校、企业事业单位等组建高水平运动队，培养和输送优秀的竞技体育后备人才", .duty⟩
theorem rule_d998ad322815_28 (e : Evidence) :
    review check_d998ad322815_28 e = outcome check_d998ad322815_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d998ad322815_28.context = .yes ∧ e.party check_d998ad322815_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d998ad322815_28.action = .yes ∧ qualification check_d998ad322815_28 e = .yes :=
  review_iff check_d998ad322815_28 e
example : tests check_d998ad322815_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当为运动员接受文化教育提供保障，对优秀运动员的升学和就业按照有关规定予以优待。
明示主体的整句履行义务
-/
def check_d998ad322815_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "为运动员接受文化教育提供保障，对优秀运动员的升学和就业按照有关规定予以优待", .duty⟩
theorem rule_d998ad322815_29 (e : Evidence) :
    review check_d998ad322815_29 e = outcome check_d998ad322815_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d998ad322815_29.context = .yes ∧ e.party check_d998ad322815_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d998ad322815_29.action = .yes ∧ qualification check_d998ad322815_29 e = .yes :=
  review_iff check_d998ad322815_29 e
example : tests check_d998ad322815_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当加强对退役运动员的职业技能培训和社会保障，通过向用人单位推荐、提供就业岗位等方式，帮助退役运动员实现就业、创业。
明示主体的整句履行义务
-/
def check_d998ad322815_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加强对退役运动员的职业技能培训和社会保障，通过向用人单位推荐、提供就业岗位等方式，帮助退役运动员实现就业、创业", .duty⟩
theorem rule_d998ad322815_30 (e : Evidence) :
    review check_d998ad322815_30 e = outcome check_d998ad322815_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d998ad322815_30.context = .yes ∧ e.party check_d998ad322815_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d998ad322815_30.action = .yes ∧ qualification check_d998ad322815_30 e = .yes :=
  review_iff check_d998ad322815_30 e
example : tests check_d998ad322815_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十六条（节选）　设区的市、县（市、区）人民政府应当制定供热突发事件应急预案，建立相应的组织指挥系统和保障体系。
明示主体的整句履行义务
-/
def check_99fc5d1f9424_46 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "制定供热突发事件应急预案，建立相应的组织指挥系统和保障体系", .duty⟩
theorem rule_99fc5d1f9424_46 (e : Evidence) :
    review check_99fc5d1f9424_46 e = outcome check_99fc5d1f9424_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc5d1f9424_46.context = .yes ∧ e.party check_99fc5d1f9424_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc5d1f9424_46.action = .yes ∧ qualification check_99fc5d1f9424_46 e = .yes :=
  review_iff check_99fc5d1f9424_46 e
example : tests check_99fc5d1f9424_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十九条（节选）　电力行政主管部门应当建立健全电力行政监督检查制度和电力安全预警机制，加强供用电安全监督检查。
明示主体的整句履行义务
-/
def check_83a6481c4672_39 : Rule :=
  ⟨"电力行政主管部门", "电力行政主管部门", "", "建立健全电力行政监督检查制度和电力安全预警机制，加强供用电安全监督检查", .duty⟩
theorem rule_83a6481c4672_39 (e : Evidence) :
    review check_83a6481c4672_39 e = outcome check_83a6481c4672_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_39.context = .yes ∧ e.party check_83a6481c4672_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_39.action = .yes ∧ qualification check_83a6481c4672_39 e = .yes :=
  review_iff check_83a6481c4672_39 e
example : tests check_83a6481c4672_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十条（节选）　从事生活美容的经营者不得从事医疗美容服务。
明示主体的整句禁止行为
-/
def check_3bcca7453f14_10 : Rule :=
  ⟨"从事生活美容的经营者", "从事生活美容的经营者", "", "从事医疗美容服务", .ban⟩
theorem rule_3bcca7453f14_10 (e : Evidence) :
    review check_3bcca7453f14_10 e = outcome check_3bcca7453f14_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bcca7453f14_10.context = .yes ∧ e.party check_3bcca7453f14_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bcca7453f14_10.action = .yes ∧ qualification check_3bcca7453f14_10 e = .yes :=
  review_iff check_3bcca7453f14_10 e
example : tests check_3bcca7453f14_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当完善公共文化服务人才引进、培养、激励机制，通过专业培训、委托培养、挂职交流、招聘选拔、定期服务、项目合作等方式，加强公共文化服务人才队伍建设。
明示主体的整句履行义务
-/
def check_c500cf2f13d9_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "完善公共文化服务人才引进、培养、激励机制，通过专业培训、委托培养、挂职交流、招聘选拔、定期服务、项目合作等方式，加强公共文化服务人才队伍建设", .duty⟩
theorem rule_c500cf2f13d9_46 (e : Evidence) :
    review check_c500cf2f13d9_46 e = outcome check_c500cf2f13d9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c500cf2f13d9_46.context = .yes ∧ e.party check_c500cf2f13d9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c500cf2f13d9_46.action = .yes ∧ qualification check_c500cf2f13d9_46 e = .yes :=
  review_iff check_c500cf2f13d9_46 e
example : tests check_c500cf2f13d9_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第五条（节选）　上级公安机关应当指导监督下级公安机关辅警管理工作。
明示主体的整句履行义务
-/
def check_d35b3c504bec_5 : Rule :=
  ⟨"上级公安机关", "上级公安机关", "", "指导监督下级公安机关辅警管理工作", .duty⟩
theorem rule_d35b3c504bec_5 (e : Evidence) :
    review check_d35b3c504bec_5 e = outcome check_d35b3c504bec_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_5.context = .yes ∧ e.party check_d35b3c504bec_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_5.action = .yes ∧ qualification check_d35b3c504bec_5 e = .yes :=
  review_iff check_d35b3c504bec_5 e
example : tests check_d35b3c504bec_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十二条（节选）　自治区公安机关应当参照国家工作人员和人民警察相关管理规定，结合辅警特点，建立健全辅警管理和监督制度，规范辅警管理。
明示主体的整句履行义务
-/
def check_d35b3c504bec_22 : Rule :=
  ⟨"自治区公安机关", "自治区公安机关", "", "参照国家工作人员和人民警察相关管理规定，结合辅警特点，建立健全辅警管理和监督制度，规范辅警管理", .duty⟩
theorem rule_d35b3c504bec_22 (e : Evidence) :
    review check_d35b3c504bec_22 e = outcome check_d35b3c504bec_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_22.context = .yes ∧ e.party check_d35b3c504bec_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_22.action = .yes ∧ qualification check_d35b3c504bec_22 e = .yes :=
  review_iff check_d35b3c504bec_22 e
example : tests check_d35b3c504bec_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十五条（节选）　公安机关应当建立健全受理辅警涉嫌违法违纪投诉举报制度，依法依规处理有关投诉和举报。
明示主体的整句履行义务
-/
def check_d35b3c504bec_25 : Rule :=
  ⟨"公安机关", "公安机关", "", "建立健全受理辅警涉嫌违法违纪投诉举报制度，依法依规处理有关投诉和举报", .duty⟩
theorem rule_d35b3c504bec_25 (e : Evidence) :
    review check_d35b3c504bec_25 e = outcome check_d35b3c504bec_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_25.context = .yes ∧ e.party check_d35b3c504bec_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_25.action = .yes ∧ qualification check_d35b3c504bec_25 e = .yes :=
  review_iff check_d35b3c504bec_25 e
example : tests check_d35b3c504bec_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十四条（节选）　县级以上人民政府司法行政部门应当对遗嘱、继承、赋予强制执行效力文书公证等重点事项，加强监督指导。
明示主体的整句履行义务
-/
def check_84a55c1379d8_34 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "县级以上人民政府司法行政部门", "", "对遗嘱、继承、赋予强制执行效力文书公证等重点事项，加强监督指导", .duty⟩
theorem rule_84a55c1379d8_34 (e : Evidence) :
    review check_84a55c1379d8_34 e = outcome check_84a55c1379d8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_34.context = .yes ∧ e.party check_84a55c1379d8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_34.action = .yes ∧ qualification check_84a55c1379d8_34 e = .yes :=
  review_iff check_84a55c1379d8_34 e
example : tests check_84a55c1379d8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十四条（节选）　自然保护区管理机构应当制定自然保护区突发事件应急预案，加强与所在地人民政府有关部门的协作配合，做好防灾减灾、安全管理和应急保障相关工作，提升应急保障能力。
明示主体的整句履行义务
-/
def check_e8e069265bd5_14 : Rule :=
  ⟨"自然保护区管理机构", "自然保护区管理机构", "", "制定自然保护区突发事件应急预案，加强与所在地人民政府有关部门的协作配合，做好防灾减灾、安全管理和应急保障相关工作，提升应急保障能力", .duty⟩
theorem rule_e8e069265bd5_14 (e : Evidence) :
    review check_e8e069265bd5_14 e = outcome check_e8e069265bd5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8e069265bd5_14.context = .yes ∧ e.party check_e8e069265bd5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8e069265bd5_14.action = .yes ∧ qualification check_e8e069265bd5_14 e = .yes :=
  review_iff check_e8e069265bd5_14 e
example : tests check_e8e069265bd5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十八条（节选）　县级以上人民政府应当建立健全医疗卫生机构与养老机构医养结合工作机制，为老年人提供医疗服务。
明示主体的整句履行义务
-/
def check_89febef5e369_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全医疗卫生机构与养老机构医养结合工作机制，为老年人提供医疗服务", .duty⟩
theorem rule_89febef5e369_28 (e : Evidence) :
    review check_89febef5e369_28 e = outcome check_89febef5e369_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_28.context = .yes ∧ e.party check_89febef5e369_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_28.action = .yes ∧ qualification check_89febef5e369_28 e = .yes :=
  review_iff check_89febef5e369_28 e
example : tests check_89febef5e369_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十九条（节选）　养老机构可以与医疗机构签订合作协议，为入住老年人开通预约就诊绿色通道，提供医疗巡诊、健康管理、医疗护理、预约就诊、急诊急救、中医养生、精神慰藉等服务。
明示主体的整句选择办理
-/
def check_89febef5e369_29 : Rule :=
  ⟨"养老机构", "养老机构", "", "与医疗机构签订合作协议，为入住老年人开通预约就诊绿色通道，提供医疗巡诊、健康管理、医疗护理、预约就诊、急诊急救、中医养生、精神慰藉等服务", .choice⟩
theorem rule_89febef5e369_29 (e : Evidence) :
    review check_89febef5e369_29 e = outcome check_89febef5e369_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_29.context = .yes ∧ e.party check_89febef5e369_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_29.action = .yes ∧ qualification check_89febef5e369_29 e = .yes :=
  review_iff check_89febef5e369_29 e
example : tests check_89febef5e369_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十六条（节选）　县级以上人民政府应当建立养老服务人才培养、使用、评价和激励机制，依法规范养老服务用工，促进养老服务从业人员劳动报酬合理增长。
明示主体的整句履行义务
-/
def check_89febef5e369_36 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立养老服务人才培养、使用、评价和激励机制，依法规范养老服务用工，促进养老服务从业人员劳动报酬合理增长", .duty⟩
theorem rule_89febef5e369_36 (e : Evidence) :
    review check_89febef5e369_36 e = outcome check_89febef5e369_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_36.context = .yes ∧ e.party check_89febef5e369_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_36.action = .yes ∧ qualification check_89febef5e369_36 e = .yes :=
  review_iff check_89febef5e369_36 e
example : tests check_89febef5e369_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十二条（节选）　县级以上人民政府应当建立和完善失业预警制度，制订失业调控预案，实施失业预防、调节和控制。
明示主体的整句履行义务
-/
def check_5f8ced0e476d_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立和完善失业预警制度，制订失业调控预案，实施失业预防、调节和控制", .duty⟩
theorem rule_5f8ced0e476d_22 (e : Evidence) :
    review check_5f8ced0e476d_22 e = outcome check_5f8ced0e476d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f8ced0e476d_22.context = .yes ∧ e.party check_5f8ced0e476d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f8ced0e476d_22.action = .yes ∧ qualification check_5f8ced0e476d_22 e = .yes :=
  review_iff check_5f8ced0e476d_22 e
example : tests check_5f8ced0e476d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第七条（节选）　县级以上人民政府应当将中医医疗机构建设纳入区域卫生规划和城市建设总体规划。
明示主体的整句履行义务
-/
def check_b10012f1c9bd_7 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将中医医疗机构建设纳入区域卫生规划和城市建设总体规划", .duty⟩
theorem rule_b10012f1c9bd_7 (e : Evidence) :
    review check_b10012f1c9bd_7 e = outcome check_b10012f1c9bd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_7.context = .yes ∧ e.party check_b10012f1c9bd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_7.action = .yes ∧ qualification check_b10012f1c9bd_7 e = .yes :=
  review_iff check_b10012f1c9bd_7 e
example : tests check_b10012f1c9bd_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十四条（节选）　各级人民政府应当扶持农村中医事业，将农村中医事业纳入初级卫生保健发展规划，完善农村中医医疗服务网络。
明示主体的整句履行义务
-/
def check_b10012f1c9bd_24 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "扶持农村中医事业，将农村中医事业纳入初级卫生保健发展规划，完善农村中医医疗服务网络", .duty⟩
theorem rule_b10012f1c9bd_24 (e : Evidence) :
    review check_b10012f1c9bd_24 e = outcome check_b10012f1c9bd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_24.context = .yes ∧ e.party check_b10012f1c9bd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_24.action = .yes ∧ qualification check_b10012f1c9bd_24 e = .yes :=
  review_iff check_b10012f1c9bd_24 e
example : tests check_b10012f1c9bd_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十七条（节选）　各级人民政府应当规范农村中医医疗服务，反对封建迷信及伪科学，依法打击坑骗群众的游医、巫医等非法行医行为。
明示主体的整句履行义务
-/
def check_b10012f1c9bd_27 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "规范农村中医医疗服务，反对封建迷信及伪科学，依法打击坑骗群众的游医、巫医等非法行医行为", .duty⟩
theorem rule_b10012f1c9bd_27 (e : Evidence) :
    review check_b10012f1c9bd_27 e = outcome check_b10012f1c9bd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_27.context = .yes ∧ e.party check_b10012f1c9bd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_27.action = .yes ∧ qualification check_b10012f1c9bd_27 e = .yes :=
  review_iff check_b10012f1c9bd_27 e
example : tests check_b10012f1c9bd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当支持清洁生产、源头减量、综合利用等固体废物污染环境防治的科学研究、技术开发、先进技术推广和科学普及，加强专业技术人才培养，促进固体废物污染环境防治技术进步。
明示主体的整句履行义务
-/
def check_81eb94a0b204_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "支持清洁生产、源头减量、综合利用等固体废物污染环境防治的科学研究、技术开发、先进技术推广和科学普及，加强专业技术人才培养，促进固体废物污染环境防治技术进步", .duty⟩
theorem rule_81eb94a0b204_7 (e : Evidence) :
    review check_81eb94a0b204_7 e = outcome check_81eb94a0b204_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_7.context = .yes ∧ e.party check_81eb94a0b204_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_7.action = .yes ∧ qualification check_81eb94a0b204_7 e = .yes :=
  review_iff check_81eb94a0b204_7 e
example : tests check_81eb94a0b204_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十五条（节选）　生态环境主管部门应当加强与公安、交通运输等部门之间的沟通协作，建立联动执法机制，开展固体废物污染防治联合执法检查。
明示主体的整句履行义务
-/
def check_81eb94a0b204_15 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "加强与公安、交通运输等部门之间的沟通协作，建立联动执法机制，开展固体废物污染防治联合执法检查", .duty⟩
theorem rule_81eb94a0b204_15 (e : Evidence) :
    review check_81eb94a0b204_15 e = outcome check_81eb94a0b204_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_15.context = .yes ∧ e.party check_81eb94a0b204_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_15.action = .yes ∧ qualification check_81eb94a0b204_15 e = .yes :=
  review_iff check_81eb94a0b204_15 e
example : tests check_81eb94a0b204_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十七条（节选）　县级以上人民政府农业农村主管部门应当加强对畜禽粪便、畜禽尸体等农业固体废物综合利用和无害化处理的指导和服务。
明示主体的整句履行义务
-/
def check_81eb94a0b204_27 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "加强对畜禽粪便、畜禽尸体等农业固体废物综合利用和无害化处理的指导和服务", .duty⟩
theorem rule_81eb94a0b204_27 (e : Evidence) :
    review check_81eb94a0b204_27 e = outcome check_81eb94a0b204_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_27.context = .yes ∧ e.party check_81eb94a0b204_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_27.action = .yes ∧ qualification check_81eb94a0b204_27 e = .yes :=
  review_iff check_81eb94a0b204_27 e
example : tests check_81eb94a0b204_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十九条（节选）　自治区人民政府应当组织有关部门编制危险废物集中处置设施、场所的建设规划，科学评估危险废物处置需求，合理布局危险废物集中处置设施、场所，确保本行政区域的危险废物得到妥善处置。
明示主体的整句履行义务
-/
def check_81eb94a0b204_39 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "组织有关部门编制危险废物集中处置设施、场所的建设规划，科学评估危险废物处置需求，合理布局危险废物集中处置设施、场所，确保本行政区域的危险废物得到妥善处置", .duty⟩
theorem rule_81eb94a0b204_39 (e : Evidence) :
    review check_81eb94a0b204_39 e = outcome check_81eb94a0b204_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_39.context = .yes ∧ e.party check_81eb94a0b204_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_39.action = .yes ∧ qualification check_81eb94a0b204_39 e = .yes :=
  review_iff check_81eb94a0b204_39 e
example : tests check_81eb94a0b204_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十二条（节选）　县级以上人民政府交通运输主管部门应当加强危险废物道路运输监督管理，公开具有危险废物运输资质的单位和车辆信息，构建危险废物运输全过程、可追溯的电子监管系统。
明示主体的整句履行义务
-/
def check_81eb94a0b204_42 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "县级以上人民政府交通运输主管部门", "", "加强危险废物道路运输监督管理，公开具有危险废物运输资质的单位和车辆信息，构建危险废物运输全过程、可追溯的电子监管系统", .duty⟩
theorem rule_81eb94a0b204_42 (e : Evidence) :
    review check_81eb94a0b204_42 e = outcome check_81eb94a0b204_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_42.context = .yes ∧ e.party check_81eb94a0b204_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_42.action = .yes ∧ qualification check_81eb94a0b204_42 e = .yes :=
  review_iff check_81eb94a0b204_42 e
example : tests check_81eb94a0b204_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十四条（节选）　县级以上人民政府应当加强医疗废物收集、转运处置体系建设。
明示主体的整句履行义务
-/
def check_81eb94a0b204_44 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强医疗废物收集、转运处置体系建设", .duty⟩
theorem rule_81eb94a0b204_44 (e : Evidence) :
    review check_81eb94a0b204_44 e = outcome check_81eb94a0b204_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_44.context = .yes ∧ e.party check_81eb94a0b204_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_44.action = .yes ∧ qualification check_81eb94a0b204_44 e = .yes :=
  review_iff check_81eb94a0b204_44 e
example : tests check_81eb94a0b204_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十条（节选）　拟征收土地的所有权人、使用权人应当在征地补偿安置公告规定的期限内，持不动产权属证明材料办理补偿登记。
明示主体的整句履行义务
-/
def check_ff1f1d0a0ad6_40 : Rule :=
  ⟨"拟征收土地的所有权人、使用权人", "拟征收土地的所有权人、使用权人", "", "在征地补偿安置公告规定的期限内，持不动产权属证明材料办理补偿登记", .duty⟩
theorem rule_ff1f1d0a0ad6_40 (e : Evidence) :
    review check_ff1f1d0a0ad6_40 e = outcome check_ff1f1d0a0ad6_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff1f1d0a0ad6_40.context = .yes ∧ e.party check_ff1f1d0a0ad6_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff1f1d0a0ad6_40.action = .yes ∧ qualification check_ff1f1d0a0ad6_40 e = .yes :=
  review_iff check_ff1f1d0a0ad6_40 e
example : tests check_ff1f1d0a0ad6_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十二条（节选）　县级以上人民政府粮食和储备行政管理、发展改革部门应当建立健全本级储备粮动用预警机制，加强对需要动用储备粮情况的监测研判，适时提出动用本级储备粮的建议。
明示主体的整句履行义务
-/
def check_1fdda9137c3d_32 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理、发展改革部门", "县级以上人民政府粮食和储备行政管理、发展改革部门", "", "建立健全本级储备粮动用预警机制，加强对需要动用储备粮情况的监测研判，适时提出动用本级储备粮的建议", .duty⟩
theorem rule_1fdda9137c3d_32 (e : Evidence) :
    review check_1fdda9137c3d_32 e = outcome check_1fdda9137c3d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_32.context = .yes ∧ e.party check_1fdda9137c3d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_32.action = .yes ∧ qualification check_1fdda9137c3d_32 e = .yes :=
  review_iff check_1fdda9137c3d_32 e
example : tests check_1fdda9137c3d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十条（节选）　自治区人民政府生态环境主管部门应当会同气象等部门建立重污染天气预警和会商机制，统一重污染天气预警分级标准，提高大气环境质量预报和监测水平。
明示主体的整句履行义务
-/
def check_693667c12bda_40 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "", "会同气象等部门建立重污染天气预警和会商机制，统一重污染天气预警分级标准，提高大气环境质量预报和监测水平", .duty⟩
theorem rule_693667c12bda_40 (e : Evidence) :
    review check_693667c12bda_40 e = outcome check_693667c12bda_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_40.context = .yes ∧ e.party check_693667c12bda_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_40.action = .yes ∧ qualification check_693667c12bda_40 e = .yes :=
  review_iff check_693667c12bda_40 e
example : tests check_693667c12bda_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十一条（节选）　县级以上人民政府应当制定重污染天气应急预案，根据重污染天气预警等级，依法启动应急预案，实施相应的响应措施。
明示主体的整句履行义务
-/
def check_693667c12bda_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定重污染天气应急预案，根据重污染天气预警等级，依法启动应急预案，实施相应的响应措施", .duty⟩
theorem rule_693667c12bda_41 (e : Evidence) :
    review check_693667c12bda_41 e = outcome check_693667c12bda_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_41.context = .yes ∧ e.party check_693667c12bda_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_41.action = .yes ∧ qualification check_693667c12bda_41 e = .yes :=
  review_iff check_693667c12bda_41 e
example : tests check_693667c12bda_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十七条（节选）　县级以上人民政府及其农业农村、林业和草原等部门应当加强饲草种质资源保护和利用，布局建设饲草种业基地，支持苜蓿、青贮玉米、饲用燕麦、饲用小黑麦等优良品种的选育、引进和推广，提高优质饲草种子生产和供应能力。
明示主体的整句履行义务
-/
def check_ebafe9aca48f_37 : Rule :=
  ⟨"县级以上人民政府及其农业农村、林业和草原等部门", "县级以上人民政府及其农业农村、林业和草原等部门", "", "加强饲草种质资源保护和利用，布局建设饲草种业基地，支持苜蓿、青贮玉米、饲用燕麦、饲用小黑麦等优良品种的选育、引进和推广，提高优质饲草种子生产和供应能力", .duty⟩
theorem rule_ebafe9aca48f_37 (e : Evidence) :
    review check_ebafe9aca48f_37 e = outcome check_ebafe9aca48f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_37.context = .yes ∧ e.party check_ebafe9aca48f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_37.action = .yes ∧ qualification check_ebafe9aca48f_37 e = .yes :=
  review_iff check_ebafe9aca48f_37 e
example : tests check_ebafe9aca48f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十一条（节选）　县级以上人民政府卫生健康部门应当加强流动人口中的妇女卫生保健服务，保障流动人口中的妇女享有与居住地妇女同等的卫生保健服务。
明示主体的整句履行义务
-/
def check_16696bd43dac_31 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "县级以上人民政府卫生健康部门", "", "加强流动人口中的妇女卫生保健服务，保障流动人口中的妇女享有与居住地妇女同等的卫生保健服务", .duty⟩
theorem rule_16696bd43dac_31 (e : Evidence) :
    review check_16696bd43dac_31 e = outcome check_16696bd43dac_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_31.context = .yes ∧ e.party check_16696bd43dac_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_31.action = .yes ∧ qualification check_16696bd43dac_31 e = .yes :=
  review_iff check_16696bd43dac_31 e
example : tests check_16696bd43dac_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十二条（节选）　生产经营单位应当将事故隐患排查治理情况通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报。
明示主体的整句履行义务
-/
def check_8f7023be3ad0_32 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将事故隐患排查治理情况通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报", .duty⟩
theorem rule_8f7023be3ad0_32 (e : Evidence) :
    review check_8f7023be3ad0_32 e = outcome check_8f7023be3ad0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_32.context = .yes ∧ e.party check_8f7023be3ad0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_32.action = .yes ∧ qualification check_8f7023be3ad0_32 e = .yes :=
  review_iff check_8f7023be3ad0_32 e
example : tests check_8f7023be3ad0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十三条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当建立健全隐患排查治理监督管理制度，对重大事故隐患及其治理情况及时登记，并指导监督生产经营单位制定落实整改方案。
明示主体的整句履行义务
-/
def check_8f7023be3ad0_43 : Rule :=
  ⟨"县级以上人民政府负有安全生产监督管理职责的部门", "县级以上人民政府负有安全生产监督管理职责的部门", "", "建立健全隐患排查治理监督管理制度，对重大事故隐患及其治理情况及时登记，并指导监督生产经营单位制定落实整改方案", .duty⟩
theorem rule_8f7023be3ad0_43 (e : Evidence) :
    review check_8f7023be3ad0_43 e = outcome check_8f7023be3ad0_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_43.context = .yes ∧ e.party check_8f7023be3ad0_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_43.action = .yes ∧ qualification check_8f7023be3ad0_43 e = .yes :=
  review_iff check_8f7023be3ad0_43 e
example : tests check_8f7023be3ad0_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十五条（节选）　县级以上人民政府应急管理、公安、自然资源、住房和城乡建设、交通运输、水利、气象、消防、地震等相关部门应当加强协调联动，防止自然灾害引发生产安全事故。
明示主体的整句履行义务
-/
def check_8f7023be3ad0_45 : Rule :=
  ⟨"县级以上人民政府应急管理、公安、自然资源、住房和城乡建设、交通运输、水利、气象、消防、地震等相关部门", "县级以上人民政府应急管理、公安、自然资源、住房和城乡建设、交通运输、水利、气象、消防、地震等相关部门", "", "加强协调联动，防止自然灾害引发生产安全事故", .duty⟩
theorem rule_8f7023be3ad0_45 (e : Evidence) :
    review check_8f7023be3ad0_45 e = outcome check_8f7023be3ad0_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_45.context = .yes ∧ e.party check_8f7023be3ad0_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_45.action = .yes ∧ qualification check_8f7023be3ad0_45 e = .yes :=
  review_iff check_8f7023be3ad0_45 e
example : tests check_8f7023be3ad0_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十八条（节选）　事故发生单位应当按照经批复的事故调查报告，对本单位负有事故责任的人员进行处理，并及时、全面落实整改措施。
明示主体的整句履行义务
-/
def check_8f7023be3ad0_58 : Rule :=
  ⟨"事故发生单位", "事故发生单位", "", "按照经批复的事故调查报告，对本单位负有事故责任的人员进行处理，并及时、全面落实整改措施", .duty⟩
theorem rule_8f7023be3ad0_58 (e : Evidence) :
    review check_8f7023be3ad0_58 e = outcome check_8f7023be3ad0_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_58.context = .yes ∧ e.party check_8f7023be3ad0_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_58.action = .yes ∧ qualification check_8f7023be3ad0_58 e = .yes :=
  review_iff check_8f7023be3ad0_58 e
example : tests check_8f7023be3ad0_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十九条（节选）　县级以上人民政府应急管理部门应当定期统计分析本行政区域内生产安全事故的情况，并采用公告、新闻发布会等形式，定期向社会公布。
明示主体的整句履行义务
-/
def check_8f7023be3ad0_59 : Rule :=
  ⟨"县级以上人民政府应急管理部门", "县级以上人民政府应急管理部门", "", "定期统计分析本行政区域内生产安全事故的情况，并采用公告、新闻发布会等形式，定期向社会公布", .duty⟩
theorem rule_8f7023be3ad0_59 (e : Evidence) :
    review check_8f7023be3ad0_59 e = outcome check_8f7023be3ad0_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_59.context = .yes ∧ e.party check_8f7023be3ad0_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_59.action = .yes ∧ qualification check_8f7023be3ad0_59 e = .yes :=
  review_iff check_8f7023be3ad0_59 e
example : tests check_8f7023be3ad0_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十一条（节选）　乡（镇）人民政府和街道办事处应当加强对宗教活动安全的监督检查，发现问题及时报告相关部门，并协助上级人民政府及其有关部门做好大型宗教活动举办期间的秩序维护、突发事件处置等安全管理工作。
明示主体的整句履行义务
-/
def check_cb084507879e_41 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处", "乡（镇）人民政府和街道办事处", "", "加强对宗教活动安全的监督检查，发现问题及时报告相关部门，并协助上级人民政府及其有关部门做好大型宗教活动举办期间的秩序维护、突发事件处置等安全管理工作", .duty⟩
theorem rule_cb084507879e_41 (e : Evidence) :
    review check_cb084507879e_41 e = outcome check_cb084507879e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_41.context = .yes ∧ e.party check_cb084507879e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_41.action = .yes ∧ qualification check_cb084507879e_41 e = .yes :=
  review_iff check_cb084507879e_41 e
example : tests check_cb084507879e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第九条（节选）　县级以上人民政府及其教育行政部门应当在师范院校招生、毕业生就业、经费投入等方面采取特殊措施，为少数民族聚居地区和边远贫困山区培养、培训教师。
明示主体的整句履行义务
-/
def check_0b1039559448_9 : Rule :=
  ⟨"县级以上人民政府及其教育行政部门", "县级以上人民政府及其教育行政部门", "", "在师范院校招生、毕业生就业、经费投入等方面采取特殊措施，为少数民族聚居地区和边远贫困山区培养、培训教师", .duty⟩
theorem rule_0b1039559448_9 (e : Evidence) :
    review check_0b1039559448_9 e = outcome check_0b1039559448_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b1039559448_9.context = .yes ∧ e.party check_0b1039559448_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b1039559448_9.action = .yes ∧ qualification check_0b1039559448_9 e = .yes :=
  review_iff check_0b1039559448_9 e
example : tests check_0b1039559448_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十八条（节选）　教育行政部门、学校和其他教育机构应当保证足额缴纳教师的基本医疗保险费。
明示主体的整句履行义务
-/
def check_0b1039559448_18 : Rule :=
  ⟨"教育行政部门、学校和其他教育机构", "教育行政部门、学校和其他教育机构", "", "保证足额缴纳教师的基本医疗保险费", .duty⟩
theorem rule_0b1039559448_18 (e : Evidence) :
    review check_0b1039559448_18 e = outcome check_0b1039559448_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b1039559448_18.context = .yes ∧ e.party check_0b1039559448_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b1039559448_18.action = .yes ∧ qualification check_0b1039559448_18 e = .yes :=
  review_iff check_0b1039559448_18 e
example : tests check_0b1039559448_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第七条（节选）　各级人民政府和有关部门应当将残疾人康复工作纳入基本医疗卫生制度和基层医疗卫生服务内容，建立和完善残疾人康复服务体系，并分阶段实施重点康复项目，帮助残疾人恢复或者补偿功能，增强其参与社会生活的能力。
明示主体的整句履行义务
-/
def check_fba39083c630_7 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "将残疾人康复工作纳入基本医疗卫生制度和基层医疗卫生服务内容，建立和完善残疾人康复服务体系，并分阶段实施重点康复项目，帮助残疾人恢复或者补偿功能，增强其参与社会生活的能力", .duty⟩
theorem rule_fba39083c630_7 (e : Evidence) :
    review check_fba39083c630_7 e = outcome check_fba39083c630_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_7.context = .yes ∧ e.party check_fba39083c630_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_7.action = .yes ∧ qualification check_fba39083c630_7 e = .yes :=
  review_iff check_fba39083c630_7 e
example : tests check_fba39083c630_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十四条（节选）　县级以上人民政府应当根据水资源条件，制定城乡饮用水安全保障的应急预案，及时处理突发事件，保证城乡居民饮用水安全。
明示主体的整句履行义务
-/
def check_0422c44dafe8_34 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据水资源条件，制定城乡饮用水安全保障的应急预案，及时处理突发事件，保证城乡居民饮用水安全", .duty⟩
theorem rule_0422c44dafe8_34 (e : Evidence) :
    review check_0422c44dafe8_34 e = outcome check_0422c44dafe8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_34.context = .yes ∧ e.party check_0422c44dafe8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_34.action = .yes ∧ qualification check_0422c44dafe8_34 e = .yes :=
  review_iff check_0422c44dafe8_34 e
example : tests check_0422c44dafe8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第七条（节选）　住房和城乡建设主管部门应当依法开展建设工程消防设计审查、消防验收、备案和抽查工作。
明示主体的整句履行义务
-/
def check_c603a37ff111_7 : Rule :=
  ⟨"住房和城乡建设主管部门", "住房和城乡建设主管部门", "", "依法开展建设工程消防设计审查、消防验收、备案和抽查工作", .duty⟩
theorem rule_c603a37ff111_7 (e : Evidence) :
    review check_c603a37ff111_7 e = outcome check_c603a37ff111_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_7.context = .yes ∧ e.party check_c603a37ff111_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_7.action = .yes ∧ qualification check_c603a37ff111_7 e = .yes :=
  review_iff check_c603a37ff111_7 e
example : tests check_c603a37ff111_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十条（节选）　公共交通运营单位及其工作人员应当通过车载广播、电视或者发放宣传单等形式向乘客宣传防火、灭火基本常识和正确的火灾避难、逃生方法。
明示主体的整句履行义务
-/
def check_c603a37ff111_20 : Rule :=
  ⟨"公共交通运营单位及其工作人员", "公共交通运营单位及其工作人员", "", "通过车载广播、电视或者发放宣传单等形式向乘客宣传防火、灭火基本常识和正确的火灾避难、逃生方法", .duty⟩
theorem rule_c603a37ff111_20 (e : Evidence) :
    review check_c603a37ff111_20 e = outcome check_c603a37ff111_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_20.context = .yes ∧ e.party check_c603a37ff111_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_20.action = .yes ∧ qualification check_c603a37ff111_20 e = .yes :=
  review_iff check_c603a37ff111_20 e
example : tests check_c603a37ff111_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十四条（节选）　县级以上人民政府应当建立国家综合性消防救援队、专职消防队。
明示主体的整句履行义务
-/
def check_c603a37ff111_24 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立国家综合性消防救援队、专职消防队", .duty⟩
theorem rule_c603a37ff111_24 (e : Evidence) :
    review check_c603a37ff111_24 e = outcome check_c603a37ff111_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_24.context = .yes ∧ e.party check_c603a37ff111_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_24.action = .yes ∧ qualification check_c603a37ff111_24 e = .yes :=
  review_iff check_c603a37ff111_24 e
example : tests check_c603a37ff111_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十条（节选）　县级以上人民政府应当加强对本级人民政府有关部门和下级人民政府履行消防安全职责情况的监督检查，并将消防安全责任纳入考核内容。
明示主体的整句履行义务
-/
def check_c603a37ff111_30 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对本级人民政府有关部门和下级人民政府履行消防安全职责情况的监督检查，并将消防安全责任纳入考核内容", .duty⟩
theorem rule_c603a37ff111_30 (e : Evidence) :
    review check_c603a37ff111_30 e = outcome check_c603a37ff111_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_30.context = .yes ∧ e.party check_c603a37ff111_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_30.action = .yes ∧ qualification check_c603a37ff111_30 e = .yes :=
  review_iff check_c603a37ff111_30 e
example : tests check_c603a37ff111_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十四条（节选）　各级人民政府应当保障公民对消防安全的知情、监督、投诉、举报等权利，及时向社会公布本地区的重大火灾隐患及整改情况。
明示主体的整句履行义务
-/
def check_c603a37ff111_34 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "保障公民对消防安全的知情、监督、投诉、举报等权利，及时向社会公布本地区的重大火灾隐患及整改情况", .duty⟩
theorem rule_c603a37ff111_34 (e : Evidence) :
    review check_c603a37ff111_34 e = outcome check_c603a37ff111_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_34.context = .yes ∧ e.party check_c603a37ff111_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_34.action = .yes ∧ qualification check_c603a37ff111_34 e = .yes :=
  review_iff check_c603a37ff111_34 e
example : tests check_c603a37ff111_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十七条（节选）　矿山企业应当建立事故报告制度。
明示主体的整句履行义务
-/
def check_0e915245e41b_37 : Rule :=
  ⟨"矿山企业", "矿山企业", "", "建立事故报告制度", .duty⟩
theorem rule_0e915245e41b_37 (e : Evidence) :
    review check_0e915245e41b_37 e = outcome check_0e915245e41b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_37.context = .yes ∧ e.party check_0e915245e41b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_37.action = .yes ∧ qualification check_0e915245e41b_37 e = .yes :=
  review_iff check_0e915245e41b_37 e
example : tests check_0e915245e41b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第八条（节选）　工商、民政、发展改革、财政、税务、教育、质量监督、公安、卫生等有关部门应当按照各自职责，做好家庭服务业相关工作。
明示主体的整句履行义务
-/
def check_0a83b2fe9373_8 : Rule :=
  ⟨"工商、民政、发展改革、财政、税务、教育、质量监督、公安、卫生等有关部门", "工商、民政、发展改革、财政、税务、教育、质量监督、公安、卫生等有关部门", "", "按照各自职责，做好家庭服务业相关工作", .duty⟩
theorem rule_0a83b2fe9373_8 (e : Evidence) :
    review check_0a83b2fe9373_8 e = outcome check_0a83b2fe9373_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a83b2fe9373_8.context = .yes ∧ e.party check_0a83b2fe9373_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a83b2fe9373_8.action = .yes ∧ qualification check_0a83b2fe9373_8 e = .yes :=
  review_iff check_0a83b2fe9373_8 e
example : tests check_0a83b2fe9373_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十二条（节选）　市容环境卫生行政主管部门应当依据法律、法规的规定，对违反市容环境卫生的行为实施处罚。
明示主体的整句履行义务
-/
def check_788d88d6087e_42 : Rule :=
  ⟨"市容环境卫生行政主管部门", "市容环境卫生行政主管部门", "", "依据法律、法规的规定，对违反市容环境卫生的行为实施处罚", .duty⟩
theorem rule_788d88d6087e_42 (e : Evidence) :
    review check_788d88d6087e_42 e = outcome check_788d88d6087e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_788d88d6087e_42.context = .yes ∧ e.party check_788d88d6087e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788d88d6087e_42.action = .yes ∧ qualification check_788d88d6087e_42 e = .yes :=
  review_iff check_788d88d6087e_42 e
example : tests check_788d88d6087e_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十三条（节选）　自治区住房城乡建设主管部门应当建立工程造价基础数据库以及市场价格监测和预警机制，利用信息化手段对工程造价进行监测，形成工程造价监测指数指标并定期发布。
明示主体的整句履行义务
-/
def check_270a545e5fe5_33 : Rule :=
  ⟨"自治区住房城乡建设主管部门", "自治区住房城乡建设主管部门", "", "建立工程造价基础数据库以及市场价格监测和预警机制，利用信息化手段对工程造价进行监测，形成工程造价监测指数指标并定期发布", .duty⟩
theorem rule_270a545e5fe5_33 (e : Evidence) :
    review check_270a545e5fe5_33 e = outcome check_270a545e5fe5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_33.context = .yes ∧ e.party check_270a545e5fe5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_33.action = .yes ∧ qualification check_270a545e5fe5_33 e = .yes :=
  review_iff check_270a545e5fe5_33 e
example : tests check_270a545e5fe5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第八条（节选）　自治区建设行政主管部门应当建立工程造价基础数据库以及市场价格监测和预警机制，利用信息化手段对工程造价进行监测，形成工程造价监测指数指标并定期发布。
明示主体的整句履行义务
-/
def check_dc8ed44634e3_8 : Rule :=
  ⟨"自治区建设行政主管部门", "自治区建设行政主管部门", "", "建立工程造价基础数据库以及市场价格监测和预警机制，利用信息化手段对工程造价进行监测，形成工程造价监测指数指标并定期发布", .duty⟩
theorem rule_dc8ed44634e3_8 (e : Evidence) :
    review check_dc8ed44634e3_8 e = outcome check_dc8ed44634e3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_8.context = .yes ∧ e.party check_dc8ed44634e3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_8.action = .yes ∧ qualification check_dc8ed44634e3_8 e = .yes :=
  review_iff check_dc8ed44634e3_8 e
example : tests check_dc8ed44634e3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十七条（节选）　县级以上人民政府和开发区管理机构应当加强开发区道路、供气、供排水、污水处理、固体废物处置以及消防等公共基础设施建设，加快建设智能微电网、物联网等新型基础设施，打造绿电园区、零碳园区、智慧园区。
明示主体的整句履行义务
-/
def check_85dc92405fb4_17 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "县级以上人民政府和开发区管理机构", "", "加强开发区道路、供气、供排水、污水处理、固体废物处置以及消防等公共基础设施建设，加快建设智能微电网、物联网等新型基础设施，打造绿电园区、零碳园区、智慧园区", .duty⟩
theorem rule_85dc92405fb4_17 (e : Evidence) :
    review check_85dc92405fb4_17 e = outcome check_85dc92405fb4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_85dc92405fb4_17.context = .yes ∧ e.party check_85dc92405fb4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85dc92405fb4_17.action = .yes ∧ qualification check_85dc92405fb4_17 e = .yes :=
  review_iff check_85dc92405fb4_17 e
example : tests check_85dc92405fb4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十九条（节选）　抗旱防汛指挥机构的成员单位应当根据抗旱防汛应急预案编制专项应急预案，报本级人民政府抗旱防汛指挥机构备案。
明示主体的整句履行义务
-/
def check_d4cfe08f06ad_19 : Rule :=
  ⟨"抗旱防汛指挥机构的成员单位", "抗旱防汛指挥机构的成员单位", "", "根据抗旱防汛应急预案编制专项应急预案，报本级人民政府抗旱防汛指挥机构备案", .duty⟩
theorem rule_d4cfe08f06ad_19 (e : Evidence) :
    review check_d4cfe08f06ad_19 e = outcome check_d4cfe08f06ad_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_19.context = .yes ∧ e.party check_d4cfe08f06ad_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_19.action = .yes ∧ qualification check_d4cfe08f06ad_19 e = .yes :=
  review_iff check_d4cfe08f06ad_19 e
example : tests check_d4cfe08f06ad_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十七条（节选）　县级以上档案主管部门应当会同相关主管部门、档案馆建立健全本行政区域内重大活动、突发事件应对档案工作机制，对相关档案管理工作进行监督和指导。
明示主体的整句履行义务
-/
def check_ebb54f093d10_17 : Rule :=
  ⟨"县级以上档案主管部门", "县级以上档案主管部门", "", "会同相关主管部门、档案馆建立健全本行政区域内重大活动、突发事件应对档案工作机制，对相关档案管理工作进行监督和指导", .duty⟩
theorem rule_ebb54f093d10_17 (e : Evidence) :
    review check_ebb54f093d10_17 e = outcome check_ebb54f093d10_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_17.context = .yes ∧ e.party check_ebb54f093d10_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_17.action = .yes ∧ qualification check_ebb54f093d10_17 e = .yes :=
  review_iff check_ebb54f093d10_17 e
example : tests check_ebb54f093d10_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十八条（节选）　各级人民政府及有关部门应当深化东西部协作，完善闽宁协作机制，拓展协作领域，创新协作方式，推进教育、科技、医疗卫生、文化旅游、人才交流、劳务协作、消费帮扶等领域全面协作。
明示主体的整句履行义务
-/
def check_486237c3273b_38 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "深化东西部协作，完善闽宁协作机制，拓展协作领域，创新协作方式，推进教育、科技、医疗卫生、文化旅游、人才交流、劳务协作、消费帮扶等领域全面协作", .duty⟩
theorem rule_486237c3273b_38 (e : Evidence) :
    review check_486237c3273b_38 e = outcome check_486237c3273b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_38.context = .yes ∧ e.party check_486237c3273b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_38.action = .yes ∧ qualification check_486237c3273b_38 e = .yes :=
  review_iff check_486237c3273b_38 e
example : tests check_486237c3273b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十二条（节选）　县级以上人民政府应当加强气象灾害综合监测、预报、预警和应急处置基础设施建设。
明示主体的整句履行义务
-/
def check_3041c040a94d_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强气象灾害综合监测、预报、预警和应急处置基础设施建设", .duty⟩
theorem rule_3041c040a94d_12 (e : Evidence) :
    review check_3041c040a94d_12 e = outcome check_3041c040a94d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_12.context = .yes ∧ e.party check_3041c040a94d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_12.action = .yes ∧ qualification check_3041c040a94d_12 e = .yes :=
  review_iff check_3041c040a94d_12 e
example : tests check_3041c040a94d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十八条（节选）　县级以上人民政府应当根据气象灾害防御规划,组织气象主管机构和其他有关部门制定重大气象灾害应急预案,并组织实施。
明示主体的整句履行义务
-/
def check_3041c040a94d_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据气象灾害防御规划,组织气象主管机构和其他有关部门制定重大气象灾害应急预案,并组织实施", .duty⟩
theorem rule_3041c040a94d_28 (e : Evidence) :
    review check_3041c040a94d_28 e = outcome check_3041c040a94d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_28.context = .yes ∧ e.party check_3041c040a94d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_28.action = .yes ∧ qualification check_3041c040a94d_28 e = .yes :=
  review_iff check_3041c040a94d_28 e
example : tests check_3041c040a94d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三十一条（节选）　各类学校应当把气象灾害应急知识教育纳入公共安全教育内容，组织开展必要的气象灾害防御应急演练。
明示主体的整句履行义务
-/
def check_3041c040a94d_31 : Rule :=
  ⟨"各类学校", "各类学校", "", "把气象灾害应急知识教育纳入公共安全教育内容，组织开展必要的气象灾害防御应急演练", .duty⟩
theorem rule_3041c040a94d_31 (e : Evidence) :
    review check_3041c040a94d_31 e = outcome check_3041c040a94d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_31.context = .yes ∧ e.party check_3041c040a94d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_31.action = .yes ∧ qualification check_3041c040a94d_31 e = .yes :=
  review_iff check_3041c040a94d_31 e
example : tests check_3041c040a94d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十五条（节选）　饮用水水源保护区所在地县级人民政府应当在饮用水水源保护区的边界设立明显的地理界标和警示标志。
明示主体的整句履行义务
-/
def check_5481e0afd7a1_35 : Rule :=
  ⟨"饮用水水源保护区所在地县级人民政府", "饮用水水源保护区所在地县级人民政府", "", "在饮用水水源保护区的边界设立明显的地理界标和警示标志", .duty⟩
theorem rule_5481e0afd7a1_35 (e : Evidence) :
    review check_5481e0afd7a1_35 e = outcome check_5481e0afd7a1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_35.context = .yes ∧ e.party check_5481e0afd7a1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_35.action = .yes ∧ qualification check_5481e0afd7a1_35 e = .yes :=
  review_iff check_5481e0afd7a1_35 e
example : tests check_5481e0afd7a1_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十三条（节选）　设区的市、县级人民政府应当组织编制饮用水安全突发事件应急预案。
明示主体的整句履行义务
-/
def check_6c459d7cdb52_33 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "组织编制饮用水安全突发事件应急预案", .duty⟩
theorem rule_6c459d7cdb52_33 (e : Evidence) :
    review check_6c459d7cdb52_33 e = outcome check_6c459d7cdb52_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c459d7cdb52_33.context = .yes ∧ e.party check_6c459d7cdb52_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c459d7cdb52_33.action = .yes ∧ qualification check_6c459d7cdb52_33 e = .yes :=
  review_iff check_6c459d7cdb52_33 e
example : tests check_6c459d7cdb52_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十九条（节选）　公安、民政、劳动保障等行政管理部门应当按照各自的职责，加强对流动人口、失业人员的法制宣传教育。
明示主体的整句履行义务
-/
def check_e83f645c482c_19 : Rule :=
  ⟨"公安、民政、劳动保障等行政管理部门", "公安、民政、劳动保障等行政管理部门", "", "按照各自的职责，加强对流动人口、失业人员的法制宣传教育", .duty⟩
theorem rule_e83f645c482c_19 (e : Evidence) :
    review check_e83f645c482c_19 e = outcome check_e83f645c482c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83f645c482c_19.context = .yes ∧ e.party check_e83f645c482c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83f645c482c_19.action = .yes ∧ qualification check_e83f645c482c_19 e = .yes :=
  review_iff check_e83f645c482c_19 e
example : tests check_e83f645c482c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十九条（节选）　公安、民政、人力资源和社会保障等行政管理部门应当按照各自的职责，加强对流动人口、失业人员的法治宣传教育。
明示主体的整句履行义务
-/
def check_66198c7e8493_19 : Rule :=
  ⟨"公安、民政、人力资源和社会保障等行政管理部门", "公安、民政、人力资源和社会保障等行政管理部门", "", "按照各自的职责，加强对流动人口、失业人员的法治宣传教育", .duty⟩
theorem rule_66198c7e8493_19 (e : Evidence) :
    review check_66198c7e8493_19 e = outcome check_66198c7e8493_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_66198c7e8493_19.context = .yes ∧ e.party check_66198c7e8493_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66198c7e8493_19.action = .yes ∧ qualification check_66198c7e8493_19 e = .yes :=
  review_iff check_66198c7e8493_19 e
example : tests check_66198c7e8493_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十九条（节选）　燃气管理部门应当会同有关部门制定燃气安全事故应急预案，建立燃气事故统计分析制度，定期通报事故处理结果。
明示主体的整句履行义务
-/
def check_31dd8a21a374_39 : Rule :=
  ⟨"燃气管理部门", "燃气管理部门", "", "会同有关部门制定燃气安全事故应急预案，建立燃气事故统计分析制度，定期通报事故处理结果", .duty⟩
theorem rule_31dd8a21a374_39 (e : Evidence) :
    review check_31dd8a21a374_39 e = outcome check_31dd8a21a374_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_39.context = .yes ∧ e.party check_31dd8a21a374_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_39.action = .yes ∧ qualification check_31dd8a21a374_39 e = .yes :=
  review_iff check_31dd8a21a374_39 e
example : tests check_31dd8a21a374_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十七条（节选）　县级以上人民政府应当组织有关部门对餐饮场所、学校、旅游景区、医院、商场、农贸市场、酒店、养老机构、儿童福利机构等人员密集场所定期开展燃气安全隐患排查整治。
明示主体的整句履行义务
-/
def check_31dd8a21a374_47 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织有关部门对餐饮场所、学校、旅游景区、医院、商场、农贸市场、酒店、养老机构、儿童福利机构等人员密集场所定期开展燃气安全隐患排查整治", .duty⟩
theorem rule_31dd8a21a374_47 (e : Evidence) :
    review check_31dd8a21a374_47 e = outcome check_31dd8a21a374_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_47.context = .yes ∧ e.party check_31dd8a21a374_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_47.action = .yes ∧ qualification check_31dd8a21a374_47 e = .yes :=
  review_iff check_31dd8a21a374_47 e
example : tests check_31dd8a21a374_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十七条（节选）　县级以上人民政府应当依法启动突发环境事件应急预案，对生态保护红线内发生的突发环境事件及时采取措施，减轻或者避免生态功能损害。
明示主体的整句履行义务
-/
def check_b3316b2921b1_27 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "依法启动突发环境事件应急预案，对生态保护红线内发生的突发环境事件及时采取措施，减轻或者避免生态功能损害", .duty⟩
theorem rule_b3316b2921b1_27 (e : Evidence) :
    review check_b3316b2921b1_27 e = outcome check_b3316b2921b1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3316b2921b1_27.context = .yes ∧ e.party check_b3316b2921b1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3316b2921b1_27.action = .yes ∧ qualification check_b3316b2921b1_27 e = .yes :=
  review_iff check_b3316b2921b1_27 e
example : tests check_b3316b2921b1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十二条（节选）　中小学校应当将生态环境教育内容融入相关课程，教育引导中小学生关心生态环境，树立正确的生态价值观，培养良好的生态环境行为习惯。
明示主体的整句履行义务
-/
def check_7edd445f21b1_12 : Rule :=
  ⟨"中小学校", "中小学校", "", "将生态环境教育内容融入相关课程，教育引导中小学生关心生态环境，树立正确的生态价值观，培养良好的生态环境行为习惯", .duty⟩
theorem rule_7edd445f21b1_12 (e : Evidence) :
    review check_7edd445f21b1_12 e = outcome check_7edd445f21b1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_12.context = .yes ∧ e.party check_7edd445f21b1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_12.action = .yes ∧ qualification check_7edd445f21b1_12 e = .yes :=
  review_iff check_7edd445f21b1_12 e
example : tests check_7edd445f21b1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十三条（节选）　普通高等学校、高等职业学校、中等职业学校应当根据办学特点、教学实际等，采取多种形式开展生态环境教育，培养学生的生态文明素养，提高学生的生态环境保护意识，鼓励学生开展环境科学研究。
明示主体的整句履行义务
-/
def check_7edd445f21b1_13 : Rule :=
  ⟨"普通高等学校、高等职业学校、中等职业学校", "普通高等学校、高等职业学校、中等职业学校", "", "根据办学特点、教学实际等，采取多种形式开展生态环境教育，培养学生的生态文明素养，提高学生的生态环境保护意识，鼓励学生开展环境科学研究", .duty⟩
theorem rule_7edd445f21b1_13 (e : Evidence) :
    review check_7edd445f21b1_13 e = outcome check_7edd445f21b1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_13.context = .yes ∧ e.party check_7edd445f21b1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_13.action = .yes ∧ qualification check_7edd445f21b1_13 e = .yes :=
  review_iff check_7edd445f21b1_13 e
example : tests check_7edd445f21b1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十五条（节选）　卫生健康主管部门和其他有关部门应当制定本部门生活饮用水污染事件应急处置预案。
明示主体的整句履行义务
-/
def check_ab2880f1a728_25 : Rule :=
  ⟨"卫生健康主管部门和其他有关部门", "卫生健康主管部门和其他有关部门", "", "制定本部门生活饮用水污染事件应急处置预案", .duty⟩
theorem rule_ab2880f1a728_25 (e : Evidence) :
    review check_ab2880f1a728_25 e = outcome check_ab2880f1a728_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_25.context = .yes ∧ e.party check_ab2880f1a728_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_25.action = .yes ∧ qualification check_ab2880f1a728_25 e = .yes :=
  review_iff check_ab2880f1a728_25 e
example : tests check_ab2880f1a728_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第七条（节选）　电力企业应当配合政府有关部门对危害电力设施安全的行为依法处置。
明示主体的整句履行义务
-/
def check_cde6c0e0527e_7 : Rule :=
  ⟨"电力企业", "电力企业", "", "配合政府有关部门对危害电力设施安全的行为依法处置", .duty⟩
theorem rule_cde6c0e0527e_7 (e : Evidence) :
    review check_cde6c0e0527e_7 e = outcome check_cde6c0e0527e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_7.context = .yes ∧ e.party check_cde6c0e0527e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_7.action = .yes ∧ qualification check_cde6c0e0527e_7 e = .yes :=
  review_iff check_cde6c0e0527e_7 e
example : tests check_cde6c0e0527e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当协助做好畜禽屠宰监督管理工作。
明示主体的整句履行义务
-/
def check_1c587638c036_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "协助做好畜禽屠宰监督管理工作", .duty⟩
theorem rule_1c587638c036_6 (e : Evidence) :
    review check_1c587638c036_6 e = outcome check_1c587638c036_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_6.context = .yes ∧ e.party check_1c587638c036_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_6.action = .yes ∧ qualification check_1c587638c036_6 e = .yes :=
  review_iff check_1c587638c036_6 e
example : tests check_1c587638c036_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十二条（节选）　设区的市、县（市、区）人民政府畜牧兽医主管部门应当根据畜禽屠宰质量安全监测、评估结果，加强随机抽查监督，确定对畜禽定点屠宰厂（场）的监督管理重点、方式和频次。
明示主体的整句履行义务
-/
def check_1c587638c036_32 : Rule :=
  ⟨"设区的市、县（市、区）人民政府畜牧兽医主管部门", "设区的市、县（市、区）人民政府畜牧兽医主管部门", "", "根据畜禽屠宰质量安全监测、评估结果，加强随机抽查监督，确定对畜禽定点屠宰厂（场）的监督管理重点、方式和频次", .duty⟩
theorem rule_1c587638c036_32 (e : Evidence) :
    review check_1c587638c036_32 e = outcome check_1c587638c036_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_32.context = .yes ∧ e.party check_1c587638c036_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_32.action = .yes ∧ qualification check_1c587638c036_32 e = .yes :=
  review_iff check_1c587638c036_32 e
example : tests check_1c587638c036_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第八条（节选）　自治区人民政府卫生健康主管部门应当按照眼库管理规范，组织专家对眼库进行评估，及时公布评估结果。
明示主体的整句履行义务
-/
def check_e5bb3bfddc0f_8 : Rule :=
  ⟨"自治区人民政府卫生健康主管部门", "自治区人民政府卫生健康主管部门", "", "按照眼库管理规范，组织专家对眼库进行评估，及时公布评估结果", .duty⟩
theorem rule_e5bb3bfddc0f_8 (e : Evidence) :
    review check_e5bb3bfddc0f_8 e = outcome check_e5bb3bfddc0f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_8.context = .yes ∧ e.party check_e5bb3bfddc0f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_8.action = .yes ∧ qualification check_e5bb3bfddc0f_8 e = .yes :=
  review_iff check_e5bb3bfddc0f_8 e
example : tests check_e5bb3bfddc0f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第八条（节选）　自治区人民政府应当拓展跨省域的知识产权交流协作，重点推进知识产权东西部对接合作长效机制建设，强化知识产权信息共享、学术研究、人才培养等领域合作。
明示主体的整句履行义务
-/
def check_34823ee79c50_8 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "拓展跨省域的知识产权交流协作，重点推进知识产权东西部对接合作长效机制建设，强化知识产权信息共享、学术研究、人才培养等领域合作", .duty⟩
theorem rule_34823ee79c50_8 (e : Evidence) :
    review check_34823ee79c50_8 e = outcome check_34823ee79c50_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_34823ee79c50_8.context = .yes ∧ e.party check_34823ee79c50_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34823ee79c50_8.action = .yes ∧ qualification check_34823ee79c50_8 e = .yes :=
  review_iff check_34823ee79c50_8 e
example : tests check_34823ee79c50_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第九条（节选）　审计机关可以对在抢险救灾等突发事件中有关社会保障资金的使用情况进行跟踪审计。
明示主体的整句选择办理
-/
def check_4cfc2a16b61d_9 : Rule :=
  ⟨"审计机关", "审计机关", "", "对在抢险救灾等突发事件中有关社会保障资金的使用情况进行跟踪审计", .choice⟩
theorem rule_4cfc2a16b61d_9 (e : Evidence) :
    review check_4cfc2a16b61d_9 e = outcome check_4cfc2a16b61d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cfc2a16b61d_9.context = .yes ∧ e.party check_4cfc2a16b61d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cfc2a16b61d_9.action = .yes ∧ qualification check_4cfc2a16b61d_9 e = .yes :=
  review_iff check_4cfc2a16b61d_9 e
example : tests check_4cfc2a16b61d_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第五十七条（节选）　县级以上人民政府民政、公安等部门应当运用大数据等信息技术手段，帮助生活无着的流浪乞讨人员寻亲返乡，对长期滞留且无法查明身份的生活无着的流浪乞讨人员妥善安置并按照户籍管理规定为其办理户口登记手续。
明示主体的整句履行义务
-/
def check_719fa6e5c2d3_57 : Rule :=
  ⟨"县级以上人民政府民政、公安等部门", "县级以上人民政府民政、公安等部门", "", "运用大数据等信息技术手段，帮助生活无着的流浪乞讨人员寻亲返乡，对长期滞留且无法查明身份的生活无着的流浪乞讨人员妥善安置并按照户籍管理规定为其办理户口登记手续", .duty⟩
theorem rule_719fa6e5c2d3_57 (e : Evidence) :
    review check_719fa6e5c2d3_57 e = outcome check_719fa6e5c2d3_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_719fa6e5c2d3_57.context = .yes ∧ e.party check_719fa6e5c2d3_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_719fa6e5c2d3_57.action = .yes ∧ qualification check_719fa6e5c2d3_57 e = .yes :=
  review_iff check_719fa6e5c2d3_57 e
example : tests check_719fa6e5c2d3_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十三条（节选）　县级以上人民政府卫生健康主管部门应当建立健全健康科普信息发布与传播机制，定期开展居民健康素养监测，组织各级医疗卫生机构和人员普及卫生健康科学知识，倡导健康文明生活方式。
明示主体的整句履行义务
-/
def check_01dabb1abfae_13 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "县级以上人民政府卫生健康主管部门", "", "建立健全健康科普信息发布与传播机制，定期开展居民健康素养监测，组织各级医疗卫生机构和人员普及卫生健康科学知识，倡导健康文明生活方式", .duty⟩
theorem rule_01dabb1abfae_13 (e : Evidence) :
    review check_01dabb1abfae_13 e = outcome check_01dabb1abfae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_13.context = .yes ∧ e.party check_01dabb1abfae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_13.action = .yes ∧ qualification check_01dabb1abfae_13 e = .yes :=
  review_iff check_01dabb1abfae_13 e
example : tests check_01dabb1abfae_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十五条（节选）　县级以上人民政府应急管理、自然资源、气象、地震等有关部门应当加强自然灾害、事故灾难等突发事件应对方面的科普工作，提升公众应急处理能力和自我保护意识。
明示主体的整句履行义务
-/
def check_01dabb1abfae_15 : Rule :=
  ⟨"县级以上人民政府应急管理、自然资源、气象、地震等有关部门", "县级以上人民政府应急管理、自然资源、气象、地震等有关部门", "", "加强自然灾害、事故灾难等突发事件应对方面的科普工作，提升公众应急处理能力和自我保护意识", .duty⟩
theorem rule_01dabb1abfae_15 (e : Evidence) :
    review check_01dabb1abfae_15 e = outcome check_01dabb1abfae_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_15.context = .yes ∧ e.party check_01dabb1abfae_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_15.action = .yes ∧ qualification check_01dabb1abfae_15 e = .yes :=
  review_iff check_01dabb1abfae_15 e
example : tests check_01dabb1abfae_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十七条（节选）　县级以上人民政府应当建立完善科技人才培养机制，支持科学技术研究开发机构、高等学校、企业事业单位创新人才培养模式，培养急需、紧缺的创新型人才。
明示主体的整句履行义务
-/
def check_898d4aa30c8c_37 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立完善科技人才培养机制，支持科学技术研究开发机构、高等学校、企业事业单位创新人才培养模式，培养急需、紧缺的创新型人才", .duty⟩
theorem rule_898d4aa30c8c_37 (e : Evidence) :
    review check_898d4aa30c8c_37 e = outcome check_898d4aa30c8c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_898d4aa30c8c_37.context = .yes ∧ e.party check_898d4aa30c8c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898d4aa30c8c_37.action = .yes ∧ qualification check_898d4aa30c8c_37 e = .yes :=
  review_iff check_898d4aa30c8c_37 e
example : tests check_898d4aa30c8c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第六条（节选）　县级以上人民政府应急管理部门和卫生健康、公安等有关部门应当在各自职责范围内做好有关突发事件应对管理工作，并指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作。
明示主体的整句履行义务
-/
def check_92ca26063da8_6 : Rule :=
  ⟨"县级以上人民政府应急管理部门和卫生健康、公安等有关部门", "县级以上人民政府应急管理部门和卫生健康、公安等有关部门", "", "在各自职责范围内做好有关突发事件应对管理工作，并指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作", .duty⟩
theorem rule_92ca26063da8_6 (e : Evidence) :
    review check_92ca26063da8_6 e = outcome check_92ca26063da8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_6.context = .yes ∧ e.party check_92ca26063da8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_6.action = .yes ∧ qualification check_92ca26063da8_6 e = .yes :=
  review_iff check_92ca26063da8_6 e
example : tests check_92ca26063da8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第八条（节选）　县级以上人民政府应当聘请有关专家组成专家组，为突发事件应对工作提供分析评估、决策咨询和处置建议。
明示主体的整句履行义务
-/
def check_92ca26063da8_8 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "聘请有关专家组成专家组，为突发事件应对工作提供分析评估、决策咨询和处置建议", .duty⟩
theorem rule_92ca26063da8_8 (e : Evidence) :
    review check_92ca26063da8_8 e = outcome check_92ca26063da8_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_8.context = .yes ∧ e.party check_92ca26063da8_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_8.action = .yes ∧ qualification check_92ca26063da8_8 e = .yes :=
  review_iff check_92ca26063da8_8 e
example : tests check_92ca26063da8_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当加强区域间应急合作，建立健全应急联动机制。
明示主体的整句履行义务
-/
def check_92ca26063da8_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加强区域间应急合作，建立健全应急联动机制", .duty⟩
theorem rule_92ca26063da8_9 (e : Evidence) :
    review check_92ca26063da8_9 e = outcome check_92ca26063da8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_9.context = .yes ∧ e.party check_92ca26063da8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_9.action = .yes ∧ qualification check_92ca26063da8_9 e = .yes :=
  review_iff check_92ca26063da8_9 e
example : tests check_92ca26063da8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十九条（节选）　县级以上人民政府应当将突发事件应对工作纳入干部培训内容。
明示主体的整句履行义务
-/
def check_92ca26063da8_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将突发事件应对工作纳入干部培训内容", .duty⟩
theorem rule_92ca26063da8_19 (e : Evidence) :
    review check_92ca26063da8_19 e = outcome check_92ca26063da8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_19.context = .yes ∧ e.party check_92ca26063da8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_19.action = .yes ∧ qualification check_92ca26063da8_19 e = .yes :=
  review_iff check_92ca26063da8_19 e
example : tests check_92ca26063da8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十一条（节选）　县级以上人民政府应当建立或者确定本地区统一的突发事件信息系统，汇集、储存、分析、传输有关突发事件的信息，并与上级人民政府及其有关部门、下级人民政府及其有关部门、专业机构、监测网点和重点企业的突发事件信息系统实现互联互通，加强跨部门、跨地区的信息共享与情报合作。
明示主体的整句履行义务
-/
def check_92ca26063da8_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立或者确定本地区统一的突发事件信息系统，汇集、储存、分析、传输有关突发事件的信息，并与上级人民政府及其有关部门、下级人民政府及其有关部门、专业机构、监测网点和重点企业的突发事件信息系统实现互联互通，加强跨部门、跨地区的信息共享与情报合作", .duty⟩
theorem rule_92ca26063da8_21 (e : Evidence) :
    review check_92ca26063da8_21 e = outcome check_92ca26063da8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_21.context = .yes ∧ e.party check_92ca26063da8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_21.action = .yes ∧ qualification check_92ca26063da8_21 e = .yes :=
  review_iff check_92ca26063da8_21 e
example : tests check_92ca26063da8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十二条（节选）　县级以上人民政府及有关部门应当组织开展应急法律、法规知识的宣传教育工作，普及应急预防、避险、自救、互救、减灾等知识。
明示主体的整句履行义务
-/
def check_92ca26063da8_22 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "组织开展应急法律、法规知识的宣传教育工作，普及应急预防、避险、自救、互救、减灾等知识", .duty⟩
theorem rule_92ca26063da8_22 (e : Evidence) :
    review check_92ca26063da8_22 e = outcome check_92ca26063da8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_22.context = .yes ∧ e.party check_92ca26063da8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_22.action = .yes ∧ qualification check_92ca26063da8_22 e = .yes :=
  review_iff check_92ca26063da8_22 e
example : tests check_92ca26063da8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十四条（节选）　县级以上人民政府应当利用突发事件信息系统，建立连接政府及其有关部门、专业机构、监测网点以及街道办事处、村（居）民委员会、企业事业等单位的应急信息报送网络，通过多种途径收集突发事件信息。
明示主体的整句履行义务
-/
def check_92ca26063da8_24 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "利用突发事件信息系统，建立连接政府及其有关部门、专业机构、监测网点以及街道办事处、村（居）民委员会、企业事业等单位的应急信息报送网络，通过多种途径收集突发事件信息", .duty⟩
theorem rule_92ca26063da8_24 (e : Evidence) :
    review check_92ca26063da8_24 e = outcome check_92ca26063da8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_24.context = .yes ∧ e.party check_92ca26063da8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_24.action = .yes ∧ qualification check_92ca26063da8_24 e = .yes :=
  review_iff check_92ca26063da8_24 e
example : tests check_92ca26063da8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十五条（节选）　各级人民政府应当及时向上一级人民政府报送突发事件信息。
明示主体的整句履行义务
-/
def check_92ca26063da8_25 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "及时向上一级人民政府报送突发事件信息", .duty⟩
theorem rule_92ca26063da8_25 (e : Evidence) :
    review check_92ca26063da8_25 e = outcome check_92ca26063da8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_25.context = .yes ∧ e.party check_92ca26063da8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_25.action = .yes ∧ qualification check_92ca26063da8_25 e = .yes :=
  review_iff check_92ca26063da8_25 e
example : tests check_92ca26063da8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十四条（节选）　负责统一指挥处置的人民政府应当加强突发事件信息研判，根据事态发展趋势，适时提升或者降低处置级别。
明示主体的整句履行义务
-/
def check_92ca26063da8_34 : Rule :=
  ⟨"负责统一指挥处置的人民政府", "负责统一指挥处置的人民政府", "", "加强突发事件信息研判，根据事态发展趋势，适时提升或者降低处置级别", .duty⟩
theorem rule_92ca26063da8_34 (e : Evidence) :
    review check_92ca26063da8_34 e = outcome check_92ca26063da8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_34.context = .yes ∧ e.party check_92ca26063da8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_34.action = .yes ∧ qualification check_92ca26063da8_34 e = .yes :=
  review_iff check_92ca26063da8_34 e
example : tests check_92ca26063da8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十六条（节选）　县级以上人民政府应当加强粮食应急体系建设，保障粮食应急建设资金，健全粮食应急储存、运输、加工、供应网络，采取多种方式支持应急保障中心、应急供应网点等建设，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力。
明示主体的整句履行义务
-/
def check_35c773aaf66f_26 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强粮食应急体系建设，保障粮食应急建设资金，健全粮食应急储存、运输、加工、供应网络，采取多种方式支持应急保障中心、应急供应网点等建设，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力", .duty⟩
theorem rule_35c773aaf66f_26 (e : Evidence) :
    review check_35c773aaf66f_26 e = outcome check_35c773aaf66f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_35c773aaf66f_26.context = .yes ∧ e.party check_35c773aaf66f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35c773aaf66f_26.action = .yes ∧ qualification check_35c773aaf66f_26 e = .yes :=
  review_iff check_35c773aaf66f_26 e
example : tests check_35c773aaf66f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十七条（节选）　县级以上人民政府应当按照相关规定，制定本行政区域的粮食应急预案，定期组织开展应急演练和培训，提高应急保障能力。
明示主体的整句履行义务
-/
def check_35c773aaf66f_27 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照相关规定，制定本行政区域的粮食应急预案，定期组织开展应急演练和培训，提高应急保障能力", .duty⟩
theorem rule_35c773aaf66f_27 (e : Evidence) :
    review check_35c773aaf66f_27 e = outcome check_35c773aaf66f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_35c773aaf66f_27.context = .yes ∧ e.party check_35c773aaf66f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35c773aaf66f_27.action = .yes ∧ qualification check_35c773aaf66f_27 e = .yes :=
  review_iff check_35c773aaf66f_27 e
example : tests check_35c773aaf66f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第八条（节选）　县级以上人民政府卫生健康部门应当建立突发事件心理危机干预专业队伍，根据需要及时开展心理援助工作。
明示主体的整句履行义务
-/
def check_375cf2a653a3_8 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "县级以上人民政府卫生健康部门", "", "建立突发事件心理危机干预专业队伍，根据需要及时开展心理援助工作", .duty⟩
theorem rule_375cf2a653a3_8 (e : Evidence) :
    review check_375cf2a653a3_8 e = outcome check_375cf2a653a3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_8.context = .yes ∧ e.party check_375cf2a653a3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_8.action = .yes ∧ qualification check_375cf2a653a3_8 e = .yes :=
  review_iff check_375cf2a653a3_8 e
example : tests check_375cf2a653a3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十五条（节选）　县级以上人民政府应当按照国家有关规定，建设公立综合医院精神科或者公立精神专科医院，合理配置精神卫生医疗资源，推动精神卫生床位规模与辖区需求相匹配，保障精神障碍患者基本医疗需求。
明示主体的整句履行义务
-/
def check_375cf2a653a3_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照国家有关规定，建设公立综合医院精神科或者公立精神专科医院，合理配置精神卫生医疗资源，推动精神卫生床位规模与辖区需求相匹配，保障精神障碍患者基本医疗需求", .duty⟩
theorem rule_375cf2a653a3_15 (e : Evidence) :
    review check_375cf2a653a3_15 e = outcome check_375cf2a653a3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_15.context = .yes ∧ e.party check_375cf2a653a3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_15.action = .yes ∧ qualification check_375cf2a653a3_15 e = .yes :=
  review_iff check_375cf2a653a3_15 e
example : tests check_375cf2a653a3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
