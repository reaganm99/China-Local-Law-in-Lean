import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第七条（节选）　常务委员会会议应当有常务委员会全体组成人员的过半数出席，始得举行。
机构身份与应办事项记录
-/
def check_f49b044c4245_7 : Rule :=
  ⟨"常务委员会会议", "有常务委员会全体组成人员的过半数出席，始得举行", .duty⟩
theorem rule_f49b044c4245_7 (e : Evidence) :
    review check_f49b044c4245_7 e = finding check_f49b044c4245_7.role true ↔ e.sameCase = true ∧
    e.identity check_f49b044c4245_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f49b044c4245_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f49b044c4245_7.office check_f49b044c4245_7.remit = .yes :=
  seen_iff check_f49b044c4245_7 e
example : tests check_f49b044c4245_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十一条（节选）　特定问题调查委员会应当于调查结束后向常务委员会提出报告。
机构身份与应办事项记录
-/
def check_f49b044c4245_41 : Rule :=
  ⟨"特定问题调查委员会", "于调查结束后向常务委员会提出报告", .duty⟩
theorem rule_f49b044c4245_41 (e : Evidence) :
    review check_f49b044c4245_41 e = finding check_f49b044c4245_41.role true ↔ e.sameCase = true ∧
    e.identity check_f49b044c4245_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f49b044c4245_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f49b044c4245_41.office check_f49b044c4245_41.remit = .yes :=
  seen_iff check_f49b044c4245_41 e
example : tests check_f49b044c4245_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第九条（节选）　冷水鱼产业主管部门应当建立健全定期或者随机抽查机制，制定冷水鱼质量安全监督抽查计划，开展冷水鱼质量安全监督抽查。
机构身份与应办事项记录
-/
def check_474fde3fc94e_9 : Rule :=
  ⟨"冷水鱼产业主管部门", "建立健全定期或者随机抽查机制，制定冷水鱼质量安全监督抽查计划，开展冷水鱼质量安全监督抽查", .duty⟩
theorem rule_474fde3fc94e_9 (e : Evidence) :
    review check_474fde3fc94e_9 e = finding check_474fde3fc94e_9.role true ↔ e.sameCase = true ∧
    e.identity check_474fde3fc94e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_474fde3fc94e_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_474fde3fc94e_9.office check_474fde3fc94e_9.remit = .yes :=
  seen_iff check_474fde3fc94e_9 e
example : tests check_474fde3fc94e_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第十五条（节选）　冷水鱼产业行业组织应当发挥服务、协调作用，加强行业自律，开展行业诚信建设，规范行业行为，依法为冷水鱼生产经营主体提供品质评价、技术成果评价、知识产权保护、品牌推介、职业培训等服务，维护其合法权益。
机构身份与应办事项记录
-/
def check_474fde3fc94e_15 : Rule :=
  ⟨"冷水鱼产业行业组织", "发挥服务、协调作用，加强行业自律，开展行业诚信建设，规范行业行为，依法为冷水鱼生产经营主体提供品质评价、技术成果评价、知识产权保护、品牌推介、职业培训等服务，维护其合法权益", .duty⟩
theorem rule_474fde3fc94e_15 (e : Evidence) :
    review check_474fde3fc94e_15 e = finding check_474fde3fc94e_15.role true ↔ e.sameCase = true ∧
    e.identity check_474fde3fc94e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_474fde3fc94e_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_474fde3fc94e_15.office check_474fde3fc94e_15.remit = .yes :=
  seen_iff check_474fde3fc94e_15 e
example : tests check_474fde3fc94e_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第九条（节选）　县（市）级以上人民政府生态环境主管部门和其他负有博河流域生态环境保护监督管理职责的部门应当建立网络举报平台，公布举报电话、通信地址，并及时处理举报事项。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_9 : Rule :=
  ⟨"县（市）级以上人民政府生态环境主管部门和其他负有博河流域生态环境保护监督管理职责的部门", "建立网络举报平台，公布举报电话、通信地址，并及时处理举报事项", .duty⟩
theorem rule_eb6ce32262eb_9 (e : Evidence) :
    review check_eb6ce32262eb_9 e = finding check_eb6ce32262eb_9.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_9.office check_eb6ce32262eb_9.remit = .yes :=
  seen_iff check_eb6ce32262eb_9 e
