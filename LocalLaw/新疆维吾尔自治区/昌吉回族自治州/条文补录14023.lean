import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第四条（节选）　县（市）人民政府应当推进农业品牌化建设，获得认证的绿色食品、有机食品、良好农业规范认证产品等，占当地食用农产品生产总量或面积的比重不低于国家农产品质量安全县创建标准。
机构身份与应办事项记录
-/
def check_bc943311556c_4 : Rule :=
  ⟨"县（市）人民政府", "推进农业品牌化建设，获得认证的绿色食品、有机食品、良好农业规范认证产品等，占当地食用农产品生产总量或面积的比重不低于国家农产品质量安全县创建标准", .duty⟩
theorem rule_bc943311556c_4 (e : Evidence) :
    review check_bc943311556c_4 e = finding check_bc943311556c_4.role true ↔ e.sameCase = true ∧
    e.identity check_bc943311556c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc943311556c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc943311556c_4.office check_bc943311556c_4.remit = .yes :=
  seen_iff check_bc943311556c_4 e
example : tests check_bc943311556c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第五条（节选）　农业农村、林业和草原主管部门负责优质农产品生产的监督管理工作。
机构身份与职责记录
-/
def check_bc943311556c_5 : Rule :=
  ⟨"农业农村、林业和草原主管部门", "优质农产品生产的监督管理工作", .responsible⟩
theorem rule_bc943311556c_5 (e : Evidence) :
    review check_bc943311556c_5 e = finding check_bc943311556c_5.role true ↔ e.sameCase = true ∧
    e.identity check_bc943311556c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc943311556c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc943311556c_5.office check_bc943311556c_5.remit = .yes :=
  seen_iff check_bc943311556c_5 e
example : tests check_bc943311556c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第九条（节选）　县（市）人民政府应当划定不宜作为优质农产品生产的区域，并向社会公布。
机构身份与应办事项记录
-/
def check_bc943311556c_9 : Rule :=
  ⟨"县（市）人民政府", "划定不宜作为优质农产品生产的区域，并向社会公布", .duty⟩
theorem rule_bc943311556c_9 (e : Evidence) :
    review check_bc943311556c_9 e = finding check_bc943311556c_9.role true ↔ e.sameCase = true ∧
    e.identity check_bc943311556c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc943311556c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc943311556c_9.office check_bc943311556c_9.remit = .yes :=
  seen_iff check_bc943311556c_9 e
example : tests check_bc943311556c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十一条（节选）　乡（镇）人民政府应当按照优质农产品生产技术规程，协助县（市）农业农村、林业和草原主管部门建立区域优质农产品标准化生产示范区（园），实施标准化生产和全程质量控制。
机构身份与应办事项记录
-/
def check_bc943311556c_11 : Rule :=
  ⟨"乡（镇）人民政府", "按照优质农产品生产技术规程，协助县（市）农业农村、林业和草原主管部门建立区域优质农产品标准化生产示范区（园），实施标准化生产和全程质量控制", .duty⟩
theorem rule_bc943311556c_11 (e : Evidence) :
    review check_bc943311556c_11 e = finding check_bc943311556c_11.role true ↔ e.sameCase = true ∧
    e.identity check_bc943311556c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc943311556c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc943311556c_11.office check_bc943311556c_11.remit = .yes :=
  seen_iff check_bc943311556c_11 e
example : tests check_bc943311556c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本辖区内旅游资源保护和利用、基础设施维护、旅游安全监督、秩序维护、纠纷处理、文明旅游宣传和公民文明素质教育等工作。
机构身份与应办事项记录
-/
def check_a4761baa7bf7_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "配合有关部门做好本辖区内旅游资源保护和利用、基础设施维护、旅游安全监督、秩序维护、纠纷处理、文明旅游宣传和公民文明素质教育等工作", .duty⟩
theorem rule_a4761baa7bf7_6 (e : Evidence) :
    review check_a4761baa7bf7_6 e = finding check_a4761baa7bf7_6.role true ↔ e.sameCase = true ∧
    e.identity check_a4761baa7bf7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4761baa7bf7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4761baa7bf7_6.office check_a4761baa7bf7_6.remit = .yes :=
  seen_iff check_a4761baa7bf7_6 e
example : tests check_a4761baa7bf7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十六条（节选）　县（市）人民政府应当统筹旅游发展需求，增加绿地、公园、广场、旅游厕所等公共空间供给，建设生态绿道和主题公园，拓展休闲旅游空间。
机构身份与应办事项记录
-/
def check_a4761baa7bf7_16 : Rule :=
  ⟨"县（市）人民政府", "统筹旅游发展需求，增加绿地、公园、广场、旅游厕所等公共空间供给，建设生态绿道和主题公园，拓展休闲旅游空间", .duty⟩
theorem rule_a4761baa7bf7_16 (e : Evidence) :
    review check_a4761baa7bf7_16 e = finding check_a4761baa7bf7_16.role true ↔ e.sameCase = true ∧
    e.identity check_a4761baa7bf7_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4761baa7bf7_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4761baa7bf7_16.office check_a4761baa7bf7_16.remit = .yes :=
  seen_iff check_a4761baa7bf7_16 e
