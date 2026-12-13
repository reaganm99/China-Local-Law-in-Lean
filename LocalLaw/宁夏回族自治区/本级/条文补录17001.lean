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
第二十五条（节选）　自治区人民政府应当组织有关部门对中药材资源进行动态监测和定期普查，建立中药材资源数据库和道地中药材、特色中药材种质资源库。
同一主体整组行为的履行义务
-/
def check_76a53ed93c63_25 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府", "", "组织有关部门对中药材资源进行动态监测和定期普查，建立中药材资源数据库和道地中药材、特色中药材种质资源库", .duty⟩
theorem rule_76a53ed93c63_25 (e : Evidence) :
    review check_76a53ed93c63_25 e = outcome check_76a53ed93c63_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_25.context = .yes ∧ e.party check_76a53ed93c63_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_25.action = .yes ∧ qualification check_76a53ed93c63_25 e = .yes :=
  review_iff check_76a53ed93c63_25 e
example : tests check_76a53ed93c63_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当加强野生中药材资源保护，建立野生中药材资源培育基地和濒危中药材种植养殖基地，支持依法开展珍贵、濒危药用野生动植物的保护、繁育以及珍贵、濒危中药材替代品的研究和开发利用。
同一主体整组行为的履行义务
-/
def check_76a53ed93c63_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "加强野生中药材资源保护，建立野生中药材资源培育基地和濒危中药材种植养殖基地，支持依法开展珍贵、濒危药用野生动植物的保护、繁育以及珍贵、濒危中药材替代品的研究和开发利用", .duty⟩
theorem rule_76a53ed93c63_26 (e : Evidence) :
    review check_76a53ed93c63_26 e = outcome check_76a53ed93c63_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_26.context = .yes ∧ e.party check_76a53ed93c63_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_26.action = .yes ∧ qualification check_76a53ed93c63_26 e = .yes :=
  review_iff check_76a53ed93c63_26 e
example : tests check_76a53ed93c63_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十二条（节选）　从事加油站经营、油品运输、油品贮存和车船修理、保养、清洗，以及化学品贮存经营活动的单位和个人，应当采取防护性措施，防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤造成污染。
同一主体整组行为的履行义务
-/
def check_92d345c53998_22 : Rule :=
  ⟨"从事加油站经营、油品运输、油品贮存和车船修理、保养、清洗", "以及化学品贮存经营活动的单位和个人", "", "采取防护性措施，防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤造成污染", .duty⟩
theorem rule_92d345c53998_22 (e : Evidence) :
    review check_92d345c53998_22 e = outcome check_92d345c53998_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_22.context = .yes ∧ e.party check_92d345c53998_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_22.action = .yes ∧ qualification check_92d345c53998_22 e = .yes :=
  review_iff check_92d345c53998_22 e
example : tests check_92d345c53998_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十二条（节选）　市容环境卫生主管部门应当加强城市规划区内焚烧产生有毒有害烟尘和恶臭或者强烈异味气体的物质日常监管。
同一主体整组行为的履行义务
-/
def check_693667c12bda_32 : Rule :=
  ⟨"本条适用范围与共同条件", "市容环境卫生主管部门", "", "加强城市规划区内焚烧产生有毒有害烟尘和恶臭或者强烈异味气体的物质日常监管", .duty⟩
theorem rule_693667c12bda_32 (e : Evidence) :
    review check_693667c12bda_32 e = outcome check_693667c12bda_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_32.context = .yes ∧ e.party check_693667c12bda_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_32.action = .yes ∧ qualification check_693667c12bda_32 e = .yes :=
  review_iff check_693667c12bda_32 e
