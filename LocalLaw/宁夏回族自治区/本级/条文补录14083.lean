import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当将公共图书馆、乡镇综合文化站、农家书屋、社区书屋、职工书屋等全民阅读公共服务设施建设纳入城乡规划，有计划地建设各类全民阅读公共服务设施，保障全民阅读公共服务设施的正常运营和服务。
机构身份与应办事项记录
-/
def check_3627bc34ca93_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "将公共图书馆、乡镇综合文化站、农家书屋、社区书屋、职工书屋等全民阅读公共服务设施建设纳入城乡规划，有计划地建设各类全民阅读公共服务设施，保障全民阅读公共服务设施的正常运营和服务", .duty⟩
theorem rule_3627bc34ca93_8 (e : Evidence) :
    review check_3627bc34ca93_8 e = finding check_3627bc34ca93_8.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_8.office check_3627bc34ca93_8.remit = .yes :=
  seen_iff check_3627bc34ca93_8 e
example : tests check_3627bc34ca93_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第九条（节选）　县级以上人民政府应当建立数字阅读服务平台，加强数字阅读设施建设，推动利用互联网、广播电视网和卫星网络等现代化传播技术提供阅读服务，提升数字阅读服务能力，深化数字阅读与传统阅读融合发展。
机构身份与应办事项记录
-/
def check_3627bc34ca93_9 : Rule :=
  ⟨"县级以上人民政府", "建立数字阅读服务平台，加强数字阅读设施建设，推动利用互联网、广播电视网和卫星网络等现代化传播技术提供阅读服务，提升数字阅读服务能力，深化数字阅读与传统阅读融合发展", .duty⟩
theorem rule_3627bc34ca93_9 (e : Evidence) :
    review check_3627bc34ca93_9 e = finding check_3627bc34ca93_9.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_9.office check_3627bc34ca93_9.remit = .yes :=
  seen_iff check_3627bc34ca93_9 e
example : tests check_3627bc34ca93_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当加强对实体书店的扶持。
机构身份与应办事项记录
-/
def check_3627bc34ca93_13 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强对实体书店的扶持", .duty⟩
theorem rule_3627bc34ca93_13 (e : Evidence) :
    review check_3627bc34ca93_13 e = finding check_3627bc34ca93_13.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_13.office check_3627bc34ca93_13.remit = .yes :=
  seen_iff check_3627bc34ca93_13 e
example : tests check_3627bc34ca93_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十六条（节选）　县级以上人民政府应当加强对基层全民阅读公共服务设施和服务的投入，促进全民阅读均衡协调发展。
机构身份与应办事项记录
-/
def check_3627bc34ca93_16 : Rule :=
  ⟨"县级以上人民政府", "加强对基层全民阅读公共服务设施和服务的投入，促进全民阅读均衡协调发展", .duty⟩
theorem rule_3627bc34ca93_16 (e : Evidence) :
    review check_3627bc34ca93_16 e = finding check_3627bc34ca93_16.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_16.office check_3627bc34ca93_16.remit = .yes :=
  seen_iff check_3627bc34ca93_16 e
example : tests check_3627bc34ca93_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十七条（节选）　县级以上人民政府应当统筹建立全民阅读推广人队伍信息库，为阅读推广人提供相关知识和技能培训，提升阅读推广人队伍的整体素质和服务能力。
机构身份与应办事项记录
-/
def check_3627bc34ca93_17 : Rule :=
  ⟨"县级以上人民政府", "统筹建立全民阅读推广人队伍信息库，为阅读推广人提供相关知识和技能培训，提升阅读推广人队伍的整体素质和服务能力", .duty⟩
theorem rule_3627bc34ca93_17 (e : Evidence) :
    review check_3627bc34ca93_17 e = finding check_3627bc34ca93_17.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_17.office check_3627bc34ca93_17.remit = .yes :=
  seen_iff check_3627bc34ca93_17 e
example : tests check_3627bc34ca93_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当将留守儿童、外来务工随迁子女、特困和低收入家庭儿童、福利院儿童的阅读需求纳入未成年人阅读促进计划，为其提供必要的阅读指导和专项服务。
机构身份与应办事项记录
-/
def check_3627bc34ca93_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "将留守儿童、外来务工随迁子女、特困和低收入家庭儿童、福利院儿童的阅读需求纳入未成年人阅读促进计划，为其提供必要的阅读指导和专项服务", .duty⟩
theorem rule_3627bc34ca93_24 (e : Evidence) :
    review check_3627bc34ca93_24 e = finding check_3627bc34ca93_24.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_24.office check_3627bc34ca93_24.remit = .yes :=
  seen_iff check_3627bc34ca93_24 e
example : tests check_3627bc34ca93_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当为残疾人提供符合其特点和需求的阅读服务，提供盲文出版物、有声读物、视频读物等阅读资源。
机构身份与应办事项记录
-/
def check_3627bc34ca93_25 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "为残疾人提供符合其特点和需求的阅读服务，提供盲文出版物、有声读物、视频读物等阅读资源", .duty⟩
theorem rule_3627bc34ca93_25 (e : Evidence) :
    review check_3627bc34ca93_25 e = finding check_3627bc34ca93_25.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_25.office check_3627bc34ca93_25.remit = .yes :=
  seen_iff check_3627bc34ca93_25 e
example : tests check_3627bc34ca93_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十六条（节选）　县级以上人民政府应当保障全民阅读促进工作经费，并根据经济社会发展情况逐步提高经费保障标准。
机构身份与应办事项记录
-/
def check_3627bc34ca93_26 : Rule :=
  ⟨"县级以上人民政府", "保障全民阅读促进工作经费，并根据经济社会发展情况逐步提高经费保障标准", .duty⟩
theorem rule_3627bc34ca93_26 (e : Evidence) :
    review check_3627bc34ca93_26 e = finding check_3627bc34ca93_26.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_26.office check_3627bc34ca93_26.remit = .yes :=
  seen_iff check_3627bc34ca93_26 e
example : tests check_3627bc34ca93_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当按照国家和自治区有关规定，通过政府购买服务、财政补贴等方式，鼓励和支持社会力量开展全民阅读公益活动。
机构身份与应办事项记录
-/
def check_3627bc34ca93_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "按照国家和自治区有关规定，通过政府购买服务、财政补贴等方式，鼓励和支持社会力量开展全民阅读公益活动", .duty⟩
theorem rule_3627bc34ca93_28 (e : Evidence) :
    review check_3627bc34ca93_28 e = finding check_3627bc34ca93_28.role true ↔ e.sameCase = true ∧
    e.identity check_3627bc34ca93_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3627bc34ca93_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3627bc34ca93_28.office check_3627bc34ca93_28.remit = .yes :=
  seen_iff check_3627bc34ca93_28 e
example : tests check_3627bc34ca93_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第六条（节选）　工会、共青团、妇联、科协、文联、残联、社科联等群团组织应当发挥各自优势，做好公共文化服务相关工作。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_6 : Rule :=
  ⟨"工会、共青团、妇联、科协、文联、残联、社科联等群团组织", "发挥各自优势，做好公共文化服务相关工作", .duty⟩
theorem rule_c500cf2f13d9_6 (e : Evidence) :
    review check_c500cf2f13d9_6 e = finding check_c500cf2f13d9_6.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_6.office check_c500cf2f13d9_6.remit = .yes :=
  seen_iff check_c500cf2f13d9_6 e
example : tests check_c500cf2f13d9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第七条（节选）　乡镇人民政府、街道办事处负责基层综合性文化服务中心和其他公共文化设施的日常管理，组织开展群众性文化体育活动，做好公共文化服务相关工作。
机构身份与职责记录
-/
def check_c500cf2f13d9_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "基层综合性文化服务中心和其他公共文化设施的日常管理，组织开展群众性文化体育活动，做好公共文化服务相关工作", .responsible⟩
theorem rule_c500cf2f13d9_7 (e : Evidence) :
    review check_c500cf2f13d9_7 e = finding check_c500cf2f13d9_7.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_7.office check_c500cf2f13d9_7.remit = .yes :=
  seen_iff check_c500cf2f13d9_7 e
example : tests check_c500cf2f13d9_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第八条（节选）　县级以上人民政府应当将公共文化服务纳入本级国民经济和社会发展规划，编制有关专项规划，按照公益性、基本性、均等性、便利性的要求，加强公共文化设施建设，完善公共文化服务体系，提高公共文化服务水平和效能。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_8 : Rule :=
  ⟨"县级以上人民政府", "将公共文化服务纳入本级国民经济和社会发展规划，编制有关专项规划，按照公益性、基本性、均等性、便利性的要求，加强公共文化设施建设，完善公共文化服务体系，提高公共文化服务水平和效能", .duty⟩
theorem rule_c500cf2f13d9_8 (e : Evidence) :
    review check_c500cf2f13d9_8 e = finding check_c500cf2f13d9_8.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_8.office check_c500cf2f13d9_8.remit = .yes :=
  seen_iff check_c500cf2f13d9_8 e