example : tests check_a4761baa7bf7_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十七条（节选）　县（市）人民政府、园区管理机构应当结合当地实际，利用县乡、乡村及旅游专用道路，开发特殊交通旅游产品，规划建设自驾游精品线路和房车营地，完善自驾旅游服务保障体系。
机构身份与应办事项记录
-/
def check_a4761baa7bf7_27 : Rule :=
  ⟨"县（市）人民政府、园区管理机构", "结合当地实际，利用县乡、乡村及旅游专用道路，开发特殊交通旅游产品，规划建设自驾游精品线路和房车营地，完善自驾旅游服务保障体系", .duty⟩
theorem rule_a4761baa7bf7_27 (e : Evidence) :
    review check_a4761baa7bf7_27 e = finding check_a4761baa7bf7_27.role true ↔ e.sameCase = true ∧
    e.identity check_a4761baa7bf7_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4761baa7bf7_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4761baa7bf7_27.office check_a4761baa7bf7_27.remit = .yes :=
  seen_iff check_a4761baa7bf7_27 e
example : tests check_a4761baa7bf7_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十四条（节选）　景区（点）旅游经营者应当加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准实行规范化、标准化服务。
机构身份与应办事项记录
-/
def check_a4761baa7bf7_34 : Rule :=
  ⟨"景区（点）旅游经营者", "加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准实行规范化、标准化服务", .duty⟩
theorem rule_a4761baa7bf7_34 (e : Evidence) :
    review check_a4761baa7bf7_34 e = finding check_a4761baa7bf7_34.role true ↔ e.sameCase = true ∧
    e.identity check_a4761baa7bf7_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4761baa7bf7_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4761baa7bf7_34.office check_a4761baa7bf7_34.remit = .yes :=
  seen_iff check_a4761baa7bf7_34 e
example : tests check_a4761baa7bf7_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十八条（节选）　县（市）人民政府应当在旅游项目建设、客源市场开发、品牌创建、转型升级、用地、用水、用电等方面，制定和完善促进全域旅游发展的优惠政策，激发全域旅游发展活力，推进全域旅游健康快速发展。
机构身份与应办事项记录
-/
def check_a4761baa7bf7_48 : Rule :=
  ⟨"县（市）人民政府", "在旅游项目建设、客源市场开发、品牌创建、转型升级、用地、用水、用电等方面，制定和完善促进全域旅游发展的优惠政策，激发全域旅游发展活力，推进全域旅游健康快速发展", .duty⟩
theorem rule_a4761baa7bf7_48 (e : Evidence) :
    review check_a4761baa7bf7_48 e = finding check_a4761baa7bf7_48.role true ↔ e.sameCase = true ∧
    e.identity check_a4761baa7bf7_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4761baa7bf7_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4761baa7bf7_48.office check_a4761baa7bf7_48.remit = .yes :=
  seen_iff check_a4761baa7bf7_48 e
example : tests check_a4761baa7bf7_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十条（节选）　县（市）人民政府文化和旅游、市场监管等部门应当加强对民宿、房车营地、葡萄酒庄、低空旅游、特种旅游、探险旅游等旅游经营活动的引导和规范管理，推广实施服务标准体系，制定、推广旅游讲解服务规范，促进品牌化发展。
机构身份与应办事项记录
-/
def check_a4761baa7bf7_50 : Rule :=
  ⟨"县（市）人民政府文化和旅游、市场监管等部门", "加强对民宿、房车营地、葡萄酒庄、低空旅游、特种旅游、探险旅游等旅游经营活动的引导和规范管理，推广实施服务标准体系，制定、推广旅游讲解服务规范，促进品牌化发展", .duty⟩
theorem rule_a4761baa7bf7_50 (e : Evidence) :
    review check_a4761baa7bf7_50 e = finding check_a4761baa7bf7_50.role true ↔ e.sameCase = true ∧
    e.identity check_a4761baa7bf7_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4761baa7bf7_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4761baa7bf7_50.office check_a4761baa7bf7_50.remit = .yes :=
  seen_iff check_a4761baa7bf7_50 e
example : tests check_a4761baa7bf7_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第五条（节选）　州、县（市）人民政府水行政主管部门负责本行政区域内地下水保护、管理工作。
机构身份与职责记录
-/
def check_775e4a0c3ed5_5 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "本行政区域内地下水保护、管理工作", .responsible⟩
theorem rule_775e4a0c3ed5_5 (e : Evidence) :
    review check_775e4a0c3ed5_5 e = finding check_775e4a0c3ed5_5.role true ↔ e.sameCase = true ∧
    e.identity check_775e4a0c3ed5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_775e4a0c3ed5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_775e4a0c3ed5_5.office check_775e4a0c3ed5_5.remit = .yes :=
  seen_iff check_775e4a0c3ed5_5 e
example : tests check_775e4a0c3ed5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第九条（节选）　州、县（市）人民政府及发展和改革、工业和信息化、财政、水行政、住房和城乡建设、生态环境、农业农村等部门应当加快推进产业结构调整和技术改造，加强城市污水处理工作，加大节水方面的投入，推广节水新技术、新工艺，发展节水型工业、农业和服务业，建设节水型社会。
机构身份与应办事项记录
-/
def check_775e4a0c3ed5_9 : Rule :=
  ⟨"州、县（市）人民政府及发展和改革、工业和信息化、财政、水行政、住房和城乡建设、生态环境、农业农村等部门", "加快推进产业结构调整和技术改造，加强城市污水处理工作，加大节水方面的投入，推广节水新技术、新工艺，发展节水型工业、农业和服务业，建设节水型社会", .duty⟩
