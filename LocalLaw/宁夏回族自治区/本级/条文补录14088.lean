import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五条（节选）　县级以上人民政府林业草原（枸杞）管理部门负责本行政区域内枸杞产业发展工作。
机构身份与职责记录
-/
def check_acb9fa39af93_5 : Rule :=
  ⟨"县级以上人民政府林业草原（枸杞）管理部门", "本行政区域内枸杞产业发展工作", .responsible⟩
theorem rule_acb9fa39af93_5 (e : Evidence) :
    review check_acb9fa39af93_5 e = finding check_acb9fa39af93_5.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_5.office check_acb9fa39af93_5.remit = .yes :=
  seen_iff check_acb9fa39af93_5 e
example : tests check_acb9fa39af93_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第六条（节选）　枸杞产区设区的市、县(市、区)人民政府应当根据当地实际，制定本行政区域枸杞产业发展规划。
机构身份与应办事项记录
-/
def check_acb9fa39af93_6 : Rule :=
  ⟨"枸杞产区设区的市、县(市、区)人民政府", "根据当地实际，制定本行政区域枸杞产业发展规划", .duty⟩
theorem rule_acb9fa39af93_6 (e : Evidence) :
    review check_acb9fa39af93_6 e = finding check_acb9fa39af93_6.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_6.office check_acb9fa39af93_6.remit = .yes :=
  seen_iff check_acb9fa39af93_6 e
example : tests check_acb9fa39af93_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第七条（节选）　枸杞行业协会应当建立健全行业规范，加强行业自律，反映行业诉求，开展行业交流，推动行业诚信建设，依法为枸杞生产经营者提供服务。
机构身份与应办事项记录
-/
def check_acb9fa39af93_7 : Rule :=
  ⟨"枸杞行业协会", "建立健全行业规范，加强行业自律，反映行业诉求，开展行业交流，推动行业诚信建设，依法为枸杞生产经营者提供服务", .duty⟩
theorem rule_acb9fa39af93_7 (e : Evidence) :
    review check_acb9fa39af93_7 e = finding check_acb9fa39af93_7.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_7.office check_acb9fa39af93_7.remit = .yes :=
  seen_iff check_acb9fa39af93_7 e
example : tests check_acb9fa39af93_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第九条（节选）　县级以上人民政府应当加强对枸杞产业的扶持，优化营商环境，加大科技创新投入力度，支持枸杞生产经营者标准化、规模化、数字化生产，推动枸杞产业集群集聚发展。
机构身份与应办事项记录
-/
def check_acb9fa39af93_9 : Rule :=
  ⟨"县级以上人民政府", "加强对枸杞产业的扶持，优化营商环境，加大科技创新投入力度，支持枸杞生产经营者标准化、规模化、数字化生产，推动枸杞产业集群集聚发展", .duty⟩
theorem rule_acb9fa39af93_9 (e : Evidence) :
    review check_acb9fa39af93_9 e = finding check_acb9fa39af93_9.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_9.office check_acb9fa39af93_9.remit = .yes :=
  seen_iff check_acb9fa39af93_9 e
example : tests check_acb9fa39af93_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十一条（节选）　县级以上人民政府应当完善枸杞产业财政金融政策，发挥枸杞产业基金作用，健全融资担保制度，强化财政奖补、专项扶持、贷款贴息等支持。
机构身份与应办事项记录
-/
def check_acb9fa39af93_11 : Rule :=
  ⟨"县级以上人民政府", "完善枸杞产业财政金融政策，发挥枸杞产业基金作用，健全融资担保制度，强化财政奖补、专项扶持、贷款贴息等支持", .duty⟩
theorem rule_acb9fa39af93_11 (e : Evidence) :
    review check_acb9fa39af93_11 e = finding check_acb9fa39af93_11.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_11.office check_acb9fa39af93_11.remit = .yes :=
  seen_iff check_acb9fa39af93_11 e
example : tests check_acb9fa39af93_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十二条（节选）　县级以上人民政府应当推动科研院所、高等院校、枸杞生产经营者联合建立科学技术创新研发平台，完善枸杞科技成果转化机制，推进枸杞科技交流合作和成果转化方式方法创新。
机构身份与应办事项记录
-/
def check_acb9fa39af93_12 : Rule :=
  ⟨"县级以上人民政府", "推动科研院所、高等院校、枸杞生产经营者联合建立科学技术创新研发平台，完善枸杞科技成果转化机制，推进枸杞科技交流合作和成果转化方式方法创新", .duty⟩
theorem rule_acb9fa39af93_12 (e : Evidence) :
    review check_acb9fa39af93_12 e = finding check_acb9fa39af93_12.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_12.office check_acb9fa39af93_12.remit = .yes :=
  seen_iff check_acb9fa39af93_12 e
example : tests check_acb9fa39af93_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十九条（节选）　县级以上人民政府应当支持枸杞产业与文化、旅游、康养等产业融合发展，科学引导建设枸杞展示中心、枸杞主题公园、枸杞产业融合发展示范园等，发展枸杞旅游休闲项目，提升枸杞产业综合效益。
机构身份与应办事项记录
-/
def check_acb9fa39af93_19 : Rule :=
  ⟨"县级以上人民政府", "支持枸杞产业与文化、旅游、康养等产业融合发展，科学引导建设枸杞展示中心、枸杞主题公园、枸杞产业融合发展示范园等，发展枸杞旅游休闲项目，提升枸杞产业综合效益", .duty⟩
theorem rule_acb9fa39af93_19 (e : Evidence) :
    review check_acb9fa39af93_19 e = finding check_acb9fa39af93_19.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_19.office check_acb9fa39af93_19.remit = .yes :=
  seen_iff check_acb9fa39af93_19 e
example : tests check_acb9fa39af93_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十条（节选）　县级以上人民政府应当组织有关部门挖掘整理枸杞文化资源，加强对枸杞文化遗产、枸杞传统加工工艺等的保护和传承。
机构身份与应办事项记录
-/
def check_acb9fa39af93_20 : Rule :=
  ⟨"县级以上人民政府", "组织有关部门挖掘整理枸杞文化资源，加强对枸杞文化遗产、枸杞传统加工工艺等的保护和传承", .duty⟩
theorem rule_acb9fa39af93_20 (e : Evidence) :
    review check_acb9fa39af93_20 e = finding check_acb9fa39af93_20.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_20.office check_acb9fa39af93_20.remit = .yes :=
  seen_iff check_acb9fa39af93_20 e
example : tests check_acb9fa39af93_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当加强枸杞文化的宣传推广和交流传播，支持单位和个人开展与枸杞有关的文艺创作、举办枸杞文化交流合作等活动。
机构身份与应办事项记录
-/
def check_acb9fa39af93_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强枸杞文化的宣传推广和交流传播，支持单位和个人开展与枸杞有关的文艺创作、举办枸杞文化交流合作等活动", .duty⟩
theorem rule_acb9fa39af93_21 (e : Evidence) :
    review check_acb9fa39af93_21 e = finding check_acb9fa39af93_21.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_21.office check_acb9fa39af93_21.remit = .yes :=
  seen_iff check_acb9fa39af93_21 e
example : tests check_acb9fa39af93_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十二条（节选）　枸杞产区县级人民政府应当在枸杞种植的集中区域依法划定保护范围，实行产地保护。
机构身份与应办事项记录
-/
def check_acb9fa39af93_22 : Rule :=
  ⟨"枸杞产区县级人民政府", "在枸杞种植的集中区域依法划定保护范围，实行产地保护", .duty⟩
theorem rule_acb9fa39af93_22 (e : Evidence) :
    review check_acb9fa39af93_22 e = finding check_acb9fa39af93_22.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_22.office check_acb9fa39af93_22.remit = .yes :=
  seen_iff check_acb9fa39af93_22 e
example : tests check_acb9fa39af93_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十二条（节选）　枸杞生产经营者应当按照枸杞及其制品质量安全标准开展生产、加工。
机构身份与应办事项记录
-/
def check_acb9fa39af93_32 : Rule :=
  ⟨"枸杞生产经营者", "按照枸杞及其制品质量安全标准开展生产、加工", .duty⟩
theorem rule_acb9fa39af93_32 (e : Evidence) :
    review check_acb9fa39af93_32 e = finding check_acb9fa39af93_32.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_32.office check_acb9fa39af93_32.remit = .yes :=
  seen_iff check_acb9fa39af93_32 e
example : tests check_acb9fa39af93_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十九条（节选）　县级以上人民政府应当加强枸杞区域公用品牌建设和宣传，以品牌引领枸杞产业发展。
机构身份与应办事项记录
-/
def check_acb9fa39af93_39 : Rule :=
  ⟨"县级以上人民政府", "加强枸杞区域公用品牌建设和宣传，以品牌引领枸杞产业发展", .duty⟩
theorem rule_acb9fa39af93_39 (e : Evidence) :
    review check_acb9fa39af93_39 e = finding check_acb9fa39af93_39.role true ↔ e.sameCase = true ∧
    e.identity check_acb9fa39af93_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb9fa39af93_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb9fa39af93_39.office check_acb9fa39af93_39.remit = .yes :=
  seen_iff check_acb9fa39af93_39 e
example : tests check_acb9fa39af93_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四条（节选）　县级以上人民政府应当加强档案工作，建立健全档案机构，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级财政预算，确保档案事业发展与国民经济和社会发展水平相适应。
机构身份与应办事项记录
-/
def check_ebb54f093d10_4 : Rule :=
  ⟨"县级以上人民政府", "加强档案工作，建立健全档案机构，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级财政预算，确保档案事业发展与国民经济和社会发展水平相适应", .duty⟩
theorem rule_ebb54f093d10_4 (e : Evidence) :
    review check_ebb54f093d10_4 e = finding check_ebb54f093d10_4.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_4.office check_ebb54f093d10_4.remit = .yes :=
  seen_iff check_ebb54f093d10_4 e