example : tests check_eb6ce32262eb_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十条（节选）　各级人民政府应当对在博河流域生态环境保护工作中做出显著成绩的单位和个人，给予表彰和奖励。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_10 : Rule :=
  ⟨"各级人民政府", "对在博河流域生态环境保护工作中做出显著成绩的单位和个人，给予表彰和奖励", .duty⟩
theorem rule_eb6ce32262eb_10 (e : Evidence) :
    review check_eb6ce32262eb_10 e = finding check_eb6ce32262eb_10.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_10.office check_eb6ce32262eb_10.remit = .yes :=
  seen_iff check_eb6ce32262eb_10 e
example : tests check_eb6ce32262eb_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十三条（节选）　县（市）人民政府应当对总体规划确定的分区设置保护标志、标牌和界桩。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_13 : Rule :=
  ⟨"县（市）人民政府", "对总体规划确定的分区设置保护标志、标牌和界桩", .duty⟩
theorem rule_eb6ce32262eb_13 (e : Evidence) :
    review check_eb6ce32262eb_13 e = finding check_eb6ce32262eb_13.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_13.office check_eb6ce32262eb_13.remit = .yes :=
  seen_iff check_eb6ce32262eb_13 e
example : tests check_eb6ce32262eb_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十六条（节选）　博河流域管理机构应当根据用水总量分配方案，制定年度水量分配方案和调度计划，实施水资源统一管理和监督，落实最严格的水资源管理制度，增加生态用水。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_16 : Rule :=
  ⟨"博河流域管理机构", "根据用水总量分配方案，制定年度水量分配方案和调度计划，实施水资源统一管理和监督，落实最严格的水资源管理制度，增加生态用水", .duty⟩
theorem rule_eb6ce32262eb_16 (e : Evidence) :
    review check_eb6ce32262eb_16 e = finding check_eb6ce32262eb_16.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_16.office check_eb6ce32262eb_16.remit = .yes :=
  seen_iff check_eb6ce32262eb_16 e
example : tests check_eb6ce32262eb_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十九条（节选）　县（市）级以上人民政府应当根据博河流域水资源保护、水功能区和跨界河流断面水质水量目标，组织实施水域岸线登记管理、河湖划界确权等工作。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_19 : Rule :=
  ⟨"县（市）级以上人民政府", "根据博河流域水资源保护、水功能区和跨界河流断面水质水量目标，组织实施水域岸线登记管理、河湖划界确权等工作", .duty⟩
theorem rule_eb6ce32262eb_19 (e : Evidence) :
    review check_eb6ce32262eb_19 e = finding check_eb6ce32262eb_19.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_19.office check_eb6ce32262eb_19.remit = .yes :=
  seen_iff check_eb6ce32262eb_19 e
example : tests check_eb6ce32262eb_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十三条（节选）　各级人民政府应当加快水权交易制度改革，开展水权确权登记，建立水权交易平台，培育水权交易市场，通过市场机制实现水资源使用权在县市间、博河流域上下游、行业间、用水户间的流转。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_23 : Rule :=
  ⟨"各级人民政府", "加快水权交易制度改革，开展水权确权登记，建立水权交易平台，培育水权交易市场，通过市场机制实现水资源使用权在县市间、博河流域上下游、行业间、用水户间的流转", .duty⟩
theorem rule_eb6ce32262eb_23 (e : Evidence) :
    review check_eb6ce32262eb_23 e = finding check_eb6ce32262eb_23.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_23.office check_eb6ce32262eb_23.remit = .yes :=
  seen_iff check_eb6ce32262eb_23 e
example : tests check_eb6ce32262eb_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十九条（节选）　各级人民政府应当明确封山育林、禁牧区域的四至范围、封育（禁牧）期限，设置界桩、标牌，并向社会公布。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_29 : Rule :=
  ⟨"各级人民政府", "明确封山育林、禁牧区域的四至范围、封育（禁牧）期限，设置界桩、标牌，并向社会公布", .duty⟩
