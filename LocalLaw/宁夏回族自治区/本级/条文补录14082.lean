import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十三条（节选）　设立人民调解委员会的单位和相关行业主管部门应当依法为其开展工作提供办公条件和必要的工作经费。
机构身份与应办事项记录
-/
def check_ccf5c4647fde_33 : Rule :=
  ⟨"设立人民调解委员会的单位和相关行业主管部门", "依法为其开展工作提供办公条件和必要的工作经费", .duty⟩
theorem rule_ccf5c4647fde_33 (e : Evidence) :
    review check_ccf5c4647fde_33 e = finding check_ccf5c4647fde_33.role true ↔ e.sameCase = true ∧
    e.identity check_ccf5c4647fde_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccf5c4647fde_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccf5c4647fde_33.office check_ccf5c4647fde_33.remit = .yes :=
  seen_iff check_ccf5c4647fde_33 e
example : tests check_ccf5c4647fde_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三条（节选）　县级以上人民政府应当建立健全价格调控机制和政府定价制度，保持价格总水平基本稳定，促进公平、公开、合法的市场竞争，营造良好价格环境。
机构身份与应办事项记录
-/
def check_3496d91579d0_3 : Rule :=
  ⟨"县级以上人民政府", "建立健全价格调控机制和政府定价制度，保持价格总水平基本稳定，促进公平、公开、合法的市场竞争，营造良好价格环境", .duty⟩
theorem rule_3496d91579d0_3 (e : Evidence) :
    review check_3496d91579d0_3 e = finding check_3496d91579d0_3.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_3.office check_3496d91579d0_3.remit = .yes :=
  seen_iff check_3496d91579d0_3 e
example : tests check_3496d91579d0_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第七条（节选）　公用事业和公益性服务的经营者应当按照规定公开成本。
机构身份与应办事项记录
-/
def check_3496d91579d0_7 : Rule :=
  ⟨"公用事业和公益性服务的经营者", "按照规定公开成本", .duty⟩
theorem rule_3496d91579d0_7 (e : Evidence) :
    review check_3496d91579d0_7 e = finding check_3496d91579d0_7.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_7.office check_3496d91579d0_7.remit = .yes :=
  seen_iff check_3496d91579d0_7 e
example : tests check_3496d91579d0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十三条（节选）　行业组织应当加强价格自律，引导本行业经营者公平竞争，维护市场价格秩序。
机构身份与应办事项记录
-/
def check_3496d91579d0_13 : Rule :=
  ⟨"行业组织", "加强价格自律，引导本行业经营者公平竞争，维护市场价格秩序", .duty⟩
theorem rule_3496d91579d0_13 (e : Evidence) :
    review check_3496d91579d0_13 e = finding check_3496d91579d0_13.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_13.office check_3496d91579d0_13.remit = .yes :=
  seen_iff check_3496d91579d0_13 e
example : tests check_3496d91579d0_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十条（节选）　政府定价机构应当对实行政府指导价或者政府定价的商品和服务进行价格跟踪调查、评估。
机构身份与应办事项记录
-/
def check_3496d91579d0_20 : Rule :=
  ⟨"政府定价机构", "对实行政府指导价或者政府定价的商品和服务进行价格跟踪调查、评估", .duty⟩
theorem rule_3496d91579d0_20 (e : Evidence) :
    review check_3496d91579d0_20 e = finding check_3496d91579d0_20.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_20.office check_3496d91579d0_20.remit = .yes :=
  seen_iff check_3496d91579d0_20 e
example : tests check_3496d91579d0_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十三条（节选）　县级以上人民政府应当根据经济发展需要和社会承受能力，确定市场价格总水平调控目标，列入国民经济和社会发展计划。
机构身份与应办事项记录
-/
def check_3496d91579d0_23 : Rule :=
  ⟨"县级以上人民政府", "根据经济发展需要和社会承受能力，确定市场价格总水平调控目标，列入国民经济和社会发展计划", .duty⟩
theorem rule_3496d91579d0_23 (e : Evidence) :
    review check_3496d91579d0_23 e = finding check_3496d91579d0_23.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_23.office check_3496d91579d0_23.remit = .yes :=
  seen_iff check_3496d91579d0_23 e
example : tests check_3496d91579d0_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十四条（节选）　县级以上人民政府应当建立重要农产品储备制度，落实储备资金，实行价格支持政策，调控市场价格。
机构身份与应办事项记录
-/
def check_3496d91579d0_24 : Rule :=
  ⟨"县级以上人民政府", "建立重要农产品储备制度，落实储备资金，实行价格支持政策，调控市场价格", .duty⟩
theorem rule_3496d91579d0_24 (e : Evidence) :
    review check_3496d91579d0_24 e = finding check_3496d91579d0_24.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_24.office check_3496d91579d0_24.remit = .yes :=
  seen_iff check_3496d91579d0_24 e
example : tests check_3496d91579d0_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十六条（节选）　县级以上人民政府应当建立社会救助、保障标准与物价上涨挂钩联动机制，保障低收入群体基本生活不受物价上涨影响。
机构身份与应办事项记录
-/
def check_3496d91579d0_26 : Rule :=
  ⟨"县级以上人民政府", "建立社会救助、保障标准与物价上涨挂钩联动机制，保障低收入群体基本生活不受物价上涨影响", .duty⟩
theorem rule_3496d91579d0_26 (e : Evidence) :
    review check_3496d91579d0_26 e = finding check_3496d91579d0_26.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_26.office check_3496d91579d0_26.remit = .yes :=
  seen_iff check_3496d91579d0_26 e
example : tests check_3496d91579d0_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十九条（节选）　价格主管部门应当加强价格监督管理，及时预防、制止和查处价格违法行为，促进统一开放、竞争有序的市场体系形成。
机构身份与应办事项记录
-/
def check_3496d91579d0_29 : Rule :=
  ⟨"价格主管部门", "加强价格监督管理，及时预防、制止和查处价格违法行为，促进统一开放、竞争有序的市场体系形成", .duty⟩
theorem rule_3496d91579d0_29 (e : Evidence) :
    review check_3496d91579d0_29 e = finding check_3496d91579d0_29.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_29.office check_3496d91579d0_29.remit = .yes :=
  seen_iff check_3496d91579d0_29 e
example : tests check_3496d91579d0_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十二条（节选）　价格主管部门应当建立健全经营者价格信用档案，完善信息披露、价格承诺、失信惩戒等制度，引导经营者诚信自律。
机构身份与应办事项记录
-/
def check_3496d91579d0_32 : Rule :=
  ⟨"价格主管部门", "建立健全经营者价格信用档案，完善信息披露、价格承诺、失信惩戒等制度，引导经营者诚信自律", .duty⟩
theorem rule_3496d91579d0_32 (e : Evidence) :
    review check_3496d91579d0_32 e = finding check_3496d91579d0_32.role true ↔ e.sameCase = true ∧
    e.identity check_3496d91579d0_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3496d91579d0_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3496d91579d0_32.office check_3496d91579d0_32.remit = .yes :=
  seen_iff check_3496d91579d0_32 e
example : tests check_3496d91579d0_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十三条（节选）　职工（代表）大会会议应当有三分之二以上的职工（代表）出席方能进行。
机构身份与应办事项记录
-/
def check_aa984d44aca1_13 : Rule :=
  ⟨"职工（代表）大会会议", "有三分之二以上的职工（代表）出席方能进行", .duty⟩
theorem rule_aa984d44aca1_13 (e : Evidence) :
    review check_aa984d44aca1_13 e = finding check_aa984d44aca1_13.role true ↔ e.sameCase = true ∧
    e.identity check_aa984d44aca1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa984d44aca1_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa984d44aca1_13.office check_aa984d44aca1_13.remit = .yes :=
  seen_iff check_aa984d44aca1_13 e
example : tests check_aa984d44aca1_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十三条（节选）　人力资源和社会保障行政主管部门应当将企业实行民主管理情况纳入劳动保障监察的内容，并列入企业守法诚信档案。
机构身份与应办事项记录
-/
def check_aa984d44aca1_33 : Rule :=
  ⟨"人力资源和社会保障行政主管部门", "将企业实行民主管理情况纳入劳动保障监察的内容，并列入企业守法诚信档案", .duty⟩
theorem rule_aa984d44aca1_33 (e : Evidence) :
    review check_aa984d44aca1_33 e = finding check_aa984d44aca1_33.role true ↔ e.sameCase = true ∧
    e.identity check_aa984d44aca1_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa984d44aca1_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa984d44aca1_33.office check_aa984d44aca1_33.remit = .yes :=
  seen_iff check_aa984d44aca1_33 e