example : tests check_c500cf2f13d9_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第九条（节选）　设区的市、县（市、区）人民政府应当根据国家基本公共文化服务指导标准和自治区基本公共文化服务实施标准，结合当地实际，制定、公布本行政区域公共文化服务目录并组织实施。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "根据国家基本公共文化服务指导标准和自治区基本公共文化服务实施标准，结合当地实际，制定、公布本行政区域公共文化服务目录并组织实施", .duty⟩
theorem rule_c500cf2f13d9_9 (e : Evidence) :
    review check_c500cf2f13d9_9 e = finding check_c500cf2f13d9_9.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_9.office check_c500cf2f13d9_9.remit = .yes :=
  seen_iff check_c500cf2f13d9_9 e
example : tests check_c500cf2f13d9_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十条（节选）　县级以上人民政府应当整合公共文化服务资源，推动公共文化服务协同发展，促进公共文化服务与旅游等融合发展，支持在公共文化服务领域开展合作与交流。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_10 : Rule :=
  ⟨"县级以上人民政府", "整合公共文化服务资源，推动公共文化服务协同发展，促进公共文化服务与旅游等融合发展，支持在公共文化服务领域开展合作与交流", .duty⟩
theorem rule_c500cf2f13d9_10 (e : Evidence) :
    review check_c500cf2f13d9_10 e = finding check_c500cf2f13d9_10.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_10.office check_c500cf2f13d9_10.remit = .yes :=
  seen_iff check_c500cf2f13d9_10 e
example : tests check_c500cf2f13d9_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十一条（节选）　各级人民政府应当将公共文化服务工作纳入政府效能目标管理考核，加强对公共文化服务工作的监督检查，建立反映公众文化需求的征询反馈制度和有公众参与的公共文化服务考核评价制度，将考核评价结果作为确定补助或者奖励的依据，并向社会公布。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_11 : Rule :=
  ⟨"各级人民政府", "将公共文化服务工作纳入政府效能目标管理考核，加强对公共文化服务工作的监督检查，建立反映公众文化需求的征询反馈制度和有公众参与的公共文化服务考核评价制度，将考核评价结果作为确定补助或者奖励的依据，并向社会公布", .duty⟩
theorem rule_c500cf2f13d9_11 (e : Evidence) :
    review check_c500cf2f13d9_11 e = finding check_c500cf2f13d9_11.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_11.office check_c500cf2f13d9_11.remit = .yes :=
  seen_iff check_c500cf2f13d9_11 e
example : tests check_c500cf2f13d9_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十二条（节选）　县级以上人民政府应当将本行政区域的公共文化设施目录及有关信息向社会公布。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_12 : Rule :=
  ⟨"县级以上人民政府", "将本行政区域的公共文化设施目录及有关信息向社会公布", .duty⟩
theorem rule_c500cf2f13d9_12 (e : Evidence) :
    review check_c500cf2f13d9_12 e = finding check_c500cf2f13d9_12.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_12.office check_c500cf2f13d9_12.remit = .yes :=
  seen_iff check_c500cf2f13d9_12 e
example : tests check_c500cf2f13d9_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十三条（节选）　县级以上人民政府应当将公共文化设施建设纳入国土空间规划，根据国家基本公共文化服务指导标准和自治区基本公共文化服务实施标准，确定本行政区域公共文化设施的种类、数量、规模和布局，坚持场馆服务、流动服务、数字服务相结合，形成覆盖城乡、便捷高效的公共文化设施网络。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_13 : Rule :=
  ⟨"县级以上人民政府", "将公共文化设施建设纳入国土空间规划，根据国家基本公共文化服务指导标准和自治区基本公共文化服务实施标准，确定本行政区域公共文化设施的种类、数量、规模和布局，坚持场馆服务、流动服务、数字服务相结合，形成覆盖城乡、便捷高效的公共文化设施网络", .duty⟩
theorem rule_c500cf2f13d9_13 (e : Evidence) :
    review check_c500cf2f13d9_13 e = finding check_c500cf2f13d9_13.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_13.office check_c500cf2f13d9_13.remit = .yes :=
  seen_iff check_c500cf2f13d9_13 e
example : tests check_c500cf2f13d9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十四条（节选）　各级人民政府及有关部门应当加强公共文化设施的建设和运行维护，保障公共文化设施正常使用和运转。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_14 : Rule :=
  ⟨"各级人民政府及有关部门", "加强公共文化设施的建设和运行维护，保障公共文化设施正常使用和运转", .duty⟩
theorem rule_c500cf2f13d9_14 (e : Evidence) :
    review check_c500cf2f13d9_14 e = finding check_c500cf2f13d9_14.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_14.office check_c500cf2f13d9_14.remit = .yes :=
  seen_iff check_c500cf2f13d9_14 e
example : tests check_c500cf2f13d9_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十八条（节选）　各级人民政府及有关部门应当采取措施提高公共文化设施利用率，推动村（社区）党群服务中心、新时代文明实践中心（站、所）、基层综合性文化服务中心、农家(职工)书屋、村史馆、家风馆、村广播室以及体育活动、养老服务、青少年活动、科普活动设施和文化广场、文化公园、闲置校舍场地等综合利用，有效发挥公共文化服务功能。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_18 : Rule :=
  ⟨"各级人民政府及有关部门", "采取措施提高公共文化设施利用率，推动村（社区）党群服务中心、新时代文明实践中心（站、所）、基层综合性文化服务中心、农家(职工)书屋、村史馆、家风馆、村广播室以及体育活动、养老服务、青少年活动、科普活动设施和文化广场、文化公园、闲置校舍场地等综合利用，有效发挥公共文化服务功能", .duty⟩
theorem rule_c500cf2f13d9_18 (e : Evidence) :
    review check_c500cf2f13d9_18 e = finding check_c500cf2f13d9_18.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_18.office check_c500cf2f13d9_18.remit = .yes :=
  seen_iff check_c500cf2f13d9_18 e
example : tests check_c500cf2f13d9_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十九条（节选）　各级人民政府应当根据当地实际情况，在人员流动量较大的公共场所、务工人员较为集中的区域以及留守老人妇女儿童较为集中的农村地区，配备公共阅览、流动图书、公共数字文化服务、体育健身等必要的公共文化设施，提供便利可及、可持续的公共文化服务。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_19 : Rule :=
  ⟨"各级人民政府", "根据当地实际情况，在人员流动量较大的公共场所、务工人员较为集中的区域以及留守老人妇女儿童较为集中的农村地区，配备公共阅览、流动图书、公共数字文化服务、体育健身等必要的公共文化设施，提供便利可及、可持续的公共文化服务", .duty⟩
theorem rule_c500cf2f13d9_19 (e : Evidence) :
    review check_c500cf2f13d9_19 e = finding check_c500cf2f13d9_19.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_19.office check_c500cf2f13d9_19.remit = .yes :=
  seen_iff check_c500cf2f13d9_19 e
example : tests check_c500cf2f13d9_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十条（节选）　各级人民政府应当采取措施支持有条件的游客服务中心、旅游景区、酒店、民宿等配备适宜的公共文化设施。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_20 : Rule :=
  ⟨"各级人民政府", "采取措施支持有条件的游客服务中心、旅游景区、酒店、民宿等配备适宜的公共文化设施", .duty⟩
theorem rule_c500cf2f13d9_20 (e : Evidence) :
    review check_c500cf2f13d9_20 e = finding check_c500cf2f13d9_20.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_20.office check_c500cf2f13d9_20.remit = .yes :=
  seen_iff check_c500cf2f13d9_20 e
example : tests check_c500cf2f13d9_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十一条（节选）　县级以上人民政府应当推动以县级文化馆、图书馆为总馆，乡镇（街道）综合性文化服务中心为分馆、村（社区）综合性文化服务中心为服务点的总分馆制建设。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_21 : Rule :=
  ⟨"县级以上人民政府", "推动以县级文化馆、图书馆为总馆，乡镇（街道）综合性文化服务中心为分馆、村（社区）综合性文化服务中心为服务点的总分馆制建设", .duty⟩
theorem rule_c500cf2f13d9_21 (e : Evidence) :
    review check_c500cf2f13d9_21 e = finding check_c500cf2f13d9_21.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_21.office check_c500cf2f13d9_21.remit = .yes :=
  seen_iff check_c500cf2f13d9_21 e
example : tests check_c500cf2f13d9_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十二条（节选）　各级人民政府应当建立有公众参与的公共文化设施使用效能考核评价制度。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_22 : Rule :=
  ⟨"各级人民政府", "建立有公众参与的公共文化设施使用效能考核评价制度", .duty⟩
theorem rule_c500cf2f13d9_22 (e : Evidence) :
    review check_c500cf2f13d9_22 e = finding check_c500cf2f13d9_22.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_22.office check_c500cf2f13d9_22.remit = .yes :=
  seen_iff check_c500cf2f13d9_22 e