example : tests check_693667c12bda_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门应当加强奶产业人才队伍建设，引进奶产业高层次人才，培养饲草生产、良种繁育、兽医保健、疫病防治、粪污处理、经营管理等专业技术人才。
同一主体整组行为的履行义务
-/
def check_ebafe9aca48f_43 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "加强奶产业人才队伍建设，引进奶产业高层次人才，培养饲草生产、良种繁育、兽医保健、疫病防治、粪污处理、经营管理等专业技术人才", .duty⟩
theorem rule_ebafe9aca48f_43 (e : Evidence) :
    review check_ebafe9aca48f_43 e = outcome check_ebafe9aca48f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_43.context = .yes ∧ e.party check_ebafe9aca48f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_43.action = .yes ∧ qualification check_ebafe9aca48f_43 e = .yes :=
  review_iff check_ebafe9aca48f_43 e
example : tests check_ebafe9aca48f_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当加强奶产业社会化服务体系建设，支持和培育社会化服务组织，为奶产业发展提供饲草生产、良种繁育、疫病防治、粪污处理等专业化服务。
同一主体整组行为的履行义务
-/
def check_ebafe9aca48f_45 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "加强奶产业社会化服务体系建设，支持和培育社会化服务组织，为奶产业发展提供饲草生产、良种繁育、疫病防治、粪污处理等专业化服务", .duty⟩
theorem rule_ebafe9aca48f_45 (e : Evidence) :
    review check_ebafe9aca48f_45 e = outcome check_ebafe9aca48f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_45.context = .yes ∧ e.party check_ebafe9aca48f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_45.action = .yes ∧ qualification check_ebafe9aca48f_45 e = .yes :=
  review_iff check_ebafe9aca48f_45 e
example : tests check_ebafe9aca48f_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当对在落实安全生产责任、改善安全生产条件、防止事故发生、开展应急救援、举报安全生产违法行为、报告重大事故隐患、研究和推广应用安全生产先进技术等方面取得显著成绩的单位和个人给予奖励。
同一主体整组行为的履行义务
-/
def check_8f7023be3ad0_13 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "对在落实安全生产责任、改善安全生产条件、防止事故发生、开展应急救援、举报安全生产违法行为、报告重大事故隐患、研究和推广应用安全生产先进技术等方面取得显著成绩的单位和个人给予奖励", .duty⟩
theorem rule_8f7023be3ad0_13 (e : Evidence) :
    review check_8f7023be3ad0_13 e = outcome check_8f7023be3ad0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_13.context = .yes ∧ e.party check_8f7023be3ad0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_13.action = .yes ∧ qualification check_8f7023be3ad0_13 e = .yes :=
  review_iff check_8f7023be3ad0_13 e
example : tests check_8f7023be3ad0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十九条（节选）　县级以上人民政府应急管理部门可以根据需要建立安全生产专家库，组织专家为生产安全事故预防、应急救援、事故调查等提供技术支持。
同一主体整组行为的选择办理
-/
def check_8f7023be3ad0_49 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府应急管理部门", "", "根据需要建立安全生产专家库，组织专家为生产安全事故预防、应急救援、事故调查等提供技术支持", .choice⟩
theorem rule_8f7023be3ad0_49 (e : Evidence) :
    review check_8f7023be3ad0_49 e = outcome check_8f7023be3ad0_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_49.context = .yes ∧ e.party check_8f7023be3ad0_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_49.action = .yes ∧ qualification check_8f7023be3ad0_49 e = .yes :=
  review_iff check_8f7023be3ad0_49 e
example : tests check_8f7023be3ad0_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十八条（节选）　各级人民政府应当鼓励和支持志愿者、志愿服务组织和其他组织在扶贫济困、扶老救孤、恤病助残、助医助学、应急救援、生态环境保护、社区治理、法律服务、赛会服务等各类志愿服务活动中，促进各族群众的交流合作和友爱互助。
同一主体整组行为的履行义务
-/
def check_486237c3273b_28 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "鼓励和支持志愿者、志愿服务组织和其他组织在扶贫济困、扶老救孤、恤病助残、助医助学、应急救援、生态环境保护、社区治理、法律服务、赛会服务等各类志愿服务活动中，促进各族群众的交流合作和友爱互助", .duty⟩
theorem rule_486237c3273b_28 (e : Evidence) :
    review check_486237c3273b_28 e = outcome check_486237c3273b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_28.context = .yes ∧ e.party check_486237c3273b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_28.action = .yes ∧ qualification check_486237c3273b_28 e = .yes :=
  review_iff check_486237c3273b_28 e