theorem rule_775e4a0c3ed5_9 (e : Evidence) :
    review check_775e4a0c3ed5_9 e = finding check_775e4a0c3ed5_9.role true ↔ e.sameCase = true ∧
    e.identity check_775e4a0c3ed5_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_775e4a0c3ed5_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_775e4a0c3ed5_9.office check_775e4a0c3ed5_9.remit = .yes :=
  seen_iff check_775e4a0c3ed5_9 e
example : tests check_775e4a0c3ed5_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十条（节选）　州、县（市）人民政府应当支持农业灌溉优先使用地表水，推广利用滴灌、喷灌等高效节水灌溉、农艺节水等，控制和减少地下水取用量。
机构身份与应办事项记录
-/
def check_775e4a0c3ed5_10 : Rule :=
  ⟨"州、县（市）人民政府", "支持农业灌溉优先使用地表水，推广利用滴灌、喷灌等高效节水灌溉、农艺节水等，控制和减少地下水取用量", .duty⟩
theorem rule_775e4a0c3ed5_10 (e : Evidence) :
    review check_775e4a0c3ed5_10 e = finding check_775e4a0c3ed5_10.role true ↔ e.sameCase = true ∧
    e.identity check_775e4a0c3ed5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_775e4a0c3ed5_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_775e4a0c3ed5_10.office check_775e4a0c3ed5_10.remit = .yes :=
  seen_iff check_775e4a0c3ed5_10 e
example : tests check_775e4a0c3ed5_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十二条（节选）　县（市）人民政府应当根据年度用水总量控制方案和地下水水位控制目标，组织相关部门确定种植面积。
机构身份与应办事项记录
-/
def check_775e4a0c3ed5_12 : Rule :=
  ⟨"县（市）人民政府", "根据年度用水总量控制方案和地下水水位控制目标，组织相关部门确定种植面积", .duty⟩
theorem rule_775e4a0c3ed5_12 (e : Evidence) :
    review check_775e4a0c3ed5_12 e = finding check_775e4a0c3ed5_12.role true ↔ e.sameCase = true ∧
    e.identity check_775e4a0c3ed5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_775e4a0c3ed5_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_775e4a0c3ed5_12.office check_775e4a0c3ed5_12.remit = .yes :=
  seen_iff check_775e4a0c3ed5_12 e
example : tests check_775e4a0c3ed5_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十四条（节选）　县（市）人民政府水行政主管部门应当加强对直径在二十厘米以内的小口井的筛查和管理。
机构身份与应办事项记录
-/
def check_775e4a0c3ed5_14 : Rule :=
  ⟨"县（市）人民政府水行政主管部门", "加强对直径在二十厘米以内的小口井的筛查和管理", .duty⟩
theorem rule_775e4a0c3ed5_14 (e : Evidence) :
    review check_775e4a0c3ed5_14 e = finding check_775e4a0c3ed5_14.role true ↔ e.sameCase = true ∧
    e.identity check_775e4a0c3ed5_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_775e4a0c3ed5_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_775e4a0c3ed5_14.office check_775e4a0c3ed5_14.remit = .yes :=
  seen_iff check_775e4a0c3ed5_14 e
example : tests check_775e4a0c3ed5_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第四条（节选）　州、县（市）人民政府应当把城乡人居环境绿化工作纳入本级国民经济和社会发展规划，并制定年度绿化目标和工作计划，分级分部门实行绿化工作责任制。
机构身份与应办事项记录
-/
def check_858cca8d8c7f_4 : Rule :=
  ⟨"州、县（市）人民政府", "把城乡人居环境绿化工作纳入本级国民经济和社会发展规划，并制定年度绿化目标和工作计划，分级分部门实行绿化工作责任制", .duty⟩
theorem rule_858cca8d8c7f_4 (e : Evidence) :
    review check_858cca8d8c7f_4 e = finding check_858cca8d8c7f_4.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_4.office check_858cca8d8c7f_4.remit = .yes :=
  seen_iff check_858cca8d8c7f_4 e
example : tests check_858cca8d8c7f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责组织实施本辖区内的人居环境绿化工作。
机构身份与职责记录
-/
def check_858cca8d8c7f_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "组织实施本辖区内的人居环境绿化工作", .responsible⟩
theorem rule_858cca8d8c7f_5 (e : Evidence) :
    review check_858cca8d8c7f_5 e = finding check_858cca8d8c7f_5.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_5.office check_858cca8d8c7f_5.remit = .yes :=
  seen_iff check_858cca8d8c7f_5 e
example : tests check_858cca8d8c7f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第六条（节选）　各级人民政府应当加强植树月植树造林的组织实施、综合协调、宣传发动、督促检查。
机构身份与应办事项记录
-/
def check_858cca8d8c7f_6 : Rule :=
  ⟨"各级人民政府", "加强植树月植树造林的组织实施、综合协调、宣传发动、督促检查", .duty⟩
