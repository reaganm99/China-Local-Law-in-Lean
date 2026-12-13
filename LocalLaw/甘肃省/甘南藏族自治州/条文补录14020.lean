import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十三条（节选）　业主委员会应当自选举产生之日起三十日内向物业管理区域所在地县（市）人民政府住房和城乡建设主管部门、街道办事处、乡镇人民政府备案。
机构身份与应办事项记录
-/
def check_594403bd1123_13 : Rule :=
  ⟨"业主委员会", "自选举产生之日起三十日内向物业管理区域所在地县（市）人民政府住房和城乡建设主管部门、街道办事处、乡镇人民政府备案", .duty⟩
theorem rule_594403bd1123_13 (e : Evidence) :
    review check_594403bd1123_13 e = finding check_594403bd1123_13.role true ↔ e.sameCase = true ∧
    e.identity check_594403bd1123_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_594403bd1123_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_594403bd1123_13.office check_594403bd1123_13.remit = .yes :=
  seen_iff check_594403bd1123_13 e
example : tests check_594403bd1123_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十五条（节选）　业主大会可以根据业主委员会委员工作情况，从公共收益中决定给予其适当补贴。
机构身份与可选事项记录
-/
def check_594403bd1123_15 : Rule :=
  ⟨"业主大会", "根据业主委员会委员工作情况，从公共收益中决定给予其适当补贴", .permission⟩
theorem rule_594403bd1123_15 (e : Evidence) :
    review check_594403bd1123_15 e = finding check_594403bd1123_15.role true ↔ e.sameCase = true ∧
    e.identity check_594403bd1123_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_594403bd1123_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_594403bd1123_15.office check_594403bd1123_15.remit = .yes :=
  seen_iff check_594403bd1123_15 e
example : tests check_594403bd1123_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十九条（节选）　电梯的日常维护保养单位应当开展日常电梯维护保养工作。
机构身份与应办事项记录
-/
def check_594403bd1123_29 : Rule :=
  ⟨"电梯的日常维护保养单位", "开展日常电梯维护保养工作", .duty⟩
theorem rule_594403bd1123_29 (e : Evidence) :
    review check_594403bd1123_29 e = finding check_594403bd1123_29.role true ↔ e.sameCase = true ∧
    e.identity check_594403bd1123_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_594403bd1123_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_594403bd1123_29.office check_594403bd1123_29.remit = .yes :=
  seen_iff check_594403bd1123_29 e
example : tests check_594403bd1123_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第四条（节选）　县（市）人民政府应当统筹城乡公共文化设施布局、服务提供、队伍建设、资金保障，均衡配置公共文化资源，优先促进农牧村公共文化发展。
机构身份与应办事项记录
-/
def check_0d34c929c5ad_4 : Rule :=
  ⟨"县（市）人民政府", "统筹城乡公共文化设施布局、服务提供、队伍建设、资金保障，均衡配置公共文化资源，优先促进农牧村公共文化发展", .duty⟩
theorem rule_0d34c929c5ad_4 (e : Evidence) :
    review check_0d34c929c5ad_4 e = finding check_0d34c929c5ad_4.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_4.office check_0d34c929c5ad_4.remit = .yes :=
  seen_iff check_0d34c929c5ad_4 e
example : tests check_0d34c929c5ad_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十六条（节选）　县（市）、乡（镇）人民政府、街道办事处负责基层综合性文化服务中心和其他公共文化设施的日常管理和维护。
机构身份与职责记录
-/
def check_0d34c929c5ad_16 : Rule :=
  ⟨"县（市）、乡（镇）人民政府、街道办事处", "基层综合性文化服务中心和其他公共文化设施的日常管理和维护", .responsible⟩
theorem rule_0d34c929c5ad_16 (e : Evidence) :
    review check_0d34c929c5ad_16 e = finding check_0d34c929c5ad_16.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_16.office check_0d34c929c5ad_16.remit = .yes :=
  seen_iff check_0d34c929c5ad_16 e