example : tests check_aa984d44aca1_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五条（节选）　各级人民政府应当建立健全统筹协调督促机制，完善优化营商环境政策措施，解决优化营商环境工作中的重大问题，将优化营商环境工作纳入高质量发展考核和效能目标管理考核。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_5 : Rule :=
  ⟨"各级人民政府", "建立健全统筹协调督促机制，完善优化营商环境政策措施，解决优化营商环境工作中的重大问题，将优化营商环境工作纳入高质量发展考核和效能目标管理考核", .duty⟩
theorem rule_5c38f80eb4a8_5 (e : Evidence) :
    review check_5c38f80eb4a8_5 e = finding check_5c38f80eb4a8_5.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_5.office check_5c38f80eb4a8_5.remit = .yes :=
  seen_iff check_5c38f80eb4a8_5 e
example : tests check_5c38f80eb4a8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六条（节选）　设区的市、县（市、区）人民政府确定的部门负责本行政区域内的优化营商环境工作。
机构身份与职责记录
-/
def check_5c38f80eb4a8_6 : Rule :=
  ⟨"设区的市、县（市、区）人民政府确定的部门", "本行政区域内的优化营商环境工作", .responsible⟩
theorem rule_5c38f80eb4a8_6 (e : Evidence) :
    review check_5c38f80eb4a8_6 e = finding check_5c38f80eb4a8_6.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_6.office check_5c38f80eb4a8_6.remit = .yes :=
  seen_iff check_5c38f80eb4a8_6 e
example : tests check_5c38f80eb4a8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当建立健全营商环境投诉举报和查处机制，畅通政务服务专线、政务服务平台等营商环境投诉举报渠道，对损害营商环境的行为依法查处，典型案件予以曝光。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全营商环境投诉举报和查处机制，畅通政务服务专线、政务服务平台等营商环境投诉举报渠道，对损害营商环境的行为依法查处，典型案件予以曝光", .duty⟩
theorem rule_5c38f80eb4a8_9 (e : Evidence) :
    review check_5c38f80eb4a8_9 e = finding check_5c38f80eb4a8_9.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_9.office check_5c38f80eb4a8_9.remit = .yes :=
  seen_iff check_5c38f80eb4a8_9 e
example : tests check_5c38f80eb4a8_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十二条（节选）　各级人民政府和有关部门应当保障各类市场主体依法平等适用改革发展创新政策，营造公平竞争的市场环境。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_12 : Rule :=
  ⟨"各级人民政府和有关部门", "保障各类市场主体依法平等适用改革发展创新政策，营造公平竞争的市场环境", .duty⟩
theorem rule_5c38f80eb4a8_12 (e : Evidence) :
    review check_5c38f80eb4a8_12 e = finding check_5c38f80eb4a8_12.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_12.office check_5c38f80eb4a8_12.remit = .yes :=
  seen_iff check_5c38f80eb4a8_12 e
example : tests check_5c38f80eb4a8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十五条（节选）　县级以上人民政府和有关部门应当实行企业开办全程网办，推进营业执照、印章制作、发票和税控设备申领、社保登记、住房公积金缴存登记、银行预约开户等业务一次性办理，优化登记办理流程。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_15 : Rule :=
  ⟨"县级以上人民政府和有关部门", "实行企业开办全程网办，推进营业执照、印章制作、发票和税控设备申领、社保登记、住房公积金缴存登记、银行预约开户等业务一次性办理，优化登记办理流程", .duty⟩
theorem rule_5c38f80eb4a8_15 (e : Evidence) :
    review check_5c38f80eb4a8_15 e = finding check_5c38f80eb4a8_15.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_15.office check_5c38f80eb4a8_15.remit = .yes :=
  seen_iff check_5c38f80eb4a8_15 e
example : tests check_5c38f80eb4a8_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当执行国家减税降费政策，及时研究解决减税降费政策落实中的具体问题，确保政策全面、及时惠及各类市场主体。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_19 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "执行国家减税降费政策，及时研究解决减税降费政策落实中的具体问题，确保政策全面、及时惠及各类市场主体", .duty⟩
theorem rule_5c38f80eb4a8_19 (e : Evidence) :
    review check_5c38f80eb4a8_19 e = finding check_5c38f80eb4a8_19.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_19.office check_5c38f80eb4a8_19.remit = .yes :=
  seen_iff check_5c38f80eb4a8_19 e
example : tests check_5c38f80eb4a8_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门应当加强对市场主体的知识产权保护，建立健全知识产权快速协同保护机制和知识产权维权援助机制。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_22 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强对市场主体的知识产权保护，建立健全知识产权快速协同保护机制和知识产权维权援助机制", .duty⟩
theorem rule_5c38f80eb4a8_22 (e : Evidence) :
    review check_5c38f80eb4a8_22 e = finding check_5c38f80eb4a8_22.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_22.office check_5c38f80eb4a8_22.remit = .yes :=
  seen_iff check_5c38f80eb4a8_22 e
example : tests check_5c38f80eb4a8_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_23 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制", .duty⟩
theorem rule_5c38f80eb4a8_23 (e : Evidence) :
    review check_5c38f80eb4a8_23 e = finding check_5c38f80eb4a8_23.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_23.office check_5c38f80eb4a8_23.remit = .yes :=
  seen_iff check_5c38f80eb4a8_23 e
example : tests check_5c38f80eb4a8_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府可以根据需要设立破产费用专项资金，用于破产企业的司法处置。
机构身份与可选事项记录
-/
def check_5c38f80eb4a8_27 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "根据需要设立破产费用专项资金，用于破产企业的司法处置", .permission⟩
theorem rule_5c38f80eb4a8_27 (e : Evidence) :
    review check_5c38f80eb4a8_27 e = finding check_5c38f80eb4a8_27.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_27.office check_5c38f80eb4a8_27.remit = .yes :=
  seen_iff check_5c38f80eb4a8_27 e
example : tests check_5c38f80eb4a8_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十八条（节选）　县级以上人民政府应当组织编制行政许可事项清单，向社会公布并及时进行调整。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_28 : Rule :=
  ⟨"县级以上人民政府", "组织编制行政许可事项清单，向社会公布并及时进行调整", .duty⟩
theorem rule_5c38f80eb4a8_28 (e : Evidence) :
    review check_5c38f80eb4a8_28 e = finding check_5c38f80eb4a8_28.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_28.office check_5c38f80eb4a8_28.remit = .yes :=
  seen_iff check_5c38f80eb4a8_28 e
example : tests check_5c38f80eb4a8_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十九条（节选）　各级人民政府和有关部门应当按照减材料、减流程、减时限、减费用、优服务的要求，推进政务服务标准化、规范化、便利化建设，规范政务服务。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_29 : Rule :=
  ⟨"各级人民政府和有关部门", "按照减材料、减流程、减时限、减费用、优服务的要求，推进政务服务标准化、规范化、便利化建设，规范政务服务", .duty⟩
theorem rule_5c38f80eb4a8_29 (e : Evidence) :
    review check_5c38f80eb4a8_29 e = finding check_5c38f80eb4a8_29.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_29.office check_5c38f80eb4a8_29.remit = .yes :=
  seen_iff check_5c38f80eb4a8_29 e
example : tests check_5c38f80eb4a8_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十条（节选）　各级人民政府应当建立健全自治区、设区的市、县（市、区）、乡镇（街道）、村（社区）五级政务服务体系，推进乡镇（街道）、村（社区）便民服务机构规范化建设。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_30 : Rule :=
  ⟨"各级人民政府", "建立健全自治区、设区的市、县（市、区）、乡镇（街道）、村（社区）五级政务服务体系，推进乡镇（街道）、村（社区）便民服务机构规范化建设", .duty⟩
theorem rule_5c38f80eb4a8_30 (e : Evidence) :
    review check_5c38f80eb4a8_30 e = finding check_5c38f80eb4a8_30.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_30.office check_5c38f80eb4a8_30.remit = .yes :=
  seen_iff check_5c38f80eb4a8_30 e
example : tests check_5c38f80eb4a8_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当深化投资审批制度改革，建立健全投资项目部门协同工作机制，优化投资项目审批流程，实行相关审批在线并联办理。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_35 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "深化投资审批制度改革，建立健全投资项目部门协同工作机制，优化投资项目审批流程，实行相关审批在线并联办理", .duty⟩
theorem rule_5c38f80eb4a8_35 (e : Evidence) :
    review check_5c38f80eb4a8_35 e = finding check_5c38f80eb4a8_35.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_35.office check_5c38f80eb4a8_35.remit = .yes :=
  seen_iff check_5c38f80eb4a8_35 e