theorem rule_858cca8d8c7f_6 (e : Evidence) :
    review check_858cca8d8c7f_6 e = finding check_858cca8d8c7f_6.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_6.office check_858cca8d8c7f_6.remit = .yes :=
  seen_iff check_858cca8d8c7f_6 e
example : tests check_858cca8d8c7f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第七条（节选）　城市绿化、林业和草原主管部门应当公布举报电话、投诉网站等，接受举报、投诉，并及时进行处理。
机构身份与应办事项记录
-/
def check_858cca8d8c7f_7 : Rule :=
  ⟨"城市绿化、林业和草原主管部门", "公布举报电话、投诉网站等，接受举报、投诉，并及时进行处理", .duty⟩
theorem rule_858cca8d8c7f_7 (e : Evidence) :
    review check_858cca8d8c7f_7 e = finding check_858cca8d8c7f_7.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_7.office check_858cca8d8c7f_7.remit = .yes :=
  seen_iff check_858cca8d8c7f_7 e
example : tests check_858cca8d8c7f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十六条（节选）　县（市）人民政府可以提供苗木支持，并给予城市绿化用水优惠。
机构身份与可选事项记录
-/
def check_858cca8d8c7f_16 : Rule :=
  ⟨"县（市）人民政府", "提供苗木支持，并给予城市绿化用水优惠", .permission⟩
theorem rule_858cca8d8c7f_16 (e : Evidence) :
    review check_858cca8d8c7f_16 e = finding check_858cca8d8c7f_16.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_16.office check_858cca8d8c7f_16.remit = .yes :=
  seen_iff check_858cca8d8c7f_16 e
example : tests check_858cca8d8c7f_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十八条（节选）　有条件的村民委员会应当对村庄居民点周围的闲置土地进行绿化，鼓励发展绿色产业，实现以林养林。
机构身份与应办事项记录
-/
def check_858cca8d8c7f_18 : Rule :=
  ⟨"有条件的村民委员会", "对村庄居民点周围的闲置土地进行绿化，鼓励发展绿色产业，实现以林养林", .duty⟩
theorem rule_858cca8d8c7f_18 (e : Evidence) :
    review check_858cca8d8c7f_18 e = finding check_858cca8d8c7f_18.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_18.office check_858cca8d8c7f_18.remit = .yes :=
  seen_iff check_858cca8d8c7f_18 e
example : tests check_858cca8d8c7f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四条（节选）　州住房和城乡建设主管部门负责全州城乡容貌和环境卫生治理的组织、协调、监督工作。
机构身份与职责记录
-/
def check_9c2b5acbd204_4 : Rule :=
  ⟨"州住房和城乡建设主管部门", "全州城乡容貌和环境卫生治理的组织、协调、监督工作", .responsible⟩
theorem rule_9c2b5acbd204_4 (e : Evidence) :
    review check_9c2b5acbd204_4 e = finding check_9c2b5acbd204_4.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_4.office check_9c2b5acbd204_4.remit = .yes :=
  seen_iff check_9c2b5acbd204_4 e
example : tests check_9c2b5acbd204_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第五条（节选）　州、县（市）人民政府应当将城乡容貌和环境卫生事业纳入国民经济和社会发展规划，建立城乡容貌和环境卫生治理多元化投入机制，鼓励社会投资参与城乡容貌和环境卫生治理活动。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_5 : Rule :=
  ⟨"州、县（市）人民政府", "将城乡容貌和环境卫生事业纳入国民经济和社会发展规划，建立城乡容貌和环境卫生治理多元化投入机制，鼓励社会投资参与城乡容貌和环境卫生治理活动", .duty⟩
theorem rule_9c2b5acbd204_5 (e : Evidence) :
    review check_9c2b5acbd204_5 e = finding check_9c2b5acbd204_5.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_5.office check_9c2b5acbd204_5.remit = .yes :=
  seen_iff check_9c2b5acbd204_5 e
example : tests check_9c2b5acbd204_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十三条（节选）　县（市）人民政府城乡容貌和环境卫生主管部门应当合理规划、建设公共厕所，设置明显标识，保持卫生清洁。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_13 : Rule :=
  ⟨"县（市）人民政府城乡容貌和环境卫生主管部门", "合理规划、建设公共厕所，设置明显标识，保持卫生清洁", .duty⟩
theorem rule_9c2b5acbd204_13 (e : Evidence) :
    review check_9c2b5acbd204_13 e = finding check_9c2b5acbd204_13.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_13.office check_9c2b5acbd204_13.remit = .yes :=
  seen_iff check_9c2b5acbd204_13 e
example : tests check_9c2b5acbd204_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十五条（节选）　县（市）人民政府应当合理规划布局集贸市场，划定位置相对固定、经营相对集中的便民摊点经营区域，完善配套设施，引导经营者进入划定的区域从事经营活动。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_15 : Rule :=
  ⟨"县（市）人民政府", "合理规划布局集贸市场，划定位置相对固定、经营相对集中的便民摊点经营区域，完善配套设施，引导经营者进入划定的区域从事经营活动", .duty⟩
