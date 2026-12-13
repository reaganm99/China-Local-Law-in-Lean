import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第四条（节选）　州、县（市）人民政府应当加强对乡村清洁工作的领导，将乡村清洁工作纳入国民经济和社会发展规划，建立健全乡村清洁监督管理工作长效机制。
机构身份与应办事项记录
-/
def check_f9aa647760df_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对乡村清洁工作的领导，将乡村清洁工作纳入国民经济和社会发展规划，建立健全乡村清洁监督管理工作长效机制", .duty⟩
theorem rule_f9aa647760df_4 (e : Evidence) :
    review check_f9aa647760df_4 e = finding check_f9aa647760df_4.role true ↔ e.sameCase = true ∧
    e.identity check_f9aa647760df_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9aa647760df_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9aa647760df_4.office check_f9aa647760df_4.remit = .yes :=
  seen_iff check_f9aa647760df_4 e
example : tests check_f9aa647760df_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第五条（节选）　州、县（市）人民政府应当将乡村清洁工作所需经费纳入本级财政预算，建立政府投入、村集体经济支持、村（居）民自筹、产生者付费、社会资金参与的乡村清洁经费多元投入机制。
机构身份与应办事项记录
-/
def check_f9aa647760df_5 : Rule :=
  ⟨"州、县（市）人民政府", "将乡村清洁工作所需经费纳入本级财政预算，建立政府投入、村集体经济支持、村（居）民自筹、产生者付费、社会资金参与的乡村清洁经费多元投入机制", .duty⟩
theorem rule_f9aa647760df_5 (e : Evidence) :
    review check_f9aa647760df_5 e = finding check_f9aa647760df_5.role true ↔ e.sameCase = true ∧
    e.identity check_f9aa647760df_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9aa647760df_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9aa647760df_5.office check_f9aa647760df_5.remit = .yes :=
  seen_iff check_f9aa647760df_5 e
example : tests check_f9aa647760df_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第七条（节选）　州、县（市）人民政府农业农村行政主管部门负责乡村清洁工作的统筹协调、服务指导和监督管理。
机构身份与职责记录
-/
def check_f9aa647760df_7 : Rule :=
  ⟨"州、县（市）人民政府农业农村行政主管部门", "乡村清洁工作的统筹协调、服务指导和监督管理", .responsible⟩
theorem rule_f9aa647760df_7 (e : Evidence) :
    review check_f9aa647760df_7 e = finding check_f9aa647760df_7.role true ↔ e.sameCase = true ∧
    e.identity check_f9aa647760df_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9aa647760df_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9aa647760df_7.office check_f9aa647760df_7.remit = .yes :=
  seen_iff check_f9aa647760df_7 e
example : tests check_f9aa647760df_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当建立乡村清洁违法行为的举报、受理、处理等制度。
机构身份与应办事项记录
-/
def check_f9aa647760df_18 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "建立乡村清洁违法行为的举报、受理、处理等制度", .duty⟩
theorem rule_f9aa647760df_18 (e : Evidence) :
    review check_f9aa647760df_18 e = finding check_f9aa647760df_18.role true ↔ e.sameCase = true ∧
    e.identity check_f9aa647760df_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9aa647760df_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9aa647760df_18.office check_f9aa647760df_18.remit = .yes :=
  seen_iff check_f9aa647760df_18 e
example : tests check_f9aa647760df_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四条（节选）　州、县（市）人民政府应当加强对养老服务工作的组织领导，将养老服务工作纳入本地区国民经济和社会发展规划，建立与经济社会发展水平、人口老龄化程度和养老服务发展需求相适应的养老服务体系和经费保障机制，所需经费按程序列入同级财政预算。
机构身份与应办事项记录
-/
def check_c051385cd0d4_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对养老服务工作的组织领导，将养老服务工作纳入本地区国民经济和社会发展规划，建立与经济社会发展水平、人口老龄化程度和养老服务发展需求相适应的养老服务体系和经费保障机制，所需经费按程序列入同级财政预算", .duty⟩
theorem rule_c051385cd0d4_4 (e : Evidence) :
    review check_c051385cd0d4_4 e = finding check_c051385cd0d4_4.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_4.office check_c051385cd0d4_4.remit = .yes :=
  seen_iff check_c051385cd0d4_4 e