example : tests check_0d34c929c5ad_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十条（节选）　县（市）人民政府应当推进以县（市）文化馆、图书馆为总馆，乡镇（街道）综合文化站为分馆，村（社区）综合性文化服务中心为基层服务点的总分馆制建设，支持阅读空间、文化驿站等纳入总分馆制建设，促进农牧村、城市社区公共文化服务资源整合和互联互通。
机构身份与应办事项记录
-/
def check_0d34c929c5ad_20 : Rule :=
  ⟨"县（市）人民政府", "推进以县（市）文化馆、图书馆为总馆，乡镇（街道）综合文化站为分馆，村（社区）综合性文化服务中心为基层服务点的总分馆制建设，支持阅读空间、文化驿站等纳入总分馆制建设，促进农牧村、城市社区公共文化服务资源整合和互联互通", .duty⟩
theorem rule_0d34c929c5ad_20 (e : Evidence) :
    review check_0d34c929c5ad_20 e = finding check_0d34c929c5ad_20.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_20.office check_0d34c929c5ad_20.remit = .yes :=
  seen_iff check_0d34c929c5ad_20 e
example : tests check_0d34c929c5ad_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十三条（节选）　公共文化设施管理单位应当编制公共文化服务情况年度报告，并向社会公开。
机构身份与应办事项记录
-/
def check_0d34c929c5ad_23 : Rule :=
  ⟨"公共文化设施管理单位", "编制公共文化服务情况年度报告，并向社会公开", .duty⟩
theorem rule_0d34c929c5ad_23 (e : Evidence) :
    review check_0d34c929c5ad_23 e = finding check_0d34c929c5ad_23.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_23.office check_0d34c929c5ad_23.remit = .yes :=
  seen_iff check_0d34c929c5ad_23 e
example : tests check_0d34c929c5ad_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十四条（节选）　公益性文化单位应当通过宽带网络、移动互联网、广播电视网和卫星网络等技术手段，利用数字智能终端、移动终端等新型载体，提供线上线下相结合的公共文化服务，提升公共文化服务现代传播能力。
机构身份与应办事项记录
-/
def check_0d34c929c5ad_34 : Rule :=
  ⟨"公益性文化单位", "通过宽带网络、移动互联网、广播电视网和卫星网络等技术手段，利用数字智能终端、移动终端等新型载体，提供线上线下相结合的公共文化服务，提升公共文化服务现代传播能力", .duty⟩
theorem rule_0d34c929c5ad_34 (e : Evidence) :
    review check_0d34c929c5ad_34 e = finding check_0d34c929c5ad_34.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_34.office check_0d34c929c5ad_34.remit = .yes :=
  seen_iff check_0d34c929c5ad_34 e
example : tests check_0d34c929c5ad_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十八条（节选）　县（市）、乡（镇）人民政府应当在公共文化服务中，根据乡村实际倡导优良乡风民俗、提升文明素养。
机构身份与应办事项记录
-/
def check_0d34c929c5ad_38 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "在公共文化服务中，根据乡村实际倡导优良乡风民俗、提升文明素养", .duty⟩
theorem rule_0d34c929c5ad_38 (e : Evidence) :
    review check_0d34c929c5ad_38 e = finding check_0d34c929c5ad_38.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_38.office check_0d34c929c5ad_38.remit = .yes :=
  seen_iff check_0d34c929c5ad_38 e
example : tests check_0d34c929c5ad_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十九条（节选）　公共文化设施管理单位应当建立健全文化志愿服务机制，完善志愿者招募、培训、考核、激励等制度，公布文化志愿服务项目，并组织开展基层文化志愿服务活动。
机构身份与应办事项记录
-/
def check_0d34c929c5ad_39 : Rule :=
  ⟨"公共文化设施管理单位", "建立健全文化志愿服务机制，完善志愿者招募、培训、考核、激励等制度，公布文化志愿服务项目，并组织开展基层文化志愿服务活动", .duty⟩