example : tests check_ebb54f093d10_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第五条（节选）　县级以上人民政府以及教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门应当加强档案宣传教育，普及档案知识，增强全社会档案意识。
机构身份与应办事项记录
-/
def check_ebb54f093d10_5 : Rule :=
  ⟨"县级以上人民政府以及教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门", "加强档案宣传教育，普及档案知识，增强全社会档案意识", .duty⟩
theorem rule_ebb54f093d10_5 (e : Evidence) :
    review check_ebb54f093d10_5 e = finding check_ebb54f093d10_5.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_5.office check_ebb54f093d10_5.remit = .yes :=
  seen_iff check_ebb54f093d10_5 e
example : tests check_ebb54f093d10_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当设置适宜档案安全保管和利用的档案用房，配备档案安全所需的设施设备，指定人员负责管理本单位档案工作并按照有关规定向档案馆移交档案，对所属单位、基层群众性自治组织档案工作进行监督和指导。
机构身份与应办事项记录
-/
def check_ebb54f093d10_8 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "设置适宜档案安全保管和利用的档案用房，配备档案安全所需的设施设备，指定人员负责管理本单位档案工作并按照有关规定向档案馆移交档案，对所属单位、基层群众性自治组织档案工作进行监督和指导", .duty⟩
theorem rule_ebb54f093d10_8 (e : Evidence) :
    review check_ebb54f093d10_8 e = finding check_ebb54f093d10_8.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_8.office check_ebb54f093d10_8.remit = .yes :=
  seen_iff check_ebb54f093d10_8 e
example : tests check_ebb54f093d10_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第九条（节选）　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，统一管理本单位的档案，对所属单位的档案工作进行监督和指导。
机构身份与应办事项记录
-/
def check_ebb54f093d10_9 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "确定档案机构或者档案工作人员，统一管理本单位的档案，对所属单位的档案工作进行监督和指导", .duty⟩
theorem rule_ebb54f093d10_9 (e : Evidence) :
    review check_ebb54f093d10_9 e = finding check_ebb54f093d10_9.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_9.office check_ebb54f093d10_9.remit = .yes :=
  seen_iff check_ebb54f093d10_9 e
example : tests check_ebb54f093d10_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十三条（节选）　机关、群团组织、国有企业事业单位负责所属单位的归档范围和档案保管期限的审核。
机构身份与职责记录
-/
def check_ebb54f093d10_13 : Rule :=
  ⟨"机关、群团组织、国有企业事业单位", "所属单位的归档范围和档案保管期限的审核", .responsible⟩
theorem rule_ebb54f093d10_13 (e : Evidence) :
    review check_ebb54f093d10_13 e = finding check_ebb54f093d10_13.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_13.office check_ebb54f093d10_13.remit = .yes :=
  seen_iff check_ebb54f093d10_13 e
example : tests check_ebb54f093d10_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十六条（节选）　县级以上档案主管部门应当加强对红色档案的管理保护，定期组织档案馆和机关、团体、企业事业单位以及其他组织开展红色档案调查工作，组织有关专家开展红色档案认定，指导建立红色档案专题目录和数据库。
机构身份与应办事项记录
-/
def check_ebb54f093d10_16 : Rule :=
  ⟨"县级以上档案主管部门", "加强对红色档案的管理保护，定期组织档案馆和机关、团体、企业事业单位以及其他组织开展红色档案调查工作，组织有关专家开展红色档案认定，指导建立红色档案专题目录和数据库", .duty⟩
theorem rule_ebb54f093d10_16 (e : Evidence) :
    review check_ebb54f093d10_16 e = finding check_ebb54f093d10_16.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_16.office check_ebb54f093d10_16.remit = .yes :=
  seen_iff check_ebb54f093d10_16 e
example : tests check_ebb54f093d10_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织应当按照国家档案主管部门的规定，组成鉴定委员会或者鉴定小组，定期对本单位保管的保管期限届满的档案进行鉴定，形成鉴定工作报告。
机构身份与应办事项记录
-/
def check_ebb54f093d10_18 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "按照国家档案主管部门的规定，组成鉴定委员会或者鉴定小组，定期对本单位保管的保管期限届满的档案进行鉴定，形成鉴定工作报告", .duty⟩
theorem rule_ebb54f093d10_18 (e : Evidence) :
    review check_ebb54f093d10_18 e = finding check_ebb54f093d10_18.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_18.office check_ebb54f093d10_18.remit = .yes :=
  seen_iff check_ebb54f093d10_18 e
example : tests check_ebb54f093d10_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十条（节选）　县级以上档案主管部门应当推进本行政区域数字档案资源共享利用。
机构身份与应办事项记录
-/
def check_ebb54f093d10_40 : Rule :=
  ⟨"县级以上档案主管部门", "推进本行政区域数字档案资源共享利用", .duty⟩
theorem rule_ebb54f093d10_40 (e : Evidence) :
    review check_ebb54f093d10_40 e = finding check_ebb54f093d10_40.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_40.office check_ebb54f093d10_40.remit = .yes :=
  seen_iff check_ebb54f093d10_40 e
example : tests check_ebb54f093d10_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十一条（节选）　档案馆和机关、群团组织、国有企业事业单位应当按照规定向同级档案主管部门报送本单位年度档案工作情况。
机构身份与应办事项记录
-/
def check_ebb54f093d10_41 : Rule :=
  ⟨"档案馆和机关、群团组织、国有企业事业单位", "按照规定向同级档案主管部门报送本单位年度档案工作情况", .duty⟩
theorem rule_ebb54f093d10_41 (e : Evidence) :
    review check_ebb54f093d10_41 e = finding check_ebb54f093d10_41.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_41.office check_ebb54f093d10_41.remit = .yes :=
  seen_iff check_ebb54f093d10_41 e
example : tests check_ebb54f093d10_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十四条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当依法接受和配合档案主管部门的监督检查，对检查发现的问题及时予以改正，并将整改情况书面报告档案主管部门。
机构身份与应办事项记录
-/
def check_ebb54f093d10_44 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "依法接受和配合档案主管部门的监督检查，对检查发现的问题及时予以改正，并将整改情况书面报告档案主管部门", .duty⟩
theorem rule_ebb54f093d10_44 (e : Evidence) :
    review check_ebb54f093d10_44 e = finding check_ebb54f093d10_44.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_44.office check_ebb54f093d10_44.remit = .yes :=
  seen_iff check_ebb54f093d10_44 e
example : tests check_ebb54f093d10_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十五条（节选）　接到举报的档案主管部门或者有关机关应当及时依法处理，并将处理结果告知举报人。
机构身份与应办事项记录
-/
def check_ebb54f093d10_45 : Rule :=
  ⟨"接到举报的档案主管部门或者有关机关", "及时依法处理，并将处理结果告知举报人", .duty⟩
theorem rule_ebb54f093d10_45 (e : Evidence) :
    review check_ebb54f093d10_45 e = finding check_ebb54f093d10_45.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_45.office check_ebb54f093d10_45.remit = .yes :=
  seen_iff check_ebb54f093d10_45 e
example : tests check_ebb54f093d10_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十六条（节选）　档案主管部门可以与其他相关主管部门建立执法协作机制，通过信息共享、案件移送等方式，加强档案监督检查工作。
机构身份与可选事项记录
-/
def check_ebb54f093d10_46 : Rule :=
  ⟨"档案主管部门", "与其他相关主管部门建立执法协作机制，通过信息共享、案件移送等方式，加强档案监督检查工作", .permission⟩
theorem rule_ebb54f093d10_46 (e : Evidence) :
    review check_ebb54f093d10_46 e = finding check_ebb54f093d10_46.role true ↔ e.sameCase = true ∧
    e.identity check_ebb54f093d10_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebb54f093d10_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebb54f093d10_46.office check_ebb54f093d10_46.remit = .yes :=
  seen_iff check_ebb54f093d10_46 e
example : tests check_ebb54f093d10_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第七条（节选）　县级以上统一战线工作部门、民族工作部门负责本地区铸牢中华民族共同体意识、促进民族团结进步等工作的协调推动、组织实施和督促落实。
机构身份与职责记录
-/
def check_486237c3273b_7 : Rule :=
  ⟨"县级以上统一战线工作部门、民族工作部门", "本地区铸牢中华民族共同体意识、促进民族团结进步等工作的协调推动、组织实施和督促落实", .responsible⟩
theorem rule_486237c3273b_7 (e : Evidence) :
    review check_486237c3273b_7 e = finding check_486237c3273b_7.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_7.office check_486237c3273b_7.remit = .yes :=
  seen_iff check_486237c3273b_7 e
example : tests check_486237c3273b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十二条（节选）　各级人民政府应当加强对反映中华民族共同体形成和发展的文物古迹、传统建筑、名城名镇名村、历史街区、传统村落以及非物质文化遗产等各类文化资源的发掘、保护和合理利用。
机构身份与应办事项记录
-/
def check_486237c3273b_12 : Rule :=
  ⟨"各级人民政府", "加强对反映中华民族共同体形成和发展的文物古迹、传统建筑、名城名镇名村、历史街区、传统村落以及非物质文化遗产等各类文化资源的发掘、保护和合理利用", .duty⟩
theorem rule_486237c3273b_12 (e : Evidence) :
    review check_486237c3273b_12 e = finding check_486237c3273b_12.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_12.office check_486237c3273b_12.remit = .yes :=
  seen_iff check_486237c3273b_12 e
example : tests check_486237c3273b_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十三条（节选）　各级人民政府应当加强对各民族共有共享的中华文化符号和中华民族形象的推广展示，鼓励和支持在公共设施、规划及建筑设计、景区展陈、地名命名、艺术创作和公众活动等方面表现、展示中华文化符号和中华民族形象。
机构身份与应办事项记录
-/
def check_486237c3273b_13 : Rule :=
  ⟨"各级人民政府", "加强对各民族共有共享的中华文化符号和中华民族形象的推广展示，鼓励和支持在公共设施、规划及建筑设计、景区展陈、地名命名、艺术创作和公众活动等方面表现、展示中华文化符号和中华民族形象", .duty⟩