example : tests check_c051385cd0d4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第七条（节选）　州、县（市）人民政府应当在每年重阳节、壮族“三月三”、苗族“闹兜阳”等传统节日期间，举办敬老、养老、助老文化活动。
机构身份与应办事项记录
-/
def check_c051385cd0d4_7 : Rule :=
  ⟨"州、县（市）人民政府", "在每年重阳节、壮族“三月三”、苗族“闹兜阳”等传统节日期间，举办敬老、养老、助老文化活动", .duty⟩
theorem rule_c051385cd0d4_7 (e : Evidence) :
    review check_c051385cd0d4_7 e = finding check_c051385cd0d4_7.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_7.office check_c051385cd0d4_7.remit = .yes :=
  seen_iff check_c051385cd0d4_7 e
example : tests check_c051385cd0d4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第九条（节选）　州、县（市）人民政府应当对在养老服务工作中成绩显著的单位和个人，按照有关规定给予表彰奖励。
机构身份与应办事项记录
-/
def check_c051385cd0d4_9 : Rule :=
  ⟨"州、县（市）人民政府", "对在养老服务工作中成绩显著的单位和个人，按照有关规定给予表彰奖励", .duty⟩
theorem rule_c051385cd0d4_9 (e : Evidence) :
    review check_c051385cd0d4_9 e = finding check_c051385cd0d4_9.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_9.office check_c051385cd0d4_9.remit = .yes :=
  seen_iff check_c051385cd0d4_9 e
example : tests check_c051385cd0d4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十条（节选）　州、县（市）人民政府应当将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，并在土地利用年度计划中优先安排。
机构身份与应办事项记录
-/
def check_c051385cd0d4_10 : Rule :=
  ⟨"州、县（市）人民政府", "将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，并在土地利用年度计划中优先安排", .duty⟩
theorem rule_c051385cd0d4_10 (e : Evidence) :
    review check_c051385cd0d4_10 e = finding check_c051385cd0d4_10.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_10.office check_c051385cd0d4_10.remit = .yes :=
  seen_iff check_c051385cd0d4_10 e
example : tests check_c051385cd0d4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十四条（节选）　州、县（市）人民政府应当统筹农村养老服务设施建设，优化改造特困人员供养服务设施，加强农村日间照料中心、农村互助养老服务站的建设管理，支持有条件的乡镇通过新建或者改建、扩建的方式建设区域养老服务中心。
机构身份与应办事项记录
-/
def check_c051385cd0d4_14 : Rule :=
  ⟨"州、县（市）人民政府", "统筹农村养老服务设施建设，优化改造特困人员供养服务设施，加强农村日间照料中心、农村互助养老服务站的建设管理，支持有条件的乡镇通过新建或者改建、扩建的方式建设区域养老服务中心", .duty⟩
theorem rule_c051385cd0d4_14 (e : Evidence) :
    review check_c051385cd0d4_14 e = finding check_c051385cd0d4_14.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_14.office check_c051385cd0d4_14.remit = .yes :=
  seen_iff check_c051385cd0d4_14 e
example : tests check_c051385cd0d4_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十五条（节选）　州、县（市）人民政府应当创新机制模式，采取合资合作、公建民营、民办公助、委托管理等多种方式，引导、支持社会力量建设和运营养老服务设施。
机构身份与应办事项记录
-/
def check_c051385cd0d4_15 : Rule :=
  ⟨"州、县（市）人民政府", "创新机制模式，采取合资合作、公建民营、民办公助、委托管理等多种方式，引导、支持社会力量建设和运营养老服务设施", .duty⟩