theorem rule_0d34c929c5ad_39 (e : Evidence) :
    review check_0d34c929c5ad_39 e = finding check_0d34c929c5ad_39.role true ↔ e.sameCase = true ∧
    e.identity check_0d34c929c5ad_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d34c929c5ad_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d34c929c5ad_39.office check_0d34c929c5ad_39.remit = .yes :=
  seen_iff check_0d34c929c5ad_39 e
example : tests check_0d34c929c5ad_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第四条（节选）　合作市人民政府应当以国土空间总体规划为基础，组织有关部门编制面山区域绿化规划和年度实施计划，保障绿化用地和经费，按规定程序报请批准后实施。
机构身份与应办事项记录
-/
def check_7ff6ed31e8b0_4 : Rule :=
  ⟨"合作市人民政府", "以国土空间总体规划为基础，组织有关部门编制面山区域绿化规划和年度实施计划，保障绿化用地和经费，按规定程序报请批准后实施", .duty⟩
theorem rule_7ff6ed31e8b0_4 (e : Evidence) :
    review check_7ff6ed31e8b0_4 e = finding check_7ff6ed31e8b0_4.role true ↔ e.sameCase = true ∧
    e.identity check_7ff6ed31e8b0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7ff6ed31e8b0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7ff6ed31e8b0_4.office check_7ff6ed31e8b0_4.remit = .yes :=
  seen_iff check_7ff6ed31e8b0_4 e
example : tests check_7ff6ed31e8b0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十条（节选）　合作市人民政府应当加强城区面山绿化美化，优先选用乡土树种，采取林分改造，提升林质林相，将面山绿化纯林改造为混交林。
机构身份与应办事项记录
-/
def check_7ff6ed31e8b0_10 : Rule :=
  ⟨"合作市人民政府", "加强城区面山绿化美化，优先选用乡土树种，采取林分改造，提升林质林相，将面山绿化纯林改造为混交林", .duty⟩
theorem rule_7ff6ed31e8b0_10 (e : Evidence) :
    review check_7ff6ed31e8b0_10 e = finding check_7ff6ed31e8b0_10.role true ↔ e.sameCase = true ∧
    e.identity check_7ff6ed31e8b0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7ff6ed31e8b0_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7ff6ed31e8b0_10.office check_7ff6ed31e8b0_10.remit = .yes :=
  seen_iff check_7ff6ed31e8b0_10 e
example : tests check_7ff6ed31e8b0_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十三条（节选）　合作市人民政府应当加强面山区域内农牧村绿化工作，提高农牧村绿化水平。
机构身份与应办事项记录
-/
def check_7ff6ed31e8b0_13 : Rule :=
  ⟨"合作市人民政府", "加强面山区域内农牧村绿化工作，提高农牧村绿化水平", .duty⟩
theorem rule_7ff6ed31e8b0_13 (e : Evidence) :
    review check_7ff6ed31e8b0_13 e = finding check_7ff6ed31e8b0_13.role true ↔ e.sameCase = true ∧
    e.identity check_7ff6ed31e8b0_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7ff6ed31e8b0_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7ff6ed31e8b0_13.office check_7ff6ed31e8b0_13.remit = .yes :=
  seen_iff check_7ff6ed31e8b0_13 e
example : tests check_7ff6ed31e8b0_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十九条（节选）　建设单位可以购买用来置换补偿面山区域建设项目所占林地面积。
机构身份与可选事项记录
-/
def check_7ff6ed31e8b0_19 : Rule :=
  ⟨"建设单位", "购买用来置换补偿面山区域建设项目所占林地面积", .permission⟩
theorem rule_7ff6ed31e8b0_19 (e : Evidence) :
    review check_7ff6ed31e8b0_19 e = finding check_7ff6ed31e8b0_19.role true ↔ e.sameCase = true ∧
    e.identity check_7ff6ed31e8b0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7ff6ed31e8b0_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7ff6ed31e8b0_19.office check_7ff6ed31e8b0_19.remit = .yes :=
  seen_iff check_7ff6ed31e8b0_19 e
