import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第七条（节选）　乡镇人民政府、街道办事处负责辖区内农牧区人居环境治理的具体工作，指导和督促村民委员会和有关单位开展农牧区人居环境的治理工作。
机构身份与职责记录
-/
def check_03f029b654ac_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "辖区内农牧区人居环境治理的具体工作，指导和督促村民委员会和有关单位开展农牧区人居环境的治理工作", .responsible⟩
theorem rule_03f029b654ac_7 (e : Evidence) :
    review check_03f029b654ac_7 e = finding check_03f029b654ac_7.role true ↔ e.sameCase = true ∧
    e.identity check_03f029b654ac_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03f029b654ac_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03f029b654ac_7.office check_03f029b654ac_7.remit = .yes :=
  seen_iff check_03f029b654ac_7 e
example : tests check_03f029b654ac_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当指导村民委员会聘用专职或者兼职保洁员，建立健全保洁清运制度。
机构身份与应办事项记录
-/
def check_03f029b654ac_15 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "指导村民委员会聘用专职或者兼职保洁员，建立健全保洁清运制度", .duty⟩
theorem rule_03f029b654ac_15 (e : Evidence) :
    review check_03f029b654ac_15 e = finding check_03f029b654ac_15.role true ↔ e.sameCase = true ∧
    e.identity check_03f029b654ac_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03f029b654ac_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03f029b654ac_15.office check_03f029b654ac_15.remit = .yes :=
  seen_iff check_03f029b654ac_15 e
example : tests check_03f029b654ac_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十六条（节选）　冷湖天文观测环境基地内的天文观测机构应当支持冷湖天文观测基地的建设、发展和环境保护工作，协助自治州各级人民政府开展科研科普、宣传教育、文化旅游、参观考察等活动。
机构身份与应办事项记录
-/
def check_96408371ba92_16 : Rule :=
  ⟨"冷湖天文观测环境基地内的天文观测机构", "支持冷湖天文观测基地的建设、发展和环境保护工作，协助自治州各级人民政府开展科研科普、宣传教育、文化旅游、参观考察等活动", .duty⟩
theorem rule_96408371ba92_16 (e : Evidence) :
    review check_96408371ba92_16 e = finding check_96408371ba92_16.role true ↔ e.sameCase = true ∧
    e.identity check_96408371ba92_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_96408371ba92_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_96408371ba92_16.office check_96408371ba92_16.remit = .yes :=
  seen_iff check_96408371ba92_16 e
example : tests check_96408371ba92_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第七条（节选）　机关、团体、企事业单位和居（村）民委员会应当开展城镇管理法律法规宣传教育。
机构身份与应办事项记录
-/
def check_0a398d4df8c8_7 : Rule :=
  ⟨"机关、团体、企事业单位和居（村）民委员会", "开展城镇管理法律法规宣传教育", .duty⟩
theorem rule_0a398d4df8c8_7 (e : Evidence) :
    review check_0a398d4df8c8_7 e = finding check_0a398d4df8c8_7.role true ↔ e.sameCase = true ∧
    e.identity check_0a398d4df8c8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a398d4df8c8_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a398d4df8c8_7.office check_0a398d4df8c8_7.remit = .yes :=
  seen_iff check_0a398d4df8c8_7 e
example : tests check_0a398d4df8c8_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十八条（节选）　城镇管理主管部门应当建立违法行为举报制度，并向社会公布全州统一的举报电话及其他联系方式。
机构身份与应办事项记录
-/
def check_0a398d4df8c8_48 : Rule :=
  ⟨"城镇管理主管部门", "建立违法行为举报制度，并向社会公布全州统一的举报电话及其他联系方式", .duty⟩
theorem rule_0a398d4df8c8_48 (e : Evidence) :
    review check_0a398d4df8c8_48 e = finding check_0a398d4df8c8_48.role true ↔ e.sameCase = true ∧
    e.identity check_0a398d4df8c8_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a398d4df8c8_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a398d4df8c8_48.office check_0a398d4df8c8_48.remit = .yes :=
  seen_iff check_0a398d4df8c8_48 e