theorem rule_c051385cd0d4_15 (e : Evidence) :
    review check_c051385cd0d4_15 e = finding check_c051385cd0d4_15.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_15.office check_c051385cd0d4_15.remit = .yes :=
  seen_iff check_c051385cd0d4_15 e
example : tests check_c051385cd0d4_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十七条（节选）　州、县（市）人民政府应当通过扶持政策或者其他激励措施，引导、支持养老服务机构在老年人住所设立家庭照护床位，逐步提供连续、稳定、专业的照护服务。
机构身份与应办事项记录
-/
def check_c051385cd0d4_17 : Rule :=
  ⟨"州、县（市）人民政府", "通过扶持政策或者其他激励措施，引导、支持养老服务机构在老年人住所设立家庭照护床位，逐步提供连续、稳定、专业的照护服务", .duty⟩
theorem rule_c051385cd0d4_17 (e : Evidence) :
    review check_c051385cd0d4_17 e = finding check_c051385cd0d4_17.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_17.office check_c051385cd0d4_17.remit = .yes :=
  seen_iff check_c051385cd0d4_17 e
example : tests check_c051385cd0d4_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十八条（节选）　州、县（市）人民政府应当科学合理制定老年人家庭适老化改造项目和老年用品配置清单，支持为老年人提供家庭适老化改造、适老性产品安装、康复辅助器具配备等服务。
机构身份与应办事项记录
-/
def check_c051385cd0d4_18 : Rule :=
  ⟨"州、县（市）人民政府", "科学合理制定老年人家庭适老化改造项目和老年用品配置清单，支持为老年人提供家庭适老化改造、适老性产品安装、康复辅助器具配备等服务", .duty⟩
theorem rule_c051385cd0d4_18 (e : Evidence) :
    review check_c051385cd0d4_18 e = finding check_c051385cd0d4_18.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_18.office check_c051385cd0d4_18.remit = .yes :=
  seen_iff check_c051385cd0d4_18 e
example : tests check_c051385cd0d4_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处应当建立综合养老服务中心，发挥平台作用，整合日间照料、短期托养、村（社区）助餐、医养结合、养老顾问等养老服务资源，提供综合性养老服务支持。
机构身份与应办事项记录
-/
def check_c051385cd0d4_20 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "建立综合养老服务中心，发挥平台作用，整合日间照料、短期托养、村（社区）助餐、医养结合、养老顾问等养老服务资源，提供综合性养老服务支持", .duty⟩
theorem rule_c051385cd0d4_20 (e : Evidence) :
    review check_c051385cd0d4_20 e = finding check_c051385cd0d4_20.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_20.office check_c051385cd0d4_20.remit = .yes :=
  seen_iff check_c051385cd0d4_20 e
example : tests check_c051385cd0d4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十六条（节选）　养老服务机构应当建立入院评估制度，对入住老年人的身心状况进行测评，制定分级照护服务计划，并根据老年人的身心变化动态调整。
机构身份与应办事项记录
-/
def check_c051385cd0d4_26 : Rule :=
  ⟨"养老服务机构", "建立入院评估制度，对入住老年人的身心状况进行测评，制定分级照护服务计划，并根据老年人的身心变化动态调整", .duty⟩
theorem rule_c051385cd0d4_26 (e : Evidence) :
    review check_c051385cd0d4_26 e = finding check_c051385cd0d4_26.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_26.office check_c051385cd0d4_26.remit = .yes :=
  seen_iff check_c051385cd0d4_26 e
example : tests check_c051385cd0d4_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十九条（节选）　民政部门应当督促养老服务机构落实安置方案，并为其妥善安置老年人提供帮助。
机构身份与应办事项记录
-/
def check_c051385cd0d4_29 : Rule :=
  ⟨"民政部门", "督促养老服务机构落实安置方案，并为其妥善安置老年人提供帮助", .duty⟩
theorem rule_c051385cd0d4_29 (e : Evidence) :
    review check_c051385cd0d4_29 e = finding check_c051385cd0d4_29.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_29.office check_c051385cd0d4_29.remit = .yes :=
  seen_iff check_c051385cd0d4_29 e