theorem rule_486237c3273b_13 (e : Evidence) :
    review check_486237c3273b_13 e = finding check_486237c3273b_13.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_13.office check_486237c3273b_13.remit = .yes :=
  seen_iff check_486237c3273b_13 e
example : tests check_486237c3273b_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十六条（节选）　县级以上人民政府教育行政部门应当将铸牢中华民族共同体意识教育作为各级各类学校的工作职责和教学内容，加强师资队伍建设，组织学生开展专题教育、主题教育实践活动，构建各教育阶段有机衔接的铸牢中华民族共同体意识教育体系。
机构身份与应办事项记录
-/
def check_486237c3273b_16 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "将铸牢中华民族共同体意识教育作为各级各类学校的工作职责和教学内容，加强师资队伍建设，组织学生开展专题教育、主题教育实践活动，构建各教育阶段有机衔接的铸牢中华民族共同体意识教育体系", .duty⟩
theorem rule_486237c3273b_16 (e : Evidence) :
    review check_486237c3273b_16 e = finding check_486237c3273b_16.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_16.office check_486237c3273b_16.remit = .yes :=
  seen_iff check_486237c3273b_16 e
example : tests check_486237c3273b_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十八条（节选）　各级人民政府应当推动将铸牢中华民族共同体意识的要求融入家庭、家教和家风建设。
机构身份与应办事项记录
-/
def check_486237c3273b_18 : Rule :=
  ⟨"各级人民政府", "推动将铸牢中华民族共同体意识的要求融入家庭、家教和家风建设", .duty⟩
theorem rule_486237c3273b_18 (e : Evidence) :
    review check_486237c3273b_18 e = finding check_486237c3273b_18.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_18.office check_486237c3273b_18.remit = .yes :=
  seen_iff check_486237c3273b_18 e
example : tests check_486237c3273b_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十九条（节选）　各级人民政府及有关部门应当加强时代新风新貌的培育，采取有效措施推进移风易俗，引导各族群众遵循公序良俗，摒除陈规陋习，在衣食住行、生活交往、婚丧嫁娶、礼仪习俗等方面追求现代文明方式。
机构身份与应办事项记录
-/
def check_486237c3273b_19 : Rule :=
  ⟨"各级人民政府及有关部门", "加强时代新风新貌的培育，采取有效措施推进移风易俗，引导各族群众遵循公序良俗，摒除陈规陋习，在衣食住行、生活交往、婚丧嫁娶、礼仪习俗等方面追求现代文明方式", .duty⟩
theorem rule_486237c3273b_19 (e : Evidence) :
    review check_486237c3273b_19 e = finding check_486237c3273b_19.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_19.office check_486237c3273b_19.remit = .yes :=
  seen_iff check_486237c3273b_19 e
example : tests check_486237c3273b_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全促进各民族交往交流交融工作机制，统筹经济社会发展规划和公共资源配置，加快构建互嵌式社区环境，完善各族群众共居共学、共建共享、共事共乐的社会条件，推进各民族在空间、文化、经济、社会、心理等方面全方位嵌入。
机构身份与应办事项记录
-/
def check_486237c3273b_21 : Rule :=
  ⟨"县级以上人民政府", "建立健全促进各民族交往交流交融工作机制，统筹经济社会发展规划和公共资源配置，加快构建互嵌式社区环境，完善各族群众共居共学、共建共享、共事共乐的社会条件，推进各民族在空间、文化、经济、社会、心理等方面全方位嵌入", .duty⟩
theorem rule_486237c3273b_21 (e : Evidence) :
    review check_486237c3273b_21 e = finding check_486237c3273b_21.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_21.office check_486237c3273b_21.remit = .yes :=
  seen_iff check_486237c3273b_21 e
example : tests check_486237c3273b_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十二条（节选）　县级以上人民政府应当将铸牢中华民族共同体意识的要求纳入城市规划、建设、治理和服务全过程，因地制宜完善友好型、包容性、融合式的城市民族工作政策举措。
机构身份与应办事项记录
-/
def check_486237c3273b_22 : Rule :=
  ⟨"县级以上人民政府", "将铸牢中华民族共同体意识的要求纳入城市规划、建设、治理和服务全过程，因地制宜完善友好型、包容性、融合式的城市民族工作政策举措", .duty⟩
theorem rule_486237c3273b_22 (e : Evidence) :
    review check_486237c3273b_22 e = finding check_486237c3273b_22.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_22.office check_486237c3273b_22.remit = .yes :=
  seen_iff check_486237c3273b_22 e
example : tests check_486237c3273b_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十四条（节选）　各级人民政府应当组织和引导各族群众共同参与社区建设、社区治理，支持打造多民族群众互嵌式社区品牌，广泛开展社区群众性活动。
机构身份与应办事项记录
-/
def check_486237c3273b_24 : Rule :=
  ⟨"各级人民政府", "组织和引导各族群众共同参与社区建设、社区治理，支持打造多民族群众互嵌式社区品牌，广泛开展社区群众性活动", .duty⟩
theorem rule_486237c3273b_24 (e : Evidence) :
    review check_486237c3273b_24 e = finding check_486237c3273b_24.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_24.office check_486237c3273b_24.remit = .yes :=
  seen_iff check_486237c3273b_24 e
example : tests check_486237c3273b_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十五条（节选）　县级以上人民政府应当有序推进各族群众跨区域双向流动融居，支持各族群众到区外务工经商、求学就业、定居生活，鼓励区外群众到宁夏投资兴业、工作安居。
机构身份与应办事项记录
-/
def check_486237c3273b_25 : Rule :=
  ⟨"县级以上人民政府", "有序推进各族群众跨区域双向流动融居，支持各族群众到区外务工经商、求学就业、定居生活，鼓励区外群众到宁夏投资兴业、工作安居", .duty⟩
theorem rule_486237c3273b_25 (e : Evidence) :
    review check_486237c3273b_25 e = finding check_486237c3273b_25.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_25.office check_486237c3273b_25.remit = .yes :=
  seen_iff check_486237c3273b_25 e
example : tests check_486237c3273b_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十六条（节选）　县级以上人民政府应当加强各民族流动人口服务管理工作，提供均等化基本公共服务，支持开展法律法规和政策、国家通用语言文字、职业技能等方面的培训，开展职业指导、职业介绍等服务，促进各民族流动人口全方位融入城市生活。
机构身份与应办事项记录
-/
def check_486237c3273b_26 : Rule :=
  ⟨"县级以上人民政府", "加强各民族流动人口服务管理工作，提供均等化基本公共服务，支持开展法律法规和政策、国家通用语言文字、职业技能等方面的培训，开展职业指导、职业介绍等服务，促进各民族流动人口全方位融入城市生活", .duty⟩
theorem rule_486237c3273b_26 (e : Evidence) :
    review check_486237c3273b_26 e = finding check_486237c3273b_26.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_26.office check_486237c3273b_26.remit = .yes :=
  seen_iff check_486237c3273b_26 e
example : tests check_486237c3273b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十七条（节选）　各级人民政府应当支持学校、群团组织和其他社会组织利用中华民族共同体形成和发展的历史文化资源，面向青少年跨区域开展场景式、互动式、体验式、沉浸式社会实践、研学游学、参观考察等交流活动，增强民族自豪感和自信心。
机构身份与应办事项记录
-/
def check_486237c3273b_27 : Rule :=
  ⟨"各级人民政府", "支持学校、群团组织和其他社会组织利用中华民族共同体形成和发展的历史文化资源，面向青少年跨区域开展场景式、互动式、体验式、沉浸式社会实践、研学游学、参观考察等交流活动，增强民族自豪感和自信心", .duty⟩
theorem rule_486237c3273b_27 (e : Evidence) :
    review check_486237c3273b_27 e = finding check_486237c3273b_27.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_27.office check_486237c3273b_27.remit = .yes :=
  seen_iff check_486237c3273b_27 e
example : tests check_486237c3273b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十九条（节选）　各级人民政府应当依托中华民族丰富的文化、体育等各类资源，鼓励和支持举办各族群众喜闻乐见、共同参与的中华民族传统节日、民俗文化、体育赛事等交流活动。
机构身份与应办事项记录
-/
def check_486237c3273b_29 : Rule :=
  ⟨"各级人民政府", "依托中华民族丰富的文化、体育等各类资源，鼓励和支持举办各族群众喜闻乐见、共同参与的中华民族传统节日、民俗文化、体育赛事等交流活动", .duty⟩
theorem rule_486237c3273b_29 (e : Evidence) :
    review check_486237c3273b_29 e = finding check_486237c3273b_29.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_29.office check_486237c3273b_29.remit = .yes :=
  seen_iff check_486237c3273b_29 e
example : tests check_486237c3273b_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十条（节选）　县级以上人民政府民族工作部门应当会同文化和旅游等部门，依托中华民族共同体理论和史料，规范展陈展示、宣传讲解等活动，促进红色旅游与乡村旅游、生态旅游等相融合，支持开发有利于弘扬中华文化的旅游线路和文化创意产品，发挥旅游业促进各民族交往交流交融的积极作用。
机构身份与应办事项记录
-/
def check_486237c3273b_30 : Rule :=
  ⟨"县级以上人民政府民族工作部门", "会同文化和旅游等部门，依托中华民族共同体理论和史料，规范展陈展示、宣传讲解等活动，促进红色旅游与乡村旅游、生态旅游等相融合，支持开发有利于弘扬中华文化的旅游线路和文化创意产品，发挥旅游业促进各民族交往交流交融的积极作用", .duty⟩
theorem rule_486237c3273b_30 (e : Evidence) :
    review check_486237c3273b_30 e = finding check_486237c3273b_30.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_30.office check_486237c3273b_30.remit = .yes :=
  seen_iff check_486237c3273b_30 e