example : tests check_0a398d4df8c8_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十四条（节选）　城镇管理主管部门可以通过座谈会、听证会、专家咨询、网络征询、问卷调查等方式，鼓励与倡导公众参与城镇管理活动。
机构身份与可选事项记录
-/
def check_0a398d4df8c8_54 : Rule :=
  ⟨"城镇管理主管部门", "通过座谈会、听证会、专家咨询、网络征询、问卷调查等方式，鼓励与倡导公众参与城镇管理活动", .permission⟩
theorem rule_0a398d4df8c8_54 (e : Evidence) :
    review check_0a398d4df8c8_54 e = finding check_0a398d4df8c8_54.role true ↔ e.sameCase = true ∧
    e.identity check_0a398d4df8c8_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a398d4df8c8_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a398d4df8c8_54.office check_0a398d4df8c8_54.remit = .yes :=
  seen_iff check_0a398d4df8c8_54 e
example : tests check_0a398d4df8c8_54 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十五条（节选）　市、县人民政府、行委及城镇管理主管部门可以通过与社会资本合作等方式，推进城镇市政基础设施、市政公用事业、公共交通、便民服务设施等的市场化建设和运营。
机构身份与可选事项记录
-/
def check_0a398d4df8c8_55 : Rule :=
  ⟨"市、县人民政府、行委及城镇管理主管部门", "通过与社会资本合作等方式，推进城镇市政基础设施、市政公用事业、公共交通、便民服务设施等的市场化建设和运营", .permission⟩
theorem rule_0a398d4df8c8_55 (e : Evidence) :
    review check_0a398d4df8c8_55 e = finding check_0a398d4df8c8_55.role true ↔ e.sameCase = true ∧
    e.identity check_0a398d4df8c8_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a398d4df8c8_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a398d4df8c8_55.office check_0a398d4df8c8_55.remit = .yes :=
  seen_iff check_0a398d4df8c8_55 e
example : tests check_0a398d4df8c8_55 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第五条（节选）　县级以上人民政府应当加强对餐厨垃圾管理工作的领导，建立健全餐厨垃圾管理协调机制，并将相关工作所需经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_5 : Rule :=
  ⟨"县级以上人民政府", "加强对餐厨垃圾管理工作的领导，建立健全餐厨垃圾管理协调机制，并将相关工作所需经费纳入本级财政预算", .duty⟩
theorem rule_bbb4d94bbf9f_5 (e : Evidence) :
    review check_bbb4d94bbf9f_5 e = finding check_bbb4d94bbf9f_5.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_5.office check_bbb4d94bbf9f_5.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_5 e
example : tests check_bbb4d94bbf9f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第六条（节选）　县级以上人民政府餐厨垃圾管理主管部门应当会同有关部门编制餐厨垃圾治理专项规划，统筹安排餐厨垃圾收集、处置设施的布局、用地和规模，并广泛征求公众意见。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_6 : Rule :=
  ⟨"县级以上人民政府餐厨垃圾管理主管部门", "会同有关部门编制餐厨垃圾治理专项规划，统筹安排餐厨垃圾收集、处置设施的布局、用地和规模，并广泛征求公众意见", .duty⟩
theorem rule_bbb4d94bbf9f_6 (e : Evidence) :
    review check_bbb4d94bbf9f_6 e = finding check_bbb4d94bbf9f_6.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_6.office check_bbb4d94bbf9f_6.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_6 e
example : tests check_bbb4d94bbf9f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第九条（节选）　餐饮、环境卫生等行业协会应当发挥行业自律作用，将餐厨垃圾管理的要求纳入行业自律规范和行业管理内容。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_9 : Rule :=
  ⟨"餐饮、环境卫生等行业协会", "发挥行业自律作用，将餐厨垃圾管理的要求纳入行业自律规范和行业管理内容", .duty⟩