example : tests check_c500cf2f13d9_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十四条（节选）　各级人民政府及有关部门应当充分利用公共文化设施和特色文化资源，促进优秀公共文化产品的提供和传播，支持开展全民阅读、全民普法、全民健身、全民科普、艺术普及和优秀传统文化传承等活动，创建具有地方特色的文化产品和活动品牌，培育有知名度和影响力的区域公共文化品牌。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_24 : Rule :=
  ⟨"各级人民政府及有关部门", "充分利用公共文化设施和特色文化资源，促进优秀公共文化产品的提供和传播，支持开展全民阅读、全民普法、全民健身、全民科普、艺术普及和优秀传统文化传承等活动，创建具有地方特色的文化产品和活动品牌，培育有知名度和影响力的区域公共文化品牌", .duty⟩
theorem rule_c500cf2f13d9_24 (e : Evidence) :
    review check_c500cf2f13d9_24 e = finding check_c500cf2f13d9_24.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_24.office check_c500cf2f13d9_24.remit = .yes :=
  seen_iff check_c500cf2f13d9_24 e
example : tests check_c500cf2f13d9_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十七条（节选）　公共文化设施管理单位应当建立健全服务公示制度，对服务项目、服务内容、服务标准、开放时间等信息进行公示。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_27 : Rule :=
  ⟨"公共文化设施管理单位", "建立健全服务公示制度，对服务项目、服务内容、服务标准、开放时间等信息进行公示", .duty⟩
theorem rule_c500cf2f13d9_27 (e : Evidence) :
    review check_c500cf2f13d9_27 e = finding check_c500cf2f13d9_27.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_27.office check_c500cf2f13d9_27.remit = .yes :=
  seen_iff check_c500cf2f13d9_27 e
example : tests check_c500cf2f13d9_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十八条（节选）　各级人民政府应当加强基层公共文化设施的数字化和网络建设，在技术指导、设施设备等方面给予支持，提高基层公共数字文化服务能力。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_28 : Rule :=
  ⟨"各级人民政府", "加强基层公共文化设施的数字化和网络建设，在技术指导、设施设备等方面给予支持，提高基层公共数字文化服务能力", .duty⟩
theorem rule_c500cf2f13d9_28 (e : Evidence) :
    review check_c500cf2f13d9_28 e = finding check_c500cf2f13d9_28.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_28.office check_c500cf2f13d9_28.remit = .yes :=
  seen_iff check_c500cf2f13d9_28 e
example : tests check_c500cf2f13d9_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十九条（节选）　各级人民政府及有关部门应当挖掘、研究、保护和传承黄河文化、长城文化、革命文化、法治文化等，将其纳入公共文化服务保障体系，加大相关文化产品的创作推广和公共文化服务提供力度。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_29 : Rule :=
  ⟨"各级人民政府及有关部门", "挖掘、研究、保护和传承黄河文化、长城文化、革命文化、法治文化等，将其纳入公共文化服务保障体系，加大相关文化产品的创作推广和公共文化服务提供力度", .duty⟩
theorem rule_c500cf2f13d9_29 (e : Evidence) :
    review check_c500cf2f13d9_29 e = finding check_c500cf2f13d9_29.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_29.office check_c500cf2f13d9_29.remit = .yes :=
  seen_iff check_c500cf2f13d9_29 e
example : tests check_c500cf2f13d9_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十条（节选）　各级人民政府及有关部门应当采用流动舞台车、流动图书车、文艺小分队、电影放映队、流动展览等方式开展流动文化服务。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_30 : Rule :=
  ⟨"各级人民政府及有关部门", "采用流动舞台车、流动图书车、文艺小分队、电影放映队、流动展览等方式开展流动文化服务", .duty⟩
theorem rule_c500cf2f13d9_30 (e : Evidence) :
    review check_c500cf2f13d9_30 e = finding check_c500cf2f13d9_30.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_30.office check_c500cf2f13d9_30.remit = .yes :=
  seen_iff check_c500cf2f13d9_30 e
example : tests check_c500cf2f13d9_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十二条（节选）　各级人民政府及有关部门应当加强面向青少年的公共文化服务，支持学校开展符合在校学生特点的文化体育活动，推动中华优秀传统文化、爱国主义影片、科普活动等进校园。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_32 : Rule :=
  ⟨"各级人民政府及有关部门", "加强面向青少年的公共文化服务，支持学校开展符合在校学生特点的文化体育活动，推动中华优秀传统文化、爱国主义影片、科普活动等进校园", .duty⟩
theorem rule_c500cf2f13d9_32 (e : Evidence) :
    review check_c500cf2f13d9_32 e = finding check_c500cf2f13d9_32.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_32.office check_c500cf2f13d9_32.remit = .yes :=
  seen_iff check_c500cf2f13d9_32 e
example : tests check_c500cf2f13d9_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十三条（节选）　各级人民政府及有关部门应当开展适合老年人的群众性文化体育活动，提供适宜老年人的公共文化服务产品，并组织面向老年人的数字技能和文化艺术培训。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_33 : Rule :=
  ⟨"各级人民政府及有关部门", "开展适合老年人的群众性文化体育活动，提供适宜老年人的公共文化服务产品，并组织面向老年人的数字技能和文化艺术培训", .duty⟩
theorem rule_c500cf2f13d9_33 (e : Evidence) :
    review check_c500cf2f13d9_33 e = finding check_c500cf2f13d9_33.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_33.office check_c500cf2f13d9_33.remit = .yes :=
  seen_iff check_c500cf2f13d9_33 e
example : tests check_c500cf2f13d9_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十五条（节选）　各级人民政府及有关部门可以采取政府购买服务、项目补贴、定向资助、贷款贴息等方式，鼓励和支持社会力量为公众提供免费或者优惠的公共文化服务。
机构身份与可选事项记录
-/
def check_c500cf2f13d9_35 : Rule :=
  ⟨"各级人民政府及有关部门", "采取政府购买服务、项目补贴、定向资助、贷款贴息等方式，鼓励和支持社会力量为公众提供免费或者优惠的公共文化服务", .permission⟩
theorem rule_c500cf2f13d9_35 (e : Evidence) :
    review check_c500cf2f13d9_35 e = finding check_c500cf2f13d9_35.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_35.office check_c500cf2f13d9_35.remit = .yes :=
  seen_iff check_c500cf2f13d9_35 e
example : tests check_c500cf2f13d9_35 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十六条（节选）　设区的市、县(市、区)人民政府应当根据国家和自治区制定的政府购买公共文化服务指导性意见和目录，结合本地区经济社会发展水平、公共文化服务需求和财政预算安排情况，确定购买的具体项目和内容，并及时向社会公布。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_36 : Rule :=
  ⟨"设区的市、县(市、区)人民政府", "根据国家和自治区制定的政府购买公共文化服务指导性意见和目录，结合本地区经济社会发展水平、公共文化服务需求和财政预算安排情况，确定购买的具体项目和内容，并及时向社会公布", .duty⟩
theorem rule_c500cf2f13d9_36 (e : Evidence) :
    review check_c500cf2f13d9_36 e = finding check_c500cf2f13d9_36.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_36.office check_c500cf2f13d9_36.remit = .yes :=
  seen_iff check_c500cf2f13d9_36 e
example : tests check_c500cf2f13d9_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十九条（节选）　公共文化设施管理单位可以采取委托、授权、合作等方式研发文化创意产品，满足公众多样化、多层次的文化需求。
机构身份与可选事项记录
-/
def check_c500cf2f13d9_39 : Rule :=
  ⟨"公共文化设施管理单位", "采取委托、授权、合作等方式研发文化创意产品，满足公众多样化、多层次的文化需求", .permission⟩
theorem rule_c500cf2f13d9_39 (e : Evidence) :
    review check_c500cf2f13d9_39 e = finding check_c500cf2f13d9_39.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_39.office check_c500cf2f13d9_39.remit = .yes :=
  seen_iff check_c500cf2f13d9_39 e
example : tests check_c500cf2f13d9_39 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十二条（节选）　各级人民政府及有关部门应当鼓励和支持文化志愿服务，建立健全文化志愿服务网络体系。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_42 : Rule :=
  ⟨"各级人民政府及有关部门", "鼓励和支持文化志愿服务，建立健全文化志愿服务网络体系", .duty⟩
theorem rule_c500cf2f13d9_42 (e : Evidence) :
    review check_c500cf2f13d9_42 e = finding check_c500cf2f13d9_42.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_42.office check_c500cf2f13d9_42.remit = .yes :=
  seen_iff check_c500cf2f13d9_42 e
example : tests check_c500cf2f13d9_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十三条（节选）　各级人民政府应当将公共文化服务经费纳入本级财政预算，保障公共文化服务所需资金，保持基本公共文化服务财政保障与经济发展总体水平相适应。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_43 : Rule :=
  ⟨"各级人民政府", "将公共文化服务经费纳入本级财政预算，保障公共文化服务所需资金，保持基本公共文化服务财政保障与经济发展总体水平相适应", .duty⟩
theorem rule_c500cf2f13d9_43 (e : Evidence) :
    review check_c500cf2f13d9_43 e = finding check_c500cf2f13d9_43.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_43.office check_c500cf2f13d9_43.remit = .yes :=
  seen_iff check_c500cf2f13d9_43 e