example : tests check_5c38f80eb4a8_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当深化工程建设项目审批制度改革，编制并公布覆盖行政许可等审批事项和技术审查、中介服务、市政公用服务以及备案等其他类型事项的全流程审批事项清单，并通过工程建设项目审批系统进行审批。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "深化工程建设项目审批制度改革，编制并公布覆盖行政许可等审批事项和技术审查、中介服务、市政公用服务以及备案等其他类型事项的全流程审批事项清单，并通过工程建设项目审批系统进行审批", .duty⟩
theorem rule_5c38f80eb4a8_36 (e : Evidence) :
    review check_5c38f80eb4a8_36 e = finding check_5c38f80eb4a8_36.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_36.office check_5c38f80eb4a8_36.remit = .yes :=
  seen_iff check_5c38f80eb4a8_36 e
example : tests check_5c38f80eb4a8_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十八条（节选）　县级以上人民政府应当组织编制并公布行政审批中介服务事项清单。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_38 : Rule :=
  ⟨"县级以上人民政府", "组织编制并公布行政审批中介服务事项清单", .duty⟩
theorem rule_5c38f80eb4a8_38 (e : Evidence) :
    review check_5c38f80eb4a8_38 e = finding check_5c38f80eb4a8_38.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_38.office check_5c38f80eb4a8_38.remit = .yes :=
  seen_iff check_5c38f80eb4a8_38 e
example : tests check_5c38f80eb4a8_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十九条（节选）　税务机关应当精简办税流程和材料，公开涉税事项办理时限，推行相关税费合并申报及缴纳，推广使用电子发票，实现全程网上办税。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_39 : Rule :=
  ⟨"税务机关", "精简办税流程和材料，公开涉税事项办理时限，推行相关税费合并申报及缴纳，推广使用电子发票，实现全程网上办税", .duty⟩
theorem rule_5c38f80eb4a8_39 (e : Evidence) :
    review check_5c38f80eb4a8_39 e = finding check_5c38f80eb4a8_39.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_39.office check_5c38f80eb4a8_39.remit = .yes :=
  seen_iff check_5c38f80eb4a8_39 e
example : tests check_5c38f80eb4a8_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十条（节选）　不动产登记机构应当实行不动产登记、交易和缴税业务一窗受理、并行办理，推进水、电、气、热、通信与不动产登记同步办理过户，为市场主体提供便利服务。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_40 : Rule :=
  ⟨"不动产登记机构", "实行不动产登记、交易和缴税业务一窗受理、并行办理，推进水、电、气、热、通信与不动产登记同步办理过户，为市场主体提供便利服务", .duty⟩
theorem rule_5c38f80eb4a8_40 (e : Evidence) :
    review check_5c38f80eb4a8_40 e = finding check_5c38f80eb4a8_40.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_40.office check_5c38f80eb4a8_40.remit = .yes :=
  seen_iff check_5c38f80eb4a8_40 e
example : tests check_5c38f80eb4a8_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十五条（节选）　县级以上人民政府人力资源社会保障部门应当优化人力资源管理服务，建立人力资源信息共享平台，促进人力资源合理流动和优化配置。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_45 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门", "优化人力资源管理服务，建立人力资源信息共享平台，促进人力资源合理流动和优化配置", .duty⟩
theorem rule_5c38f80eb4a8_45 (e : Evidence) :
    review check_5c38f80eb4a8_45 e = finding check_5c38f80eb4a8_45.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_45.office check_5c38f80eb4a8_45.remit = .yes :=
  seen_iff check_5c38f80eb4a8_45 e
example : tests check_5c38f80eb4a8_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十七条（节选）　县级以上人民政府应当持续改善生态环境质量，加强园林、绿地、水系、休闲运动等基础设施建设，提升城市品位，提高生活质量，促进人与城市和谐，建设宜居宜业的城市环境和生态环境。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_47 : Rule :=
  ⟨"县级以上人民政府", "持续改善生态环境质量，加强园林、绿地、水系、休闲运动等基础设施建设，提升城市品位，提高生活质量，促进人与城市和谐，建设宜居宜业的城市环境和生态环境", .duty⟩
theorem rule_5c38f80eb4a8_47 (e : Evidence) :
    review check_5c38f80eb4a8_47 e = finding check_5c38f80eb4a8_47.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_47.office check_5c38f80eb4a8_47.remit = .yes :=
  seen_iff check_5c38f80eb4a8_47 e
example : tests check_5c38f80eb4a8_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当完善交通基础设施布局，推动区域交通一体化，实现多种交通方式互联互通，推动绿色交通发展，畅通物流运输，提高交通运输公共服务均等化水平。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_48 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "完善交通基础设施布局，推动区域交通一体化，实现多种交通方式互联互通，推动绿色交通发展，畅通物流运输，提高交通运输公共服务均等化水平", .duty⟩
theorem rule_5c38f80eb4a8_48 (e : Evidence) :
    review check_5c38f80eb4a8_48 e = finding check_5c38f80eb4a8_48.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_48.office check_5c38f80eb4a8_48.remit = .yes :=
  seen_iff check_5c38f80eb4a8_48 e
example : tests check_5c38f80eb4a8_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门应当建立健全创新创业创造扶持政策和激励措施，加大科技创新投入，鼓励支持单位和个人加强重点产业、生态保护、民生保障等关键核心技术研究攻关，发展创新创业创造孵化服务。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_49 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全创新创业创造扶持政策和激励措施，加大科技创新投入，鼓励支持单位和个人加强重点产业、生态保护、民生保障等关键核心技术研究攻关，发展创新创业创造孵化服务", .duty⟩
theorem rule_5c38f80eb4a8_49 (e : Evidence) :
    review check_5c38f80eb4a8_49 e = finding check_5c38f80eb4a8_49.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_49.office check_5c38f80eb4a8_49.remit = .yes :=
  seen_iff check_5c38f80eb4a8_49 e
example : tests check_5c38f80eb4a8_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十条（节选）　县级以上人民政府及其有关部门应当推行政策兑现事项集成服务模式，编制并公布惠企政策清单，精准推送惠企政策，保障各项惠企政策落实。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_50 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推行政策兑现事项集成服务模式，编制并公布惠企政策清单，精准推送惠企政策，保障各项惠企政策落实", .duty⟩
theorem rule_5c38f80eb4a8_50 (e : Evidence) :
    review check_5c38f80eb4a8_50 e = finding check_5c38f80eb4a8_50.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_50.office check_5c38f80eb4a8_50.remit = .yes :=
  seen_iff check_5c38f80eb4a8_50 e
example : tests check_5c38f80eb4a8_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十四条（节选）　县级以上人民政府应当组织编制监管事项目录清单，向社会公布并及时进行调整，依法对市场主体进行监管。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_54 : Rule :=
  ⟨"县级以上人民政府", "组织编制监管事项目录清单，向社会公布并及时进行调整，依法对市场主体进行监管", .duty⟩
theorem rule_5c38f80eb4a8_54 (e : Evidence) :
    review check_5c38f80eb4a8_54 e = finding check_5c38f80eb4a8_54.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_54.office check_5c38f80eb4a8_54.remit = .yes :=
  seen_iff check_5c38f80eb4a8_54 e
example : tests check_5c38f80eb4a8_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门应当按照国家监管规则和标准体系，建立健全地方监管规则和标准体系，并向社会公布，优化监管执法环境。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_55 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "按照国家监管规则和标准体系，建立健全地方监管规则和标准体系，并向社会公布，优化监管执法环境", .duty⟩
theorem rule_5c38f80eb4a8_55 (e : Evidence) :
    review check_5c38f80eb4a8_55 e = finding check_5c38f80eb4a8_55.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_55.office check_5c38f80eb4a8_55.remit = .yes :=
  seen_iff check_5c38f80eb4a8_55 e
example : tests check_5c38f80eb4a8_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门应当构建以信用为基础的新型监管机制，强化信用监管的支撑保障和实施，提升信用监管效能。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_56 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "构建以信用为基础的新型监管机制，强化信用监管的支撑保障和实施，提升信用监管效能", .duty⟩
theorem rule_5c38f80eb4a8_56 (e : Evidence) :
    review check_5c38f80eb4a8_56 e = finding check_5c38f80eb4a8_56.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_56.office check_5c38f80eb4a8_56.remit = .yes :=
  seen_iff check_5c38f80eb4a8_56 e
example : tests check_5c38f80eb4a8_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四条（节选）　县级以上人民政府应当将体育事业纳入国民经济和社会发展规划，建立健全工作协调机制，统筹部署体育工作。
机构身份与应办事项记录
-/
def check_d998ad322815_4 : Rule :=
  ⟨"县级以上人民政府", "将体育事业纳入国民经济和社会发展规划，建立健全工作协调机制，统筹部署体育工作", .duty⟩
theorem rule_d998ad322815_4 (e : Evidence) :
    review check_d998ad322815_4 e = finding check_d998ad322815_4.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_4.office check_d998ad322815_4.remit = .yes :=
  seen_iff check_d998ad322815_4 e