example : tests check_c051385cd0d4_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十六条（节选）　州、县（市）人民政府应当建立健全财政补贴制度，对符合条件的养老服务机构，按规定给予相应的税收优惠、行政事业性收费减免、建设补助、运营补贴。
机构身份与应办事项记录
-/
def check_c051385cd0d4_36 : Rule :=
  ⟨"州、县（市）人民政府", "建立健全财政补贴制度，对符合条件的养老服务机构，按规定给予相应的税收优惠、行政事业性收费减免、建设补助、运营补贴", .duty⟩
theorem rule_c051385cd0d4_36 (e : Evidence) :
    review check_c051385cd0d4_36 e = finding check_c051385cd0d4_36.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_36.office check_c051385cd0d4_36.remit = .yes :=
  seen_iff check_c051385cd0d4_36 e
example : tests check_c051385cd0d4_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十七条（节选）　州、县（市）人民政府应当及时足额拨付养老服务专项资金，实行专款专用。
机构身份与应办事项记录
-/
def check_c051385cd0d4_37 : Rule :=
  ⟨"州、县（市）人民政府", "及时足额拨付养老服务专项资金，实行专款专用", .duty⟩
theorem rule_c051385cd0d4_37 (e : Evidence) :
    review check_c051385cd0d4_37 e = finding check_c051385cd0d4_37.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_37.office check_c051385cd0d4_37.remit = .yes :=
  seen_iff check_c051385cd0d4_37 e
example : tests check_c051385cd0d4_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十八条（节选）　州、县（市）人民政府应当统筹推进老年教育，建立和完善州、县（市）、乡镇（街道）、村（社区）老年教育网络，实行老年教育资源共享，为老年人学习、社交生活搭建平台，并给予经费支持。
机构身份与应办事项记录
-/
def check_c051385cd0d4_38 : Rule :=
  ⟨"州、县（市）人民政府", "统筹推进老年教育，建立和完善州、县（市）、乡镇（街道）、村（社区）老年教育网络，实行老年教育资源共享，为老年人学习、社交生活搭建平台，并给予经费支持", .duty⟩
theorem rule_c051385cd0d4_38 (e : Evidence) :
    review check_c051385cd0d4_38 e = finding check_c051385cd0d4_38.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_38.office check_c051385cd0d4_38.remit = .yes :=
  seen_iff check_c051385cd0d4_38 e
example : tests check_c051385cd0d4_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十一条（节选）　州、县（市）人民政府民政、审计、财政等部门应当对养老服务机构、组织使用政府补贴、补助资金情况进行监督、检查，并依法公布监督检查结果。
机构身份与应办事项记录
-/
def check_c051385cd0d4_41 : Rule :=
  ⟨"州、县（市）人民政府民政、审计、财政等部门", "对养老服务机构、组织使用政府补贴、补助资金情况进行监督、检查，并依法公布监督检查结果", .duty⟩
theorem rule_c051385cd0d4_41 (e : Evidence) :
    review check_c051385cd0d4_41 e = finding check_c051385cd0d4_41.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_41.office check_c051385cd0d4_41.remit = .yes :=
  seen_iff check_c051385cd0d4_41 e
example : tests check_c051385cd0d4_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十二条（节选）　州、县（市）人民政府民政部门应当定期对养老服务机构、组织的人员配备、环境设施设备、运营管理、服务质量、社会信誉等进行综合评估。
机构身份与应办事项记录
-/
def check_c051385cd0d4_42 : Rule :=
  ⟨"州、县（市）人民政府民政部门", "定期对养老服务机构、组织的人员配备、环境设施设备、运营管理、服务质量、社会信誉等进行综合评估", .duty⟩
theorem rule_c051385cd0d4_42 (e : Evidence) :
    review check_c051385cd0d4_42 e = finding check_c051385cd0d4_42.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_42.office check_c051385cd0d4_42.remit = .yes :=
  seen_iff check_c051385cd0d4_42 e