theorem rule_eb6ce32262eb_29 (e : Evidence) :
    review check_eb6ce32262eb_29 e = finding check_eb6ce32262eb_29.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_29.office check_eb6ce32262eb_29.remit = .yes :=
  seen_iff check_eb6ce32262eb_29 e
example : tests check_eb6ce32262eb_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十三条（节选）　县（市）级以上人民政府农业农村主管部门应当加强博河流域内农业生态公共设施建设，鼓励和支持对农业生产废弃物实行无害化、减量化和资源化处理。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_33 : Rule :=
  ⟨"县（市）级以上人民政府农业农村主管部门", "加强博河流域内农业生态公共设施建设，鼓励和支持对农业生产废弃物实行无害化、减量化和资源化处理", .duty⟩
theorem rule_eb6ce32262eb_33 (e : Evidence) :
    review check_eb6ce32262eb_33 e = finding check_eb6ce32262eb_33.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_33.office check_eb6ce32262eb_33.remit = .yes :=
  seen_iff check_eb6ce32262eb_33 e
example : tests check_eb6ce32262eb_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十七条（节选）　县（市）级以上人民政府旅游主管部门应当根据博河流域旅游资源和环境保护要求，统一编制旅游规划，合理布局旅游景区（点）。
机构身份与应办事项记录
-/
def check_eb6ce32262eb_37 : Rule :=
  ⟨"县（市）级以上人民政府旅游主管部门", "根据博河流域旅游资源和环境保护要求，统一编制旅游规划，合理布局旅游景区（点）", .duty⟩
theorem rule_eb6ce32262eb_37 (e : Evidence) :
    review check_eb6ce32262eb_37 e = finding check_eb6ce32262eb_37.role true ↔ e.sameCase = true ∧
    e.identity check_eb6ce32262eb_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6ce32262eb_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6ce32262eb_37.office check_eb6ce32262eb_37.remit = .yes :=
  seen_iff check_eb6ce32262eb_37 e
example : tests check_eb6ce32262eb_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本辖区内康养旅游资源保护和利用、基础设施维护、安全监管、秩序维护、纠纷处理、文明旅游宣传和公民文明素质教育等工作。
机构身份与应办事项记录
-/
def check_326fc78b2464_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "配合有关部门做好本辖区内康养旅游资源保护和利用、基础设施维护、安全监管、秩序维护、纠纷处理、文明旅游宣传和公民文明素质教育等工作", .duty⟩
theorem rule_326fc78b2464_5 (e : Evidence) :
    review check_326fc78b2464_5 e = finding check_326fc78b2464_5.role true ↔ e.sameCase = true ∧
    e.identity check_326fc78b2464_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_326fc78b2464_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_326fc78b2464_5.office check_326fc78b2464_5.remit = .yes :=
  seen_iff check_326fc78b2464_5 e
example : tests check_326fc78b2464_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第七条（节选）　精河枸杞产业行业协会应当发挥服务、协调作用，加强行业自律，开展行业诚信建设，规范行业行为，依法为精河枸杞生产经营主体提供品质评价、技术成果评价、知识产权保护、品牌推介、职业培训等服务，维护其合法权益。
机构身份与应办事项记录
-/
def check_f9c3cbbd5bd4_7 : Rule :=
  ⟨"精河枸杞产业行业协会", "发挥服务、协调作用，加强行业自律，开展行业诚信建设，规范行业行为，依法为精河枸杞生产经营主体提供品质评价、技术成果评价、知识产权保护、品牌推介、职业培训等服务，维护其合法权益", .duty⟩
theorem rule_f9c3cbbd5bd4_7 (e : Evidence) :
    review check_f9c3cbbd5bd4_7 e = finding check_f9c3cbbd5bd4_7.role true ↔ e.sameCase = true ∧
    e.identity check_f9c3cbbd5bd4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9c3cbbd5bd4_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9c3cbbd5bd4_7.office check_f9c3cbbd5bd4_7.remit = .yes :=
  seen_iff check_f9c3cbbd5bd4_7 e
example : tests check_f9c3cbbd5bd4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十条（节选）　精河县人民政府应当完善相关政策，支持精河枸杞生产经营主体建设有机枸杞基地，推动实现全域有机种植。
机构身份与应办事项记录
-/
def check_f9c3cbbd5bd4_20 : Rule :=
  ⟨"精河县人民政府", "完善相关政策，支持精河枸杞生产经营主体建设有机枸杞基地，推动实现全域有机种植", .duty⟩