theorem rule_9c2b5acbd204_15 (e : Evidence) :
    review check_9c2b5acbd204_15 e = finding check_9c2b5acbd204_15.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_15.office check_9c2b5acbd204_15.remit = .yes :=
  seen_iff check_9c2b5acbd204_15 e
example : tests check_9c2b5acbd204_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十条（节选）　县（市）人民政府应当统筹规划、合理布局再生资源市场和废旧物品回收网点。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_20 : Rule :=
  ⟨"县（市）人民政府", "统筹规划、合理布局再生资源市场和废旧物品回收网点", .duty⟩
theorem rule_9c2b5acbd204_20 (e : Evidence) :
    review check_9c2b5acbd204_20 e = finding check_9c2b5acbd204_20.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_20.office check_9c2b5acbd204_20.remit = .yes :=
  seen_iff check_9c2b5acbd204_20 e
example : tests check_9c2b5acbd204_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十一条（节选）　县（市）人民政府应当完善生活垃圾分类投放、收集、运输、资源化利用和终端处置体系建设。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_21 : Rule :=
  ⟨"县（市）人民政府", "完善生活垃圾分类投放、收集、运输、资源化利用和终端处置体系建设", .duty⟩
theorem rule_9c2b5acbd204_21 (e : Evidence) :
    review check_9c2b5acbd204_21 e = finding check_9c2b5acbd204_21.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_21.office check_9c2b5acbd204_21.remit = .yes :=
  seen_iff check_9c2b5acbd204_21 e
example : tests check_9c2b5acbd204_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处应当建立乡村容貌和环境卫生治理工作责任制，并指导村（居）民委员会依法将治理工作纳入村规民约或者居民公约。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_25 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "建立乡村容貌和环境卫生治理工作责任制，并指导村（居）民委员会依法将治理工作纳入村规民约或者居民公约", .duty⟩
theorem rule_9c2b5acbd204_25 (e : Evidence) :
    review check_9c2b5acbd204_25 e = finding check_9c2b5acbd204_25.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_25.office check_9c2b5acbd204_25.remit = .yes :=
  seen_iff check_9c2b5acbd204_25 e
example : tests check_9c2b5acbd204_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十二条（节选）　乡（镇）人民政府应当在乡镇集镇区，县、乡、村道路两侧经营场所周边划定停车区域，鼓励有条件的村庄建立停车场、农机大院，保持机动车、农用车、农业机械、非机动车有序停放。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_32 : Rule :=
  ⟨"乡（镇）人民政府", "在乡镇集镇区，县、乡、村道路两侧经营场所周边划定停车区域，鼓励有条件的村庄建立停车场、农机大院，保持机动车、农用车、农业机械、非机动车有序停放", .duty⟩
theorem rule_9c2b5acbd204_32 (e : Evidence) :
    review check_9c2b5acbd204_32 e = finding check_9c2b5acbd204_32.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_32.office check_9c2b5acbd204_32.remit = .yes :=
  seen_iff check_9c2b5acbd204_32 e
example : tests check_9c2b5acbd204_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十六条（节选）　县（市）人民政府城乡容貌和环境卫生主管部门应当综合运用物联网、大数据等现代信息技术，建立健全网格化管理机制和常态化巡查机制，及时发现和查处违法行为。
机构身份与应办事项记录
-/
def check_9c2b5acbd204_36 : Rule :=
  ⟨"县（市）人民政府城乡容貌和环境卫生主管部门", "综合运用物联网、大数据等现代信息技术，建立健全网格化管理机制和常态化巡查机制，及时发现和查处违法行为", .duty⟩
theorem rule_9c2b5acbd204_36 (e : Evidence) :
    review check_9c2b5acbd204_36 e = finding check_9c2b5acbd204_36.role true ↔ e.sameCase = true ∧
    e.identity check_9c2b5acbd204_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c2b5acbd204_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c2b5acbd204_36.office check_9c2b5acbd204_36.remit = .yes :=
  seen_iff check_9c2b5acbd204_36 e
example : tests check_9c2b5acbd204_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第五条（节选）　州、县（市）人民政府应当加强对居家养老服务工作的领导，将居家养老服务工作纳入国民经济和社会发展规划，建立统筹协调机制，完善与社会经济发展相适应的财政保障和扶持政策，培育社区养老服务机构，推进互助性养老服务，促进医养结合，推动居家养老服务产业化发展。
机构身份与应办事项记录
-/
def check_9e806c429d3f_5 : Rule :=
  ⟨"州、县（市）人民政府", "加强对居家养老服务工作的领导，将居家养老服务工作纳入国民经济和社会发展规划，建立统筹协调机制，完善与社会经济发展相适应的财政保障和扶持政策，培育社区养老服务机构，推进互助性养老服务，促进医养结合，推动居家养老服务产业化发展", .duty⟩
theorem rule_9e806c429d3f_5 (e : Evidence) :
    review check_9e806c429d3f_5 e = finding check_9e806c429d3f_5.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_5.office check_9e806c429d3f_5.remit = .yes :=
  seen_iff check_9e806c429d3f_5 e