example : tests check_c500cf2f13d9_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十五条（节选）　县级以上人民政府可以根据实际情况提高公共图书馆、文化馆（站）、美术馆等公共文化设施免费开放补助标准。
机构身份与可选事项记录
-/
def check_c500cf2f13d9_45 : Rule :=
  ⟨"县级以上人民政府", "根据实际情况提高公共图书馆、文化馆（站）、美术馆等公共文化设施免费开放补助标准", .permission⟩
theorem rule_c500cf2f13d9_45 (e : Evidence) :
    review check_c500cf2f13d9_45 e = finding check_c500cf2f13d9_45.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_45.office check_c500cf2f13d9_45.remit = .yes :=
  seen_iff check_c500cf2f13d9_45 e
example : tests check_c500cf2f13d9_45 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十七条（节选）　县级以上人民政府应当按照公共图书馆、博物馆、文化馆（站）、美术馆、科技馆、体育馆等公益性文化单位承担的职能、任务和服务的人口规模，合理设置公共文化服务岗位，配备相应的公共文化服务专业人员。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_47 : Rule :=
  ⟨"县级以上人民政府", "按照公共图书馆、博物馆、文化馆（站）、美术馆、科技馆、体育馆等公益性文化单位承担的职能、任务和服务的人口规模，合理设置公共文化服务岗位，配备相应的公共文化服务专业人员", .duty⟩
theorem rule_c500cf2f13d9_47 (e : Evidence) :
    review check_c500cf2f13d9_47 e = finding check_c500cf2f13d9_47.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_47.office check_c500cf2f13d9_47.remit = .yes :=
  seen_iff check_c500cf2f13d9_47 e
example : tests check_c500cf2f13d9_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十八条（节选）　县级人民政府可以根据基层综合性文化服务中心承担的职能、任务和服务的人口规模，采取派出制、政府购买公益性岗位等形式配备相应的公共文化服务工作人员。
机构身份与可选事项记录
-/
def check_c500cf2f13d9_48 : Rule :=
  ⟨"县级人民政府", "根据基层综合性文化服务中心承担的职能、任务和服务的人口规模，采取派出制、政府购买公益性岗位等形式配备相应的公共文化服务工作人员", .permission⟩
theorem rule_c500cf2f13d9_48 (e : Evidence) :
    review check_c500cf2f13d9_48 e = finding check_c500cf2f13d9_48.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_48.office check_c500cf2f13d9_48.remit = .yes :=
  seen_iff check_c500cf2f13d9_48 e
example : tests check_c500cf2f13d9_48 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十九条（节选）　各级人民政府及有关部门应当对群众性文化体育活动在技术、场地、设备等方面给予支持和帮助，引导、保障群众性文化体育活动健康、规范、有序开展。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_49 : Rule :=
  ⟨"各级人民政府及有关部门", "对群众性文化体育活动在技术、场地、设备等方面给予支持和帮助，引导、保障群众性文化体育活动健康、规范、有序开展", .duty⟩
theorem rule_c500cf2f13d9_49 (e : Evidence) :
    review check_c500cf2f13d9_49 e = finding check_c500cf2f13d9_49.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_49.office check_c500cf2f13d9_49.remit = .yes :=
  seen_iff check_c500cf2f13d9_49 e
example : tests check_c500cf2f13d9_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第五十条（节选）　各级人民政府及有关部门应当加强公共文化服务的宣传教育，提高公共文化服务知晓度、参与度。
机构身份与应办事项记录
-/
def check_c500cf2f13d9_50 : Rule :=
  ⟨"各级人民政府及有关部门", "加强公共文化服务的宣传教育，提高公共文化服务知晓度、参与度", .duty⟩
theorem rule_c500cf2f13d9_50 (e : Evidence) :
    review check_c500cf2f13d9_50 e = finding check_c500cf2f13d9_50.role true ↔ e.sameCase = true ∧
    e.identity check_c500cf2f13d9_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c500cf2f13d9_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c500cf2f13d9_50.office check_c500cf2f13d9_50.remit = .yes :=
  seen_iff check_c500cf2f13d9_50 e
example : tests check_c500cf2f13d9_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第六条（节选）　公证协会应当反映行业诉求，推动行业诚信建设和行业交流，维护会员合法权益，促进公证事业发展。
机构身份与应办事项记录
-/
def check_84a55c1379d8_6 : Rule :=
  ⟨"公证协会", "反映行业诉求，推动行业诚信建设和行业交流，维护会员合法权益，促进公证事业发展", .duty⟩
theorem rule_84a55c1379d8_6 (e : Evidence) :
    review check_84a55c1379d8_6 e = finding check_84a55c1379d8_6.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_6.office check_84a55c1379d8_6.remit = .yes :=
  seen_iff check_84a55c1379d8_6 e
example : tests check_84a55c1379d8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十七条（节选）　公证机构应当将公证服务内容、办理流程、收费项目、收费标准、监督电话等在办公场所醒目位置公示，并向社会公布。
机构身份与应办事项记录
-/
def check_84a55c1379d8_17 : Rule :=
  ⟨"公证机构", "将公证服务内容、办理流程、收费项目、收费标准、监督电话等在办公场所醒目位置公示，并向社会公布", .duty⟩
theorem rule_84a55c1379d8_17 (e : Evidence) :
    review check_84a55c1379d8_17 e = finding check_84a55c1379d8_17.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_17.office check_84a55c1379d8_17.remit = .yes :=
  seen_iff check_84a55c1379d8_17 e
example : tests check_84a55c1379d8_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十二条（节选）　公证机构可以根据公证业务需要聘用公证员助理，协助公证员办理公证业务。
机构身份与可选事项记录
-/
def check_84a55c1379d8_22 : Rule :=
  ⟨"公证机构", "根据公证业务需要聘用公证员助理，协助公证员办理公证业务", .permission⟩
theorem rule_84a55c1379d8_22 (e : Evidence) :
    review check_84a55c1379d8_22 e = finding check_84a55c1379d8_22.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_22.office check_84a55c1379d8_22.remit = .yes :=
  seen_iff check_84a55c1379d8_22 e
example : tests check_84a55c1379d8_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十三条（节选）　公证机构应当提供公证咨询服务，优化公证办理流程，缩短办理时限，推进信息网络建设，提高办理效率，提供优质服务。
机构身份与应办事项记录
-/
def check_84a55c1379d8_23 : Rule :=
  ⟨"公证机构", "提供公证咨询服务，优化公证办理流程，缩短办理时限，推进信息网络建设，提高办理效率，提供优质服务", .duty⟩
theorem rule_84a55c1379d8_23 (e : Evidence) :
    review check_84a55c1379d8_23 e = finding check_84a55c1379d8_23.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_23.office check_84a55c1379d8_23.remit = .yes :=
  seen_iff check_84a55c1379d8_23 e
example : tests check_84a55c1379d8_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十九条（节选）　公证机构应当采取有效措施，加强共享数据使用过程中的安全管理，防止数据滥用或者泄露。
机构身份与应办事项记录
-/
def check_84a55c1379d8_29 : Rule :=
  ⟨"公证机构", "采取有效措施，加强共享数据使用过程中的安全管理，防止数据滥用或者泄露", .duty⟩
theorem rule_84a55c1379d8_29 (e : Evidence) :
    review check_84a55c1379d8_29 e = finding check_84a55c1379d8_29.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_29.office check_84a55c1379d8_29.remit = .yes :=
  seen_iff check_84a55c1379d8_29 e
example : tests check_84a55c1379d8_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十九条（节选）　司法行政部门可以委托公证协会对公证机构和公证员的违法违规行为进行调查、核实，并向司法行政部门提出处理建议。
机构身份与可选事项记录
-/
def check_84a55c1379d8_39 : Rule :=
  ⟨"司法行政部门", "委托公证协会对公证机构和公证员的违法违规行为进行调查、核实，并向司法行政部门提出处理建议", .permission⟩
theorem rule_84a55c1379d8_39 (e : Evidence) :
    review check_84a55c1379d8_39 e = finding check_84a55c1379d8_39.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_39.office check_84a55c1379d8_39.remit = .yes :=
  seen_iff check_84a55c1379d8_39 e
example : tests check_84a55c1379d8_39 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第八条（节选）　市、县人民政府交通运输主管部门主管本辖区内的县道、乡道工作。
机构身份与职责记录
-/
def check_1db3dfbe6d54_8 : Rule :=
  ⟨"市、县人民政府交通运输主管部门", "本辖区内的县道、乡道工作", .responsible⟩
theorem rule_1db3dfbe6d54_8 (e : Evidence) :
    review check_1db3dfbe6d54_8 e = finding check_1db3dfbe6d54_8.role true ↔ e.sameCase = true ∧
    e.identity check_1db3dfbe6d54_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1db3dfbe6d54_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1db3dfbe6d54_8.office check_1db3dfbe6d54_8.remit = .yes :=
  seen_iff check_1db3dfbe6d54_8 e