example : tests check_486237c3273b_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十一条（节选）　县级以上人民政府应当立足新发展阶段，贯彻新发展理念，融入新发展格局，全面深化改革开放、全面融入国家发展战略，提升自我发展能力，加快高质量发展，推进各民族共同富裕，推动各民族共同迈向社会主义现代化。
机构身份与应办事项记录
-/
def check_486237c3273b_31 : Rule :=
  ⟨"县级以上人民政府", "立足新发展阶段，贯彻新发展理念，融入新发展格局，全面深化改革开放、全面融入国家发展战略，提升自我发展能力，加快高质量发展，推进各民族共同富裕，推动各民族共同迈向社会主义现代化", .duty⟩
theorem rule_486237c3273b_31 (e : Evidence) :
    review check_486237c3273b_31 e = finding check_486237c3273b_31.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_31.office check_486237c3273b_31.remit = .yes :=
  seen_iff check_486237c3273b_31 e
example : tests check_486237c3273b_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十五条（节选）　县级以上人民政府应当促进各族群众高质量充分就业，增加城乡居民收入，健全多层次社会保障体系，推进基本公共服务均等化，保障和改善民生。
机构身份与应办事项记录
-/
def check_486237c3273b_35 : Rule :=
  ⟨"县级以上人民政府", "促进各族群众高质量充分就业，增加城乡居民收入，健全多层次社会保障体系，推进基本公共服务均等化，保障和改善民生", .duty⟩
theorem rule_486237c3273b_35 (e : Evidence) :
    review check_486237c3273b_35 e = finding check_486237c3273b_35.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_35.office check_486237c3273b_35.remit = .yes :=
  seen_iff check_486237c3273b_35 e
example : tests check_486237c3273b_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十六条（节选）　县级以上人民政府应当统筹优化农业、生态、城镇等各类空间布局，加强生态环境保护和自然资源的可持续利用，加快山水林田湖草沙一体化保护和系统治理，建立健全多元化生态保护修复机制，引导各族群众采取简约适度、绿色低碳的生活方式，自觉履行生态环境保护义务，遵守生态环境法律法规，配合实施生态环境保护措施。
机构身份与应办事项记录
-/
def check_486237c3273b_36 : Rule :=
  ⟨"县级以上人民政府", "统筹优化农业、生态、城镇等各类空间布局，加强生态环境保护和自然资源的可持续利用，加快山水林田湖草沙一体化保护和系统治理，建立健全多元化生态保护修复机制，引导各族群众采取简约适度、绿色低碳的生活方式，自觉履行生态环境保护义务，遵守生态环境法律法规，配合实施生态环境保护措施", .duty⟩
theorem rule_486237c3273b_36 (e : Evidence) :
    review check_486237c3273b_36 e = finding check_486237c3273b_36.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_36.office check_486237c3273b_36.remit = .yes :=
  seen_iff check_486237c3273b_36 e
example : tests check_486237c3273b_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十七条（节选）　各级人民政府及有关部门应当落实常态化防止返贫致贫机制，完善定点帮扶制度，因地制宜发展特色农牧业、农副食品加工业等联农带农富农产业，发展壮大新型农村集体经济，推进乡村全面振兴。
机构身份与应办事项记录
-/
def check_486237c3273b_37 : Rule :=
  ⟨"各级人民政府及有关部门", "落实常态化防止返贫致贫机制，完善定点帮扶制度，因地制宜发展特色农牧业、农副食品加工业等联农带农富农产业，发展壮大新型农村集体经济，推进乡村全面振兴", .duty⟩
theorem rule_486237c3273b_37 (e : Evidence) :
    review check_486237c3273b_37 e = finding check_486237c3273b_37.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_37.office check_486237c3273b_37.remit = .yes :=
  seen_iff check_486237c3273b_37 e
example : tests check_486237c3273b_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十三条（节选）　企业事业组织应当遵守社会公德，履行社会责任，将铸牢中华民族共同体意识的要求融入经营管理、业务培训、文化建设等活动中，促进民族团结进步。
机构身份与应办事项记录
-/
def check_486237c3273b_43 : Rule :=
  ⟨"企业事业组织", "遵守社会公德，履行社会责任，将铸牢中华民族共同体意识的要求融入经营管理、业务培训、文化建设等活动中，促进民族团结进步", .duty⟩
theorem rule_486237c3273b_43 (e : Evidence) :
    review check_486237c3273b_43 e = finding check_486237c3273b_43.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_43.office check_486237c3273b_43.remit = .yes :=
  seen_iff check_486237c3273b_43 e
example : tests check_486237c3273b_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处应当指导、支持和帮助村民委员会、居民委员会开展铸牢中华民族共同体意识工作。
机构身份与应办事项记录
-/
def check_486237c3273b_46 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "指导、支持和帮助村民委员会、居民委员会开展铸牢中华民族共同体意识工作", .duty⟩
theorem rule_486237c3273b_46 (e : Evidence) :
    review check_486237c3273b_46 e = finding check_486237c3273b_46.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_46.office check_486237c3273b_46.remit = .yes :=
  seen_iff check_486237c3273b_46 e
example : tests check_486237c3273b_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十九条（节选）　各级人民政府应当将民族事务纳入共建共治共享的社会治理机制，加强组织协调，强化社区工作者、社会工作专业人员、志愿者等队伍建设，充分运用互联网、大数据、人工智能等现代技术手段提升社会治理效能。
机构身份与应办事项记录
-/
def check_486237c3273b_49 : Rule :=
  ⟨"各级人民政府", "将民族事务纳入共建共治共享的社会治理机制，加强组织协调，强化社区工作者、社会工作专业人员、志愿者等队伍建设，充分运用互联网、大数据、人工智能等现代技术手段提升社会治理效能", .duty⟩
theorem rule_486237c3273b_49 (e : Evidence) :
    review check_486237c3273b_49 e = finding check_486237c3273b_49.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_49.office check_486237c3273b_49.remit = .yes :=
  seen_iff check_486237c3273b_49 e
example : tests check_486237c3273b_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十条（节选）　各级人民政府和有关机关应当加强矛盾纠纷预防和化解能力建设，准确认定纠纷性质，深化“塞上枫桥”基层法治工作机制，通过多元方式依法处理和化解纠纷，维护民族团结。
机构身份与应办事项记录
-/
def check_486237c3273b_50 : Rule :=
  ⟨"各级人民政府和有关机关", "加强矛盾纠纷预防和化解能力建设，准确认定纠纷性质，深化“塞上枫桥”基层法治工作机制，通过多元方式依法处理和化解纠纷，维护民族团结", .duty⟩
theorem rule_486237c3273b_50 (e : Evidence) :
    review check_486237c3273b_50 e = finding check_486237c3273b_50.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_50.office check_486237c3273b_50.remit = .yes :=
  seen_iff check_486237c3273b_50 e
example : tests check_486237c3273b_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十一条（节选）　各级人民政府及有关部门应当依法加强互联网管理，完善网络舆论引导机制和舆情应对协同机制，为铸牢中华民族共同体意识、促进民族团结进步营造良好的网络舆论环境。
机构身份与应办事项记录
-/
def check_486237c3273b_51 : Rule :=
  ⟨"各级人民政府及有关部门", "依法加强互联网管理，完善网络舆论引导机制和舆情应对协同机制，为铸牢中华民族共同体意识、促进民族团结进步营造良好的网络舆论环境", .duty⟩
theorem rule_486237c3273b_51 (e : Evidence) :
    review check_486237c3273b_51 e = finding check_486237c3273b_51.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_51.office check_486237c3273b_51.remit = .yes :=
  seen_iff check_486237c3273b_51 e
example : tests check_486237c3273b_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十二条（节选）　各级人民政府应当按照国家有关规定组织开展民族团结进步示范创建工作，突出铸牢中华民族共同体意识的要求，培育、选树先进典型，创新方式载体，扩大社会参与，营造中华民族一家亲的社会氛围。
机构身份与应办事项记录
-/
def check_486237c3273b_52 : Rule :=
  ⟨"各级人民政府", "按照国家有关规定组织开展民族团结进步示范创建工作，突出铸牢中华民族共同体意识的要求，培育、选树先进典型，创新方式载体，扩大社会参与，营造中华民族一家亲的社会氛围", .duty⟩
theorem rule_486237c3273b_52 (e : Evidence) :
    review check_486237c3273b_52 e = finding check_486237c3273b_52.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_52.office check_486237c3273b_52.remit = .yes :=
  seen_iff check_486237c3273b_52 e
example : tests check_486237c3273b_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四条（节选）　县级以上人民政府应当加强对促进民营经济发展工作的组织领导，将促进民营经济发展工作纳入国民经济和社会发展规划，建立健全工作协调机制，制定完善政策措施，协调解决民营经济发展中的重大问题。
机构身份与应办事项记录
-/
def check_dd13725a4479_4 : Rule :=
  ⟨"县级以上人民政府", "加强对促进民营经济发展工作的组织领导，将促进民营经济发展工作纳入国民经济和社会发展规划，建立健全工作协调机制，制定完善政策措施，协调解决民营经济发展中的重大问题", .duty⟩
theorem rule_dd13725a4479_4 (e : Evidence) :
    review check_dd13725a4479_4 e = finding check_dd13725a4479_4.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_4.office check_dd13725a4479_4.remit = .yes :=
  seen_iff check_dd13725a4479_4 e
example : tests check_dd13725a4479_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第五条（节选）　设区的市、县级人民政府民营经济主管部门负责统筹协调本行政区域内促进民营经济发展工作。
机构身份与职责记录
-/
def check_dd13725a4479_5 : Rule :=
  ⟨"设区的市、县级人民政府民营经济主管部门", "统筹协调本行政区域内促进民营经济发展工作", .responsible⟩