example : tests check_7ff6ed31e8b0_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十一条（节选）　合作市人民政府应当将面山区域未成林造林地划定为禁牧区，并向社会公布。
机构身份与应办事项记录
-/
def check_7ff6ed31e8b0_21 : Rule :=
  ⟨"合作市人民政府", "将面山区域未成林造林地划定为禁牧区，并向社会公布", .duty⟩
theorem rule_7ff6ed31e8b0_21 (e : Evidence) :
    review check_7ff6ed31e8b0_21 e = finding check_7ff6ed31e8b0_21.role true ↔ e.sameCase = true ∧
    e.identity check_7ff6ed31e8b0_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7ff6ed31e8b0_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7ff6ed31e8b0_21.office check_7ff6ed31e8b0_21.remit = .yes :=
  seen_iff check_7ff6ed31e8b0_21 e
example : tests check_7ff6ed31e8b0_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第七条（节选）　县（市）人民政府应当组织开展供热设施及地下管网普查，建立完善信息档案和数据库。
机构身份与应办事项记录
-/
def check_8b75c0677101_7 : Rule :=
  ⟨"县（市）人民政府", "组织开展供热设施及地下管网普查，建立完善信息档案和数据库", .duty⟩
theorem rule_8b75c0677101_7 (e : Evidence) :
    review check_8b75c0677101_7 e = finding check_8b75c0677101_7.role true ↔ e.sameCase = true ∧
    e.identity check_8b75c0677101_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b75c0677101_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b75c0677101_7.office check_8b75c0677101_7.remit = .yes :=
  seen_iff check_8b75c0677101_7 e
example : tests check_8b75c0677101_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十四条（节选）　供热单位应当积极推进智能化建设，建立服务信息系统，满足热用户查询、咨询、预约、投诉、交费等业务需求，提高服务水平。
机构身份与应办事项记录
-/
def check_8b75c0677101_14 : Rule :=
  ⟨"供热单位", "积极推进智能化建设，建立服务信息系统，满足热用户查询、咨询、预约、投诉、交费等业务需求，提高服务水平", .duty⟩
theorem rule_8b75c0677101_14 (e : Evidence) :
    review check_8b75c0677101_14 e = finding check_8b75c0677101_14.role true ↔ e.sameCase = true ∧
    e.identity check_8b75c0677101_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b75c0677101_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b75c0677101_14.office check_8b75c0677101_14.remit = .yes :=
  seen_iff check_8b75c0677101_14 e
example : tests check_8b75c0677101_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四条（节选）　洮河流域乡（镇）人民政府、街道办事处应当根据法律法规的规定，做好洮河流域生态保护和绿色发展相关工作。
机构身份与应办事项记录
-/
def check_276f5d20afaa_4 : Rule :=
  ⟨"洮河流域乡（镇）人民政府、街道办事处", "根据法律法规的规定，做好洮河流域生态保护和绿色发展相关工作", .duty⟩
theorem rule_276f5d20afaa_4 (e : Evidence) :
    review check_276f5d20afaa_4 e = finding check_276f5d20afaa_4.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_4.office check_276f5d20afaa_4.remit = .yes :=
  seen_iff check_276f5d20afaa_4 e
example : tests check_276f5d20afaa_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第六条（节选）　相关县（市）人民政府应当根据需要在规划编制、监督执法、纠纷调处等方面加强协作，协同推进洮河流域生态保护和绿色发展。
机构身份与应办事项记录
-/
def check_276f5d20afaa_6 : Rule :=
  ⟨"相关县（市）人民政府", "根据需要在规划编制、监督执法、纠纷调处等方面加强协作，协同推进洮河流域生态保护和绿色发展", .duty⟩