theorem rule_f9c3cbbd5bd4_20 (e : Evidence) :
    review check_f9c3cbbd5bd4_20 e = finding check_f9c3cbbd5bd4_20.role true ↔ e.sameCase = true ∧
    e.identity check_f9c3cbbd5bd4_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9c3cbbd5bd4_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9c3cbbd5bd4_20.office check_f9c3cbbd5bd4_20.remit = .yes :=
  seen_iff check_f9c3cbbd5bd4_20 e
example : tests check_f9c3cbbd5bd4_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十七条（节选）　赛里木湖管理机构应当会同州林业和草原行政部门，根据草原资源分布特点，划定禁牧区、休牧区、轮牧区、退化草原的恢复区，增加优良牧草种类，提高植株高度和植被覆盖率，适度种植具有观赏价值的优质牧草，并制定具体实施方案。
机构身份与应办事项记录
-/
def check_3f5eb158991d_17 : Rule :=
  ⟨"赛里木湖管理机构", "会同州林业和草原行政部门，根据草原资源分布特点，划定禁牧区、休牧区、轮牧区、退化草原的恢复区，增加优良牧草种类，提高植株高度和植被覆盖率，适度种植具有观赏价值的优质牧草，并制定具体实施方案", .duty⟩
theorem rule_3f5eb158991d_17 (e : Evidence) :
    review check_3f5eb158991d_17 e = finding check_3f5eb158991d_17.role true ↔ e.sameCase = true ∧
    e.identity check_3f5eb158991d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f5eb158991d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f5eb158991d_17.office check_3f5eb158991d_17.remit = .yes :=
  seen_iff check_3f5eb158991d_17 e
example : tests check_3f5eb158991d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十九条（节选）　赛里木湖管理机构应当会同州水利、生态环境等行政部门制定水环境生态保护专项规划，采取有效措施，对赛里木湖范围内的冰川、山溪、水源地等水系及湖体实行统一管理。
机构身份与应办事项记录
-/
def check_3f5eb158991d_19 : Rule :=
  ⟨"赛里木湖管理机构", "会同州水利、生态环境等行政部门制定水环境生态保护专项规划，采取有效措施，对赛里木湖范围内的冰川、山溪、水源地等水系及湖体实行统一管理", .duty⟩
theorem rule_3f5eb158991d_19 (e : Evidence) :
    review check_3f5eb158991d_19 e = finding check_3f5eb158991d_19.role true ↔ e.sameCase = true ∧
    e.identity check_3f5eb158991d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f5eb158991d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f5eb158991d_19.office check_3f5eb158991d_19.remit = .yes :=
  seen_iff check_3f5eb158991d_19 e
example : tests check_3f5eb158991d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十条（节选）　赛里木湖管理机构应当会同路政海事机构对进入赛里木湖从事游览观光、渔业生产、水上运动等活动的船舶，合理确定类型、数量，明确水上航行线路。
机构身份与应办事项记录
-/
def check_3f5eb158991d_20 : Rule :=
  ⟨"赛里木湖管理机构", "会同路政海事机构对进入赛里木湖从事游览观光、渔业生产、水上运动等活动的船舶，合理确定类型、数量，明确水上航行线路", .duty⟩
theorem rule_3f5eb158991d_20 (e : Evidence) :
    review check_3f5eb158991d_20 e = finding check_3f5eb158991d_20.role true ↔ e.sameCase = true ∧
    e.identity check_3f5eb158991d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f5eb158991d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f5eb158991d_20.office check_3f5eb158991d_20.remit = .yes :=
  seen_iff check_3f5eb158991d_20 e
example : tests check_3f5eb158991d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十二条（节选）　赛里木湖管理机构应当会同州文物保护部门对赛里木湖的历史文化遗产资源开展全面调查、评估、登记和认定等工作，根据文物保护级别划定保护范围和建设控制地带，并设立保护标志。
机构身份与应办事项记录
-/
def check_3f5eb158991d_22 : Rule :=
  ⟨"赛里木湖管理机构", "会同州文物保护部门对赛里木湖的历史文化遗产资源开展全面调查、评估、登记和认定等工作，根据文物保护级别划定保护范围和建设控制地带，并设立保护标志", .duty⟩