example : tests check_9e806c429d3f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十一条（节选）　县（市）民政部门应当会同自然资源、住房和城乡建设等部门按照城乡一体、就近便利、相对集中、医养康养结合的原则，组织编制养老服务设施专项规划，报本级人民政府批准后实施。
机构身份与应办事项记录
-/
def check_9e806c429d3f_11 : Rule :=
  ⟨"县（市）民政部门", "会同自然资源、住房和城乡建设等部门按照城乡一体、就近便利、相对集中、医养康养结合的原则，组织编制养老服务设施专项规划，报本级人民政府批准后实施", .duty⟩
theorem rule_9e806c429d3f_11 (e : Evidence) :
    review check_9e806c429d3f_11 e = finding check_9e806c429d3f_11.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_11.office check_9e806c429d3f_11.remit = .yes :=
  seen_iff check_9e806c429d3f_11 e
example : tests check_9e806c429d3f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十三条（节选）　县（市）人民政府应当统筹利用公有住房、社区综合服务设施等存量房屋资源，通过补建、购置、置换、租赁、改造等方式，配齐城市既有居住区养老服务设施。
机构身份与应办事项记录
-/
def check_9e806c429d3f_13 : Rule :=
  ⟨"县（市）人民政府", "统筹利用公有住房、社区综合服务设施等存量房屋资源，通过补建、购置、置换、租赁、改造等方式，配齐城市既有居住区养老服务设施", .duty⟩
theorem rule_9e806c429d3f_13 (e : Evidence) :
    review check_9e806c429d3f_13 e = finding check_9e806c429d3f_13.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_13.office check_9e806c429d3f_13.remit = .yes :=
  seen_iff check_9e806c429d3f_13 e
example : tests check_9e806c429d3f_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十四条（节选）　县（市）民政部门应当对社区养老服务设施统一登记造册，实施编号管理。
机构身份与应办事项记录
-/
def check_9e806c429d3f_14 : Rule :=
  ⟨"县（市）民政部门", "对社区养老服务设施统一登记造册，实施编号管理", .duty⟩
theorem rule_9e806c429d3f_14 (e : Evidence) :
    review check_9e806c429d3f_14 e = finding check_9e806c429d3f_14.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_14.office check_9e806c429d3f_14.remit = .yes :=
  seen_iff check_9e806c429d3f_14 e
example : tests check_9e806c429d3f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十六条（节选）　州、县（市）人民政府应当建立健全居家养老服务政府购买制度。
机构身份与应办事项记录
-/
def check_9e806c429d3f_16 : Rule :=
  ⟨"州、县（市）人民政府", "建立健全居家养老服务政府购买制度", .duty⟩
theorem rule_9e806c429d3f_16 (e : Evidence) :
    review check_9e806c429d3f_16 e = finding check_9e806c429d3f_16.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_16.office check_9e806c429d3f_16.remit = .yes :=
  seen_iff check_9e806c429d3f_16 e
example : tests check_9e806c429d3f_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当合理设置老年人助餐场所，建立就近便利、惠民利民的助餐服务网络。
机构身份与应办事项记录
-/
def check_9e806c429d3f_18 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "合理设置老年人助餐场所，建立就近便利、惠民利民的助餐服务网络", .duty⟩
theorem rule_9e806c429d3f_18 (e : Evidence) :
    review check_9e806c429d3f_18 e = finding check_9e806c429d3f_18.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_18.office check_9e806c429d3f_18.remit = .yes :=
  seen_iff check_9e806c429d3f_18 e
example : tests check_9e806c429d3f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十条（节选）　州、县（市）人民政府应当推动人工智能、物联网等信息技术在养老服务方面的应用。
机构身份与应办事项记录
-/
def check_9e806c429d3f_20 : Rule :=
  ⟨"州、县（市）人民政府", "推动人工智能、物联网等信息技术在养老服务方面的应用", .duty⟩
theorem rule_9e806c429d3f_20 (e : Evidence) :
    review check_9e806c429d3f_20 e = finding check_9e806c429d3f_20.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_20.office check_9e806c429d3f_20.remit = .yes :=
  seen_iff check_9e806c429d3f_20 e
example : tests check_9e806c429d3f_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十一条（节选）　州、县（市）人民政府应当统筹推进公共场所适老化改造与无障碍环境建设。
机构身份与应办事项记录
-/
def check_9e806c429d3f_21 : Rule :=
  ⟨"州、县（市）人民政府", "统筹推进公共场所适老化改造与无障碍环境建设", .duty⟩
theorem rule_9e806c429d3f_21 (e : Evidence) :
    review check_9e806c429d3f_21 e = finding check_9e806c429d3f_21.role true ↔ e.sameCase = true ∧
    e.identity check_9e806c429d3f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e806c429d3f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e806c429d3f_21.office check_9e806c429d3f_21.remit = .yes :=
  seen_iff check_9e806c429d3f_21 e
example : tests check_9e806c429d3f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第三条（节选）　州、县（市）人民政府应当加强对居民燃气安全的管理，实行政府领导、部门监管、企业负责、基层协助、居民自律、社会监督的燃气安全管理协调机制，研究解决居民燃气管理和使用中的重大问题。
机构身份与应办事项记录
-/
def check_2604c7f7ecb3_3 : Rule :=
  ⟨"州、县（市）人民政府", "加强对居民燃气安全的管理，实行政府领导、部门监管、企业负责、基层协助、居民自律、社会监督的燃气安全管理协调机制，研究解决居民燃气管理和使用中的重大问题", .duty⟩