theorem rule_dd13725a4479_5 (e : Evidence) :
    review check_dd13725a4479_5 e = finding check_dd13725a4479_5.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_5.office check_dd13725a4479_5.remit = .yes :=
  seen_iff check_dd13725a4479_5 e
example : tests check_dd13725a4479_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第六条（节选）　工商业联合会应当发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，引导民营经济组织依法经营，提高服务民营经济水平。
机构身份与应办事项记录
-/
def check_dd13725a4479_6 : Rule :=
  ⟨"工商业联合会", "发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，引导民营经济组织依法经营，提高服务民营经济水平", .duty⟩
theorem rule_dd13725a4479_6 (e : Evidence) :
    review check_dd13725a4479_6 e = finding check_dd13725a4479_6.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_6.office check_dd13725a4479_6.remit = .yes :=
  seen_iff check_dd13725a4479_6 e
example : tests check_dd13725a4479_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第七条（节选）　民营经济组织及其经营者应当拥护中国共产党的领导，践行社会主义核心价值观，遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，维护国家利益和社会公共利益，接受政府和社会监督。
机构身份与应办事项记录
-/
def check_dd13725a4479_7 : Rule :=
  ⟨"民营经济组织及其经营者", "拥护中国共产党的领导，践行社会主义核心价值观，遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，维护国家利益和社会公共利益，接受政府和社会监督", .duty⟩
theorem rule_dd13725a4479_7 (e : Evidence) :
    review check_dd13725a4479_7 e = finding check_dd13725a4479_7.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_7.office check_dd13725a4479_7.remit = .yes :=
  seen_iff check_dd13725a4479_7 e
example : tests check_dd13725a4479_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当加强涉及民营经济发展法律、法规和政策的宣传解读，加强对民营经济组织及其经营者的激励，支持民营经济组织及其经营者参与评选表彰。
机构身份与应办事项记录
-/
def check_dd13725a4479_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强涉及民营经济发展法律、法规和政策的宣传解读，加强对民营经济组织及其经营者的激励，支持民营经济组织及其经营者参与评选表彰", .duty⟩
theorem rule_dd13725a4479_9 (e : Evidence) :
    review check_dd13725a4479_9 e = finding check_dd13725a4479_9.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_9.office check_dd13725a4479_9.remit = .yes :=
  seen_iff check_dd13725a4479_9 e
example : tests check_dd13725a4479_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十条（节选）　民营经济组织应当依照法律和有关规定配合统计调查工作，提供统计调查所需的资料。
机构身份与应办事项记录
-/
def check_dd13725a4479_10 : Rule :=
  ⟨"民营经济组织", "依照法律和有关规定配合统计调查工作，提供统计调查所需的资料", .duty⟩
theorem rule_dd13725a4479_10 (e : Evidence) :
    review check_dd13725a4479_10 e = finding check_dd13725a4479_10.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_10.office check_dd13725a4479_10.remit = .yes :=
  seen_iff check_dd13725a4479_10 e
example : tests check_dd13725a4479_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十二条（节选）　县级以上人民政府市场监督管理部门负责受理对违反公平竞争审查制度政策措施的举报，并依法处理。
机构身份与职责记录
-/
def check_dd13725a4479_12 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "受理对违反公平竞争审查制度政策措施的举报，并依法处理", .responsible⟩
theorem rule_dd13725a4479_12 (e : Evidence) :
    review check_dd13725a4479_12 e = finding check_dd13725a4479_12.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_12.office check_dd13725a4479_12.remit = .yes :=
  seen_iff check_dd13725a4479_12 e
example : tests check_dd13725a4479_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当完善要素市场化配置机制，保障民营经济组织依法平等使用资金、技术、人力资源、数据、土地及其他自然资源等各类生产要素和公共服务资源，依法平等适用国家、自治区支持发展的政策。
机构身份与应办事项记录
-/
def check_dd13725a4479_13 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "完善要素市场化配置机制，保障民营经济组织依法平等使用资金、技术、人力资源、数据、土地及其他自然资源等各类生产要素和公共服务资源，依法平等适用国家、自治区支持发展的政策", .duty⟩
theorem rule_dd13725a4479_13 (e : Evidence) :
    review check_dd13725a4479_13 e = finding check_dd13725a4479_13.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_13.office check_dd13725a4479_13.remit = .yes :=
  seen_iff check_dd13725a4479_13 e
example : tests check_dd13725a4479_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十六条（节选）　地方金融管理等有关部门应当会同中央金融管理部门驻宁机构，推动金融机构落实国家、自治区促进民营经济发展的金融政策，引导金融机构建立健全金融服务体系、开发和提供适合民营经济特点的金融产品和服务、增加民营经济组织贷款投放、合理设置民营经济组织不良贷款容忍度，提高金融供给与融资需求适配性。
机构身份与应办事项记录
-/
def check_dd13725a4479_16 : Rule :=
  ⟨"地方金融管理等有关部门", "会同中央金融管理部门驻宁机构，推动金融机构落实国家、自治区促进民营经济发展的金融政策，引导金融机构建立健全金融服务体系、开发和提供适合民营经济特点的金融产品和服务、增加民营经济组织贷款投放、合理设置民营经济组织不良贷款容忍度，提高金融供给与融资需求适配性", .duty⟩
theorem rule_dd13725a4479_16 (e : Evidence) :
    review check_dd13725a4479_16 e = finding check_dd13725a4479_16.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_16.office check_dd13725a4479_16.remit = .yes :=
  seen_iff check_dd13725a4479_16 e
example : tests check_dd13725a4479_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十七条（节选）　地方金融管理等有关部门应当会同中央金融管理部门驻宁机构，引导银行业金融机构和地方金融组织依法提供应收账款、仓单、股权、知识产权等权利质押贷款，探索将碳排放权、排污权、用能权、用水权等环境权益纳入融资担保范围。
机构身份与应办事项记录
-/
def check_dd13725a4479_17 : Rule :=
  ⟨"地方金融管理等有关部门", "会同中央金融管理部门驻宁机构，引导银行业金融机构和地方金融组织依法提供应收账款、仓单、股权、知识产权等权利质押贷款，探索将碳排放权、排污权、用能权、用水权等环境权益纳入融资担保范围", .duty⟩
theorem rule_dd13725a4479_17 (e : Evidence) :
    review check_dd13725a4479_17 e = finding check_dd13725a4479_17.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_17.office check_dd13725a4479_17.remit = .yes :=
  seen_iff check_dd13725a4479_17 e
example : tests check_dd13725a4479_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十九条（节选）　县级以上人民政府有关部门应当完善政府性融资担保体系，建立健全政府性融资担保机构尽职免责机制，推动政府性融资担保机构扩大对民营经济组织的担保规模和覆盖面。
机构身份与应办事项记录
-/
def check_dd13725a4479_19 : Rule :=
  ⟨"县级以上人民政府有关部门", "完善政府性融资担保体系，建立健全政府性融资担保机构尽职免责机制，推动政府性融资担保机构扩大对民营经济组织的担保规模和覆盖面", .duty⟩
theorem rule_dd13725a4479_19 (e : Evidence) :
    review check_dd13725a4479_19 e = finding check_dd13725a4479_19.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_19.office check_dd13725a4479_19.remit = .yes :=
  seen_iff check_dd13725a4479_19 e
example : tests check_dd13725a4479_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当加大财政科技创新投入，建立科技投入稳定增长机制，推动创新资源向企业集聚，引导民营经济组织发挥创新主体作用、提高自主创新能力，支持民营经济组织开发关键核心技术、共性基础技术和前沿交叉技术，推动科技创新。
机构身份与应办事项记录
-/
def check_dd13725a4479_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加大财政科技创新投入，建立科技投入稳定增长机制，推动创新资源向企业集聚，引导民营经济组织发挥创新主体作用、提高自主创新能力，支持民营经济组织开发关键核心技术、共性基础技术和前沿交叉技术，推动科技创新", .duty⟩
theorem rule_dd13725a4479_24 (e : Evidence) :
    review check_dd13725a4479_24 e = finding check_dd13725a4479_24.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_24.office check_dd13725a4479_24.remit = .yes :=
  seen_iff check_dd13725a4479_24 e
example : tests check_dd13725a4479_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十五条（节选）　设区的市级以上人民政府数据主管等部门应当建立健全公共数据供给机制，推动各部门、公共服务机构加强公共数据资源供给，通过公共数据开放、授权运营等方式支持民营经济组织依法有序开发利用公共数据资源、开发数据应用场景。
机构身份与应办事项记录
-/
def check_dd13725a4479_25 : Rule :=
  ⟨"设区的市级以上人民政府数据主管等部门", "建立健全公共数据供给机制，推动各部门、公共服务机构加强公共数据资源供给，通过公共数据开放、授权运营等方式支持民营经济组织依法有序开发利用公共数据资源、开发数据应用场景", .duty⟩
theorem rule_dd13725a4479_25 (e : Evidence) :
    review check_dd13725a4479_25 e = finding check_dd13725a4479_25.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_25.office check_dd13725a4479_25.remit = .yes :=
  seen_iff check_dd13725a4479_25 e
example : tests check_dd13725a4479_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当建立民营经济组织梯次培育体系，完善支持个体工商户自愿依法转型升级为企业、小微企业升级为规模以上企业培育机制，提供产业政策、供需对接、创业培训、管理咨询、风险防范等方面的公共服务，构建以龙头企业、骨干企业、链主企业为引领，大中小民营经济组织融通发展的产业生态。
机构身份与应办事项记录
-/
def check_dd13725a4479_26 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立民营经济组织梯次培育体系，完善支持个体工商户自愿依法转型升级为企业、小微企业升级为规模以上企业培育机制，提供产业政策、供需对接、创业培训、管理咨询、风险防范等方面的公共服务，构建以龙头企业、骨干企业、链主企业为引领，大中小民营经济组织融通发展的产业生态", .duty⟩
theorem rule_dd13725a4479_26 (e : Evidence) :
    review check_dd13725a4479_26 e = finding check_dd13725a4479_26.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_26.office check_dd13725a4479_26.remit = .yes :=
  seen_iff check_dd13725a4479_26 e