theorem rule_3f5eb158991d_22 (e : Evidence) :
    review check_3f5eb158991d_22 e = finding check_3f5eb158991d_22.role true ↔ e.sameCase = true ∧
    e.identity check_3f5eb158991d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f5eb158991d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f5eb158991d_22.office check_3f5eb158991d_22.remit = .yes :=
  seen_iff check_3f5eb158991d_22 e
example : tests check_3f5eb158991d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十五条（节选）　赛里木湖管理机构应当加强环境保护基础设施建设，完善废水、垃圾集中收集和处置等设施，防止污染环境。
机构身份与应办事项记录
-/
def check_3f5eb158991d_25 : Rule :=
  ⟨"赛里木湖管理机构", "加强环境保护基础设施建设，完善废水、垃圾集中收集和处置等设施，防止污染环境", .duty⟩
theorem rule_3f5eb158991d_25 (e : Evidence) :
    review check_3f5eb158991d_25 e = finding check_3f5eb158991d_25.role true ↔ e.sameCase = true ∧
    e.identity check_3f5eb158991d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f5eb158991d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f5eb158991d_25.office check_3f5eb158991d_25.remit = .yes :=
  seen_iff check_3f5eb158991d_25 e
example : tests check_3f5eb158991d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十一条（节选）　赛里木湖管理机构应当加强赛里木湖渔业资源的开发、保护和合理利用，以现行国家水环境质量三类水质为标准，天然饵料资源为基础，确定水产养殖业的规模，防止水域环境污染。
机构身份与应办事项记录
-/
def check_3f5eb158991d_31 : Rule :=
  ⟨"赛里木湖管理机构", "加强赛里木湖渔业资源的开发、保护和合理利用，以现行国家水环境质量三类水质为标准，天然饵料资源为基础，确定水产养殖业的规模，防止水域环境污染", .duty⟩
theorem rule_3f5eb158991d_31 (e : Evidence) :
    review check_3f5eb158991d_31 e = finding check_3f5eb158991d_31.role true ↔ e.sameCase = true ∧
    e.identity check_3f5eb158991d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f5eb158991d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f5eb158991d_31.office check_3f5eb158991d_31.remit = .yes :=
  seen_iff check_3f5eb158991d_31 e
example : tests check_3f5eb158991d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第八条（节选）　博乐市人民政府应当建立古城遗址保护专家咨询机制。
机构身份与应办事项记录
-/
def check_3c7bcf4807aa_8 : Rule :=
  ⟨"博乐市人民政府", "建立古城遗址保护专家咨询机制", .duty⟩
theorem rule_3c7bcf4807aa_8 (e : Evidence) :
    review check_3c7bcf4807aa_8 e = finding check_3c7bcf4807aa_8.role true ↔ e.sameCase = true ∧
    e.identity check_3c7bcf4807aa_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c7bcf4807aa_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c7bcf4807aa_8.office check_3c7bcf4807aa_8.remit = .yes :=
  seen_iff check_3c7bcf4807aa_8 e
example : tests check_3c7bcf4807aa_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第九条（节选）　古城遗址所在地村民委员会应当教育和引导村民遵守遗址保护规定，推动将古城遗址保护的相关内容纳入村规民约。
机构身份与应办事项记录
-/
def check_3c7bcf4807aa_9 : Rule :=
  ⟨"古城遗址所在地村民委员会", "教育和引导村民遵守遗址保护规定，推动将古城遗址保护的相关内容纳入村规民约", .duty⟩
theorem rule_3c7bcf4807aa_9 (e : Evidence) :
    review check_3c7bcf4807aa_9 e = finding check_3c7bcf4807aa_9.role true ↔ e.sameCase = true ∧
    e.identity check_3c7bcf4807aa_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c7bcf4807aa_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c7bcf4807aa_9.office check_3c7bcf4807aa_9.remit = .yes :=
  seen_iff check_3c7bcf4807aa_9 e
example : tests check_3c7bcf4807aa_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