theorem rule_bbb4d94bbf9f_9 (e : Evidence) :
    review check_bbb4d94bbf9f_9 e = finding check_bbb4d94bbf9f_9.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_9.office check_bbb4d94bbf9f_9.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_9 e
example : tests check_bbb4d94bbf9f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十二条（节选）　县（市）人民政府、大柴旦行委餐厨垃圾管理主管部门应当通过公平竞争方式，选择具备相应资质条件的餐厨垃圾收集、运输、处置单位，依法颁发服务许可证并签订餐厨垃圾经营协议后向社会公布。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_12 : Rule :=
  ⟨"县（市）人民政府、大柴旦行委餐厨垃圾管理主管部门", "通过公平竞争方式，选择具备相应资质条件的餐厨垃圾收集、运输、处置单位，依法颁发服务许可证并签订餐厨垃圾经营协议后向社会公布", .duty⟩
theorem rule_bbb4d94bbf9f_12 (e : Evidence) :
    review check_bbb4d94bbf9f_12 e = finding check_bbb4d94bbf9f_12.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_12.office check_bbb4d94bbf9f_12.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_12 e
example : tests check_bbb4d94bbf9f_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十五条（节选）　餐厨垃圾收集、运输单位应当与餐厨垃圾产生者签订餐厨垃圾收集、运输服务协议，约定餐厨垃圾收集、运输的时间、频次、接收点、分类要求、违约责任等内容。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_15 : Rule :=
  ⟨"餐厨垃圾收集、运输单位", "与餐厨垃圾产生者签订餐厨垃圾收集、运输服务协议，约定餐厨垃圾收集、运输的时间、频次、接收点、分类要求、违约责任等内容", .duty⟩
theorem rule_bbb4d94bbf9f_15 (e : Evidence) :
    review check_bbb4d94bbf9f_15 e = finding check_bbb4d94bbf9f_15.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_15.office check_bbb4d94bbf9f_15.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_15 e
example : tests check_bbb4d94bbf9f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十九条（节选）　县级以上人民政府餐厨垃圾管理主管部门应当建立餐厨垃圾管理的投诉举报制度，公布投诉举报电话，及时处理并向投诉举报人反馈，依法保护投诉举报人信息。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_19 : Rule :=
  ⟨"县级以上人民政府餐厨垃圾管理主管部门", "建立餐厨垃圾管理的投诉举报制度，公布投诉举报电话，及时处理并向投诉举报人反馈，依法保护投诉举报人信息", .duty⟩
theorem rule_bbb4d94bbf9f_19 (e : Evidence) :
    review check_bbb4d94bbf9f_19 e = finding check_bbb4d94bbf9f_19.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_19.office check_bbb4d94bbf9f_19.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_19 e
example : tests check_bbb4d94bbf9f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十条（节选）　州人民政府住房和城乡建设部门应当建立健全自治州的餐厨垃圾监督管理信息平台，对本行政区域内餐厨垃圾收集、运输、处置等情况进行监督管理。
机构身份与应办事项记录
-/
def check_bbb4d94bbf9f_20 : Rule :=
  ⟨"州人民政府住房和城乡建设部门", "建立健全自治州的餐厨垃圾监督管理信息平台，对本行政区域内餐厨垃圾收集、运输、处置等情况进行监督管理", .duty⟩
theorem rule_bbb4d94bbf9f_20 (e : Evidence) :
    review check_bbb4d94bbf9f_20 e = finding check_bbb4d94bbf9f_20.role true ↔ e.sameCase = true ∧
    e.identity check_bbb4d94bbf9f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbb4d94bbf9f_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbb4d94bbf9f_20.office check_bbb4d94bbf9f_20.remit = .yes :=
  seen_iff check_bbb4d94bbf9f_20 e
example : tests check_bbb4d94bbf9f_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