example : tests check_1db3dfbe6d54_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四条（节选）　县级以上人民政府应当将养老服务事业纳入国民经济和社会发展规划，制定专项规划和年度计划。
机构身份与应办事项记录
-/
def check_89febef5e369_4 : Rule :=
  ⟨"县级以上人民政府", "将养老服务事业纳入国民经济和社会发展规划，制定专项规划和年度计划", .duty⟩
theorem rule_89febef5e369_4 (e : Evidence) :
    review check_89febef5e369_4 e = finding check_89febef5e369_4.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_4.office check_89febef5e369_4.remit = .yes :=
  seen_iff check_89febef5e369_4 e
example : tests check_89febef5e369_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第五条（节选）　县级以上人民政府民政部门负责养老服务的业务指导、行业规范、综合协调和监督管理。
机构身份与职责记录
-/
def check_89febef5e369_5 : Rule :=
  ⟨"县级以上人民政府民政部门", "养老服务的业务指导、行业规范、综合协调和监督管理", .responsible⟩
theorem rule_89febef5e369_5 (e : Evidence) :
    review check_89febef5e369_5 e = finding check_89febef5e369_5.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_5.office check_89febef5e369_5.remit = .yes :=
  seen_iff check_89febef5e369_5 e
example : tests check_89febef5e369_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十二条（节选）　县、乡（镇）人民政府应当依托行政村、较大自然村，建设老年人日间照料中心、农村幸福院、农村互助养老院等农村老年人服务设施。
机构身份与应办事项记录
-/
def check_89febef5e369_12 : Rule :=
  ⟨"县、乡（镇）人民政府", "依托行政村、较大自然村，建设老年人日间照料中心、农村幸福院、农村互助养老院等农村老年人服务设施", .duty⟩
theorem rule_89febef5e369_12 (e : Evidence) :
    review check_89febef5e369_12 e = finding check_89febef5e369_12.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_12.office check_89febef5e369_12.remit = .yes :=
  seen_iff check_89febef5e369_12 e
example : tests check_89febef5e369_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十三条（节选）　县级以上人民政府应当加强居住区、城市道路、商业网点、文化体育场馆、旅游景点、交通等公共场所的无障碍设施建设和改造。
机构身份与应办事项记录
-/
def check_89febef5e369_13 : Rule :=
  ⟨"县级以上人民政府", "加强居住区、城市道路、商业网点、文化体育场馆、旅游景点、交通等公共场所的无障碍设施建设和改造", .duty⟩
theorem rule_89febef5e369_13 (e : Evidence) :
    review check_89febef5e369_13 e = finding check_89febef5e369_13.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_13.office check_89febef5e369_13.remit = .yes :=
  seen_iff check_89febef5e369_13 e
example : tests check_89febef5e369_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十六条（节选）　县级人民政府应当建立养老服务评估制度，对老年人定期免费体检，建立健全老年人健康档案，实施分级分类管理和服务。
机构身份与应办事项记录
-/
def check_89febef5e369_16 : Rule :=
  ⟨"县级人民政府", "建立养老服务评估制度，对老年人定期免费体检，建立健全老年人健康档案，实施分级分类管理和服务", .duty⟩
theorem rule_89febef5e369_16 (e : Evidence) :
    review check_89febef5e369_16 e = finding check_89febef5e369_16.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_16.office check_89febef5e369_16.remit = .yes :=
  seen_iff check_89febef5e369_16 e
example : tests check_89febef5e369_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十七条（节选）　县级以上人民政府应当建立健全居家养老扶持政策，支持社区老年人日间照料中心、老年人活动中心等开展养老活动，并通过签约、购买服务等方式为老年人提供生活照护等服务。
机构身份与应办事项记录
-/
def check_89febef5e369_17 : Rule :=
  ⟨"县级以上人民政府", "建立健全居家养老扶持政策，支持社区老年人日间照料中心、老年人活动中心等开展养老活动，并通过签约、购买服务等方式为老年人提供生活照护等服务", .duty⟩
theorem rule_89febef5e369_17 (e : Evidence) :
    review check_89febef5e369_17 e = finding check_89febef5e369_17.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_17.office check_89febef5e369_17.remit = .yes :=
  seen_iff check_89febef5e369_17 e
example : tests check_89febef5e369_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十一条（节选）　村（居）民委员会应当教育和引导家庭成员履行赡养、扶养义务，并组织开展各类活动，丰富居家老年人的精神文化生活。
机构身份与应办事项记录
-/
def check_89febef5e369_21 : Rule :=
  ⟨"村（居）民委员会", "教育和引导家庭成员履行赡养、扶养义务，并组织开展各类活动，丰富居家老年人的精神文化生活", .duty⟩
theorem rule_89febef5e369_21 (e : Evidence) :
    review check_89febef5e369_21 e = finding check_89febef5e369_21.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_21.office check_89febef5e369_21.remit = .yes :=
  seen_iff check_89febef5e369_21 e
example : tests check_89febef5e369_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十四条（节选）　政府投资举办的养老机构应当保障特困供养人员的养老服务需求。
机构身份与应办事项记录
-/
def check_89febef5e369_24 : Rule :=
  ⟨"政府投资举办的养老机构", "保障特困供养人员的养老服务需求", .duty⟩
theorem rule_89febef5e369_24 (e : Evidence) :
    review check_89febef5e369_24 e = finding check_89febef5e369_24.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_24.office check_89febef5e369_24.remit = .yes :=
  seen_iff check_89febef5e369_24 e
example : tests check_89febef5e369_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十六条（节选）　养老机构应当与收住的老年人或者其代理人订立养老服务合同，明确双方的权利和义务。
机构身份与应办事项记录
-/
def check_89febef5e369_26 : Rule :=
  ⟨"养老机构", "与收住的老年人或者其代理人订立养老服务合同，明确双方的权利和义务", .duty⟩
theorem rule_89febef5e369_26 (e : Evidence) :
    review check_89febef5e369_26 e = finding check_89febef5e369_26.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_26.office check_89febef5e369_26.remit = .yes :=
  seen_iff check_89febef5e369_26 e
example : tests check_89febef5e369_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十七条（节选）　养老机构应当公示各类服务项目的收费标准和依据。
机构身份与应办事项记录
-/
def check_89febef5e369_27 : Rule :=
  ⟨"养老机构", "公示各类服务项目的收费标准和依据", .duty⟩
theorem rule_89febef5e369_27 (e : Evidence) :
    review check_89febef5e369_27 e = finding check_89febef5e369_27.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_27.office check_89febef5e369_27.remit = .yes :=
  seen_iff check_89febef5e369_27 e
example : tests check_89febef5e369_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十三条（节选）　县级以上人民政府应当对生活长期不能自理、经济困难的老年人给予护理补贴。
机构身份与应办事项记录
-/
def check_89febef5e369_33 : Rule :=
  ⟨"县级以上人民政府", "对生活长期不能自理、经济困难的老年人给予护理补贴", .duty⟩
theorem rule_89febef5e369_33 (e : Evidence) :
    review check_89febef5e369_33 e = finding check_89febef5e369_33.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_33.office check_89febef5e369_33.remit = .yes :=
  seen_iff check_89febef5e369_33 e
example : tests check_89febef5e369_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十一条（节选）　养老服务组织应当执行养老服务标准。
机构身份与应办事项记录
-/
def check_89febef5e369_41 : Rule :=
  ⟨"养老服务组织", "执行养老服务标准", .duty⟩
theorem rule_89febef5e369_41 (e : Evidence) :
    review check_89febef5e369_41 e = finding check_89febef5e369_41.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_41.office check_89febef5e369_41.remit = .yes :=
  seen_iff check_89febef5e369_41 e
example : tests check_89febef5e369_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十二条（节选）　民政部门应当定期组织专家或者委托第三方专业机构，对养老机构进行综合评估，并将评估结果向社会公布。
机构身份与应办事项记录
-/
def check_89febef5e369_42 : Rule :=
  ⟨"民政部门", "定期组织专家或者委托第三方专业机构，对养老机构进行综合评估，并将评估结果向社会公布", .duty⟩
theorem rule_89febef5e369_42 (e : Evidence) :
    review check_89febef5e369_42 e = finding check_89febef5e369_42.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_42.office check_89febef5e369_42.remit = .yes :=
  seen_iff check_89febef5e369_42 e
example : tests check_89febef5e369_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十三条（节选）　民政部门应当建立养老机构诚信档案，向社会公开，接受社会查询和监督。
机构身份与应办事项记录
-/
def check_89febef5e369_43 : Rule :=
  ⟨"民政部门", "建立养老机构诚信档案，向社会公开，接受社会查询和监督", .duty⟩
theorem rule_89febef5e369_43 (e : Evidence) :
    review check_89febef5e369_43 e = finding check_89febef5e369_43.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_43.office check_89febef5e369_43.remit = .yes :=
  seen_iff check_89febef5e369_43 e