example : tests check_d998ad322815_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当根据所联系服务群体的特点，组织开展有针对性的体育活动。
机构身份与应办事项记录
-/
def check_d998ad322815_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "根据所联系服务群体的特点，组织开展有针对性的体育活动", .duty⟩
theorem rule_d998ad322815_6 (e : Evidence) :
    review check_d998ad322815_6 e = finding check_d998ad322815_6.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_6.office check_d998ad322815_6.remit = .yes :=
  seen_iff check_d998ad322815_6 e
example : tests check_d998ad322815_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当发掘、整理、保护、推广和创新优秀民族、民间、民俗传统体育项目，加强传统体育类非物质文化遗产传承、保护和发展。
机构身份与应办事项记录
-/
def check_d998ad322815_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "发掘、整理、保护、推广和创新优秀民族、民间、民俗传统体育项目，加强传统体育类非物质文化遗产传承、保护和发展", .duty⟩
theorem rule_d998ad322815_7 (e : Evidence) :
    review check_d998ad322815_7 e = finding check_d998ad322815_7.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_7.office check_d998ad322815_7.remit = .yes :=
  seen_iff check_d998ad322815_7 e
example : tests check_d998ad322815_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十条（节选）　各级人民政府应当完善全民健身公共服务体系，在场地、设施和安全等方面加强保障，鼓励和支持公民参加健身活动，促进全民健身与全民健康深度融合。
机构身份与应办事项记录
-/
def check_d998ad322815_10 : Rule :=
  ⟨"各级人民政府", "完善全民健身公共服务体系，在场地、设施和安全等方面加强保障，鼓励和支持公民参加健身活动，促进全民健身与全民健康深度融合", .duty⟩
theorem rule_d998ad322815_10 (e : Evidence) :
    review check_d998ad322815_10 e = finding check_d998ad322815_10.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_10.office check_d998ad322815_10.remit = .yes :=
  seen_iff check_d998ad322815_10 e
example : tests check_d998ad322815_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十三条（节选）　县级以上人民政府体育行政部门应当加强科学健身宣传和指导，倡导科学健身理念，提升公民体育素养。
机构身份与应办事项记录
-/
def check_d998ad322815_13 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "加强科学健身宣传和指导，倡导科学健身理念，提升公民体育素养", .duty⟩
theorem rule_d998ad322815_13 (e : Evidence) :
    review check_d998ad322815_13 e = finding check_d998ad322815_13.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_13.office check_d998ad322815_13.remit = .yes :=
  seen_iff check_d998ad322815_13 e
example : tests check_d998ad322815_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十四条（节选）　县级以上人民政府体育行政部门应当建立和完善社会体育指导员激励机制，加强社会体育指导员队伍建设。
机构身份与应办事项记录
-/
def check_d998ad322815_14 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "建立和完善社会体育指导员激励机制，加强社会体育指导员队伍建设", .duty⟩
theorem rule_d998ad322815_14 (e : Evidence) :
    review check_d998ad322815_14 e = finding check_d998ad322815_14.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_14.office check_d998ad322815_14.remit = .yes :=
  seen_iff check_d998ad322815_14 e
example : tests check_d998ad322815_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十五条（节选）　机关、企业事业单位和其他组织应当结合各自实际，组织开展工间（前）操等健身活动，并为职工健身活动合理配备场地设施。
机构身份与应办事项记录
-/
def check_d998ad322815_15 : Rule :=
  ⟨"机关、企业事业单位和其他组织", "结合各自实际，组织开展工间（前）操等健身活动，并为职工健身活动合理配备场地设施", .duty⟩
theorem rule_d998ad322815_15 (e : Evidence) :
    review check_d998ad322815_15 e = finding check_d998ad322815_15.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_15.office check_d998ad322815_15.remit = .yes :=
  seen_iff check_d998ad322815_15 e
example : tests check_d998ad322815_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十六条（节选）　各级人民政府应当采取措施，推进场地设施适儿化、适老化、无障碍化改造，为未成年人、妇女、老年人、残疾人参加全民健身活动提供便利和保障。
机构身份与应办事项记录
-/
def check_d998ad322815_16 : Rule :=
  ⟨"各级人民政府", "采取措施，推进场地设施适儿化、适老化、无障碍化改造，为未成年人、妇女、老年人、残疾人参加全民健身活动提供便利和保障", .duty⟩
theorem rule_d998ad322815_16 (e : Evidence) :
    review check_d998ad322815_16 e = finding check_d998ad322815_16.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_16.office check_d998ad322815_16.remit = .yes :=
  seen_iff check_d998ad322815_16 e
example : tests check_d998ad322815_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十七条（节选）　县级以上人民政府应当落实国家青少年和学校体育活动促进计划，坚持体育和教育融合发展，健全青少年和学校体育工作制度，组织、引导青少年参加体育活动，预防和控制青少年近视、肥胖等不良健康状况，促进青少年身心健康和体魄强健。
机构身份与应办事项记录
-/
def check_d998ad322815_17 : Rule :=
  ⟨"县级以上人民政府", "落实国家青少年和学校体育活动促进计划，坚持体育和教育融合发展，健全青少年和学校体育工作制度，组织、引导青少年参加体育活动，预防和控制青少年近视、肥胖等不良健康状况，促进青少年身心健康和体魄强健", .duty⟩
theorem rule_d998ad322815_17 (e : Evidence) :
    review check_d998ad322815_17 e = finding check_d998ad322815_17.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_17.office check_d998ad322815_17.remit = .yes :=
  seen_iff check_d998ad322815_17 e
example : tests check_d998ad322815_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十八条（节选）　教育督导机构应当将学生体质健康状况、素质测评情况等纳入教育督导评估范围，将学生体质健康状况作为评价学校教育质量的重要指标。
机构身份与应办事项记录
-/
def check_d998ad322815_18 : Rule :=
  ⟨"教育督导机构", "将学生体质健康状况、素质测评情况等纳入教育督导评估范围，将学生体质健康状况作为评价学校教育质量的重要指标", .duty⟩
theorem rule_d998ad322815_18 (e : Evidence) :
    review check_d998ad322815_18 e = finding check_d998ad322815_18.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_18.office check_d998ad322815_18.remit = .yes :=
  seen_iff check_d998ad322815_18 e
example : tests check_d998ad322815_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十条（节选）　县级以上人民政府教育行政部门和学校应当按照国家有关规定，配备合格的体育教师，在职务晋升、职称评审、教学科研成果评定等方面，保障体育教师享受与其他学科教师同等待遇。
机构身份与应办事项记录
-/
def check_d998ad322815_20 : Rule :=
  ⟨"县级以上人民政府教育行政部门和学校", "按照国家有关规定，配备合格的体育教师，在职务晋升、职称评审、教学科研成果评定等方面，保障体育教师享受与其他学科教师同等待遇", .duty⟩
theorem rule_d998ad322815_20 (e : Evidence) :
    review check_d998ad322815_20 e = finding check_d998ad322815_20.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_20.office check_d998ad322815_20.remit = .yes :=
  seen_iff check_d998ad322815_20 e
example : tests check_d998ad322815_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十一条（节选）　县级以上人民政府教育行政部门和学校应当按照国家有关标准，配备体育场地、设施和器材，并定期进行检查、维护，适时予以更新。
机构身份与应办事项记录
-/
def check_d998ad322815_21 : Rule :=
  ⟨"县级以上人民政府教育行政部门和学校", "按照国家有关标准，配备体育场地、设施和器材，并定期进行检查、维护，适时予以更新", .duty⟩
theorem rule_d998ad322815_21 (e : Evidence) :
    review check_d998ad322815_21 e = finding check_d998ad322815_21.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_21.office check_d998ad322815_21.remit = .yes :=
  seen_iff check_d998ad322815_21 e
example : tests check_d998ad322815_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十三条（节选）　县级以上人民政府体育行政部门应当采取措施，扶持、保障体育组织发展。
机构身份与应办事项记录
-/
def check_d998ad322815_33 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "采取措施，扶持、保障体育组织发展", .duty⟩
theorem rule_d998ad322815_33 (e : Evidence) :
    review check_d998ad322815_33 e = finding check_d998ad322815_33.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_33.office check_d998ad322815_33.remit = .yes :=
  seen_iff check_d998ad322815_33 e
example : tests check_d998ad322815_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十四条（节选）　单项体育协会应当完善内部治理结构，建立健全自律规范，加强诚信建设，提升内部治理水平和公共服务能力，维护会员合法权益。
机构身份与应办事项记录
-/
def check_d998ad322815_34 : Rule :=
  ⟨"单项体育协会", "完善内部治理结构，建立健全自律规范，加强诚信建设，提升内部治理水平和公共服务能力，维护会员合法权益", .duty⟩
theorem rule_d998ad322815_34 (e : Evidence) :
    review check_d998ad322815_34 e = finding check_d998ad322815_34.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_34.office check_d998ad322815_34.remit = .yes :=
  seen_iff check_d998ad322815_34 e