example : tests check_486237c3273b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十三条（节选）　县级以上人民政府应当加强饮用水水源的保护，配备安全防护设施和检测设备，保障饮用水水源的安全。
同一主体整组行为的履行义务
-/
def check_5481e0afd7a1_33 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强饮用水水源的保护，配备安全防护设施和检测设备，保障饮用水水源的安全", .duty⟩
theorem rule_5481e0afd7a1_33 (e : Evidence) :
    review check_5481e0afd7a1_33 e = outcome check_5481e0afd7a1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_33.context = .yes ∧ e.party check_5481e0afd7a1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_33.action = .yes ∧ qualification check_5481e0afd7a1_33 e = .yes :=
  review_iff check_5481e0afd7a1_33 e
example : tests check_5481e0afd7a1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十六条（节选）　县级以上人民政府应当加强对旧住宅区、分散小区内的道路、照明、绿地以及社区服务、文化体育、安全防范、物业服务用房等配套建筑以及设施设备建设改造，并将其纳入国土空间规划。
同一主体整组行为的履行义务
-/
def check_165598f092ac_46 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强对旧住宅区、分散小区内的道路、照明、绿地以及社区服务、文化体育、安全防范、物业服务用房等配套建筑以及设施设备建设改造，并将其纳入国土空间规划", .duty⟩
theorem rule_165598f092ac_46 (e : Evidence) :
    review check_165598f092ac_46 e = outcome check_165598f092ac_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_46.context = .yes ∧ e.party check_165598f092ac_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_46.action = .yes ∧ qualification check_165598f092ac_46 e = .yes :=
  review_iff check_165598f092ac_46 e
example : tests check_165598f092ac_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十五条（节选）　公共信用信息提供单位、非公共信用信息归集单位应当履行信用信息安全管理职责，建立健全信用信息安全管理和保密制度及应急处置机制，实行网络安全等级保护，保障信用信息安全。
同一主体整组行为的履行义务
-/
def check_54615066a49c_35 : Rule :=
  ⟨"本条适用范围与共同条件", "公共信用信息提供单位、非公共信用信息归集单位", "", "履行信用信息安全管理职责，建立健全信用信息安全管理和保密制度及应急处置机制，实行网络安全等级保护，保障信用信息安全", .duty⟩
theorem rule_54615066a49c_35 (e : Evidence) :
    review check_54615066a49c_35 e = outcome check_54615066a49c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_35.context = .yes ∧ e.party check_54615066a49c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_35.action = .yes ∧ qualification check_54615066a49c_35 e = .yes :=
  review_iff check_54615066a49c_35 e
example : tests check_54615066a49c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十九条（节选）　管理信用信息共享平台的机构、公共信用信息提供单位、非公共信用信息归集单位应当加强信用信息安全防护，建立健全查询使用、异议处理、信用修复、安全管理、责任追究等制度，保护信用主体合法权益。
同一主体整组行为的履行义务
-/
def check_54615066a49c_49 : Rule :=
  ⟨"本条适用范围与共同条件", "管理信用信息共享平台的机构、公共信用信息提供单位、非公共信用信息归集单位", "", "加强信用信息安全防护，建立健全查询使用、异议处理、信用修复、安全管理、责任追究等制度，保护信用主体合法权益", .duty⟩
theorem rule_54615066a49c_49 (e : Evidence) :
    review check_54615066a49c_49 e = outcome check_54615066a49c_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_49.context = .yes ∧ e.party check_54615066a49c_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_49.action = .yes ∧ qualification check_54615066a49c_49 e = .yes :=
  review_iff check_54615066a49c_49 e