example : tests check_89febef5e369_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第五条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内的农业机械安全监督管理工作，其所属的农业机械安全监督管理机构具体负责农业机械安全监督管理的日常工作。
机构身份与职责记录
-/
def check_d56eaefacec4_5 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "本行政区域内的农业机械安全监督管理工作，其所属的农业机械安全监督管理机构具体负责农业机械安全监督管理的日常工作", .responsible⟩
theorem rule_d56eaefacec4_5 (e : Evidence) :
    review check_d56eaefacec4_5 e = finding check_d56eaefacec4_5.role true ↔ e.sameCase = true ∧
    e.identity check_d56eaefacec4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d56eaefacec4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d56eaefacec4_5.office check_d56eaefacec4_5.remit = .yes :=
  seen_iff check_d56eaefacec4_5 e
example : tests check_d56eaefacec4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十一条（节选）　农业机械化主管部门应当定期组织农业机械操作人员参加相关的农业机械安全法律、法规和农业机械新技术的培训。
机构身份与应办事项记录
-/
def check_d56eaefacec4_21 : Rule :=
  ⟨"农业机械化主管部门", "定期组织农业机械操作人员参加相关的农业机械安全法律、法规和农业机械新技术的培训", .duty⟩
theorem rule_d56eaefacec4_21 (e : Evidence) :
    review check_d56eaefacec4_21 e = finding check_d56eaefacec4_21.role true ↔ e.sameCase = true ∧
    e.identity check_d56eaefacec4_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d56eaefacec4_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d56eaefacec4_21.office check_d56eaefacec4_21.remit = .yes :=
  seen_iff check_d56eaefacec4_21 e
example : tests check_d56eaefacec4_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第四条（节选）　县级以上人民政府应当将农村公路的发展纳入国民经济和社会发展规划，将农村公路规划、建设、养护和管理所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_3fc55f51e8dd_4 : Rule :=
  ⟨"县级以上人民政府", "将农村公路的发展纳入国民经济和社会发展规划，将农村公路规划、建设、养护和管理所需经费列入本级财政预算", .duty⟩
theorem rule_3fc55f51e8dd_4 (e : Evidence) :
    review check_3fc55f51e8dd_4 e = finding check_3fc55f51e8dd_4.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_4.office check_3fc55f51e8dd_4.remit = .yes :=
  seen_iff check_3fc55f51e8dd_4 e
example : tests check_3fc55f51e8dd_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第五条（节选）　村民委员会应当教育村民爱路、护路，维护农村公路的路容、路貌。
机构身份与应办事项记录
-/
def check_3fc55f51e8dd_5 : Rule :=
  ⟨"村民委员会", "教育村民爱路、护路，维护农村公路的路容、路貌", .duty⟩
theorem rule_3fc55f51e8dd_5 (e : Evidence) :
    review check_3fc55f51e8dd_5 e = finding check_3fc55f51e8dd_5.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_5.office check_3fc55f51e8dd_5.remit = .yes :=
  seen_iff check_3fc55f51e8dd_5 e
example : tests check_3fc55f51e8dd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十五条（节选）　县级人民政府交通运输主管部门应当建立健全农村公路养护质量检查、考核和评定制度，建立健全质量安全保证体系和信用评价体系，加强检查监督。
机构身份与应办事项记录
-/
def check_3fc55f51e8dd_15 : Rule :=
  ⟨"县级人民政府交通运输主管部门", "建立健全农村公路养护质量检查、考核和评定制度，建立健全质量安全保证体系和信用评价体系，加强检查监督", .duty⟩
theorem rule_3fc55f51e8dd_15 (e : Evidence) :
    review check_3fc55f51e8dd_15 e = finding check_3fc55f51e8dd_15.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_15.office check_3fc55f51e8dd_15.remit = .yes :=
  seen_iff check_3fc55f51e8dd_15 e
example : tests check_3fc55f51e8dd_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十九条（节选）　县级人民政府交通运输主管部门负责农村公路的路政管理工作。
机构身份与职责记录
-/
def check_3fc55f51e8dd_19 : Rule :=
  ⟨"县级人民政府交通运输主管部门", "农村公路的路政管理工作", .responsible⟩
theorem rule_3fc55f51e8dd_19 (e : Evidence) :
    review check_3fc55f51e8dd_19 e = finding check_3fc55f51e8dd_19.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_19.office check_3fc55f51e8dd_19.remit = .yes :=
  seen_iff check_3fc55f51e8dd_19 e
example : tests check_3fc55f51e8dd_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十一条（节选）　县、乡（镇）人民政府可以通过政府购买服务，引入专业企业、社会资本养护农村公路。
机构身份与可选事项记录
-/
def check_3fc55f51e8dd_31 : Rule :=
  ⟨"县、乡（镇）人民政府", "通过政府购买服务，引入专业企业、社会资本养护农村公路", .permission⟩
theorem rule_3fc55f51e8dd_31 (e : Evidence) :
    review check_3fc55f51e8dd_31 e = finding check_3fc55f51e8dd_31.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_31.office check_3fc55f51e8dd_31.remit = .yes :=
  seen_iff check_3fc55f51e8dd_31 e
example : tests check_3fc55f51e8dd_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十四条（节选）　县级以上人民政府交通运输主管部门和公路管理机构应当加强农村公路专项资金管理，提高资金使用效益。
机构身份与应办事项记录
-/
def check_3fc55f51e8dd_34 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门和公路管理机构", "加强农村公路专项资金管理，提高资金使用效益", .duty⟩
theorem rule_3fc55f51e8dd_34 (e : Evidence) :
    review check_3fc55f51e8dd_34 e = finding check_3fc55f51e8dd_34.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_34.office check_3fc55f51e8dd_34.remit = .yes :=
  seen_iff check_3fc55f51e8dd_34 e
example : tests check_3fc55f51e8dd_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第十条（节选）　办案机关应当自收到困难救助资金后五个工作日内，将困难救助资金发放给被救助人。
机构身份与应办事项记录
-/
def check_9a9de5683408_10 : Rule :=
  ⟨"办案机关", "自收到困难救助资金后五个工作日内，将困难救助资金发放给被救助人", .duty⟩
theorem rule_9a9de5683408_10 (e : Evidence) :
    review check_9a9de5683408_10 e = finding check_9a9de5683408_10.role true ↔ e.sameCase = true ∧
    e.identity check_9a9de5683408_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a9de5683408_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a9de5683408_10.office check_9a9de5683408_10.remit = .yes :=
  seen_iff check_9a9de5683408_10 e
example : tests check_9a9de5683408_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第十四条（节选）　各级人民政府、人民法院、人民检察院应当每年向本级人民代表大会常务委员会报告一次本条例实施情况。
机构身份与应办事项记录
-/
def check_9a9de5683408_14 : Rule :=
  ⟨"各级人民政府、人民法院、人民检察院", "每年向本级人民代表大会常务委员会报告一次本条例实施情况", .duty⟩
theorem rule_9a9de5683408_14 (e : Evidence) :
    review check_9a9de5683408_14 e = finding check_9a9de5683408_14.role true ↔ e.sameCase = true ∧
    e.identity check_9a9de5683408_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a9de5683408_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a9de5683408_14.office check_9a9de5683408_14.remit = .yes :=
  seen_iff check_9a9de5683408_14 e
example : tests check_9a9de5683408_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三条（节选）　各级人民政府应当贯彻国家就业政策，实行劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，多渠道扩大就业，以创业带动就业，逐步建立和完善市场创业和就业机制。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_3 : Rule :=
  ⟨"各级人民政府", "贯彻国家就业政策，实行劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，多渠道扩大就业，以创业带动就业，逐步建立和完善市场创业和就业机制", .duty⟩
theorem rule_5f8ced0e476d_3 (e : Evidence) :
    review check_5f8ced0e476d_3 e = finding check_5f8ced0e476d_3.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_3.office check_5f8ced0e476d_3.remit = .yes :=
  seen_iff check_5f8ced0e476d_3 e
example : tests check_5f8ced0e476d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第四条（节选）　县级以上人民政府应当把创业和扩大就业作为经济社会发展的重要目标，完善创业和就业政策，统筹协调创业和就业工作中的重大问题，创造公平的创业和就业环境。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_4 : Rule :=
  ⟨"县级以上人民政府", "把创业和扩大就业作为经济社会发展的重要目标，完善创业和就业政策，统筹协调创业和就业工作中的重大问题，创造公平的创业和就业环境", .duty⟩
theorem rule_5f8ced0e476d_4 (e : Evidence) :
    review check_5f8ced0e476d_4 e = finding check_5f8ced0e476d_4.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_4.office check_5f8ced0e476d_4.remit = .yes :=
  seen_iff check_5f8ced0e476d_4 e
example : tests check_5f8ced0e476d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第七条（节选）　县级以上人民政府应当在本级财政预算中安排创业发展资金和就业专项资金。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_7 : Rule :=
  ⟨"县级以上人民政府", "在本级财政预算中安排创业发展资金和就业专项资金", .duty⟩
theorem rule_5f8ced0e476d_7 (e : Evidence) :
    review check_5f8ced0e476d_7 e = finding check_5f8ced0e476d_7.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_7.office check_5f8ced0e476d_7.remit = .yes :=
  seen_iff check_5f8ced0e476d_7 e
example : tests check_5f8ced0e476d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第八条（节选）　县级以上人民政府应当建立创业项目评估和推介制度。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_8 : Rule :=
  ⟨"县级以上人民政府", "建立创业项目评估和推介制度", .duty⟩