example : tests check_d998ad322815_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十五条（节选）　县级以上人民政府体育行政部门应当引导自治性体育组织加强建设，鼓励发展青少年体育俱乐部、社区健身组织、健身站点等各类自治性体育组织。
机构身份与应办事项记录
-/
def check_d998ad322815_35 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "引导自治性体育组织加强建设，鼓励发展青少年体育俱乐部、社区健身组织、健身站点等各类自治性体育组织", .duty⟩
theorem rule_d998ad322815_35 (e : Evidence) :
    review check_d998ad322815_35 e = finding check_d998ad322815_35.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_35.office check_d998ad322815_35.remit = .yes :=
  seen_iff check_d998ad322815_35 e
example : tests check_d998ad322815_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十六条（节选）　县级以上人民政府应当结合本地资源禀赋条件，优化产业发展结构，培育体育市场主体，改善体育消费环境，拓展多元消费场景，推动体育与健康、文化、旅游、养老、科技等产业融合发展。
机构身份与应办事项记录
-/
def check_d998ad322815_36 : Rule :=
  ⟨"县级以上人民政府", "结合本地资源禀赋条件，优化产业发展结构，培育体育市场主体，改善体育消费环境，拓展多元消费场景，推动体育与健康、文化、旅游、养老、科技等产业融合发展", .duty⟩
theorem rule_d998ad322815_36 (e : Evidence) :
    review check_d998ad322815_36 e = finding check_d998ad322815_36.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_36.office check_d998ad322815_36.remit = .yes :=
  seen_iff check_d998ad322815_36 e
example : tests check_d998ad322815_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十七条（节选）　县级以上人民政府应当培育发展健身休闲、竞赛表演、场馆服务、体育经纪、体育培训等体育服务业，拓展和促进体育赛事、体育旅游、体育健身等领域消费。
机构身份与应办事项记录
-/
def check_d998ad322815_37 : Rule :=
  ⟨"县级以上人民政府", "培育发展健身休闲、竞赛表演、场馆服务、体育经纪、体育培训等体育服务业，拓展和促进体育赛事、体育旅游、体育健身等领域消费", .duty⟩
theorem rule_d998ad322815_37 (e : Evidence) :
    review check_d998ad322815_37 e = finding check_d998ad322815_37.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_37.office check_d998ad322815_37.remit = .yes :=
  seen_iff check_d998ad322815_37 e
example : tests check_d998ad322815_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十九条（节选）　县级以上人民政府应当立足本地实际发展户外运动产业，支持开展冰雪、沙漠、山地、水上等户外运动项目，推动户外运动与生态旅游、文化体验深度融合。
机构身份与应办事项记录
-/
def check_d998ad322815_39 : Rule :=
  ⟨"县级以上人民政府", "立足本地实际发展户外运动产业，支持开展冰雪、沙漠、山地、水上等户外运动项目，推动户外运动与生态旅游、文化体验深度融合", .duty⟩
theorem rule_d998ad322815_39 (e : Evidence) :
    review check_d998ad322815_39 e = finding check_d998ad322815_39.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_39.office check_d998ad322815_39.remit = .yes :=
  seen_iff check_d998ad322815_39 e
example : tests check_d998ad322815_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十四条（节选）　县级以上人民政府应当将体育事业经费列入本级财政预算，建立与国民经济和社会发展相适应的投入机制，加大对体育事业的支持力度。
机构身份与应办事项记录
-/
def check_d998ad322815_44 : Rule :=
  ⟨"县级以上人民政府", "将体育事业经费列入本级财政预算，建立与国民经济和社会发展相适应的投入机制，加大对体育事业的支持力度", .duty⟩
theorem rule_d998ad322815_44 (e : Evidence) :
    review check_d998ad322815_44 e = finding check_d998ad322815_44.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_44.office check_d998ad322815_44.remit = .yes :=
  seen_iff check_d998ad322815_44 e
example : tests check_d998ad322815_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十五条（节选）　县级以上人民政府应当按照国家有关规定，规划建设公共体育场馆、全民健身中心或者游泳馆、体育公园等公共体育场地设施，为城乡居民健身活动提供保障。
机构身份与应办事项记录
-/
def check_d998ad322815_45 : Rule :=
  ⟨"县级以上人民政府", "按照国家有关规定，规划建设公共体育场馆、全民健身中心或者游泳馆、体育公园等公共体育场地设施，为城乡居民健身活动提供保障", .duty⟩
theorem rule_d998ad322815_45 (e : Evidence) :
    review check_d998ad322815_45 e = finding check_d998ad322815_45.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_45.office check_d998ad322815_45.remit = .yes :=
  seen_iff check_d998ad322815_45 e
example : tests check_d998ad322815_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十九条（节选）　公共体育场地设施管理单位或者运营单位应当公布服务内容和开放时间，并在醒目位置标明场地设施的使用方法和安全注意事项，确保公众使用安全。
机构身份与应办事项记录
-/
def check_d998ad322815_49 : Rule :=
  ⟨"公共体育场地设施管理单位或者运营单位", "公布服务内容和开放时间，并在醒目位置标明场地设施的使用方法和安全注意事项，确保公众使用安全", .duty⟩
theorem rule_d998ad322815_49 (e : Evidence) :
    review check_d998ad322815_49 e = finding check_d998ad322815_49.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_49.office check_d998ad322815_49.remit = .yes :=
  seen_iff check_d998ad322815_49 e
example : tests check_d998ad322815_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十条（节选）　县级以上人民政府应当支持学校在保障教育教学需要和校园安全的前提下，向公众开放体育场地设施。
机构身份与应办事项记录
-/
def check_d998ad322815_50 : Rule :=
  ⟨"县级以上人民政府", "支持学校在保障教育教学需要和校园安全的前提下，向公众开放体育场地设施", .duty⟩
theorem rule_d998ad322815_50 (e : Evidence) :
    review check_d998ad322815_50 e = finding check_d998ad322815_50.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_50.office check_d998ad322815_50.remit = .yes :=
  seen_iff check_d998ad322815_50 e
example : tests check_d998ad322815_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十三条（节选）　县级以上人民政府体育行政部门应当依托互联网等信息技术，提供公共体育场地设施在线查询和预约、赛事活动信息等便民服务功能。
机构身份与应办事项记录
-/
def check_d998ad322815_53 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "依托互联网等信息技术，提供公共体育场地设施在线查询和预约、赛事活动信息等便民服务功能", .duty⟩
theorem rule_d998ad322815_53 (e : Evidence) :
    review check_d998ad322815_53 e = finding check_d998ad322815_53.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_53.office check_d998ad322815_53.remit = .yes :=
  seen_iff check_d998ad322815_53 e
example : tests check_d998ad322815_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十七条（节选）　县级以上人民政府应当建立健全体育联合执法机制，为体育执法提供必要保障。
机构身份与应办事项记录
-/
def check_d998ad322815_57 : Rule :=
  ⟨"县级以上人民政府", "建立健全体育联合执法机制，为体育执法提供必要保障", .duty⟩
theorem rule_d998ad322815_57 (e : Evidence) :
    review check_d998ad322815_57 e = finding check_d998ad322815_57.role true ↔ e.sameCase = true ∧
    e.identity check_d998ad322815_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d998ad322815_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d998ad322815_57.office check_d998ad322815_57.remit = .yes :=
  seen_iff check_d998ad322815_57 e
example : tests check_d998ad322815_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四条（节选）　县级以上人民政府应当将城镇供热事业发展纳入国民经济和社会发展规划，建立完善的供热保障体系，提高供热保障能力。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_4 : Rule :=
  ⟨"县级以上人民政府", "将城镇供热事业发展纳入国民经济和社会发展规划，建立完善的供热保障体系，提高供热保障能力", .duty⟩
theorem rule_99fc5d1f9424_4 (e : Evidence) :
    review check_99fc5d1f9424_4 e = finding check_99fc5d1f9424_4.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_4.office check_99fc5d1f9424_4.remit = .yes :=
  seen_iff check_99fc5d1f9424_4 e
example : tests check_99fc5d1f9424_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第六条（节选）　供热主管部门应当推动供热领域智能化建设，利用物联网、大数据、人工智能等新技术，推进智慧供热。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_6 : Rule :=
  ⟨"供热主管部门", "推动供热领域智能化建设，利用物联网、大数据、人工智能等新技术，推进智慧供热", .duty⟩
theorem rule_99fc5d1f9424_6 (e : Evidence) :
    review check_99fc5d1f9424_6 e = finding check_99fc5d1f9424_6.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_6.office check_99fc5d1f9424_6.remit = .yes :=
  seen_iff check_99fc5d1f9424_6 e