example : tests check_54615066a49c_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当明确负责禁毒工作的机构和人员，开展禁毒宣传教育、禁种铲毒、社区戒毒和社区康复等工作。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_5 : Rule :=
  ⟨"本条适用范围与共同条件", "乡（镇）人民政府、街道办事处", "", "明确负责禁毒工作的机构和人员，开展禁毒宣传教育、禁种铲毒、社区戒毒和社区康复等工作", .duty⟩
theorem rule_031f7a523a6c_5 (e : Evidence) :
    review check_031f7a523a6c_5 e = outcome check_031f7a523a6c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_5.context = .yes ∧ e.party check_031f7a523a6c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_5.action = .yes ∧ qualification check_031f7a523a6c_5 e = .yes :=
  review_iff check_031f7a523a6c_5 e
example : tests check_031f7a523a6c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第七条（节选）　禁毒委员会及其成员单位应当在国际禁毒日等时间节点，采取多种形式，集中开展禁毒宣传教育活动。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_7 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会及其成员单位", "", "在国际禁毒日等时间节点，采取多种形式，集中开展禁毒宣传教育活动", .duty⟩
theorem rule_031f7a523a6c_7 (e : Evidence) :
    review check_031f7a523a6c_7 e = outcome check_031f7a523a6c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_7.context = .yes ∧ e.party check_031f7a523a6c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_7.action = .yes ∧ qualification check_031f7a523a6c_7 e = .yes :=
  review_iff check_031f7a523a6c_7 e
example : tests check_031f7a523a6c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位以及行业协会等社会组织，应当组织开展面向本系统、本行业、本单位职工的禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_9 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位以及行业协会等社会组织", "", "组织开展面向本系统、本行业、本单位职工的禁毒宣传教育", .duty⟩
theorem rule_031f7a523a6c_9 (e : Evidence) :
    review check_031f7a523a6c_9 e = outcome check_031f7a523a6c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_9.context = .yes ∧ e.party check_031f7a523a6c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_9.action = .yes ∧ qualification check_031f7a523a6c_9 e = .yes :=
  review_iff check_031f7a523a6c_9 e
example : tests check_031f7a523a6c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十二条（节选）　对于查获的吸毒人员，公安机关应当进行吸毒成瘾认定。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_22 : Rule :=
  ⟨"对于查获的吸毒人员", "公安机关", "", "进行吸毒成瘾认定", .duty⟩
theorem rule_031f7a523a6c_22 (e : Evidence) :
    review check_031f7a523a6c_22 e = outcome check_031f7a523a6c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_22.context = .yes ∧ e.party check_031f7a523a6c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_22.action = .yes ∧ qualification check_031f7a523a6c_22 e = .yes :=
  review_iff check_031f7a523a6c_22 e
example : tests check_031f7a523a6c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十九条（节选）　戒毒人员在强制隔离戒毒期间，其未成年子女没有其他法定监护人的，由作出强制隔离戒毒决定的公安机关向同级民政部门提出临时监护照料申请，民政部门应当予以接收。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_29 : Rule :=
  ⟨"戒毒人员在强制隔离戒毒期间，其未成年子女没有其他法定监护人的，由作出强制隔离戒毒决定的公安机关向同级民政部门提出临时监护照料申请", "民政部门", "", "予以接收", .duty⟩
theorem rule_031f7a523a6c_29 (e : Evidence) :
    review check_031f7a523a6c_29 e = outcome check_031f7a523a6c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_29.context = .yes ∧ e.party check_031f7a523a6c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_29.action = .yes ∧ qualification check_031f7a523a6c_29 e = .yes :=
  review_iff check_031f7a523a6c_29 e
example : tests check_031f7a523a6c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十六条（节选）　禁毒委员会成员单位应当传送本单位与禁毒工作相关的实时信息和数据。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_36 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会成员单位", "", "传送本单位与禁毒工作相关的实时信息和数据", .duty⟩
theorem rule_031f7a523a6c_36 (e : Evidence) :
    review check_031f7a523a6c_36 e = outcome check_031f7a523a6c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_36.context = .yes ∧ e.party check_031f7a523a6c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_36.action = .yes ∧ qualification check_031f7a523a6c_36 e = .yes :=
  review_iff check_031f7a523a6c_36 e