theorem rule_5f8ced0e476d_8 (e : Evidence) :
    review check_5f8ced0e476d_8 e = finding check_5f8ced0e476d_8.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_8.office check_5f8ced0e476d_8.remit = .yes :=
  seen_iff check_5f8ced0e476d_8 e
example : tests check_5f8ced0e476d_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第九条（节选）　各级人民政府应当统筹规划，安排建设适宜劳动者创业的创业园区、街区等创业基地，搞好基础设施及配套设施建设。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_9 : Rule :=
  ⟨"各级人民政府", "统筹规划，安排建设适宜劳动者创业的创业园区、街区等创业基地，搞好基础设施及配套设施建设", .duty⟩
theorem rule_5f8ced0e476d_9 (e : Evidence) :
    review check_5f8ced0e476d_9 e = finding check_5f8ced0e476d_9.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_9.office check_5f8ced0e476d_9.remit = .yes :=
  seen_iff check_5f8ced0e476d_9 e
example : tests check_5f8ced0e476d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十条（节选）　各级人民政府应当引导金融机构、保险机构为创业者提供信贷、保险，鼓励区内外民营资本进入担保行业，发展多种出资方式的担保机构，为创业者贷款提供担保服务。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_10 : Rule :=
  ⟨"各级人民政府", "引导金融机构、保险机构为创业者提供信贷、保险，鼓励区内外民营资本进入担保行业，发展多种出资方式的担保机构，为创业者贷款提供担保服务", .duty⟩
theorem rule_5f8ced0e476d_10 (e : Evidence) :
    review check_5f8ced0e476d_10 e = finding check_5f8ced0e476d_10.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_10.office check_5f8ced0e476d_10.remit = .yes :=
  seen_iff check_5f8ced0e476d_10 e
example : tests check_5f8ced0e476d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十二条（节选）　人力资源和社会保障行政部门应当加强对创业和就业公共服务工作的指导和管理。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_12 : Rule :=
  ⟨"人力资源和社会保障行政部门", "加强对创业和就业公共服务工作的指导和管理", .duty⟩
theorem rule_5f8ced0e476d_12 (e : Evidence) :
    review check_5f8ced0e476d_12 e = finding check_5f8ced0e476d_12.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_12.office check_5f8ced0e476d_12.remit = .yes :=
  seen_iff check_5f8ced0e476d_12 e
example : tests check_5f8ced0e476d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十三条（节选）　创业和就业公共服务机构应当建立创业和就业信息管理服务系统，设立创业和就业服务热线，为劳动者和用人单位提供创业和就业服务。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_13 : Rule :=
  ⟨"创业和就业公共服务机构", "建立创业和就业信息管理服务系统，设立创业和就业服务热线，为劳动者和用人单位提供创业和就业服务", .duty⟩
theorem rule_5f8ced0e476d_13 (e : Evidence) :
    review check_5f8ced0e476d_13 e = finding check_5f8ced0e476d_13.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_13.office check_5f8ced0e476d_13.remit = .yes :=
  seen_iff check_5f8ced0e476d_13 e
example : tests check_5f8ced0e476d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十五条（节选）　创业和就业公共服务机构可以根据用人单位委托提供档案代管、代理招聘、跨地区人员招聘、劳动保障事务代理等服务。
机构身份与可选事项记录
-/
def check_5f8ced0e476d_15 : Rule :=
  ⟨"创业和就业公共服务机构", "根据用人单位委托提供档案代管、代理招聘、跨地区人员招聘、劳动保障事务代理等服务", .permission⟩
theorem rule_5f8ced0e476d_15 (e : Evidence) :
    review check_5f8ced0e476d_15 e = finding check_5f8ced0e476d_15.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_15.office check_5f8ced0e476d_15.remit = .yes :=
  seen_iff check_5f8ced0e476d_15 e
example : tests check_5f8ced0e476d_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十六条（节选）　各级人力资源和社会保障行政主管部门应当加强对职业中介机构的管理，提高职业中介服务的质量。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_16 : Rule :=
  ⟨"各级人力资源和社会保障行政主管部门", "加强对职业中介机构的管理，提高职业中介服务的质量", .duty⟩
theorem rule_5f8ced0e476d_16 (e : Evidence) :
    review check_5f8ced0e476d_16 e = finding check_5f8ced0e476d_16.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_16.office check_5f8ced0e476d_16.remit = .yes :=
  seen_iff check_5f8ced0e476d_16 e
example : tests check_5f8ced0e476d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十九条（节选）　职业中介机构应当在服务场所显著位置公示许可证照、服务范围、收费依据、标准和监管部门的投诉、举报监督电话，接受人力资源和社会保障行政部门的监督。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_19 : Rule :=
  ⟨"职业中介机构", "在服务场所显著位置公示许可证照、服务范围、收费依据、标准和监管部门的投诉、举报监督电话，接受人力资源和社会保障行政部门的监督", .duty⟩
theorem rule_5f8ced0e476d_19 (e : Evidence) :
    review check_5f8ced0e476d_19 e = finding check_5f8ced0e476d_19.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_19.office check_5f8ced0e476d_19.remit = .yes :=
  seen_iff check_5f8ced0e476d_19 e
example : tests check_5f8ced0e476d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十三条（节选）　县级以上人民政府应当加强职业教育和培训工作，建立适应市场需求、结构合理、形式多样、自主发展的现代职业教育培训体系，加强城乡职业教育师资、实训基地等建设。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_23 : Rule :=
  ⟨"县级以上人民政府", "加强职业教育和培训工作，建立适应市场需求、结构合理、形式多样、自主发展的现代职业教育培训体系，加强城乡职业教育师资、实训基地等建设", .duty⟩
theorem rule_5f8ced0e476d_23 (e : Evidence) :
    review check_5f8ced0e476d_23 e = finding check_5f8ced0e476d_23.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_23.office check_5f8ced0e476d_23.remit = .yes :=
  seen_iff check_5f8ced0e476d_23 e
example : tests check_5f8ced0e476d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十四条（节选）　各类职业培训机构应当依法开展职业技能和职业资格培训活动，增强培训的针对性和实用性，提高培训质量。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_24 : Rule :=
  ⟨"各类职业培训机构", "依法开展职业技能和职业资格培训活动，增强培训的针对性和实用性，提高培训质量", .duty⟩
theorem rule_5f8ced0e476d_24 (e : Evidence) :
    review check_5f8ced0e476d_24 e = finding check_5f8ced0e476d_24.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_24.office check_5f8ced0e476d_24.remit = .yes :=
  seen_iff check_5f8ced0e476d_24 e
example : tests check_5f8ced0e476d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十七条（节选）　县级以上人民政府应当推行国家职业资格证书制度，加强劳动者职业技能鉴定和专业技术人员职称评定考核工作，为劳动者创业和就业创造有利条件。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_27 : Rule :=
  ⟨"县级以上人民政府", "推行国家职业资格证书制度，加强劳动者职业技能鉴定和专业技术人员职称评定考核工作，为劳动者创业和就业创造有利条件", .duty⟩
theorem rule_5f8ced0e476d_27 (e : Evidence) :
    review check_5f8ced0e476d_27 e = finding check_5f8ced0e476d_27.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_27.office check_5f8ced0e476d_27.remit = .yes :=
  seen_iff check_5f8ced0e476d_27 e
example : tests check_5f8ced0e476d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十八条（节选）　县级以上人民政府应当有计划地投资开发公益性岗位，安排就业困难人员就业,并依照国家规定给予岗位补贴。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_28 : Rule :=
  ⟨"县级以上人民政府", "有计划地投资开发公益性岗位，安排就业困难人员就业,并依照国家规定给予岗位补贴", .duty⟩
theorem rule_5f8ced0e476d_28 (e : Evidence) :
    review check_5f8ced0e476d_28 e = finding check_5f8ced0e476d_28.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_28.office check_5f8ced0e476d_28.remit = .yes :=
  seen_iff check_5f8ced0e476d_28 e
example : tests check_5f8ced0e476d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十九条（节选）　各级人民政府应当建立零就业家庭就业专项援助制度，保证零就业家庭至少有一人实现就业。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_29 : Rule :=
  ⟨"各级人民政府", "建立零就业家庭就业专项援助制度，保证零就业家庭至少有一人实现就业", .duty⟩
theorem rule_5f8ced0e476d_29 (e : Evidence) :
    review check_5f8ced0e476d_29 e = finding check_5f8ced0e476d_29.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_29.office check_5f8ced0e476d_29.remit = .yes :=
  seen_iff check_5f8ced0e476d_29 e
example : tests check_5f8ced0e476d_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十三条（节选）　各级司法行政部门和行业协会应当做好对进城就业的农村劳动者和就业困难人员的法律服务工作。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_33 : Rule :=
  ⟨"各级司法行政部门和行业协会", "做好对进城就业的农村劳动者和就业困难人员的法律服务工作", .duty⟩