example : tests check_99fc5d1f9424_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第七条（节选）　供热主管部门、供热单位、热源单位应当加强供用热法律、法规、政策以及供用热知识的宣传。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_7 : Rule :=
  ⟨"供热主管部门、供热单位、热源单位", "加强供用热法律、法规、政策以及供用热知识的宣传", .duty⟩
theorem rule_99fc5d1f9424_7 (e : Evidence) :
    review check_99fc5d1f9424_7 e = finding check_99fc5d1f9424_7.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_7.office check_99fc5d1f9424_7.remit = .yes :=
  seen_iff check_99fc5d1f9424_7 e
example : tests check_99fc5d1f9424_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第九条（节选）　供热主管部门可以邀请参与供热工作的相关部门、企业就建设单位编制的工程设计方案提出意见。
机构身份与可选事项记录
-/
def check_99fc5d1f9424_9 : Rule :=
  ⟨"供热主管部门", "邀请参与供热工作的相关部门、企业就建设单位编制的工程设计方案提出意见", .permission⟩
theorem rule_99fc5d1f9424_9 (e : Evidence) :
    review check_99fc5d1f9424_9 e = finding check_99fc5d1f9424_9.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_9.office check_99fc5d1f9424_9.remit = .yes :=
  seen_iff check_99fc5d1f9424_9 e
example : tests check_99fc5d1f9424_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十五条（节选）　县级以上人民政府应当加强供用热管理系统智能化建设，建立供用热信息监管平台，实现供用热数据共享和综合应用，加强安全监管，协调处置供用热纠纷。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_15 : Rule :=
  ⟨"县级以上人民政府", "加强供用热管理系统智能化建设，建立供用热信息监管平台，实现供用热数据共享和综合应用，加强安全监管，协调处置供用热纠纷", .duty⟩
theorem rule_99fc5d1f9424_15 (e : Evidence) :
    review check_99fc5d1f9424_15 e = finding check_99fc5d1f9424_15.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_15.office check_99fc5d1f9424_15.remit = .yes :=
  seen_iff check_99fc5d1f9424_15 e
example : tests check_99fc5d1f9424_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十六条（节选）　县级以上人民政府应当加大资金投入力度，结合城市更新行动等政策，对老旧公共供热管网以及老旧居民小区共用供热设施进行改造升级。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_16 : Rule :=
  ⟨"县级以上人民政府", "加大资金投入力度，结合城市更新行动等政策，对老旧公共供热管网以及老旧居民小区共用供热设施进行改造升级", .duty⟩
theorem rule_99fc5d1f9424_16 (e : Evidence) :
    review check_99fc5d1f9424_16 e = finding check_99fc5d1f9424_16.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_16.office check_99fc5d1f9424_16.remit = .yes :=
  seen_iff check_99fc5d1f9424_16 e
example : tests check_99fc5d1f9424_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十七条（节选）　热源单位应当与供热单位订立供用热合同，并按照供热规模和运行参数为供热单位提供符合供热质量要求的热能。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_17 : Rule :=
  ⟨"热源单位", "与供热单位订立供用热合同，并按照供热规模和运行参数为供热单位提供符合供热质量要求的热能", .duty⟩
theorem rule_99fc5d1f9424_17 (e : Evidence) :
    review check_99fc5d1f9424_17 e = finding check_99fc5d1f9424_17.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_17.office check_99fc5d1f9424_17.remit = .yes :=
  seen_iff check_99fc5d1f9424_17 e
example : tests check_99fc5d1f9424_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十八条（节选）　供热单位应当建立供热服务承诺制度，设置线上服务平台，公开便民服务电话，供热期间安排工作人员二十四小时值班。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_28 : Rule :=
  ⟨"供热单位", "建立供热服务承诺制度，设置线上服务平台，公开便民服务电话，供热期间安排工作人员二十四小时值班", .duty⟩
theorem rule_99fc5d1f9424_28 (e : Evidence) :
    review check_99fc5d1f9424_28 e = finding check_99fc5d1f9424_28.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_28.office check_99fc5d1f9424_28.remit = .yes :=
  seen_iff check_99fc5d1f9424_28 e
example : tests check_99fc5d1f9424_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十一条（节选）　热用户、供热单位、热源单位可以向设区的市、县（市）人民政府价格主管部门建议调整供热价格。
机构身份与可选事项记录
-/
def check_99fc5d1f9424_31 : Rule :=
  ⟨"热用户、供热单位、热源单位", "向设区的市、县（市）人民政府价格主管部门建议调整供热价格", .permission⟩
theorem rule_99fc5d1f9424_31 (e : Evidence) :
    review check_99fc5d1f9424_31 e = finding check_99fc5d1f9424_31.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_31.office check_99fc5d1f9424_31.remit = .yes :=
  seen_iff check_99fc5d1f9424_31 e
example : tests check_99fc5d1f9424_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十二条（节选）　供热单位应当按照设区的市、县（市）人民政府价格主管部门核定的供热价格、标准和计费办法收取采暖费，并使用税务部门统一印制的专用票据。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_32 : Rule :=
  ⟨"供热单位", "按照设区的市、县（市）人民政府价格主管部门核定的供热价格、标准和计费办法收取采暖费，并使用税务部门统一印制的专用票据", .duty⟩
theorem rule_99fc5d1f9424_32 (e : Evidence) :
    review check_99fc5d1f9424_32 e = finding check_99fc5d1f9424_32.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_32.office check_99fc5d1f9424_32.remit = .yes :=
  seen_iff check_99fc5d1f9424_32 e
example : tests check_99fc5d1f9424_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十六条（节选）　供热单位不得因部分热用户未支付采暖费，停止向其他热用户供热或者降低供热标准。
机构身份与禁止事项记录
-/
def check_99fc5d1f9424_36 : Rule :=
  ⟨"供热单位", "因部分热用户未支付采暖费，停止向其他热用户供热或者降低供热标准", .prohibition⟩
theorem rule_99fc5d1f9424_36 (e : Evidence) :
    review check_99fc5d1f9424_36 e = finding check_99fc5d1f9424_36.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_36.office check_99fc5d1f9424_36.remit = .yes :=
  seen_iff check_99fc5d1f9424_36 e
example : tests check_99fc5d1f9424_36 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十七条（节选）　供热单位应当根据热用户的分布状况，设立或者采取方便热用户的收费点、收费方式。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_37 : Rule :=
  ⟨"供热单位", "根据热用户的分布状况，设立或者采取方便热用户的收费点、收费方式", .duty⟩
theorem rule_99fc5d1f9424_37 (e : Evidence) :
    review check_99fc5d1f9424_37 e = finding check_99fc5d1f9424_37.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_37.office check_99fc5d1f9424_37.remit = .yes :=
  seen_iff check_99fc5d1f9424_37 e
example : tests check_99fc5d1f9424_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十九条（节选）　供热单位应当按照国家有关规定计提供热设施折旧费。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_39 : Rule :=
  ⟨"供热单位", "按照国家有关规定计提供热设施折旧费", .duty⟩
theorem rule_99fc5d1f9424_39 (e : Evidence) :
    review check_99fc5d1f9424_39 e = finding check_99fc5d1f9424_39.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_39.office check_99fc5d1f9424_39.remit = .yes :=
  seen_iff check_99fc5d1f9424_39 e
example : tests check_99fc5d1f9424_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十三条（节选）　供热单位应当建立供热设施巡检制度，对管理范围内的供热设施进行定期巡检。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_43 : Rule :=
  ⟨"供热单位", "建立供热设施巡检制度，对管理范围内的供热设施进行定期巡检", .duty⟩
theorem rule_99fc5d1f9424_43 (e : Evidence) :
    review check_99fc5d1f9424_43 e = finding check_99fc5d1f9424_43.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_43.office check_99fc5d1f9424_43.remit = .yes :=
  seen_iff check_99fc5d1f9424_43 e
example : tests check_99fc5d1f9424_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十七条（节选）　供热主管部门应当会同有关部门建立安全稳定供热监督管理协调机制，及时研究、协调、解决涉及供热的有关问题。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_47 : Rule :=
  ⟨"供热主管部门", "会同有关部门建立安全稳定供热监督管理协调机制，及时研究、协调、解决涉及供热的有关问题", .duty⟩
theorem rule_99fc5d1f9424_47 (e : Evidence) :
    review check_99fc5d1f9424_47 e = finding check_99fc5d1f9424_47.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_47.office check_99fc5d1f9424_47.remit = .yes :=
  seen_iff check_99fc5d1f9424_47 e
example : tests check_99fc5d1f9424_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十八条（节选）　供热主管部门应当公开投诉电话、信箱，受理投诉并及时将处理情况反馈投诉人。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_48 : Rule :=
  ⟨"供热主管部门", "公开投诉电话、信箱，受理投诉并及时将处理情况反馈投诉人", .duty⟩