example : tests check_031f7a523a6c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十条（节选）　各级人民政府应当加强对禁毒工作人员的职业保护和职业培训，配备必要的防护装备，维护禁毒工作人员的权益。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_40 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强对禁毒工作人员的职业保护和职业培训，配备必要的防护装备，维护禁毒工作人员的权益", .duty⟩
theorem rule_031f7a523a6c_40 (e : Evidence) :
    review check_031f7a523a6c_40 e = outcome check_031f7a523a6c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_40.context = .yes ∧ e.party check_031f7a523a6c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_40.action = .yes ∧ qualification check_031f7a523a6c_40 e = .yes :=
  review_iff check_031f7a523a6c_40 e
example : tests check_031f7a523a6c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十一条（节选）　审计机关应当依法对强制隔离戒毒场所经费使用情况进行审计监督。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_41 : Rule :=
  ⟨"本条适用范围与共同条件", "审计机关", "", "依法对强制隔离戒毒场所经费使用情况进行审计监督", .duty⟩
theorem rule_031f7a523a6c_41 (e : Evidence) :
    review check_031f7a523a6c_41 e = outcome check_031f7a523a6c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_41.context = .yes ∧ e.party check_031f7a523a6c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_41.action = .yes ∧ qualification check_031f7a523a6c_41 e = .yes :=
  review_iff check_031f7a523a6c_41 e
example : tests check_031f7a523a6c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十二条（节选）　戒毒康复人员家庭确因经济困难，符合相关救助条件的，民政部门应当予以救助。
同一主体整组行为的履行义务
-/
def check_031f7a523a6c_42 : Rule :=
  ⟨"戒毒康复人员家庭确因经济困难，符合相关救助条件的", "民政部门", "", "予以救助", .duty⟩
theorem rule_031f7a523a6c_42 (e : Evidence) :
    review check_031f7a523a6c_42 e = outcome check_031f7a523a6c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_42.context = .yes ∧ e.party check_031f7a523a6c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_42.action = .yes ∧ qualification check_031f7a523a6c_42 e = .yes :=
  review_iff check_031f7a523a6c_42 e
example : tests check_031f7a523a6c_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十七条（节选）　县级以上人民政府有关部门可以根据实际需要设立专业应急救援队伍。
同一主体整组行为的选择办理
-/
def check_92ca26063da8_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府有关部门", "", "根据实际需要设立专业应急救援队伍", .choice⟩
theorem rule_92ca26063da8_17 (e : Evidence) :
    review check_92ca26063da8_17 e = outcome check_92ca26063da8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_17.context = .yes ∧ e.party check_92ca26063da8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_17.action = .yes ∧ qualification check_92ca26063da8_17 e = .yes :=
  review_iff check_92ca26063da8_17 e
example : tests check_92ca26063da8_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十条（节选）　县级以上人民政府应当建立健全应急救援物资储备保障制度，做好各类应急物资日常准备和应急状态时的生产、储备、更新、调配、供应，并建立跨区域的应急物资调剂供应体系。
同一主体整组行为的履行义务
-/
def check_92ca26063da8_20 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立健全应急救援物资储备保障制度，做好各类应急物资日常准备和应急状态时的生产、储备、更新、调配、供应，并建立跨区域的应急物资调剂供应体系", .duty⟩
theorem rule_92ca26063da8_20 (e : Evidence) :
    review check_92ca26063da8_20 e = outcome check_92ca26063da8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_20.context = .yes ∧ e.party check_92ca26063da8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_20.action = .yes ∧ qualification check_92ca26063da8_20 e = .yes :=
  review_iff check_92ca26063da8_20 e
example : tests check_92ca26063da8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十六条（节选）　处置突发事件期间，铁路、公路、航空部门应当优先运输救援人员、受到突发事件危害的人员、救援物资、救援设备等。
同一主体整组行为的履行义务
-/
def check_92ca26063da8_36 : Rule :=
  ⟨"处置突发事件期间", "铁路、公路、航空部门", "", "优先运输救援人员、受到突发事件危害的人员、救援物资、救援设备等", .duty⟩