example : tests check_dd13725a4479_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当建立民营经济组织参与重大项目建设的机制，根据产业发展需求定期公开推介项目，发布鼓励民营经济投资的重大项目信息，引导民营经济组织参与新型工业化、新型城镇化、乡村全面振兴、城市更新项目建设，支持民营经济组织平等参与交通、水利、能源、生态环境等领域重大项目建设。
机构身份与应办事项记录
-/
def check_dd13725a4479_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立民营经济组织参与重大项目建设的机制，根据产业发展需求定期公开推介项目，发布鼓励民营经济投资的重大项目信息，引导民营经济组织参与新型工业化、新型城镇化、乡村全面振兴、城市更新项目建设，支持民营经济组织平等参与交通、水利、能源、生态环境等领域重大项目建设", .duty⟩
theorem rule_dd13725a4479_28 (e : Evidence) :
    review check_dd13725a4479_28 e = finding check_dd13725a4479_28.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_28.office check_dd13725a4479_28.remit = .yes :=
  seen_iff check_dd13725a4479_28 e
example : tests check_dd13725a4479_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当研究制定支持创业投资主体发展的政策措施，根据实际规划建设创业孵化基地、科技型企业孵化器、创业园区，或者盘活现有存量用地、闲置厂房，为创业投资主体提供生产经营场所和服务。
机构身份与应办事项记录
-/
def check_dd13725a4479_33 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "研究制定支持创业投资主体发展的政策措施，根据实际规划建设创业孵化基地、科技型企业孵化器、创业园区，或者盘活现有存量用地、闲置厂房，为创业投资主体提供生产经营场所和服务", .duty⟩
theorem rule_dd13725a4479_33 (e : Evidence) :
    review check_dd13725a4479_33 e = finding check_dd13725a4479_33.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_33.office check_dd13725a4479_33.remit = .yes :=
  seen_iff check_dd13725a4479_33 e
example : tests check_dd13725a4479_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十八条（节选）　县级以上人民政府应当完善企业诉求受理机制，公布民营经济组织诉求反映渠道，规范民营经济组织诉求的受理、转办、协调以及结果反馈工作。
机构身份与应办事项记录
-/
def check_dd13725a4479_38 : Rule :=
  ⟨"县级以上人民政府", "完善企业诉求受理机制，公布民营经济组织诉求反映渠道，规范民营经济组织诉求的受理、转办、协调以及结果反馈工作", .duty⟩
theorem rule_dd13725a4479_38 (e : Evidence) :
    review check_dd13725a4479_38 e = finding check_dd13725a4479_38.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_38.office check_dd13725a4479_38.remit = .yes :=
  seen_iff check_dd13725a4479_38 e
example : tests check_dd13725a4479_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当建立健全惠企政策兑现工作机制，在门户网站、服务平台等发布涉企优惠政策及政策解读，公开申请途径、申请条件等，持续推进惠企政策直达快享、免申即享，提升政策申兑便利性和透明度。
机构身份与应办事项记录
-/
def check_dd13725a4479_39 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全惠企政策兑现工作机制，在门户网站、服务平台等发布涉企优惠政策及政策解读，公开申请途径、申请条件等，持续推进惠企政策直达快享、免申即享，提升政策申兑便利性和透明度", .duty⟩
theorem rule_dd13725a4479_39 (e : Evidence) :
    review check_dd13725a4479_39 e = finding check_dd13725a4479_39.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_39.office check_dd13725a4479_39.remit = .yes :=
  seen_iff check_dd13725a4479_39 e
example : tests check_dd13725a4479_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十三条（节选）　县级以上人民政府司法行政部门应当组织协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务，开展涉及民营经济组织普法宣传教育活动，提高民营经济组织依法经营、依法管理、依法维权能力。
机构身份与应办事项记录
-/
def check_dd13725a4479_43 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "组织协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务，开展涉及民营经济组织普法宣传教育活动，提高民营经济组织依法经营、依法管理、依法维权能力", .duty⟩
theorem rule_dd13725a4479_43 (e : Evidence) :
    review check_dd13725a4479_43 e = finding check_dd13725a4479_43.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_43.office check_dd13725a4479_43.remit = .yes :=
  seen_iff check_dd13725a4479_43 e
example : tests check_dd13725a4479_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十四条（节选）　县级以上人民政府应当建立健全企业破产工作协调机制，统筹协调破产程序中的企业注销、税费事项、资产处置、职工权益保护等问题，提高企业破产办理便利化程度。
机构身份与应办事项记录
-/
def check_dd13725a4479_44 : Rule :=
  ⟨"县级以上人民政府", "建立健全企业破产工作协调机制，统筹协调破产程序中的企业注销、税费事项、资产处置、职工权益保护等问题，提高企业破产办理便利化程度", .duty⟩
theorem rule_dd13725a4479_44 (e : Evidence) :
    review check_dd13725a4479_44 e = finding check_dd13725a4479_44.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_44.office check_dd13725a4479_44.remit = .yes :=
  seen_iff check_dd13725a4479_44 e
example : tests check_dd13725a4479_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十五条（节选）　县级以上人民政府及有关部门应当在境外投资、开拓市场等方面加强对民营经济组织的指导服务，提供通关、税务、结算等便利，通过支持参加境外展览展销、建设运营海外仓等方式，为民营经济组织搭建对外交流合作平台。
机构身份与应办事项记录
-/
def check_dd13725a4479_45 : Rule :=
  ⟨"县级以上人民政府及有关部门", "在境外投资、开拓市场等方面加强对民营经济组织的指导服务，提供通关、税务、结算等便利，通过支持参加境外展览展销、建设运营海外仓等方式，为民营经济组织搭建对外交流合作平台", .duty⟩
theorem rule_dd13725a4479_45 (e : Evidence) :
    review check_dd13725a4479_45 e = finding check_dd13725a4479_45.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_45.office check_dd13725a4479_45.remit = .yes :=
  seen_iff check_dd13725a4479_45 e
example : tests check_dd13725a4479_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十八条（节选）　县级以上人民政府应当建立拖欠民营经济组织账款定期报告制度。
机构身份与应办事项记录
-/
def check_dd13725a4479_48 : Rule :=
  ⟨"县级以上人民政府", "建立拖欠民营经济组织账款定期报告制度", .duty⟩
theorem rule_dd13725a4479_48 (e : Evidence) :
    review check_dd13725a4479_48 e = finding check_dd13725a4479_48.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_48.office check_dd13725a4479_48.remit = .yes :=
  seen_iff check_dd13725a4479_48 e
example : tests check_dd13725a4479_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十九条（节选）　县级以上人民政府负有知识产权管理职责的部门应当健全知识产权保护体系，为各类经济组织提供知识产权快速协同保护、多元纠纷解决、维权援助等服务。
机构身份与应办事项记录
-/
def check_dd13725a4479_49 : Rule :=
  ⟨"县级以上人民政府负有知识产权管理职责的部门", "健全知识产权保护体系，为各类经济组织提供知识产权快速协同保护、多元纠纷解决、维权援助等服务", .duty⟩
theorem rule_dd13725a4479_49 (e : Evidence) :
    review check_dd13725a4479_49 e = finding check_dd13725a4479_49.role true ↔ e.sameCase = true ∧
    e.identity check_dd13725a4479_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd13725a4479_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd13725a4479_49.office check_dd13725a4479_49.remit = .yes :=
  seen_iff check_dd13725a4479_49 e
example : tests check_dd13725a4479_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第四条（节选）　县级以上人民政府应当加强对气象工作的领导和协调，加强气象基础设施的建设，将地方气象事业项目所需的固定资产投资、事业经费和专项经费等纳入国民经济和社会发展计划及财政预算，并逐步增加对地方气象事业的投资。
机构身份与应办事项记录
-/
def check_4f0ce48c8e81_4 : Rule :=
  ⟨"县级以上人民政府", "加强对气象工作的领导和协调，加强气象基础设施的建设，将地方气象事业项目所需的固定资产投资、事业经费和专项经费等纳入国民经济和社会发展计划及财政预算，并逐步增加对地方气象事业的投资", .duty⟩
theorem rule_4f0ce48c8e81_4 (e : Evidence) :
    review check_4f0ce48c8e81_4 e = finding check_4f0ce48c8e81_4.role true ↔ e.sameCase = true ∧
    e.identity check_4f0ce48c8e81_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f0ce48c8e81_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f0ce48c8e81_4.office check_4f0ce48c8e81_4.remit = .yes :=
  seen_iff check_4f0ce48c8e81_4 e
example : tests check_4f0ce48c8e81_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第六条（节选）　县级以上气象主管机构负责编制地方气象事业项目计划，报同级人民政府批准后组织实施。
机构身份与职责记录
-/
def check_4f0ce48c8e81_6 : Rule :=
  ⟨"县级以上气象主管机构", "编制地方气象事业项目计划，报同级人民政府批准后组织实施", .responsible⟩
theorem rule_4f0ce48c8e81_6 (e : Evidence) :
    review check_4f0ce48c8e81_6 e = finding check_4f0ce48c8e81_6.role true ↔ e.sameCase = true ∧
    e.identity check_4f0ce48c8e81_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f0ce48c8e81_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f0ce48c8e81_6.office check_4f0ce48c8e81_6.remit = .yes :=
  seen_iff check_4f0ce48c8e81_6 e
example : tests check_4f0ce48c8e81_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第九条（节选）　当地人民政府应当按照法定标准划定气象探测环境保护范围，并纳入土地利用总体规划、城市规划或者村庄和集镇规划。
机构身份与应办事项记录
-/
def check_4f0ce48c8e81_9 : Rule :=
  ⟨"当地人民政府", "按照法定标准划定气象探测环境保护范围，并纳入土地利用总体规划、城市规划或者村庄和集镇规划", .duty⟩