theorem rule_99fc5d1f9424_48 (e : Evidence) :
    review check_99fc5d1f9424_48 e = finding check_99fc5d1f9424_48.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_48.office check_99fc5d1f9424_48.remit = .yes :=
  seen_iff check_99fc5d1f9424_48 e
example : tests check_99fc5d1f9424_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十九条（节选）　设区的市、县（市、区）供热主管部门应当建立供热质量综合评价制度。
机构身份与应办事项记录
-/
def check_99fc5d1f9424_49 : Rule :=
  ⟨"设区的市、县（市、区）供热主管部门", "建立供热质量综合评价制度", .duty⟩
theorem rule_99fc5d1f9424_49 (e : Evidence) :
    review check_99fc5d1f9424_49 e = finding check_99fc5d1f9424_49.role true ↔ e.sameCase = true ∧
    e.identity check_99fc5d1f9424_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99fc5d1f9424_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99fc5d1f9424_49.office check_99fc5d1f9424_49.remit = .yes :=
  seen_iff check_99fc5d1f9424_49 e
example : tests check_99fc5d1f9424_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四条（节选）　县级以上人民政府应当加强电力需求侧管理，将其纳入电力发展和资源综合利用规划，并组织实施。
机构身份与应办事项记录
-/
def check_83a6481c4672_4 : Rule :=
  ⟨"县级以上人民政府", "加强电力需求侧管理，将其纳入电力发展和资源综合利用规划，并组织实施", .duty⟩
theorem rule_83a6481c4672_4 (e : Evidence) :
    review check_83a6481c4672_4 e = finding check_83a6481c4672_4.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_4.office check_83a6481c4672_4.remit = .yes :=
  seen_iff check_83a6481c4672_4 e
example : tests check_83a6481c4672_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第五条（节选）　县级以上人民政府应当鼓励支持节能技术和节能产品的推广应用。
机构身份与应办事项记录
-/
def check_83a6481c4672_5 : Rule :=
  ⟨"县级以上人民政府", "鼓励支持节能技术和节能产品的推广应用", .duty⟩
theorem rule_83a6481c4672_5 (e : Evidence) :
    review check_83a6481c4672_5 e = finding check_83a6481c4672_5.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_5.office check_83a6481c4672_5.remit = .yes :=
  seen_iff check_83a6481c4672_5 e
example : tests check_83a6481c4672_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第七条（节选）　县级以上人民政府应当将城乡电网建设、改造规划纳入城乡建设总体规划。
机构身份与应办事项记录
-/
def check_83a6481c4672_7 : Rule :=
  ⟨"县级以上人民政府", "将城乡电网建设、改造规划纳入城乡建设总体规划", .duty⟩
theorem rule_83a6481c4672_7 (e : Evidence) :
    review check_83a6481c4672_7 e = finding check_83a6481c4672_7.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_7.office check_83a6481c4672_7.remit = .yes :=
  seen_iff check_83a6481c4672_7 e
example : tests check_83a6481c4672_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第八条（节选）　县级以上人民政府应当按照城乡建设总体规划统筹安排输配电线路走廊、电缆通道、区域变电所、区域配电所和营业网点的用地。
机构身份与应办事项记录
-/
def check_83a6481c4672_8 : Rule :=
  ⟨"县级以上人民政府", "按照城乡建设总体规划统筹安排输配电线路走廊、电缆通道、区域变电所、区域配电所和营业网点的用地", .duty⟩
theorem rule_83a6481c4672_8 (e : Evidence) :
    review check_83a6481c4672_8 e = finding check_83a6481c4672_8.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_8.office check_83a6481c4672_8.remit = .yes :=
  seen_iff check_83a6481c4672_8 e
example : tests check_83a6481c4672_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十条（节选）　供电企业应当依法办理《电力业务许可证》和营业执照，并在批准的供电营业区内向用户供电。
机构身份与应办事项记录
-/
def check_83a6481c4672_20 : Rule :=
  ⟨"供电企业", "依法办理《电力业务许可证》和营业执照，并在批准的供电营业区内向用户供电", .duty⟩
theorem rule_83a6481c4672_20 (e : Evidence) :
    review check_83a6481c4672_20 e = finding check_83a6481c4672_20.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_20.office check_83a6481c4672_20.remit = .yes :=
  seen_iff check_83a6481c4672_20 e
example : tests check_83a6481c4672_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十一条（节选）　供电企业应当根据用户要求，为用户办理用电计量装置的安装、移动、更换、拆除、加封、启封和表计接线等业务。
机构身份与应办事项记录
-/
def check_83a6481c4672_21 : Rule :=
  ⟨"供电企业", "根据用户要求，为用户办理用电计量装置的安装、移动、更换、拆除、加封、启封和表计接线等业务", .duty⟩
theorem rule_83a6481c4672_21 (e : Evidence) :
    review check_83a6481c4672_21 e = finding check_83a6481c4672_21.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_21.office check_83a6481c4672_21.remit = .yes :=
  seen_iff check_83a6481c4672_21 e
example : tests check_83a6481c4672_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十一条（节选）　供电企业应当履行普遍服务义务，接受社会监督，提高供电服务水平，保障用户能够按照国家规定的质量和价格获得供电服务。
机构身份与应办事项记录
-/
def check_83a6481c4672_31 : Rule :=
  ⟨"供电企业", "履行普遍服务义务，接受社会监督，提高供电服务水平，保障用户能够按照国家规定的质量和价格获得供电服务", .duty⟩
theorem rule_83a6481c4672_31 (e : Evidence) :
    review check_83a6481c4672_31 e = finding check_83a6481c4672_31.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_31.office check_83a6481c4672_31.remit = .yes :=
  seen_iff check_83a6481c4672_31 e
example : tests check_83a6481c4672_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十四条（节选）　受委托转供电单位、物业小区和其他代收电费单位不得无故对用户拉闸停电。
机构身份与禁止事项记录
-/
def check_83a6481c4672_34 : Rule :=
  ⟨"受委托转供电单位、物业小区和其他代收电费单位", "无故对用户拉闸停电", .prohibition⟩
theorem rule_83a6481c4672_34 (e : Evidence) :
    review check_83a6481c4672_34 e = finding check_83a6481c4672_34.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_34.office check_83a6481c4672_34.remit = .yes :=
  seen_iff check_83a6481c4672_34 e
example : tests check_83a6481c4672_34 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十五条（节选）　供电企业应当在所辖供电营业区的乡镇、街道社区设立供电营业机构或者营业网点，建立办事公开制度，方便用户就近办理相关业务。
机构身份与应办事项记录
-/
def check_83a6481c4672_35 : Rule :=
  ⟨"供电企业", "在所辖供电营业区的乡镇、街道社区设立供电营业机构或者营业网点，建立办事公开制度，方便用户就近办理相关业务", .duty⟩
theorem rule_83a6481c4672_35 (e : Evidence) :
    review check_83a6481c4672_35 e = finding check_83a6481c4672_35.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_35.office check_83a6481c4672_35.remit = .yes :=
  seen_iff check_83a6481c4672_35 e
example : tests check_83a6481c4672_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十八条（节选）　供电企业和转供电单位应当迅速处理供电故障，尽快恢复正常供电。
机构身份与应办事项记录
-/
def check_83a6481c4672_38 : Rule :=
  ⟨"供电企业和转供电单位", "迅速处理供电故障，尽快恢复正常供电", .duty⟩
theorem rule_83a6481c4672_38 (e : Evidence) :
    review check_83a6481c4672_38 e = finding check_83a6481c4672_38.role true ↔ e.sameCase = true ∧
    e.identity check_83a6481c4672_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83a6481c4672_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83a6481c4672_38.office check_83a6481c4672_38.remit = .yes :=
  seen_iff check_83a6481c4672_38 e
example : tests check_83a6481c4672_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第四条（节选）　县级以上人民政府应当加强对促进科技成果转化工作的领导，将科技成果转化纳入国民经济和社会发展规划，制定相关政策，建立健全科技成果转化机制和服务体系。
机构身份与应办事项记录
-/
def check_5b27dbb86639_4 : Rule :=
  ⟨"县级以上人民政府", "加强对促进科技成果转化工作的领导，将科技成果转化纳入国民经济和社会发展规划，制定相关政策，建立健全科技成果转化机制和服务体系", .duty⟩
theorem rule_5b27dbb86639_4 (e : Evidence) :
    review check_5b27dbb86639_4 e = finding check_5b27dbb86639_4.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_4.office check_5b27dbb86639_4.remit = .yes :=
  seen_iff check_5b27dbb86639_4 e