theorem rule_92ca26063da8_36 (e : Evidence) :
    review check_92ca26063da8_36 e = outcome check_92ca26063da8_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_36.context = .yes ∧ e.party check_92ca26063da8_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_36.action = .yes ∧ qualification check_92ca26063da8_36 e = .yes :=
  review_iff check_92ca26063da8_36 e
example : tests check_92ca26063da8_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十九条（节选）　发生自然灾害、公共卫生事件等突发事件引起粮食市场异常波动时，县级以上人民政府发展改革、粮食和储备主管部门应当按照有关规定提出建议，报请本级人民政府启动应急响应，采取应急处置措施，稳定粮食市场。
同一主体整组行为的履行义务
-/
def check_35c773aaf66f_29 : Rule :=
  ⟨"发生自然灾害、公共卫生事件等突发事件引起粮食市场异常波动时", "县级以上人民政府发展改革、粮食和储备主管部门", "", "按照有关规定提出建议，报请本级人民政府启动应急响应，采取应急处置措施，稳定粮食市场", .duty⟩
theorem rule_35c773aaf66f_29 (e : Evidence) :
    review check_35c773aaf66f_29 e = outcome check_35c773aaf66f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_35c773aaf66f_29.context = .yes ∧ e.party check_35c773aaf66f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35c773aaf66f_29.action = .yes ∧ qualification check_35c773aaf66f_29 e = .yes :=
  review_iff check_35c773aaf66f_29 e
example : tests check_35c773aaf66f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十一条（节选）　各级人民政府应当加强老年人安全知识和急救技术普及，推进老年人紧急救助、精准定位、健康监测等安全智能产品创新和应用。
同一主体整组行为的履行义务
-/
def check_3a8c87355fcf_31 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强老年人安全知识和急救技术普及，推进老年人紧急救助、精准定位、健康监测等安全智能产品创新和应用", .duty⟩
theorem rule_3a8c87355fcf_31 (e : Evidence) :
    review check_3a8c87355fcf_31 e = outcome check_3a8c87355fcf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_31.context = .yes ∧ e.party check_3a8c87355fcf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_31.action = .yes ∧ qualification check_3a8c87355fcf_31 e = .yes :=
  review_iff check_3a8c87355fcf_31 e
example : tests check_3a8c87355fcf_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十一条（节选）　生产、销售具有计算机信息网络远程控制、密码猜解、漏洞检测、信息群发等功能的产品和工具的单位，应当向设区的市以上公安机关备案。
同一主体整组行为的履行义务
-/
def check_9eda0f7342eb_21 : Rule :=
  ⟨"本条适用范围与共同条件", "生产、销售具有计算机信息网络远程控制、密码猜解、漏洞检测、信息群发等功能的产品和工具的单位", "", "向设区的市以上公安机关备案", .duty⟩
theorem rule_9eda0f7342eb_21 (e : Evidence) :
    review check_9eda0f7342eb_21 e = outcome check_9eda0f7342eb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_21.context = .yes ∧ e.party check_9eda0f7342eb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_21.action = .yes ∧ qualification check_9eda0f7342eb_21 e = .yes :=
  review_iff check_9eda0f7342eb_21 e
example : tests check_9eda0f7342eb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十六条（节选）　道路、交通安全设施管理养护单位应当保障道路完好，根据道路等级、交通流量、安全状况以及交通管理的需要，按照国家标准在道路上设置和完善相应的交通安全设施，并保持清晰、醒目、准确、完好。
同一主体整组行为的履行义务
-/
def check_50e39f718b2e_26 : Rule :=
  ⟨"本条适用范围与共同条件", "道路、交通安全设施管理养护单位", "", "保障道路完好，根据道路等级、交通流量、安全状况以及交通管理的需要，按照国家标准在道路上设置和完善相应的交通安全设施，并保持清晰、醒目、准确、完好", .duty⟩