example : tests check_c051385cd0d4_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十三条（节选）　州、县（市）人民政府民政部门应当建立养老服务举报投诉机制，公布举报电话、信箱、电子邮箱等，受理有关养老服务的投诉和举报。
机构身份与应办事项记录
-/
def check_c051385cd0d4_43 : Rule :=
  ⟨"州、县（市）人民政府民政部门", "建立养老服务举报投诉机制，公布举报电话、信箱、电子邮箱等，受理有关养老服务的投诉和举报", .duty⟩
theorem rule_c051385cd0d4_43 (e : Evidence) :
    review check_c051385cd0d4_43 e = finding check_c051385cd0d4_43.role true ↔ e.sameCase = true ∧
    e.identity check_c051385cd0d4_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c051385cd0d4_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c051385cd0d4_43.office check_c051385cd0d4_43.remit = .yes :=
  seen_iff check_c051385cd0d4_43 e
example : tests check_c051385cd0d4_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第五条（节选）　县（市）人民政府、城市建成区内的乡（镇）人民政府、街道办事处应当做好辖区内的养犬管理相关工作。
机构身份与应办事项记录
-/
def check_448475a3e855_5 : Rule :=
  ⟨"县（市）人民政府、城市建成区内的乡（镇）人民政府、街道办事处", "做好辖区内的养犬管理相关工作", .duty⟩
theorem rule_448475a3e855_5 (e : Evidence) :
    review check_448475a3e855_5 e = finding check_448475a3e855_5.role true ↔ e.sameCase = true ∧
    e.identity check_448475a3e855_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_448475a3e855_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_448475a3e855_5.office check_448475a3e855_5.remit = .yes :=
  seen_iff check_448475a3e855_5 e
example : tests check_448475a3e855_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第八条（节选）　县（市）综合行政执法部门应当采取便民惠民举措，设置或者指定养犬登记点。
机构身份与应办事项记录
-/
def check_448475a3e855_8 : Rule :=
  ⟨"县（市）综合行政执法部门", "采取便民惠民举措，设置或者指定养犬登记点", .duty⟩
theorem rule_448475a3e855_8 (e : Evidence) :
    review check_448475a3e855_8 e = finding check_448475a3e855_8.role true ↔ e.sameCase = true ∧
    e.identity check_448475a3e855_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_448475a3e855_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_448475a3e855_8.office check_448475a3e855_8.remit = .yes :=
  seen_iff check_448475a3e855_8 e
example : tests check_448475a3e855_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第五条（节选）　州、县（市）精神文明建设指导委员会负责统筹推进本行政区域内的文明行为促进工作。
机构身份与职责记录
-/
def check_118e54c98881_5 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会", "统筹推进本行政区域内的文明行为促进工作", .responsible⟩
theorem rule_118e54c98881_5 (e : Evidence) :
    review check_118e54c98881_5 e = finding check_118e54c98881_5.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_5.office check_118e54c98881_5.remit = .yes :=
  seen_iff check_118e54c98881_5 e
example : tests check_118e54c98881_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第六条（节选）　州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_118e54c98881_6 : Rule :=
  ⟨"州、县（市）人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，所需经费列入本级财政预算", .duty⟩
theorem rule_118e54c98881_6 (e : Evidence) :
    review check_118e54c98881_6 e = finding check_118e54c98881_6.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_6.office check_118e54c98881_6.remit = .yes :=
  seen_iff check_118e54c98881_6 e
example : tests check_118e54c98881_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第七条（节选）　州、县（市）人民政府有关部门、乡（镇）人民政府、街道办事处应当按照各自职责做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_118e54c98881_7 : Rule :=
  ⟨"州、县（市）人民政府有关部门、乡（镇）人民政府、街道办事处", "按照各自职责做好文明行为促进工作", .duty⟩
theorem rule_118e54c98881_7 (e : Evidence) :
    review check_118e54c98881_7 e = finding check_118e54c98881_7.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_7.office check_118e54c98881_7.remit = .yes :=
  seen_iff check_118e54c98881_7 e