theorem rule_2604c7f7ecb3_3 (e : Evidence) :
    review check_2604c7f7ecb3_3 e = finding check_2604c7f7ecb3_3.role true ↔ e.sameCase = true ∧
    e.identity check_2604c7f7ecb3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2604c7f7ecb3_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2604c7f7ecb3_3.office check_2604c7f7ecb3_3.remit = .yes :=
  seen_iff check_2604c7f7ecb3_3 e
example : tests check_2604c7f7ecb3_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第五条（节选）　中小学校应当组织开展燃气安全常识教育。
机构身份与应办事项记录
-/
def check_2604c7f7ecb3_5 : Rule :=
  ⟨"中小学校", "组织开展燃气安全常识教育", .duty⟩
theorem rule_2604c7f7ecb3_5 (e : Evidence) :
    review check_2604c7f7ecb3_5 e = finding check_2604c7f7ecb3_5.role true ↔ e.sameCase = true ∧
    e.identity check_2604c7f7ecb3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2604c7f7ecb3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2604c7f7ecb3_5.office check_2604c7f7ecb3_5.remit = .yes :=
  seen_iff check_2604c7f7ecb3_5 e
example : tests check_2604c7f7ecb3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第六条（节选）　州、县（市）人民政府燃气管理部门应当会同有关部门建立智慧燃气安全管理系统，提升燃气管理信息化水平。
机构身份与应办事项记录
-/
def check_2604c7f7ecb3_6 : Rule :=
  ⟨"州、县（市）人民政府燃气管理部门", "会同有关部门建立智慧燃气安全管理系统，提升燃气管理信息化水平", .duty⟩
theorem rule_2604c7f7ecb3_6 (e : Evidence) :
    review check_2604c7f7ecb3_6 e = finding check_2604c7f7ecb3_6.role true ↔ e.sameCase = true ∧
    e.identity check_2604c7f7ecb3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2604c7f7ecb3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2604c7f7ecb3_6.office check_2604c7f7ecb3_6.remit = .yes :=
  seen_iff check_2604c7f7ecb3_6 e
example : tests check_2604c7f7ecb3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十条（节选）　燃气经营企业应当配置燃气安全入户检查人员或者委托有资质的专业技术机构，开展燃气安全入户检查。
机构身份与应办事项记录
-/
def check_2604c7f7ecb3_10 : Rule :=
  ⟨"燃气经营企业", "配置燃气安全入户检查人员或者委托有资质的专业技术机构，开展燃气安全入户检查", .duty⟩
theorem rule_2604c7f7ecb3_10 (e : Evidence) :
    review check_2604c7f7ecb3_10 e = finding check_2604c7f7ecb3_10.role true ↔ e.sameCase = true ∧
    e.identity check_2604c7f7ecb3_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2604c7f7ecb3_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2604c7f7ecb3_10.office check_2604c7f7ecb3_10.remit = .yes :=
  seen_iff check_2604c7f7ecb3_10 e
example : tests check_2604c7f7ecb3_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当组织开展平安文化建设，推进国家安全教育、法治教育和公民道德建设，提高公民的平安文化素养。
机构身份与应办事项记录
-/
def check_81200a7c2e1b_6 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织", "组织开展平安文化建设，推进国家安全教育、法治教育和公民道德建设，提高公民的平安文化素养", .duty⟩
theorem rule_81200a7c2e1b_6 (e : Evidence) :
    review check_81200a7c2e1b_6 e = finding check_81200a7c2e1b_6.role true ↔ e.sameCase = true ∧
    e.identity check_81200a7c2e1b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81200a7c2e1b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81200a7c2e1b_6.office check_81200a7c2e1b_6.remit = .yes :=
  seen_iff check_81200a7c2e1b_6 e
example : tests check_81200a7c2e1b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第七条（节选）　州、县（市）人民政府应当加强与周边州（市、地）、县（市）、新疆生产建设兵团第六师、第八师、第十二师及其团场的平安建设区域协作，建立定期会商、即时互通、联治联创、联防联控、部门互动等制度，共同推进平安建设，维护和保障区域社会稳定，提高区域治理发展水平。
机构身份与应办事项记录
-/
def check_81200a7c2e1b_7 : Rule :=
  ⟨"州、县（市）人民政府", "加强与周边州（市、地）、县（市）、新疆生产建设兵团第六师、第八师、第十二师及其团场的平安建设区域协作，建立定期会商、即时互通、联治联创、联防联控、部门互动等制度，共同推进平安建设，维护和保障区域社会稳定，提高区域治理发展水平", .duty⟩
theorem rule_81200a7c2e1b_7 (e : Evidence) :
    review check_81200a7c2e1b_7 e = finding check_81200a7c2e1b_7.role true ↔ e.sameCase = true ∧
    e.identity check_81200a7c2e1b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81200a7c2e1b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81200a7c2e1b_7.office check_81200a7c2e1b_7.remit = .yes :=
  seen_iff check_81200a7c2e1b_7 e