theorem rule_5f8ced0e476d_33 (e : Evidence) :
    review check_5f8ced0e476d_33 e = finding check_5f8ced0e476d_33.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_33.office check_5f8ced0e476d_33.remit = .yes :=
  seen_iff check_5f8ced0e476d_33 e
example : tests check_5f8ced0e476d_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十四条（节选）　县级以上人民政府和相关部门应当建立促进创业和就业目标责任制和监督考核制度,按照促进创业和就业目标责任制的要求，对所属的有关部门和下一级人民政府进行考核和监督。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_34 : Rule :=
  ⟨"县级以上人民政府和相关部门", "建立促进创业和就业目标责任制和监督考核制度,按照促进创业和就业目标责任制的要求，对所属的有关部门和下一级人民政府进行考核和监督", .duty⟩
theorem rule_5f8ced0e476d_34 (e : Evidence) :
    review check_5f8ced0e476d_34 e = finding check_5f8ced0e476d_34.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_34.office check_5f8ced0e476d_34.remit = .yes :=
  seen_iff check_5f8ced0e476d_34 e
example : tests check_5f8ced0e476d_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十五条（节选）　审计机关、财政部门应当依法对创业资金和就业专项资金的管理和使用情况进行监督检查。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_35 : Rule :=
  ⟨"审计机关、财政部门", "依法对创业资金和就业专项资金的管理和使用情况进行监督检查", .duty⟩
theorem rule_5f8ced0e476d_35 (e : Evidence) :
    review check_5f8ced0e476d_35 e = finding check_5f8ced0e476d_35.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_35.office check_5f8ced0e476d_35.remit = .yes :=
  seen_iff check_5f8ced0e476d_35 e
example : tests check_5f8ced0e476d_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十六条（节选）　人力资源和社会保障行政主管部门应当对创业和就业情况进行监督检查，建立举报、投诉制度，公开举报投诉电话和电子信箱，受理举报、投诉，并及时予以核实处理。
机构身份与应办事项记录
-/
def check_5f8ced0e476d_36 : Rule :=
  ⟨"人力资源和社会保障行政主管部门", "对创业和就业情况进行监督检查，建立举报、投诉制度，公开举报投诉电话和电子信箱，受理举报、投诉，并及时予以核实处理", .duty⟩
theorem rule_5f8ced0e476d_36 (e : Evidence) :
    review check_5f8ced0e476d_36 e = finding check_5f8ced0e476d_36.role true ↔ e.sameCase = true ∧
    e.identity check_5f8ced0e476d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8ced0e476d_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8ced0e476d_36.office check_5f8ced0e476d_36.remit = .yes :=
  seen_iff check_5f8ced0e476d_36 e
example : tests check_5f8ced0e476d_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第六条（节选）　设区的市人民政府司法行政部门负责本行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的日常监督管理。
机构身份与职责记录
-/
def check_9325cd749710_6 : Rule :=
  ⟨"设区的市人民政府司法行政部门", "本行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的日常监督管理", .responsible⟩
theorem rule_9325cd749710_6 (e : Evidence) :
    review check_9325cd749710_6 e = finding check_9325cd749710_6.role true ↔ e.sameCase = true ∧
    e.identity check_9325cd749710_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9325cd749710_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9325cd749710_6.office check_9325cd749710_6.remit = .yes :=
  seen_iff check_9325cd749710_6 e
example : tests check_9325cd749710_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十九条（节选）　司法鉴定机构可以根据司法鉴定业务需要聘用司法鉴定人助理，辅助司法鉴定人实施司法鉴定活动。
机构身份与可选事项记录
-/
def check_9325cd749710_19 : Rule :=
  ⟨"司法鉴定机构", "根据司法鉴定业务需要聘用司法鉴定人助理，辅助司法鉴定人实施司法鉴定活动", .permission⟩
theorem rule_9325cd749710_19 (e : Evidence) :
    review check_9325cd749710_19 e = finding check_9325cd749710_19.role true ↔ e.sameCase = true ∧
    e.identity check_9325cd749710_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9325cd749710_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9325cd749710_19.office check_9325cd749710_19.remit = .yes :=
  seen_iff check_9325cd749710_19 e
example : tests check_9325cd749710_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十四条（节选）　司法鉴定机构应当按照档案管理规定，将司法鉴定意见书和鉴定资料整理立卷归档，妥善保管。
机构身份与应办事项记录
-/
def check_9325cd749710_34 : Rule :=
  ⟨"司法鉴定机构", "按照档案管理规定，将司法鉴定意见书和鉴定资料整理立卷归档，妥善保管", .duty⟩
theorem rule_9325cd749710_34 (e : Evidence) :
    review check_9325cd749710_34 e = finding check_9325cd749710_34.role true ↔ e.sameCase = true ∧
    e.identity check_9325cd749710_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9325cd749710_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9325cd749710_34.office check_9325cd749710_34.remit = .yes :=
  seen_iff check_9325cd749710_34 e
example : tests check_9325cd749710_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十八条（节选）　司法鉴定行业协会应当加强行业自律，建立健全行业投诉处理和纠纷调解机制，监督、指导会员遵守职业道德和职业纪律，为会员提供业务交流和教育培训服务，协助司法行政部门开展司法鉴定管理相关工作。
机构身份与应办事项记录
-/
def check_9325cd749710_38 : Rule :=
  ⟨"司法鉴定行业协会", "加强行业自律，建立健全行业投诉处理和纠纷调解机制，监督、指导会员遵守职业道德和职业纪律，为会员提供业务交流和教育培训服务，协助司法行政部门开展司法鉴定管理相关工作", .duty⟩
theorem rule_9325cd749710_38 (e : Evidence) :
    review check_9325cd749710_38 e = finding check_9325cd749710_38.role true ↔ e.sameCase = true ∧
    e.identity check_9325cd749710_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9325cd749710_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9325cd749710_38.office check_9325cd749710_38.remit = .yes :=
  seen_iff check_9325cd749710_38 e
example : tests check_9325cd749710_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第五条（节选）　制定机关应当依照法定权限和程序制定规范性文件并公开发布，依法向人大常委会报送备案。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_5 : Rule :=
  ⟨"制定机关", "依照法定权限和程序制定规范性文件并公开发布，依法向人大常委会报送备案", .duty⟩
theorem rule_3643bcdc3a72_5 (e : Evidence) :
    review check_3643bcdc3a72_5 e = finding check_3643bcdc3a72_5.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_5.office check_3643bcdc3a72_5.remit = .yes :=
  seen_iff check_3643bcdc3a72_5 e
example : tests check_3643bcdc3a72_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第七条（节选）　各级人大常委会应当加强备案审查工作联系。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_7 : Rule :=
  ⟨"各级人大常委会", "加强备案审查工作联系", .duty⟩
theorem rule_3643bcdc3a72_7 (e : Evidence) :
    review check_3643bcdc3a72_7 e = finding check_3643bcdc3a72_7.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_7.office check_3643bcdc3a72_7.remit = .yes :=
  seen_iff check_3643bcdc3a72_7 e
example : tests check_3643bcdc3a72_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第九条（节选）　制定机关应当建立规范性文件报送备案的工作制度，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_9 : Rule :=
  ⟨"制定机关", "建立规范性文件报送备案的工作制度，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作", .duty⟩
theorem rule_3643bcdc3a72_9 (e : Evidence) :
    review check_3643bcdc3a72_9 e = finding check_3643bcdc3a72_9.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_9.office check_3643bcdc3a72_9.remit = .yes :=
  seen_iff check_3643bcdc3a72_9 e
example : tests check_3643bcdc3a72_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十五条（节选）　备案审查工作机构应当在备案登记之日起十日内，按照职责分工，将规范性文件分送有关专门委员会、工作委员会审查。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_15 : Rule :=
  ⟨"备案审查工作机构", "在备案登记之日起十日内，按照职责分工，将规范性文件分送有关专门委员会、工作委员会审查", .duty⟩
theorem rule_3643bcdc3a72_15 (e : Evidence) :
    review check_3643bcdc3a72_15 e = finding check_3643bcdc3a72_15.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_15.office check_3643bcdc3a72_15.remit = .yes :=
  seen_iff check_3643bcdc3a72_15 e
example : tests check_3643bcdc3a72_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十六条（节选）　制定机关应当在备案完成之日起十日内，在法规规章规范性文件数据库中对规范性文件文本进行确认，确保入库文件及时、准确、完整、可用。
机构身份与应办事项记录
-/
def check_3643bcdc3a72_16 : Rule :=
  ⟨"制定机关", "在备案完成之日起十日内，在法规规章规范性文件数据库中对规范性文件文本进行确认，确保入库文件及时、准确、完整、可用", .duty⟩
theorem rule_3643bcdc3a72_16 (e : Evidence) :
    review check_3643bcdc3a72_16 e = finding check_3643bcdc3a72_16.role true ↔ e.sameCase = true ∧
    e.identity check_3643bcdc3a72_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3643bcdc3a72_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3643bcdc3a72_16.office check_3643bcdc3a72_16.remit = .yes :=
  seen_iff check_3643bcdc3a72_16 e
example : tests check_3643bcdc3a72_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