theorem rule_4f0ce48c8e81_9 (e : Evidence) :
    review check_4f0ce48c8e81_9 e = finding check_4f0ce48c8e81_9.role true ↔ e.sameCase = true ∧
    e.identity check_4f0ce48c8e81_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f0ce48c8e81_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f0ce48c8e81_9.office check_4f0ce48c8e81_9.remit = .yes :=
  seen_iff check_4f0ce48c8e81_9 e
example : tests check_4f0ce48c8e81_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十一条（节选）　县级以上气象主管机构负责所辖区域人工影响天气工作的组织和管理。
机构身份与职责记录
-/
def check_4f0ce48c8e81_21 : Rule :=
  ⟨"县级以上气象主管机构", "所辖区域人工影响天气工作的组织和管理", .responsible⟩
theorem rule_4f0ce48c8e81_21 (e : Evidence) :
    review check_4f0ce48c8e81_21 e = finding check_4f0ce48c8e81_21.role true ↔ e.sameCase = true ∧
    e.identity check_4f0ce48c8e81_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f0ce48c8e81_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f0ce48c8e81_21.office check_4f0ce48c8e81_21.remit = .yes :=
  seen_iff check_4f0ce48c8e81_21 e
example : tests check_4f0ce48c8e81_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十四条（节选）　县级以上人民政府应当对气象资源开发利用的方向和保护的重点作出规划。
机构身份与应办事项记录
-/
def check_4f0ce48c8e81_24 : Rule :=
  ⟨"县级以上人民政府", "对气象资源开发利用的方向和保护的重点作出规划", .duty⟩
theorem rule_4f0ce48c8e81_24 (e : Evidence) :
    review check_4f0ce48c8e81_24 e = finding check_4f0ce48c8e81_24.role true ↔ e.sameCase = true ∧
    e.identity check_4f0ce48c8e81_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f0ce48c8e81_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f0ce48c8e81_24.office check_4f0ce48c8e81_24.remit = .yes :=
  seen_iff check_4f0ce48c8e81_24 e
example : tests check_4f0ce48c8e81_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十五条（节选）　县级以上人民政府应当组织气象主管机构和其他有关部门，按照法定标准制定气象探测环境和设施保护专业规划，划定气象探测环境保护范围，并将专业规划纳入城市总体规划、镇总体规划。
机构身份与应办事项记录
-/
def check_3041c040a94d_15 : Rule :=
  ⟨"县级以上人民政府", "组织气象主管机构和其他有关部门，按照法定标准制定气象探测环境和设施保护专业规划，划定气象探测环境保护范围，并将专业规划纳入城市总体规划、镇总体规划", .duty⟩
theorem rule_3041c040a94d_15 (e : Evidence) :
    review check_3041c040a94d_15 e = finding check_3041c040a94d_15.role true ↔ e.sameCase = true ∧
    e.identity check_3041c040a94d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3041c040a94d_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3041c040a94d_15.office check_3041c040a94d_15.remit = .yes :=
  seen_iff check_3041c040a94d_15 e
example : tests check_3041c040a94d_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十九条（节选）　各级人民政府及其有关部门应当根据暴雨发生情况，加强河道、水库、堤防、闸坝、泵站等防洪设施建设。
机构身份与应办事项记录
-/
def check_3041c040a94d_19 : Rule :=
  ⟨"各级人民政府及其有关部门", "根据暴雨发生情况，加强河道、水库、堤防、闸坝、泵站等防洪设施建设", .duty⟩
theorem rule_3041c040a94d_19 (e : Evidence) :
    review check_3041c040a94d_19 e = finding check_3041c040a94d_19.role true ↔ e.sameCase = true ∧
    e.identity check_3041c040a94d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3041c040a94d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3041c040a94d_19.office check_3041c040a94d_19.remit = .yes :=
  seen_iff check_3041c040a94d_19 e
example : tests check_3041c040a94d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四条（节选）　县级以上人民政府应当将水生态环境保护工作纳入国民经济和社会发展规划，优化产业结构，完善政策措施，统筹城乡水污染治理，加大对水污染防治的财政投入，保护和改善水生态环境质量。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_4 : Rule :=
  ⟨"县级以上人民政府", "将水生态环境保护工作纳入国民经济和社会发展规划，优化产业结构，完善政策措施，统筹城乡水污染治理，加大对水污染防治的财政投入，保护和改善水生态环境质量", .duty⟩
theorem rule_5481e0afd7a1_4 (e : Evidence) :
    review check_5481e0afd7a1_4 e = finding check_5481e0afd7a1_4.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_4.office check_5481e0afd7a1_4.remit = .yes :=
  seen_iff check_5481e0afd7a1_4 e
example : tests check_5481e0afd7a1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当加强水生态环境保护的宣传教育，增强全社会水污染防治意识，鼓励开展水生态环境保护志愿服务，引导公众参与水生态环境保护。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强水生态环境保护的宣传教育，增强全社会水污染防治意识，鼓励开展水生态环境保护志愿服务，引导公众参与水生态环境保护", .duty⟩
theorem rule_5481e0afd7a1_7 (e : Evidence) :
    review check_5481e0afd7a1_7 e = finding check_5481e0afd7a1_7.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_7.office check_5481e0afd7a1_7.remit = .yes :=
  seen_iff check_5481e0afd7a1_7 e
example : tests check_5481e0afd7a1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第九条（节选）　直接或者间接排放水污染物的企业事业单位和其他生产经营者应当承担水污染防治主体责任，建立健全水生态环境保护责任制度，实施清洁生产，采取有效措施防止造成水生态环境污染和生态破坏。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_9 : Rule :=
  ⟨"直接或者间接排放水污染物的企业事业单位和其他生产经营者", "承担水污染防治主体责任，建立健全水生态环境保护责任制度，实施清洁生产，采取有效措施防止造成水生态环境污染和生态破坏", .duty⟩
theorem rule_5481e0afd7a1_9 (e : Evidence) :
    review check_5481e0afd7a1_9 e = finding check_5481e0afd7a1_9.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_9.office check_5481e0afd7a1_9.remit = .yes :=
  seen_iff check_5481e0afd7a1_9 e
example : tests check_5481e0afd7a1_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十一条（节选）　县级以上人民政府应当合理规划工业布局，要求造成水污染的企业进行技术改造，采取综合防治措施，提高水的重复利用率，减少废水和水污染物排放量。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_11 : Rule :=
  ⟨"县级以上人民政府", "合理规划工业布局，要求造成水污染的企业进行技术改造，采取综合防治措施，提高水的重复利用率，减少废水和水污染物排放量", .duty⟩
theorem rule_5481e0afd7a1_11 (e : Evidence) :
    review check_5481e0afd7a1_11 e = finding check_5481e0afd7a1_11.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_11.office check_5481e0afd7a1_11.remit = .yes :=
  seen_iff check_5481e0afd7a1_11 e
example : tests check_5481e0afd7a1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十六条（节选）　县级以上人民政府应当采取政策扶持、资金补助等方式，鼓励、支持企业对工业废水在达标排放的基础上进行深度处理，提高水的重复利用率。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_16 : Rule :=
  ⟨"县级以上人民政府", "采取政策扶持、资金补助等方式，鼓励、支持企业对工业废水在达标排放的基础上进行深度处理，提高水的重复利用率", .duty⟩
theorem rule_5481e0afd7a1_16 (e : Evidence) :
    review check_5481e0afd7a1_16 e = finding check_5481e0afd7a1_16.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_16.office check_5481e0afd7a1_16.remit = .yes :=
  seen_iff check_5481e0afd7a1_16 e
example : tests check_5481e0afd7a1_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十七条（节选）　县级以上人民政府应当统筹安排建设城镇污水集中处理设施及其配套管网和再生水利用设施，提高城镇污水的收集率和处理率。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_17 : Rule :=
  ⟨"县级以上人民政府", "统筹安排建设城镇污水集中处理设施及其配套管网和再生水利用设施，提高城镇污水的收集率和处理率", .duty⟩
theorem rule_5481e0afd7a1_17 (e : Evidence) :
    review check_5481e0afd7a1_17 e = finding check_5481e0afd7a1_17.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_17.office check_5481e0afd7a1_17.remit = .yes :=
  seen_iff check_5481e0afd7a1_17 e
example : tests check_5481e0afd7a1_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十条（节选）　城镇污水集中处理设施的运营单位应当保障污水集中处理设施正常运行，确保出水水质符合国家或者自治区规定的排放标准。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_20 : Rule :=
  ⟨"城镇污水集中处理设施的运营单位", "保障污水集中处理设施正常运行，确保出水水质符合国家或者自治区规定的排放标准", .duty⟩
theorem rule_5481e0afd7a1_20 (e : Evidence) :
    review check_5481e0afd7a1_20 e = finding check_5481e0afd7a1_20.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_20.office check_5481e0afd7a1_20.remit = .yes :=
  seen_iff check_5481e0afd7a1_20 e
example : tests check_5481e0afd7a1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十三条（节选）　城镇污水集中处理设施的运营单位和污泥无害化处理处置单位应当无害化处理处置污泥，保证处理处置后的污泥符合国家标准，并对污泥的流向、用途、用量等进行跟踪、记录，并报告城镇排水主管部门、生态环境主管部门。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_23 : Rule :=
  ⟨"城镇污水集中处理设施的运营单位和污泥无害化处理处置单位", "无害化处理处置污泥，保证处理处置后的污泥符合国家标准，并对污泥的流向、用途、用量等进行跟踪、记录，并报告城镇排水主管部门、生态环境主管部门", .duty⟩
theorem rule_5481e0afd7a1_23 (e : Evidence) :
    review check_5481e0afd7a1_23 e = finding check_5481e0afd7a1_23.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_23.office check_5481e0afd7a1_23.remit = .yes :=
  seen_iff check_5481e0afd7a1_23 e