example : tests check_81200a7c2e1b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十七条（节选）　县（市）人民政府应当加强乡（镇）、街道、村（居）民委员会人民调解委员会建设，培育和发展专职人民调解员队伍。
机构身份与应办事项记录
-/
def check_81200a7c2e1b_17 : Rule :=
  ⟨"县（市）人民政府", "加强乡（镇）、街道、村（居）民委员会人民调解委员会建设，培育和发展专职人民调解员队伍", .duty⟩
theorem rule_81200a7c2e1b_17 (e : Evidence) :
    review check_81200a7c2e1b_17 e = finding check_81200a7c2e1b_17.role true ↔ e.sameCase = true ∧
    e.identity check_81200a7c2e1b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81200a7c2e1b_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81200a7c2e1b_17.office check_81200a7c2e1b_17.remit = .yes :=
  seen_iff check_81200a7c2e1b_17 e
example : tests check_81200a7c2e1b_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十九条（节选）　州、县（市）、乡（镇）人民政府、街道办事处及相关部门应当支持群防群治队伍建设，结合本地实际对群防群治组织进行业务指导、培训，并予以相应经费保障，推进群防群治力量与专业力量互相补充。
机构身份与应办事项记录
-/
def check_81200a7c2e1b_19 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府、街道办事处及相关部门", "支持群防群治队伍建设，结合本地实际对群防群治组织进行业务指导、培训，并予以相应经费保障，推进群防群治力量与专业力量互相补充", .duty⟩
theorem rule_81200a7c2e1b_19 (e : Evidence) :
    review check_81200a7c2e1b_19 e = finding check_81200a7c2e1b_19.role true ↔ e.sameCase = true ∧
    e.identity check_81200a7c2e1b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81200a7c2e1b_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81200a7c2e1b_19.office check_81200a7c2e1b_19.remit = .yes :=
  seen_iff check_81200a7c2e1b_19 e
example : tests check_81200a7c2e1b_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二十条（节选）　村（居）民委员会应当将平安建设的内容依法纳入村规民约、居民公约，发动村、社区群众共同做好辖区内平安建设相关工作。
机构身份与应办事项记录
-/
def check_81200a7c2e1b_20 : Rule :=
  ⟨"村（居）民委员会", "将平安建设的内容依法纳入村规民约、居民公约，发动村、社区群众共同做好辖区内平安建设相关工作", .duty⟩
theorem rule_81200a7c2e1b_20 (e : Evidence) :
    review check_81200a7c2e1b_20 e = finding check_81200a7c2e1b_20.role true ↔ e.sameCase = true ∧
    e.identity check_81200a7c2e1b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81200a7c2e1b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81200a7c2e1b_20.office check_81200a7c2e1b_20.remit = .yes :=
  seen_iff check_81200a7c2e1b_20 e
example : tests check_81200a7c2e1b_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第九条（节选）　煤矿企业应当保障煤矿智能化设备、设施正常运行。
机构身份与应办事项记录
-/
def check_72517a167d62_9 : Rule :=
  ⟨"煤矿企业", "保障煤矿智能化设备、设施正常运行", .duty⟩
theorem rule_72517a167d62_9 (e : Evidence) :
    review check_72517a167d62_9 e = finding check_72517a167d62_9.role true ↔ e.sameCase = true ∧
    e.identity check_72517a167d62_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_72517a167d62_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_72517a167d62_9.office check_72517a167d62_9.remit = .yes :=
  seen_iff check_72517a167d62_9 e
example : tests check_72517a167d62_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十条（节选）　奇台县人民政府应当督促景区管委会实施专项保护规划或详细规划，协调处理规划实施中的重大事宜。
机构身份与应办事项记录
-/
def check_aa508585ef3c_10 : Rule :=
  ⟨"奇台县人民政府", "督促景区管委会实施专项保护规划或详细规划，协调处理规划实施中的重大事宜", .duty⟩
theorem rule_aa508585ef3c_10 (e : Evidence) :
    review check_aa508585ef3c_10 e = finding check_aa508585ef3c_10.role true ↔ e.sameCase = true ∧
    e.identity check_aa508585ef3c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa508585ef3c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa508585ef3c_10.office check_aa508585ef3c_10.remit = .yes :=
  seen_iff check_aa508585ef3c_10 e
example : tests check_aa508585ef3c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十三条（节选）　奇台县人民政府应当组织景区管委会及有关部门，制定实施景区内生态环境保护、资源保护、旅游开发、生态移民等专项计划，建立健全景区资源和自然生态环境保护制度。
机构身份与应办事项记录
-/
def check_aa508585ef3c_13 : Rule :=
  ⟨"奇台县人民政府", "组织景区管委会及有关部门，制定实施景区内生态环境保护、资源保护、旅游开发、生态移民等专项计划，建立健全景区资源和自然生态环境保护制度", .duty⟩
theorem rule_aa508585ef3c_13 (e : Evidence) :
    review check_aa508585ef3c_13 e = finding check_aa508585ef3c_13.role true ↔ e.sameCase = true ∧
    e.identity check_aa508585ef3c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa508585ef3c_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa508585ef3c_13.office check_aa508585ef3c_13.remit = .yes :=
  seen_iff check_aa508585ef3c_13 e
example : tests check_aa508585ef3c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