theorem rule_276f5d20afaa_6 (e : Evidence) :
    review check_276f5d20afaa_6 e = finding check_276f5d20afaa_6.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_6.office check_276f5d20afaa_6.remit = .yes :=
  seen_iff check_276f5d20afaa_6 e
example : tests check_276f5d20afaa_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十一条（节选）　矿产开发企业应当按照国家有关规定，足额计提矿山地质生态环境治理恢复基金，探索建立政府和企业共管账户。
机构身份与应办事项记录
-/
def check_276f5d20afaa_31 : Rule :=
  ⟨"矿产开发企业", "按照国家有关规定，足额计提矿山地质生态环境治理恢复基金，探索建立政府和企业共管账户", .duty⟩
theorem rule_276f5d20afaa_31 (e : Evidence) :
    review check_276f5d20afaa_31 e = finding check_276f5d20afaa_31.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_31.office check_276f5d20afaa_31.remit = .yes :=
  seen_iff check_276f5d20afaa_31 e
example : tests check_276f5d20afaa_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十二条（节选）　洮河流域内的交通设施建设单位应当按照生态环境影响评价要求采取保护措施，避免或者减少对生态环境的破坏。
机构身份与应办事项记录
-/
def check_276f5d20afaa_32 : Rule :=
  ⟨"洮河流域内的交通设施建设单位", "按照生态环境影响评价要求采取保护措施，避免或者减少对生态环境的破坏", .duty⟩
theorem rule_276f5d20afaa_32 (e : Evidence) :
    review check_276f5d20afaa_32 e = finding check_276f5d20afaa_32.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_32.office check_276f5d20afaa_32.remit = .yes :=
  seen_iff check_276f5d20afaa_32 e
example : tests check_276f5d20afaa_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十三条（节选）　洮河流域旅游景区（点）管理机构和餐饮、娱乐、宾馆等经营者应当采用节能、节水、节材等有利于保护生态环境的技术、设备和设施，优先选择清洁低碳能源。
机构身份与应办事项记录
-/
def check_276f5d20afaa_33 : Rule :=
  ⟨"洮河流域旅游景区（点）管理机构和餐饮、娱乐、宾馆等经营者", "采用节能、节水、节材等有利于保护生态环境的技术、设备和设施，优先选择清洁低碳能源", .duty⟩
theorem rule_276f5d20afaa_33 (e : Evidence) :
    review check_276f5d20afaa_33 e = finding check_276f5d20afaa_33.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_33.office check_276f5d20afaa_33.remit = .yes :=
  seen_iff check_276f5d20afaa_33 e
example : tests check_276f5d20afaa_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十二条（节选）　洮河流域内资源开发单位应当采用先进技术和工艺，提高资源综合利用率，减少污染物的排放。
机构身份与应办事项记录
-/
def check_276f5d20afaa_42 : Rule :=
  ⟨"洮河流域内资源开发单位", "采用先进技术和工艺，提高资源综合利用率，减少污染物的排放", .duty⟩
theorem rule_276f5d20afaa_42 (e : Evidence) :
    review check_276f5d20afaa_42 e = finding check_276f5d20afaa_42.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_42.office check_276f5d20afaa_42.remit = .yes :=
  seen_iff check_276f5d20afaa_42 e
example : tests check_276f5d20afaa_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十六条（节选）　洮河流域县（市）人民政府应当加强博拉河、大峪沟、冶木河等区域的生态环境污染整治。
机构身份与应办事项记录
-/
def check_276f5d20afaa_46 : Rule :=
  ⟨"洮河流域县（市）人民政府", "加强博拉河、大峪沟、冶木河等区域的生态环境污染整治", .duty⟩
theorem rule_276f5d20afaa_46 (e : Evidence) :
    review check_276f5d20afaa_46 e = finding check_276f5d20afaa_46.role true ↔ e.sameCase = true ∧
    e.identity check_276f5d20afaa_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_276f5d20afaa_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_276f5d20afaa_46.office check_276f5d20afaa_46.remit = .yes :=
  seen_iff check_276f5d20afaa_46 e