example : tests check_5b27dbb86639_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第七条（节选）　县级以上人民政府科学技术行政部门应当会同有关部门制定科技成果转化工作计划，发布科技成果目录和科技成果转化工作指南，引导和支持科技成果转化活动。
机构身份与应办事项记录
-/
def check_5b27dbb86639_7 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "会同有关部门制定科技成果转化工作计划，发布科技成果目录和科技成果转化工作指南，引导和支持科技成果转化活动", .duty⟩
theorem rule_5b27dbb86639_7 (e : Evidence) :
    review check_5b27dbb86639_7 e = finding check_5b27dbb86639_7.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_7.office check_5b27dbb86639_7.remit = .yes :=
  seen_iff check_5b27dbb86639_7 e
example : tests check_5b27dbb86639_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十条（节选）　县级以上人民政府应当建立和完善以企业为主体、市场为导向、产学研紧密结合的技术创新制度，发挥企业在研究开发方向选择、项目实施和科技成果应用中的主导作用。
机构身份与应办事项记录
-/
def check_5b27dbb86639_10 : Rule :=
  ⟨"县级以上人民政府", "建立和完善以企业为主体、市场为导向、产学研紧密结合的技术创新制度，发挥企业在研究开发方向选择、项目实施和科技成果应用中的主导作用", .duty⟩
theorem rule_5b27dbb86639_10 (e : Evidence) :
    review check_5b27dbb86639_10 e = finding check_5b27dbb86639_10.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_10.office check_5b27dbb86639_10.remit = .yes :=
  seen_iff check_5b27dbb86639_10 e
example : tests check_5b27dbb86639_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十一条（节选）　财政、科学技术等部门应当会同高等院校、研究开发机构等事业单位的主管部门建立有利于促进科技成果转化的绩效考核和分类评价体系，完善考核评价标准，将科技成果转化情况作为对相关单位及人员考核评价、科研资金支持的重要内容和依据之一。
机构身份与应办事项记录
-/
def check_5b27dbb86639_11 : Rule :=
  ⟨"财政、科学技术等部门", "会同高等院校、研究开发机构等事业单位的主管部门建立有利于促进科技成果转化的绩效考核和分类评价体系，完善考核评价标准，将科技成果转化情况作为对相关单位及人员考核评价、科研资金支持的重要内容和依据之一", .duty⟩
theorem rule_5b27dbb86639_11 (e : Evidence) :
    review check_5b27dbb86639_11 e = finding check_5b27dbb86639_11.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_11.office check_5b27dbb86639_11.remit = .yes :=
  seen_iff check_5b27dbb86639_11 e
example : tests check_5b27dbb86639_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十八条（节选）　县级以上人民政府应当支持贫困地区科技成果转化工作，推广应用有利于促进贫困地区发展的新型实用技术成果。
机构身份与应办事项记录
-/
def check_5b27dbb86639_18 : Rule :=
  ⟨"县级以上人民政府", "支持贫困地区科技成果转化工作，推广应用有利于促进贫困地区发展的新型实用技术成果", .duty⟩
theorem rule_5b27dbb86639_18 (e : Evidence) :
    review check_5b27dbb86639_18 e = finding check_5b27dbb86639_18.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_18.office check_5b27dbb86639_18.remit = .yes :=
  seen_iff check_5b27dbb86639_18 e
example : tests check_5b27dbb86639_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十条（节选）　县级以上人民政府应当建立稳定支持科技创新的财政投入机制，将支持科技成果转化的资金纳入本级财政预算，用于科技成果转化的引导资金、贷款贴息、补助资金、保险费补贴和风险投资以及其他促进科技成果转化的支出。
机构身份与应办事项记录
-/
def check_5b27dbb86639_20 : Rule :=
  ⟨"县级以上人民政府", "建立稳定支持科技创新的财政投入机制，将支持科技成果转化的资金纳入本级财政预算，用于科技成果转化的引导资金、贷款贴息、补助资金、保险费补贴和风险投资以及其他促进科技成果转化的支出", .duty⟩
theorem rule_5b27dbb86639_20 (e : Evidence) :
    review check_5b27dbb86639_20 e = finding check_5b27dbb86639_20.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_20.office check_5b27dbb86639_20.remit = .yes :=
  seen_iff check_5b27dbb86639_20 e
example : tests check_5b27dbb86639_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十二条（节选）　县级以上人民政府及有关部门应当落实研发费用加计扣除、固定资产加速折旧、技术转让所得税优惠、高新技术企业所得税优惠、企业研发费用补助等政策，支持和引导企业增加研发投入，开展科技成果转化活动。
机构身份与应办事项记录
-/
def check_5b27dbb86639_22 : Rule :=
  ⟨"县级以上人民政府及有关部门", "落实研发费用加计扣除、固定资产加速折旧、技术转让所得税优惠、高新技术企业所得税优惠、企业研发费用补助等政策，支持和引导企业增加研发投入，开展科技成果转化活动", .duty⟩
theorem rule_5b27dbb86639_22 (e : Evidence) :
    review check_5b27dbb86639_22 e = finding check_5b27dbb86639_22.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_22.office check_5b27dbb86639_22.remit = .yes :=
  seen_iff check_5b27dbb86639_22 e
example : tests check_5b27dbb86639_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十五条（节选）　县级以上人民政府科学技术、金融管理等部门应当为科技型企业实施科技成果转化融资提供服务。
机构身份与应办事项记录
-/
def check_5b27dbb86639_25 : Rule :=
  ⟨"县级以上人民政府科学技术、金融管理等部门", "为科技型企业实施科技成果转化融资提供服务", .duty⟩
theorem rule_5b27dbb86639_25 (e : Evidence) :
    review check_5b27dbb86639_25 e = finding check_5b27dbb86639_25.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_25.office check_5b27dbb86639_25.remit = .yes :=
  seen_iff check_5b27dbb86639_25 e
example : tests check_5b27dbb86639_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十八条（节选）　国有资产管理部门应当将国有及国有控股企业研究开发投入、科技成果转化绩效等指标纳入企业负责人经营业绩考核体系。
机构身份与应办事项记录
-/
def check_5b27dbb86639_28 : Rule :=
  ⟨"国有资产管理部门", "将国有及国有控股企业研究开发投入、科技成果转化绩效等指标纳入企业负责人经营业绩考核体系", .duty⟩
theorem rule_5b27dbb86639_28 (e : Evidence) :
    review check_5b27dbb86639_28 e = finding check_5b27dbb86639_28.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_28.office check_5b27dbb86639_28.remit = .yes :=
  seen_iff check_5b27dbb86639_28 e
example : tests check_5b27dbb86639_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十二条（节选）　县级以上人民政府可以通过后补助、风险补偿、奖励等措施，支持科技型企业孵化器、大学科技园、众创空间等科技型企业孵化机构发展。
机构身份与可选事项记录
-/
def check_5b27dbb86639_32 : Rule :=
  ⟨"县级以上人民政府", "通过后补助、风险补偿、奖励等措施，支持科技型企业孵化器、大学科技园、众创空间等科技型企业孵化机构发展", .permission⟩
theorem rule_5b27dbb86639_32 (e : Evidence) :
    review check_5b27dbb86639_32 e = finding check_5b27dbb86639_32.role true ↔ e.sameCase = true ∧
    e.identity check_5b27dbb86639_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b27dbb86639_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b27dbb86639_32.office check_5b27dbb86639_32.remit = .yes :=
  seen_iff check_5b27dbb86639_32 e
example : tests check_5b27dbb86639_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第四条（节选）　县级以上人民政府应当将全民阅读促进工作纳入国民经济和社会发展规划，加强全民阅读服务设施建设，建立全民阅读促进工作协调机制，统筹规划、指导、协调全民阅读促进工作。
机构身份与应办事项记录
-/
def check_3627bc34ca93_4 : Rule :=
  ⟨"县级以上人民政府", "将全民阅读促进工作纳入国民经济和社会发展规划，加强全民阅读服务设施建设，建立全民阅读促进工作协调机制，统筹规划、指导、协调全民阅读促进工作", .duty⟩
theorem rule_3627bc34ca93_4 (e : Evidence) :
    review check_3627bc34ca93_4 e = finding check_3627bc34ca93_4.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_4.office check_3627bc34ca93_4.remit = .yes :=
  seen_iff check_3627bc34ca93_4 e
example : tests check_3627bc34ca93_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第五条（节选）　县级以上人民政府及其有关部门应当加强对全民阅读的宣传，引导公民增强阅读意识。
机构身份与应办事项记录
-/
def check_3627bc34ca93_5 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强对全民阅读的宣传，引导公民增强阅读意识", .duty⟩
theorem rule_3627bc34ca93_5 (e : Evidence) :
    review check_3627bc34ca93_5 e = finding check_3627bc34ca93_5.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_5.office check_3627bc34ca93_5.remit = .yes :=
  seen_iff check_3627bc34ca93_5 e
example : tests check_3627bc34ca93_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