example : tests check_5481e0afd7a1_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十四条（节选）　县级以上人民政府应当根据水资源承载能力和水污染防治要求，优化农村产业结构和发展布局，强化农业的生态系统功能。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_24 : Rule :=
  ⟨"县级以上人民政府", "根据水资源承载能力和水污染防治要求，优化农村产业结构和发展布局，强化农业的生态系统功能", .duty⟩
theorem rule_5481e0afd7a1_24 (e : Evidence) :
    review check_5481e0afd7a1_24 e = finding check_5481e0afd7a1_24.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_24.office check_5481e0afd7a1_24.remit = .yes :=
  seen_iff check_5481e0afd7a1_24 e
example : tests check_5481e0afd7a1_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十五条（节选）　县级以上人民政府应当推动城镇污水收集管网向周边村庄延伸。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_25 : Rule :=
  ⟨"县级以上人民政府", "推动城镇污水收集管网向周边村庄延伸", .duty⟩
theorem rule_5481e0afd7a1_25 (e : Evidence) :
    review check_5481e0afd7a1_25 e = finding check_5481e0afd7a1_25.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_25.office check_5481e0afd7a1_25.remit = .yes :=
  seen_iff check_5481e0afd7a1_25 e
example : tests check_5481e0afd7a1_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十六条（节选）　各级人民政府应当加强农村污水处理设施的建设和运行维护，加大资金投入，保障农村污水处理设施正常运行。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_26 : Rule :=
  ⟨"各级人民政府", "加强农村污水处理设施的建设和运行维护，加大资金投入，保障农村污水处理设施正常运行", .duty⟩
theorem rule_5481e0afd7a1_26 (e : Evidence) :
    review check_5481e0afd7a1_26 e = finding check_5481e0afd7a1_26.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_26.office check_5481e0afd7a1_26.remit = .yes :=
  seen_iff check_5481e0afd7a1_26 e
example : tests check_5481e0afd7a1_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十六条（节选）　县级以上人民政府应当加强人工湿地污水处理工程的保护和管理，采取有效措施保障人工湿地污水处理工程稳定、持续的发挥水体净化功能，减少水污染物排放量。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_36 : Rule :=
  ⟨"县级以上人民政府", "加强人工湿地污水处理工程的保护和管理，采取有效措施保障人工湿地污水处理工程稳定、持续的发挥水体净化功能，减少水污染物排放量", .duty⟩
theorem rule_5481e0afd7a1_36 (e : Evidence) :
    review check_5481e0afd7a1_36 e = finding check_5481e0afd7a1_36.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_36.office check_5481e0afd7a1_36.remit = .yes :=
  seen_iff check_5481e0afd7a1_36 e
example : tests check_5481e0afd7a1_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十七条（节选）　各级人民政府应当组织开展本行政区域的黑臭水体调查和治理工作，建立健全长效机制，制定公布黑臭水体清单，科学制定黑臭水体治理方案，系统推进黑臭水体整治，防止水体返黑返臭。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_37 : Rule :=
  ⟨"各级人民政府", "组织开展本行政区域的黑臭水体调查和治理工作，建立健全长效机制，制定公布黑臭水体清单，科学制定黑臭水体治理方案，系统推进黑臭水体整治，防止水体返黑返臭", .duty⟩
theorem rule_5481e0afd7a1_37 (e : Evidence) :
    review check_5481e0afd7a1_37 e = finding check_5481e0afd7a1_37.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_37.office check_5481e0afd7a1_37.remit = .yes :=
  seen_iff check_5481e0afd7a1_37 e
example : tests check_5481e0afd7a1_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十八条（节选）　入黄河排水沟所在地设区的市、县级人民政府应当加强排水沟综合治理，减少入黄河排水沟的水污染物排放量，确保达到水生态环境质量改善目标。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_38 : Rule :=
  ⟨"入黄河排水沟所在地设区的市、县级人民政府", "加强排水沟综合治理，减少入黄河排水沟的水污染物排放量，确保达到水生态环境质量改善目标", .duty⟩
theorem rule_5481e0afd7a1_38 (e : Evidence) :
    review check_5481e0afd7a1_38 e = finding check_5481e0afd7a1_38.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_38.office check_5481e0afd7a1_38.remit = .yes :=
  seen_iff check_5481e0afd7a1_38 e
example : tests check_5481e0afd7a1_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十条（节选）　县级以上人民政府应当组织有关部门开展水生态环境调查，制定修复方案，采取截污治污、清淤疏浚、湿地修复、生态保护带建设等措施，对水生态系统进行综合治理，保护和修复水生态。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_40 : Rule :=
  ⟨"县级以上人民政府", "组织有关部门开展水生态环境调查，制定修复方案，采取截污治污、清淤疏浚、湿地修复、生态保护带建设等措施，对水生态系统进行综合治理，保护和修复水生态", .duty⟩
theorem rule_5481e0afd7a1_40 (e : Evidence) :
    review check_5481e0afd7a1_40 e = finding check_5481e0afd7a1_40.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_40.office check_5481e0afd7a1_40.remit = .yes :=
  seen_iff check_5481e0afd7a1_40 e
example : tests check_5481e0afd7a1_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十二条（节选）　河流、沟道上游人民政府应当采取措施保证出界断面水质达标。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_42 : Rule :=
  ⟨"河流、沟道上游人民政府", "采取措施保证出界断面水质达标", .duty⟩
theorem rule_5481e0afd7a1_42 (e : Evidence) :
    review check_5481e0afd7a1_42 e = finding check_5481e0afd7a1_42.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_42.office check_5481e0afd7a1_42.remit = .yes :=
  seen_iff check_5481e0afd7a1_42 e
example : tests check_5481e0afd7a1_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十四条（节选）　生态环境主管部门和有关部门应当依法公开水生态环境信息，完善公众参与程序，接受社会监督。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_44 : Rule :=
  ⟨"生态环境主管部门和有关部门", "依法公开水生态环境信息，完善公众参与程序，接受社会监督", .duty⟩
theorem rule_5481e0afd7a1_44 (e : Evidence) :
    review check_5481e0afd7a1_44 e = finding check_5481e0afd7a1_44.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_44.office check_5481e0afd7a1_44.remit = .yes :=
  seen_iff check_5481e0afd7a1_44 e
example : tests check_5481e0afd7a1_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十七条（节选）　跨行政区域河流、湖泊、沟渠、水库所在地人民政府应当建立联席会商制度，相互配合，共享信息，协调跨行政区域水污染防治工作，预防和处置跨行政区域的水污染事件。
机构身份与应办事项记录
-/
def check_5481e0afd7a1_47 : Rule :=
  ⟨"跨行政区域河流、湖泊、沟渠、水库所在地人民政府", "建立联席会商制度，相互配合，共享信息，协调跨行政区域水污染防治工作，预防和处置跨行政区域的水污染事件", .duty⟩
theorem rule_5481e0afd7a1_47 (e : Evidence) :
    review check_5481e0afd7a1_47 e = finding check_5481e0afd7a1_47.role true ↔ e.sameCase = true ∧
    e.identity check_5481e0afd7a1_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5481e0afd7a1_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5481e0afd7a1_47.office check_5481e0afd7a1_47.remit = .yes :=
  seen_iff check_5481e0afd7a1_47 e
example : tests check_5481e0afd7a1_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第四条（节选）　县级以上人民政府应当将水资源的保护、开发、利用、节约纳入国民经济和社会发展规划，并增加水资源管理财政投入。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_4 : Rule :=
  ⟨"县级以上人民政府", "将水资源的保护、开发、利用、节约纳入国民经济和社会发展规划，并增加水资源管理财政投入", .duty⟩
theorem rule_6c459d7cdb52_4 (e : Evidence) :
    review check_6c459d7cdb52_4 e = finding check_6c459d7cdb52_4.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_4.office check_6c459d7cdb52_4.remit = .yes :=
  seen_iff check_6c459d7cdb52_4 e
example : tests check_6c459d7cdb52_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第五条（节选）　县级以上人民政府应当实行水资源刚性约束制度，坚持生态优先、绿色发展，落实以水定城、以水定地、以水定人、以水定产原则，构建与水资源承载能力相适应的国土空间开发保护格局和产业布局。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_5 : Rule :=
  ⟨"县级以上人民政府", "实行水资源刚性约束制度，坚持生态优先、绿色发展，落实以水定城、以水定地、以水定人、以水定产原则，构建与水资源承载能力相适应的国土空间开发保护格局和产业布局", .duty⟩
theorem rule_6c459d7cdb52_5 (e : Evidence) :
    review check_6c459d7cdb52_5 e = finding check_6c459d7cdb52_5.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_5.office check_6c459d7cdb52_5.remit = .yes :=
  seen_iff check_6c459d7cdb52_5 e
example : tests check_6c459d7cdb52_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第六条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
机构身份与职责记录
-/
def check_6c459d7cdb52_6 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域内水资源的统一管理和监督工作", .responsible⟩
theorem rule_6c459d7cdb52_6 (e : Evidence) :
    review check_6c459d7cdb52_6 e = finding check_6c459d7cdb52_6.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_6.office check_6c459d7cdb52_6.remit = .yes :=
  seen_iff check_6c459d7cdb52_6 e
example : tests check_6c459d7cdb52_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第七条（节选）　各级人民政府应当加强基本水情、水资源节约、保护知识的宣传和普及工作，提高公民水资源保护和节约用水意识。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_7 : Rule :=
  ⟨"各级人民政府", "加强基本水情、水资源节约、保护知识的宣传和普及工作，提高公民水资源保护和节约用水意识", .duty⟩
theorem rule_6c459d7cdb52_7 (e : Evidence) :
    review check_6c459d7cdb52_7 e = finding check_6c459d7cdb52_7.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_7.office check_6c459d7cdb52_7.remit = .yes :=
  seen_iff check_6c459d7cdb52_7 e
example : tests check_6c459d7cdb52_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