theorem rule_50e39f718b2e_26 (e : Evidence) :
    review check_50e39f718b2e_26 e = outcome check_50e39f718b2e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_26.context = .yes ∧ e.party check_50e39f718b2e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_26.action = .yes ∧ qualification check_50e39f718b2e_26 e = .yes :=
  review_iff check_50e39f718b2e_26 e
example : tests check_50e39f718b2e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十一条（节选）　自治区地震工作主管部门应当根据国家年度防震减灾工作意见，加强本行政区域内地震重点监视防御区和地震危险区的震情跟踪，对地震活动趋势进行分析评估，提出年度防震减灾工作意见，报自治区人民政府批准后实施。
同一主体整组行为的履行义务
-/
def check_32d46db29ecb_11 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区地震工作主管部门", "", "根据国家年度防震减灾工作意见，加强本行政区域内地震重点监视防御区和地震危险区的震情跟踪，对地震活动趋势进行分析评估，提出年度防震减灾工作意见，报自治区人民政府批准后实施", .duty⟩
theorem rule_32d46db29ecb_11 (e : Evidence) :
    review check_32d46db29ecb_11 e = outcome check_32d46db29ecb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_11.context = .yes ∧ e.party check_32d46db29ecb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_11.action = .yes ∧ qualification check_32d46db29ecb_11 e = .yes :=
  review_iff check_32d46db29ecb_11 e
example : tests check_32d46db29ecb_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十一条（节选）　财政、民政等主管部门和审计机关应当适时加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理。
同一主体整组行为的履行义务
-/
def check_32d46db29ecb_41 : Rule :=
  ⟨"本条适用范围与共同条件", "财政、民政等主管部门和审计机关", "", "适时加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理", .duty⟩
theorem rule_32d46db29ecb_41 (e : Evidence) :
    review check_32d46db29ecb_41 e = outcome check_32d46db29ecb_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_41.context = .yes ∧ e.party check_32d46db29ecb_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_41.action = .yes ∧ qualification check_32d46db29ecb_41 e = .yes :=
  review_iff check_32d46db29ecb_41 e
example : tests check_32d46db29ecb_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三条（节选）　县级以上人民政府应当将与国家免疫规划有关的预防接种工作纳入本地区国民经济和社会发展计划，将预防接种工作所需经费列入财政预算，确保国家免疫规划的实施。
同一主体整组行为的履行义务
-/
def check_e7c441122edf_3 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将与国家免疫规划有关的预防接种工作纳入本地区国民经济和社会发展计划，将预防接种工作所需经费列入财政预算，确保国家免疫规划的实施", .duty⟩
theorem rule_e7c441122edf_3 (e : Evidence) :
    review check_e7c441122edf_3 e = outcome check_e7c441122edf_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_3.context = .yes ∧ e.party check_e7c441122edf_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_3.action = .yes ∧ qualification check_e7c441122edf_3 e = .yes :=
  review_iff check_e7c441122edf_3 e
example : tests check_e7c441122edf_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十条（节选）　接种单位应当按照国家免疫规划和自治区有关规定提供预防接种服务，实行常年或者定期接种，对交通不便的边远地区，实行定期入户接种。
同一主体整组行为的履行义务
-/
def check_e7c441122edf_10 : Rule :=
  ⟨"本条适用范围与共同条件", "接种单位", "", "按照国家免疫规划和自治区有关规定提供预防接种服务，实行常年或者定期接种，对交通不便的边远地区，实行定期入户接种", .duty⟩
theorem rule_e7c441122edf_10 (e : Evidence) :
    review check_e7c441122edf_10 e = outcome check_e7c441122edf_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_10.context = .yes ∧ e.party check_e7c441122edf_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_10.action = .yes ∧ qualification check_e7c441122edf_10 e = .yes :=
  review_iff check_e7c441122edf_10 e
example : tests check_e7c441122edf_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