example : tests check_118e54c98881_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第八条（节选）　国家机关、国有企事业单位应当在文明行为促进工作中发挥示范引领作用。
机构身份与应办事项记录
-/
def check_118e54c98881_8 : Rule :=
  ⟨"国家机关、国有企事业单位", "在文明行为促进工作中发挥示范引领作用", .duty⟩
theorem rule_118e54c98881_8 (e : Evidence) :
    review check_118e54c98881_8 e = finding check_118e54c98881_8.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_8.office check_118e54c98881_8.remit = .yes :=
  seen_iff check_118e54c98881_8 e
example : tests check_118e54c98881_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十八条（节选）　州、县（市）精神文明建设指导委员会应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动。
机构身份与应办事项记录
-/
def check_118e54c98881_18 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会", "定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动", .duty⟩
theorem rule_118e54c98881_18 (e : Evidence) :
    review check_118e54c98881_18 e = finding check_118e54c98881_18.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_18.office check_118e54c98881_18.remit = .yes :=
  seen_iff check_118e54c98881_18 e
example : tests check_118e54c98881_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十九条（节选）　国家机关、企事业单位、基层群众性自治组织和其他组织应当为开展志愿服务提供便利条件。
机构身份与应办事项记录
-/
def check_118e54c98881_19 : Rule :=
  ⟨"国家机关、企事业单位、基层群众性自治组织和其他组织", "为开展志愿服务提供便利条件", .duty⟩
theorem rule_118e54c98881_19 (e : Evidence) :
    review check_118e54c98881_19 e = finding check_118e54c98881_19.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_19.office check_118e54c98881_19.remit = .yes :=
  seen_iff check_118e54c98881_19 e
example : tests check_118e54c98881_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十三条（节选）　州、县（市）人民政府及其有关部门应当按照全国文明城市和国家制定的其他城市创建标准，科学规划，合理布局，建设完善与文明行为促进工作有关的设施。
机构身份与应办事项记录
-/
def check_118e54c98881_23 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "按照全国文明城市和国家制定的其他城市创建标准，科学规划，合理布局，建设完善与文明行为促进工作有关的设施", .duty⟩
theorem rule_118e54c98881_23 (e : Evidence) :
    review check_118e54c98881_23 e = finding check_118e54c98881_23.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_23.office check_118e54c98881_23.remit = .yes :=
  seen_iff check_118e54c98881_23 e
example : tests check_118e54c98881_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十六条（节选）　州、县（市）人民政府及其有关部门应当根据本行政区域内文明行为促进工作实际，制定不文明行为重点治理清单并向社会公布，开展不文明行为治理重点监管、联合检查、联合执法等工作，定期向社会公开检查和执法情况。
机构身份与应办事项记录
-/
def check_118e54c98881_26 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "根据本行政区域内文明行为促进工作实际，制定不文明行为重点治理清单并向社会公布，开展不文明行为治理重点监管、联合检查、联合执法等工作，定期向社会公开检查和执法情况", .duty⟩
theorem rule_118e54c98881_26 (e : Evidence) :
    review check_118e54c98881_26 e = finding check_118e54c98881_26.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_26.office check_118e54c98881_26.remit = .yes :=
  seen_iff check_118e54c98881_26 e
example : tests check_118e54c98881_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十七条（节选）　州、县（市）人民政府及其有关部门可以向社会招募志愿者和文明劝导员。
机构身份与可选事项记录
-/
def check_118e54c98881_27 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "向社会招募志愿者和文明劝导员", .permission⟩
theorem rule_118e54c98881_27 (e : Evidence) :
    review check_118e54c98881_27 e = finding check_118e54c98881_27.role true ↔ e.sameCase = true ∧
    e.identity check_118e54c98881_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118e54c98881_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118e54c98881_27.office check_118e54c98881_27.remit = .yes :=
  seen_iff check_118e54c98881_27 e
example : tests check_118e54c98881_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