example : tests check_276f5d20afaa_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十条（节选）　县（市）人民政府应当加强信息化、智能化技术手段和队伍建设，提高草畜平衡监督管理能力及水平。
机构身份与应办事项记录
-/
def check_5d437548f3d9_10 : Rule :=
  ⟨"县（市）人民政府", "加强信息化、智能化技术手段和队伍建设，提高草畜平衡监督管理能力及水平", .duty⟩
theorem rule_5d437548f3d9_10 (e : Evidence) :
    review check_5d437548f3d9_10 e = finding check_5d437548f3d9_10.role true ↔ e.sameCase = true ∧
    e.identity check_5d437548f3d9_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d437548f3d9_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d437548f3d9_10.office check_5d437548f3d9_10.remit = .yes :=
  seen_iff check_5d437548f3d9_10 e
example : tests check_5d437548f3d9_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十三条（节选）　县（市）人民政府应当加强饲草饲料供给服务体系建设，支持相关企业开展饲草饲料的研发、种植、生产、加工、经销，满足饲草饲料需求。
机构身份与应办事项记录
-/
def check_5d437548f3d9_13 : Rule :=
  ⟨"县（市）人民政府", "加强饲草饲料供给服务体系建设，支持相关企业开展饲草饲料的研发、种植、生产、加工、经销，满足饲草饲料需求", .duty⟩
theorem rule_5d437548f3d9_13 (e : Evidence) :
    review check_5d437548f3d9_13 e = finding check_5d437548f3d9_13.role true ↔ e.sameCase = true ∧
    e.identity check_5d437548f3d9_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d437548f3d9_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d437548f3d9_13.office check_5d437548f3d9_13.remit = .yes :=
  seen_iff check_5d437548f3d9_13 e
example : tests check_5d437548f3d9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十六条（节选）　乡（镇）人民政府应当对草原流转情况进行监督检查，查处、纠正违反草原流转的行为。
机构身份与应办事项记录
-/
def check_5d437548f3d9_16 : Rule :=
  ⟨"乡（镇）人民政府", "对草原流转情况进行监督检查，查处、纠正违反草原流转的行为", .duty⟩
theorem rule_5d437548f3d9_16 (e : Evidence) :
    review check_5d437548f3d9_16 e = finding check_5d437548f3d9_16.role true ↔ e.sameCase = true ∧
    e.identity check_5d437548f3d9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d437548f3d9_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d437548f3d9_16.office check_5d437548f3d9_16.remit = .yes :=
  seen_iff check_5d437548f3d9_16 e
example : tests check_5d437548f3d9_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在县（市）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作。
机构身份与应办事项记录
-/
def check_730c99375a64_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "在县（市）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作", .duty⟩
theorem rule_730c99375a64_4 (e : Evidence) :
    review check_730c99375a64_4 e = finding check_730c99375a64_4.role true ↔ e.sameCase = true ∧
    e.identity check_730c99375a64_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_730c99375a64_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_730c99375a64_4.office check_730c99375a64_4.remit = .yes :=
  seen_iff check_730c99375a64_4 e
example : tests check_730c99375a64_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第六条（节选）　工会、共青团、妇联、文联、残联、科协等群团组织应当结合工作实际，做好黄河文化保护传承弘扬的相关工作。
机构身份与应办事项记录
-/
def check_730c99375a64_6 : Rule :=
  ⟨"工会、共青团、妇联、文联、残联、科协等群团组织", "结合工作实际，做好黄河文化保护传承弘扬的相关工作", .duty⟩
theorem rule_730c99375a64_6 (e : Evidence) :
    review check_730c99375a64_6 e = finding check_730c99375a64_6.role true ↔ e.sameCase = true ∧
    e.identity check_730c99375a64_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_730c99375a64_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_730c99375a64_6.office check_730c99375a64_6.remit = .yes :=
  seen_iff check_730c99375a64_6 e
example : tests check_730c99375a64_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
