import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十四条（节选）　县级以上人民政府信息化主管部门应当会同发展改革、财政、审计、监察等部门，对政府投资信息工程建设项目资金使用情况进行监督检查。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_14 : Rule :=
  ⟨"县级以上人民政府信息化主管部门", "会同发展改革、财政、审计、监察等部门，对政府投资信息工程建设项目资金使用情况进行监督检查", .duty⟩
theorem rule_1ac8ba9c4060_14 (e : Evidence) :
    review check_1ac8ba9c4060_14 e = finding check_1ac8ba9c4060_14.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_14.office check_1ac8ba9c4060_14.remit = .yes :=
  seen_iff check_1ac8ba9c4060_14 e
example : tests check_1ac8ba9c4060_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十八条（节选）　县级以上人民政府信息化主管部门应当会同有关部门，定期编制本行政区域内信息技术推广应用指南，确定推广应用的目标和重点领域，组织实施重点推广应用项目。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_18 : Rule :=
  ⟨"县级以上人民政府信息化主管部门", "会同有关部门，定期编制本行政区域内信息技术推广应用指南，确定推广应用的目标和重点领域，组织实施重点推广应用项目", .duty⟩
theorem rule_1ac8ba9c4060_18 (e : Evidence) :
    review check_1ac8ba9c4060_18 e = finding check_1ac8ba9c4060_18.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_18.office check_1ac8ba9c4060_18.remit = .yes :=
  seen_iff check_1ac8ba9c4060_18 e
example : tests check_1ac8ba9c4060_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十九条（节选）　县级以上人民政府应当加强电子政务建设，使用统一的电子政务网络平台。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_19 : Rule :=
  ⟨"县级以上人民政府", "加强电子政务建设，使用统一的电子政务网络平台", .duty⟩
theorem rule_1ac8ba9c4060_19 (e : Evidence) :
    review check_1ac8ba9c4060_19 e = finding check_1ac8ba9c4060_19.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_19.office check_1ac8ba9c4060_19.remit = .yes :=
  seen_iff check_1ac8ba9c4060_19 e
example : tests check_1ac8ba9c4060_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十一条（节选）　县级以上人民政府应当在农牧区大力推广应用信息技术，制定具体的扶持政策和措施，加强农牧区信息基础设施建设和农牧民信息化知识的培训，整合涉农信息资源，建立和完善农牧区信息服务体系，为农牧民提供信息服务。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_21 : Rule :=
  ⟨"县级以上人民政府", "在农牧区大力推广应用信息技术，制定具体的扶持政策和措施，加强农牧区信息基础设施建设和农牧民信息化知识的培训，整合涉农信息资源，建立和完善农牧区信息服务体系，为农牧民提供信息服务", .duty⟩
theorem rule_1ac8ba9c4060_21 (e : Evidence) :
    review check_1ac8ba9c4060_21 e = finding check_1ac8ba9c4060_21.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_21.office check_1ac8ba9c4060_21.remit = .yes :=
  seen_iff check_1ac8ba9c4060_21 e
example : tests check_1ac8ba9c4060_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十五条（节选）　县级以上人民政府应当组织有关部门开发公共性、基础性的信息资源，开展公益性信息服务，扶持和鼓励社会力量开发信息资源。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_25 : Rule :=
  ⟨"县级以上人民政府", "组织有关部门开发公共性、基础性的信息资源，开展公益性信息服务，扶持和鼓励社会力量开发信息资源", .duty⟩
theorem rule_1ac8ba9c4060_25 (e : Evidence) :
    review check_1ac8ba9c4060_25 e = finding check_1ac8ba9c4060_25.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_25.office check_1ac8ba9c4060_25.remit = .yes :=
  seen_iff check_1ac8ba9c4060_25 e
example : tests check_1ac8ba9c4060_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十三条（节选）　县级以上人民政府信息化主管部门应当会同有关部门，按照各自职责依法对信息产品市场实施监督管理，维护公平竞争秩序和保护消费者的合法权益。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_33 : Rule :=
  ⟨"县级以上人民政府信息化主管部门", "会同有关部门，按照各自职责依法对信息产品市场实施监督管理，维护公平竞争秩序和保护消费者的合法权益", .duty⟩
theorem rule_1ac8ba9c4060_33 (e : Evidence) :
    review check_1ac8ba9c4060_33 e = finding check_1ac8ba9c4060_33.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_33.office check_1ac8ba9c4060_33.remit = .yes :=
  seen_iff check_1ac8ba9c4060_33 e
example : tests check_1ac8ba9c4060_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第三条（节选）　各级机关、单位应当按照中共中央、国务院《信访工作条例》的规定，落实属地责任和部门责任，在各自职权范围内依法履行信访工作职责。
机构身份与应办事项记录
-/
def check_8e0f9d24a332_3 : Rule :=
  ⟨"各级机关、单位", "按照中共中央、国务院《信访工作条例》的规定，落实属地责任和部门责任，在各自职权范围内依法履行信访工作职责", .duty⟩
theorem rule_8e0f9d24a332_3 (e : Evidence) :
    review check_8e0f9d24a332_3 e = finding check_8e0f9d24a332_3.role true ↔ e.sameCase = true ∧
    e.identity check_8e0f9d24a332_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e0f9d24a332_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e0f9d24a332_3.office check_8e0f9d24a332_3.remit = .yes :=
  seen_iff check_8e0f9d24a332_3 e
example : tests check_8e0f9d24a332_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第五条（节选）　各级机关、单位应当利用多种群众工作载体，完善社会矛盾纠纷多元排查调处化解机制，推动人民调解、行政调解、司法调解等协调联动，综合运用法律、政策、经济、行政等手段和教育、协商、疏导、听证评议等方式，整合力量，多措并举化解矛盾纠纷，从源头上预防和减少信访事项的发生。
机构身份与应办事项记录
-/
def check_8e0f9d24a332_5 : Rule :=
  ⟨"各级机关、单位", "利用多种群众工作载体，完善社会矛盾纠纷多元排查调处化解机制，推动人民调解、行政调解、司法调解等协调联动，综合运用法律、政策、经济、行政等手段和教育、协商、疏导、听证评议等方式，整合力量，多措并举化解矛盾纠纷，从源头上预防和减少信访事项的发生", .duty⟩
theorem rule_8e0f9d24a332_5 (e : Evidence) :
    review check_8e0f9d24a332_5 e = finding check_8e0f9d24a332_5.role true ↔ e.sameCase = true ∧
    e.identity check_8e0f9d24a332_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e0f9d24a332_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e0f9d24a332_5.office check_8e0f9d24a332_5.remit = .yes :=
  seen_iff check_8e0f9d24a332_5 e
example : tests check_8e0f9d24a332_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第四条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
机构身份与职责记录
-/
def check_31c23086a215_4 : Rule :=
  ⟨"县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作", .responsible⟩
theorem rule_31c23086a215_4 (e : Evidence) :
    review check_31c23086a215_4 e = finding check_31c23086a215_4.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_4.office check_31c23086a215_4.remit = .yes :=
  seen_iff check_31c23086a215_4 e
example : tests check_31c23086a215_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第五条（节选）　县级以上人民政府应当推动公共图书馆数字化、网络化、智能化发展，建设智慧图书馆，提升公共图书馆运行和服务效能。
机构身份与应办事项记录
-/
def check_31c23086a215_5 : Rule :=
  ⟨"县级以上人民政府", "推动公共图书馆数字化、网络化、智能化发展，建设智慧图书馆，提升公共图书馆运行和服务效能", .duty⟩
theorem rule_31c23086a215_5 (e : Evidence) :
    review check_31c23086a215_5 e = finding check_31c23086a215_5.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_5.office check_31c23086a215_5.remit = .yes :=
  seen_iff check_31c23086a215_5 e
example : tests check_31c23086a215_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第六条（节选）　各级人民政府应当加强公共图书馆的宣传，提高公共图书馆的知晓度，引导社会公众利用公共图书馆。
机构身份与应办事项记录
-/
def check_31c23086a215_6 : Rule :=
  ⟨"各级人民政府", "加强公共图书馆的宣传，提高公共图书馆的知晓度，引导社会公众利用公共图书馆", .duty⟩
theorem rule_31c23086a215_6 (e : Evidence) :
    review check_31c23086a215_6 e = finding check_31c23086a215_6.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_6.office check_31c23086a215_6.remit = .yes :=
  seen_iff check_31c23086a215_6 e
example : tests check_31c23086a215_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第七条（节选）　县级以上人民政府应当设立公共图书馆。
机构身份与应办事项记录
-/
def check_31c23086a215_7 : Rule :=
  ⟨"县级以上人民政府", "设立公共图书馆", .duty⟩
theorem rule_31c23086a215_7 (e : Evidence) :
    review check_31c23086a215_7 e = finding check_31c23086a215_7.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_7.office check_31c23086a215_7.remit = .yes :=
  seen_iff check_31c23086a215_7 e
example : tests check_31c23086a215_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第九条（节选）　县级以上人民政府应当组织文化、人力资源和社会保障等有关部门，按照国家和自治区公布的标准和规范，合理配置满足图书馆专业化、高质量发展的工作人员。
机构身份与应办事项记录
-/
def check_31c23086a215_9 : Rule :=
  ⟨"县级以上人民政府", "组织文化、人力资源和社会保障等有关部门，按照国家和自治区公布的标准和规范，合理配置满足图书馆专业化、高质量发展的工作人员", .duty⟩
theorem rule_31c23086a215_9 (e : Evidence) :
    review check_31c23086a215_9 e = finding check_31c23086a215_9.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_9.office check_31c23086a215_9.remit = .yes :=
  seen_iff check_31c23086a215_9 e
example : tests check_31c23086a215_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十五条（节选）　县级人民政府应当对城市书房、农村文化大院、百姓书屋等新型阅读空间的运行与维护给予适当经费补助。
机构身份与应办事项记录
-/
def check_31c23086a215_15 : Rule :=
  ⟨"县级人民政府", "对城市书房、农村文化大院、百姓书屋等新型阅读空间的运行与维护给予适当经费补助", .duty⟩
theorem rule_31c23086a215_15 (e : Evidence) :
    review check_31c23086a215_15 e = finding check_31c23086a215_15.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_15.office check_31c23086a215_15.remit = .yes :=
  seen_iff check_31c23086a215_15 e
example : tests check_31c23086a215_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十条（节选）　各级人民政府应当在公共图书馆设置政府公开信息查阅专区，为社会公众提供便利。
机构身份与应办事项记录
-/
def check_31c23086a215_20 : Rule :=
  ⟨"各级人民政府", "在公共图书馆设置政府公开信息查阅专区，为社会公众提供便利", .duty⟩
theorem rule_31c23086a215_20 (e : Evidence) :
    review check_31c23086a215_20 e = finding check_31c23086a215_20.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_20.office check_31c23086a215_20.remit = .yes :=
  seen_iff check_31c23086a215_20 e
example : tests check_31c23086a215_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十一条（节选）　县级以上人民政府应当支持公共图书馆与文化馆、博物馆、美术馆、书店等建立联动机制，加强功能融合，提高服务效能。
机构身份与应办事项记录
-/
def check_31c23086a215_21 : Rule :=
  ⟨"县级以上人民政府", "支持公共图书馆与文化馆、博物馆、美术馆、书店等建立联动机制，加强功能融合，提高服务效能", .duty⟩
theorem rule_31c23086a215_21 (e : Evidence) :
    review check_31c23086a215_21 e = finding check_31c23086a215_21.role true ↔ e.sameCase = true ∧
    e.identity check_31c23086a215_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c23086a215_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c23086a215_21.office check_31c23086a215_21.remit = .yes :=
  seen_iff check_31c23086a215_21 e
example : tests check_31c23086a215_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第六条（节选）　公路建设工程从业单位应当书面明确相应的项目负责人和质量负责人。
机构身份与应办事项记录
-/
def check_296239ff5565_6 : Rule :=
  ⟨"公路建设工程从业单位", "书面明确相应的项目负责人和质量负责人", .duty⟩
theorem rule_296239ff5565_6 (e : Evidence) :
    review check_296239ff5565_6 e = finding check_296239ff5565_6.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_6.office check_296239ff5565_6.remit = .yes :=
  seen_iff check_296239ff5565_6 e
example : tests check_296239ff5565_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第七条（节选）　建设单位应当建立健全公路建设工程质量保证体系，设置质量管理机构或者配备专职质量管理人员，落实工程质量责任制，并定期向交通运输主管部门报告工程项目质量状况，发现工程质量问题，及时组织整改。
机构身份与应办事项记录
-/
def check_296239ff5565_7 : Rule :=
  ⟨"建设单位", "建立健全公路建设工程质量保证体系，设置质量管理机构或者配备专职质量管理人员，落实工程质量责任制，并定期向交通运输主管部门报告工程项目质量状况，发现工程质量问题，及时组织整改", .duty⟩
theorem rule_296239ff5565_7 (e : Evidence) :
    review check_296239ff5565_7 e = finding check_296239ff5565_7.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_7.office check_296239ff5565_7.remit = .yes :=
  seen_iff check_296239ff5565_7 e
example : tests check_296239ff5565_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第八条（节选）　建设单位应当按照有关规定，对设计单位、施工单位提交的公路建设工程风险评估报告进行审核，并将审核结论作为确定设计和施工方案的重要依据。
机构身份与应办事项记录
-/
def check_296239ff5565_8 : Rule :=
  ⟨"建设单位", "按照有关规定，对设计单位、施工单位提交的公路建设工程风险评估报告进行审核，并将审核结论作为确定设计和施工方案的重要依据", .duty⟩
theorem rule_296239ff5565_8 (e : Evidence) :
    review check_296239ff5565_8 e = finding check_296239ff5565_8.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_8.office check_296239ff5565_8.remit = .yes :=
  seen_iff check_296239ff5565_8 e
example : tests check_296239ff5565_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十四条（节选）　勘察、设计单位应当按照工程建设强制性标准、路网规划等有关规定进行勘察、设计，接受交通运输主管部门的监督。
机构身份与应办事项记录
-/
def check_296239ff5565_14 : Rule :=
  ⟨"勘察、设计单位", "按照工程建设强制性标准、路网规划等有关规定进行勘察、设计，接受交通运输主管部门的监督", .duty⟩
theorem rule_296239ff5565_14 (e : Evidence) :
    review check_296239ff5565_14 e = finding check_296239ff5565_14.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_14.office check_296239ff5565_14.remit = .yes :=
  seen_iff check_296239ff5565_14 e
example : tests check_296239ff5565_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十九条（节选）　施工单位应当设立现场质量管理机构，确定项目负责人、技术负责人和质量负责人，对工程质量承担具体责任。
机构身份与应办事项记录
-/
def check_296239ff5565_19 : Rule :=
  ⟨"施工单位", "设立现场质量管理机构，确定项目负责人、技术负责人和质量负责人，对工程质量承担具体责任", .duty⟩
theorem rule_296239ff5565_19 (e : Evidence) :
    review check_296239ff5565_19 e = finding check_296239ff5565_19.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_19.office check_296239ff5565_19.remit = .yes :=
  seen_iff check_296239ff5565_19 e
example : tests check_296239ff5565_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十一条（节选）　施工单位应当在保证质量的前提下，按照合同工期编制合理的施工进度计划和施工组织设计。
机构身份与应办事项记录
-/
def check_296239ff5565_21 : Rule :=
  ⟨"施工单位", "在保证质量的前提下，按照合同工期编制合理的施工进度计划和施工组织设计", .duty⟩
theorem rule_296239ff5565_21 (e : Evidence) :
    review check_296239ff5565_21 e = finding check_296239ff5565_21.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_21.office check_296239ff5565_21.remit = .yes :=
  seen_iff check_296239ff5565_21 e
example : tests check_296239ff5565_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十六条（节选）　施工单位应当对缺陷责任期内因施工原因造成的质量问题负责处理，并承担由此造成的工程返工及维修费用。
机构身份与应办事项记录
-/
def check_296239ff5565_26 : Rule :=
  ⟨"施工单位", "对缺陷责任期内因施工原因造成的质量问题负责处理，并承担由此造成的工程返工及维修费用", .duty⟩
theorem rule_296239ff5565_26 (e : Evidence) :
    review check_296239ff5565_26 e = finding check_296239ff5565_26.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_26.office check_296239ff5565_26.remit = .yes :=
  seen_iff check_296239ff5565_26 e
example : tests check_296239ff5565_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十七条（节选）　监理单位应当依照法律、法规以及工程建设强制性标准、设计文件和工程监理合同，客观、公正地执行监理任务，对其监理人员出具的监理文件、签字等监理行为负责。
机构身份与应办事项记录
-/
def check_296239ff5565_27 : Rule :=
  ⟨"监理单位", "依照法律、法规以及工程建设强制性标准、设计文件和工程监理合同，客观、公正地执行监理任务，对其监理人员出具的监理文件、签字等监理行为负责", .duty⟩
theorem rule_296239ff5565_27 (e : Evidence) :
    review check_296239ff5565_27 e = finding check_296239ff5565_27.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_27.office check_296239ff5565_27.remit = .yes :=
  seen_iff check_296239ff5565_27 e
example : tests check_296239ff5565_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十八条（节选）　监理单位应当按照监理合同约定配备人员和设备，设立相应的工程监理机构，建立监理管理制度，确保对公路建设工程质量的有效监理。
机构身份与应办事项记录
-/
def check_296239ff5565_28 : Rule :=
  ⟨"监理单位", "按照监理合同约定配备人员和设备，设立相应的工程监理机构，建立监理管理制度，确保对公路建设工程质量的有效监理", .duty⟩
theorem rule_296239ff5565_28 (e : Evidence) :
    review check_296239ff5565_28 e = finding check_296239ff5565_28.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_28.office check_296239ff5565_28.remit = .yes :=
  seen_iff check_296239ff5565_28 e
example : tests check_296239ff5565_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十八条（节选）　交通运输主管部门应当建立健全公路建设工程质量监督管理制度，采取随机抽取公路建设工程、随机选派执法检查人员等方式，对公路建设工程从业单位遵守有关法律、法规和工程强制性标准的情况进行监督检查，并向社会公开检查结果。
机构身份与应办事项记录
-/
def check_296239ff5565_38 : Rule :=
  ⟨"交通运输主管部门", "建立健全公路建设工程质量监督管理制度，采取随机抽取公路建设工程、随机选派执法检查人员等方式，对公路建设工程从业单位遵守有关法律、法规和工程强制性标准的情况进行监督检查，并向社会公开检查结果", .duty⟩
theorem rule_296239ff5565_38 (e : Evidence) :
    review check_296239ff5565_38 e = finding check_296239ff5565_38.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_38.office check_296239ff5565_38.remit = .yes :=
  seen_iff check_296239ff5565_38 e
example : tests check_296239ff5565_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十一条（节选）　交通运输主管部门应当建立举报制度，公开举报电话、信箱或者邮件地址，及时受理有关公路建设工程质量违法行为的举报，并依法调查处理。
机构身份与应办事项记录
-/
def check_296239ff5565_41 : Rule :=
  ⟨"交通运输主管部门", "建立举报制度，公开举报电话、信箱或者邮件地址，及时受理有关公路建设工程质量违法行为的举报，并依法调查处理", .duty⟩
theorem rule_296239ff5565_41 (e : Evidence) :
    review check_296239ff5565_41 e = finding check_296239ff5565_41.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_41.office check_296239ff5565_41.remit = .yes :=
  seen_iff check_296239ff5565_41 e
example : tests check_296239ff5565_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第四条（节选）　县级以上人民政府应当加强对农业机械化工作的领导，将促进农业机械化纳入国民经济和社会发展规划，制定相关产业政策，鼓励、支持农牧民和农业生产经营组织发展农业机械化，促进农业机械化发展。
机构身份与应办事项记录
-/
def check_1feeab2ab626_4 : Rule :=
  ⟨"县级以上人民政府", "加强对农业机械化工作的领导，将促进农业机械化纳入国民经济和社会发展规划，制定相关产业政策，鼓励、支持农牧民和农业生产经营组织发展农业机械化，促进农业机械化发展", .duty⟩
theorem rule_1feeab2ab626_4 (e : Evidence) :
    review check_1feeab2ab626_4 e = finding check_1feeab2ab626_4.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_4.office check_1feeab2ab626_4.remit = .yes :=
  seen_iff check_1feeab2ab626_4 e
example : tests check_1feeab2ab626_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十条（节选）　县级以上人民政府应当鼓励支持农业机械生产者开发先进适用的农业机械，采取先进技术、先进工艺和先进材料，提高农业机械产品的质量和技术水平，降低生产成本，提供系列化、标准化、多功能和质量优良、节能环保、价格合理的农业机械产品。
机构身份与应办事项记录
-/
def check_1feeab2ab626_10 : Rule :=
  ⟨"县级以上人民政府", "鼓励支持农业机械生产者开发先进适用的农业机械，采取先进技术、先进工艺和先进材料，提高农业机械产品的质量和技术水平，降低生产成本，提供系列化、标准化、多功能和质量优良、节能环保、价格合理的农业机械产品", .duty⟩
theorem rule_1feeab2ab626_10 (e : Evidence) :
    review check_1feeab2ab626_10 e = finding check_1feeab2ab626_10.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_10.office check_1feeab2ab626_10.remit = .yes :=
  seen_iff check_1feeab2ab626_10 e
example : tests check_1feeab2ab626_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十五条（节选）　县级以上人民政府应当组织开展新型职业农牧民、劳动力就业等培训，并支持有关培训机构对农业机械驾驶、操作、维修、管理等人员实行专业技术培训，提高农业机械操作人员应用技术水平。
机构身份与应办事项记录
-/
def check_1feeab2ab626_15 : Rule :=
  ⟨"县级以上人民政府", "组织开展新型职业农牧民、劳动力就业等培训，并支持有关培训机构对农业机械驾驶、操作、维修、管理等人员实行专业技术培训，提高农业机械操作人员应用技术水平", .duty⟩
theorem rule_1feeab2ab626_15 (e : Evidence) :
    review check_1feeab2ab626_15 e = finding check_1feeab2ab626_15.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_15.office check_1feeab2ab626_15.remit = .yes :=
  seen_iff check_1feeab2ab626_15 e
example : tests check_1feeab2ab626_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十六条（节选）　县级以上人民政府市场监督管理部门和农业机械化主管部门应当加强农业机械产品质量、维修质量和作业质量的监督管理。
机构身份与应办事项记录
-/
def check_1feeab2ab626_16 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门和农业机械化主管部门", "加强农业机械产品质量、维修质量和作业质量的监督管理", .duty⟩
theorem rule_1feeab2ab626_16 (e : Evidence) :
    review check_1feeab2ab626_16 e = finding check_1feeab2ab626_16.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_16.office check_1feeab2ab626_16.remit = .yes :=
  seen_iff check_1feeab2ab626_16 e
example : tests check_1feeab2ab626_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十三条（节选）　回收报废农业机械经营企业应当按照规定对回收的报废农业机械进行解体或者销毁，并接受农业机械化主管部门监督。
机构身份与应办事项记录
-/
def check_1feeab2ab626_23 : Rule :=
  ⟨"回收报废农业机械经营企业", "按照规定对回收的报废农业机械进行解体或者销毁，并接受农业机械化主管部门监督", .duty⟩
theorem rule_1feeab2ab626_23 (e : Evidence) :
    review check_1feeab2ab626_23 e = finding check_1feeab2ab626_23.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_23.office check_1feeab2ab626_23.remit = .yes :=
  seen_iff check_1feeab2ab626_23 e
example : tests check_1feeab2ab626_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十七条（节选）　县级以上人民政府应当引导和鼓励发展多种组织模式、经营形式和服务内容的农业机械社会化服务组织。
机构身份与应办事项记录
-/
def check_1feeab2ab626_27 : Rule :=
  ⟨"县级以上人民政府", "引导和鼓励发展多种组织模式、经营形式和服务内容的农业机械社会化服务组织", .duty⟩
theorem rule_1feeab2ab626_27 (e : Evidence) :
    review check_1feeab2ab626_27 e = finding check_1feeab2ab626_27.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_27.office check_1feeab2ab626_27.remit = .yes :=
  seen_iff check_1feeab2ab626_27 e
example : tests check_1feeab2ab626_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十八条（节选）　县级以上人民政府农业机械化主管部门应当建立和完善农业机械化信息服务体系，健全农业机械化信息搜集、整理和发布制度，为农牧民和农业生产经营组织及农业机械化各生产环节提供产品供求、作业市场需求、新产品和新技术推广、科研成果转化和农业机械化管理等信息服务。
机构身份与应办事项记录
-/
def check_1feeab2ab626_28 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "建立和完善农业机械化信息服务体系，健全农业机械化信息搜集、整理和发布制度，为农牧民和农业生产经营组织及农业机械化各生产环节提供产品供求、作业市场需求、新产品和新技术推广、科研成果转化和农业机械化管理等信息服务", .duty⟩
theorem rule_1feeab2ab626_28 (e : Evidence) :
    review check_1feeab2ab626_28 e = finding check_1feeab2ab626_28.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_28.office check_1feeab2ab626_28.remit = .yes :=
  seen_iff check_1feeab2ab626_28 e
example : tests check_1feeab2ab626_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十条（节选）　各级人民政府应当鼓励、引导农业机械生产者、销售者、维修者、作业者依法成立行业协会，实行行业自律。
机构身份与应办事项记录
-/
def check_1feeab2ab626_30 : Rule :=
  ⟨"各级人民政府", "鼓励、引导农业机械生产者、销售者、维修者、作业者依法成立行业协会，实行行业自律", .duty⟩
theorem rule_1feeab2ab626_30 (e : Evidence) :
    review check_1feeab2ab626_30 e = finding check_1feeab2ab626_30.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_30.office check_1feeab2ab626_30.remit = .yes :=
  seen_iff check_1feeab2ab626_30 e
example : tests check_1feeab2ab626_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十一条（节选）　县级以上人民政府农业机械化主管部门应当建立健全农业机械生产、销售、维修、回收报废企业经营服务诚信制度，将违规经营企业列入失信名单，并通报市场监督管理部门将其记入企业信用档案。
机构身份与应办事项记录
-/
def check_1feeab2ab626_31 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "建立健全农业机械生产、销售、维修、回收报废企业经营服务诚信制度，将违规经营企业列入失信名单，并通报市场监督管理部门将其记入企业信用档案", .duty⟩
theorem rule_1feeab2ab626_31 (e : Evidence) :
    review check_1feeab2ab626_31 e = finding check_1feeab2ab626_31.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_31.office check_1feeab2ab626_31.remit = .yes :=
  seen_iff check_1feeab2ab626_31 e
example : tests check_1feeab2ab626_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十三条（节选）　县级以上人民政府农业机械、财政、审计等有关部门应当加强对农业机械补贴资金的监管。
机构身份与应办事项记录
-/
def check_1feeab2ab626_33 : Rule :=
  ⟨"县级以上人民政府农业机械、财政、审计等有关部门", "加强对农业机械补贴资金的监管", .duty⟩
theorem rule_1feeab2ab626_33 (e : Evidence) :
    review check_1feeab2ab626_33 e = finding check_1feeab2ab626_33.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_33.office check_1feeab2ab626_33.remit = .yes :=
  seen_iff check_1feeab2ab626_33 e
example : tests check_1feeab2ab626_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十四条（节选）　县级以上人民政府可以采用贴息、建立农业信贷担保机构等方式，支持金融机构向农牧民和农业机械社会化服务组织提供信贷服务。
机构身份与可选事项记录
-/
def check_1feeab2ab626_34 : Rule :=
  ⟨"县级以上人民政府", "采用贴息、建立农业信贷担保机构等方式，支持金融机构向农牧民和农业机械社会化服务组织提供信贷服务", .permission⟩
theorem rule_1feeab2ab626_34 (e : Evidence) :
    review check_1feeab2ab626_34 e = finding check_1feeab2ab626_34.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_34.office check_1feeab2ab626_34.remit = .yes :=
  seen_iff check_1feeab2ab626_34 e
example : tests check_1feeab2ab626_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十七条（节选）　县级以上人民政府应当将农业机械流通体系建设纳入农村市场体系建设规划，支持农业机械销售市场、配送中心、电子统一结算、信息采集发布和物流仓储等农业机械流通基础设施建设。
机构身份与应办事项记录
-/
def check_1feeab2ab626_37 : Rule :=
  ⟨"县级以上人民政府", "将农业机械流通体系建设纳入农村市场体系建设规划，支持农业机械销售市场、配送中心、电子统一结算、信息采集发布和物流仓储等农业机械流通基础设施建设", .duty⟩
theorem rule_1feeab2ab626_37 (e : Evidence) :
    review check_1feeab2ab626_37 e = finding check_1feeab2ab626_37.role true ↔ e.sameCase = true ∧
    e.identity check_1feeab2ab626_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1feeab2ab626_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1feeab2ab626_37.office check_1feeab2ab626_37.remit = .yes :=
  seen_iff check_1feeab2ab626_37 e
example : tests check_1feeab2ab626_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第四条（节选）　县级以上人民政府应当加强对农业机械安全监督管理工作的领导，完善农业机械安全监督管理体系，加大财政投入，提升农业机械安全监督管理水平。
机构身份与应办事项记录
-/
def check_b1ab13f06661_4 : Rule :=
  ⟨"县级以上人民政府", "加强对农业机械安全监督管理工作的领导，完善农业机械安全监督管理体系，加大财政投入，提升农业机械安全监督管理水平", .duty⟩
theorem rule_b1ab13f06661_4 (e : Evidence) :
    review check_b1ab13f06661_4 e = finding check_b1ab13f06661_4.role true ↔ e.sameCase = true ∧
    e.identity check_b1ab13f06661_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1ab13f06661_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1ab13f06661_4.office check_b1ab13f06661_4.remit = .yes :=
  seen_iff check_b1ab13f06661_4 e
example : tests check_b1ab13f06661_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第五条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内的农业机械安全监督管理工作。
机构身份与职责记录
-/
def check_b1ab13f06661_5 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "本行政区域内的农业机械安全监督管理工作", .responsible⟩
theorem rule_b1ab13f06661_5 (e : Evidence) :
    review check_b1ab13f06661_5 e = finding check_b1ab13f06661_5.role true ↔ e.sameCase = true ∧
    e.identity check_b1ab13f06661_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1ab13f06661_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1ab13f06661_5.office check_b1ab13f06661_5.remit = .yes :=
  seen_iff check_b1ab13f06661_5 e
example : tests check_b1ab13f06661_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十条（节选）　农业机械化主管部门应当建立举报制度，接受社会监督。
机构身份与应办事项记录
-/
def check_b1ab13f06661_20 : Rule :=
  ⟨"农业机械化主管部门", "建立举报制度，接受社会监督", .duty⟩
theorem rule_b1ab13f06661_20 (e : Evidence) :
    review check_b1ab13f06661_20 e = finding check_b1ab13f06661_20.role true ↔ e.sameCase = true ∧
    e.identity check_b1ab13f06661_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1ab13f06661_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1ab13f06661_20.office check_b1ab13f06661_20.remit = .yes :=
  seen_iff check_b1ab13f06661_20 e
example : tests check_b1ab13f06661_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四条（节选）　县级以上人民政府应当加强对农村公路工作的领导，将农村公路发展纳入国民经济和社会发展规划，建立健全农村公路工作机制，促进农村公路协调可持续发展。
机构身份与应办事项记录
-/
def check_2cee74f49287_4 : Rule :=
  ⟨"县级以上人民政府", "加强对农村公路工作的领导，将农村公路发展纳入国民经济和社会发展规划，建立健全农村公路工作机制，促进农村公路协调可持续发展", .duty⟩
theorem rule_2cee74f49287_4 (e : Evidence) :
    review check_2cee74f49287_4 e = finding check_2cee74f49287_4.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_4.office check_2cee74f49287_4.remit = .yes :=
  seen_iff check_2cee74f49287_4 e
example : tests check_2cee74f49287_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第六条（节选）　县（市、区）人民政府应当按照有关规定将农村公路建设、养护、管理的资金和农村公路运营中政府所承担的资金纳入预算管理，并建立与农村公路发展相适应的稳定增长机制。
机构身份与应办事项记录
-/
def check_2cee74f49287_6 : Rule :=
  ⟨"县（市、区）人民政府", "按照有关规定将农村公路建设、养护、管理的资金和农村公路运营中政府所承担的资金纳入预算管理，并建立与农村公路发展相适应的稳定增长机制", .duty⟩
theorem rule_2cee74f49287_6 (e : Evidence) :
    review check_2cee74f49287_6 e = finding check_2cee74f49287_6.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_6.office check_2cee74f49287_6.remit = .yes :=
  seen_iff check_2cee74f49287_6 e
example : tests check_2cee74f49287_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第七条（节选）　县级以上人民政府交通运输主管部门应当加强数字化建设，推动农村公路建设、养护、管理、运营、服务全流程数字化转型，建立标准统一、衔接配套的农村公路数字化管理和服务体系。
机构身份与应办事项记录
-/
def check_2cee74f49287_7 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "加强数字化建设，推动农村公路建设、养护、管理、运营、服务全流程数字化转型，建立标准统一、衔接配套的农村公路数字化管理和服务体系", .duty⟩
theorem rule_2cee74f49287_7 (e : Evidence) :
    review check_2cee74f49287_7 e = finding check_2cee74f49287_7.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_7.office check_2cee74f49287_7.remit = .yes :=
  seen_iff check_2cee74f49287_7 e
example : tests check_2cee74f49287_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十六条（节选）　建设单位和勘察、设计、施工、监理等单位应当明确相应责任人，依法履行相应的质量安全责任。
机构身份与应办事项记录
-/
def check_2cee74f49287_16 : Rule :=
  ⟨"建设单位和勘察、设计、施工、监理等单位", "明确相应责任人，依法履行相应的质量安全责任", .duty⟩
theorem rule_2cee74f49287_16 (e : Evidence) :
    review check_2cee74f49287_16 e = finding check_2cee74f49287_16.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_16.office check_2cee74f49287_16.remit = .yes :=
  seen_iff check_2cee74f49287_16 e
example : tests check_2cee74f49287_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十七条（节选）　县（市、区）人民政府交通运输主管部门应当建立农村公路建设质量和安全监督管理工作机制，加强对农村公路建设质量和安全的监督检查。
机构身份与应办事项记录
-/
def check_2cee74f49287_17 : Rule :=
  ⟨"县（市、区）人民政府交通运输主管部门", "建立农村公路建设质量和安全监督管理工作机制，加强对农村公路建设质量和安全的监督检查", .duty⟩
theorem rule_2cee74f49287_17 (e : Evidence) :
    review check_2cee74f49287_17 e = finding check_2cee74f49287_17.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_17.office check_2cee74f49287_17.remit = .yes :=
  seen_iff check_2cee74f49287_17 e
example : tests check_2cee74f49287_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十八条（节选）　县（市、区）人民政府交通运输主管部门应当对农村公路、公路用地、公路附属设施以及公路用地上的树木（以下统称公路路产）调查核实、登记造册，统一建立健全农村公路路产档案，逐步建立农村公路基础数据库，并及时更新农村公路路产档案登记信息。
机构身份与应办事项记录
-/
def check_2cee74f49287_28 : Rule :=
  ⟨"县（市、区）人民政府交通运输主管部门", "对农村公路、公路用地、公路附属设施以及公路用地上的树木（以下统称公路路产）调查核实、登记造册，统一建立健全农村公路路产档案，逐步建立农村公路基础数据库，并及时更新农村公路路产档案登记信息", .duty⟩
theorem rule_2cee74f49287_28 (e : Evidence) :
    review check_2cee74f49287_28 e = finding check_2cee74f49287_28.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_28.office check_2cee74f49287_28.remit = .yes :=
  seen_iff check_2cee74f49287_28 e
example : tests check_2cee74f49287_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十八条（节选）　县（市、区）人民政府应当组织有关部门和乡（镇）人民政府，利用农村公路开展农村客运、物流、旅游以及路况信息发布等运营服务，提升交通运输基本公共服务均等化水平。
机构身份与应办事项记录
-/
def check_2cee74f49287_38 : Rule :=
  ⟨"县（市、区）人民政府", "组织有关部门和乡（镇）人民政府，利用农村公路开展农村客运、物流、旅游以及路况信息发布等运营服务，提升交通运输基本公共服务均等化水平", .duty⟩
theorem rule_2cee74f49287_38 (e : Evidence) :
    review check_2cee74f49287_38 e = finding check_2cee74f49287_38.role true ↔ e.sameCase = true ∧
    e.identity check_2cee74f49287_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2cee74f49287_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2cee74f49287_38.office check_2cee74f49287_38.remit = .yes :=
  seen_iff check_2cee74f49287_38 e
example : tests check_2cee74f49287_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第九条（节选）　农村集体经济组织有权依法决定对其所有的土地、企业和其他资产实行承包、转让、租赁、参股、联营、股份合作及其他经营形式。
机构身份与权利行使记录
-/
def check_381786643e01_9 : Rule :=
  ⟨"农村集体经济组织", "依法决定对其所有的土地、企业和其他资产实行承包、转让、租赁、参股、联营、股份合作及其他经营形式", .entitlement⟩
theorem rule_381786643e01_9 (e : Evidence) :
    review check_381786643e01_9 e = finding check_381786643e01_9.role true ↔ e.sameCase = true ∧
    e.identity check_381786643e01_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_381786643e01_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_381786643e01_9.office check_381786643e01_9.remit = .yes :=
  seen_iff check_381786643e01_9 e
example : tests check_381786643e01_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十条（节选）　集体经济组织资产经营者应当履行管理、保护集体经济组织资产的义务。
机构身份与应办事项记录
-/
def check_381786643e01_10 : Rule :=
  ⟨"集体经济组织资产经营者", "履行管理、保护集体经济组织资产的义务", .duty⟩
theorem rule_381786643e01_10 (e : Evidence) :
    review check_381786643e01_10 e = finding check_381786643e01_10.role true ↔ e.sameCase = true ∧
    e.identity check_381786643e01_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_381786643e01_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_381786643e01_10.office check_381786643e01_10.remit = .yes :=
  seen_iff check_381786643e01_10 e
example : tests check_381786643e01_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十一条（节选）　农村集体经济组织资产承包（承租）经营者必须按合同约定及时缴纳承包费或租金。
机构身份与应办事项记录
-/
def check_381786643e01_11 : Rule :=
  ⟨"农村集体经济组织资产承包（承租）经营者", "按合同约定及时缴纳承包费或租金", .duty⟩
theorem rule_381786643e01_11 (e : Evidence) :
    review check_381786643e01_11 e = finding check_381786643e01_11.role true ↔ e.sameCase = true ∧
    e.identity check_381786643e01_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_381786643e01_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_381786643e01_11.office check_381786643e01_11.remit = .yes :=
  seen_iff check_381786643e01_11 e
example : tests check_381786643e01_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第五条（节选）　县级以上人民政府负责本行政区域农田地膜污染防治工作，组织、协调、督促有关部门履行农田地膜污染防治监督管理职责，实行废旧农田地膜回收利用污染防治生态环境保护目标责任制，将废旧农田地膜回收、再利用所需经费列入本级财政预算。
机构身份与职责记录
-/
def check_dc94de050e7d_5 : Rule :=
  ⟨"县级以上人民政府", "本行政区域农田地膜污染防治工作，组织、协调、督促有关部门履行农田地膜污染防治监督管理职责，实行废旧农田地膜回收利用污染防治生态环境保护目标责任制，将废旧农田地膜回收、再利用所需经费列入本级财政预算", .responsible⟩
theorem rule_dc94de050e7d_5 (e : Evidence) :
    review check_dc94de050e7d_5 e = finding check_dc94de050e7d_5.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_5.office check_dc94de050e7d_5.remit = .yes :=
  seen_iff check_dc94de050e7d_5 e
example : tests check_dc94de050e7d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责农田地膜使用、回收监督管理工作，指导农田地膜回收利用体系建设，加强农田地膜使用控制，开展农田地膜适宜性覆盖评价，执行自治区废旧农田地膜分类分级标准，为农田地膜回收、再利用提供技术指导和服务。
机构身份与职责记录
-/
def check_dc94de050e7d_6 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "农田地膜使用、回收监督管理工作，指导农田地膜回收利用体系建设，加强农田地膜使用控制，开展农田地膜适宜性覆盖评价，执行自治区废旧农田地膜分类分级标准，为农田地膜回收、再利用提供技术指导和服务", .responsible⟩
theorem rule_dc94de050e7d_6 (e : Evidence) :
    review check_dc94de050e7d_6 e = finding check_dc94de050e7d_6.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_6.office check_dc94de050e7d_6.remit = .yes :=
  seen_iff check_dc94de050e7d_6 e
example : tests check_dc94de050e7d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十二条（节选）　县（市、区）人民政府应当组织农业农村等主管部门按照统筹规划、总量控制、交售方便、绿色环保的要求，结合农业生产实际，合理布局废旧农田地膜回收网点，鼓励、支持农田地膜生产者、销售者及其他组织和个人通过多种形式合作设立废旧农田地膜回收网点、建立健全废旧农田地膜回收利用体系，开展资源化利用。
机构身份与应办事项记录
-/
def check_dc94de050e7d_12 : Rule :=
  ⟨"县（市、区）人民政府", "组织农业农村等主管部门按照统筹规划、总量控制、交售方便、绿色环保的要求，结合农业生产实际，合理布局废旧农田地膜回收网点，鼓励、支持农田地膜生产者、销售者及其他组织和个人通过多种形式合作设立废旧农田地膜回收网点、建立健全废旧农田地膜回收利用体系，开展资源化利用", .duty⟩
theorem rule_dc94de050e7d_12 (e : Evidence) :
    review check_dc94de050e7d_12 e = finding check_dc94de050e7d_12.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_12.office check_dc94de050e7d_12.remit = .yes :=
  seen_iff check_dc94de050e7d_12 e
example : tests check_dc94de050e7d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十三条（节选）　回收再利用企业应当采用资源利用率高、污染物排放量少的工艺、设备，加工利用废旧农田地膜，提高废旧农田地膜综合利用和无害化处理，并向社会公布废旧农田地膜最低回收标准、价格、回收量及以旧换新方案。
机构身份与应办事项记录
-/
def check_dc94de050e7d_13 : Rule :=
  ⟨"回收再利用企业", "采用资源利用率高、污染物排放量少的工艺、设备，加工利用废旧农田地膜，提高废旧农田地膜综合利用和无害化处理，并向社会公布废旧农田地膜最低回收标准、价格、回收量及以旧换新方案", .duty⟩
theorem rule_dc94de050e7d_13 (e : Evidence) :
    review check_dc94de050e7d_13 e = finding check_dc94de050e7d_13.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_13.office check_dc94de050e7d_13.remit = .yes :=
  seen_iff check_dc94de050e7d_13 e
example : tests check_dc94de050e7d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十四条（节选）　县（市、区）人民政府应当推动废旧农田地膜资源化或者无害化处理，根据当地实际情况，利用现有资源、体系、渠道，结合实施生活垃圾分类和自治区废旧农田地膜分类分级标准，将废旧农田地膜难以回收、再利用的残渣，与生活塑料废弃物一并进行分类回收处理。
机构身份与应办事项记录
-/
def check_dc94de050e7d_14 : Rule :=
  ⟨"县（市、区）人民政府", "推动废旧农田地膜资源化或者无害化处理，根据当地实际情况，利用现有资源、体系、渠道，结合实施生活垃圾分类和自治区废旧农田地膜分类分级标准，将废旧农田地膜难以回收、再利用的残渣，与生活塑料废弃物一并进行分类回收处理", .duty⟩
theorem rule_dc94de050e7d_14 (e : Evidence) :
    review check_dc94de050e7d_14 e = finding check_dc94de050e7d_14.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_14.office check_dc94de050e7d_14.remit = .yes :=
  seen_iff check_dc94de050e7d_14 e
example : tests check_dc94de050e7d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十六条（节选）　县级以上人民政府应当支持生产、销售农田地膜的企业或者回收再利用企业，开展农田地膜以及废旧农田地膜污染防治科学技术研究、开发、示范和推广使用。
机构身份与应办事项记录
-/
def check_dc94de050e7d_16 : Rule :=
  ⟨"县级以上人民政府", "支持生产、销售农田地膜的企业或者回收再利用企业，开展农田地膜以及废旧农田地膜污染防治科学技术研究、开发、示范和推广使用", .duty⟩
theorem rule_dc94de050e7d_16 (e : Evidence) :
    review check_dc94de050e7d_16 e = finding check_dc94de050e7d_16.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_16.office check_dc94de050e7d_16.remit = .yes :=
  seen_iff check_dc94de050e7d_16 e
example : tests check_dc94de050e7d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十八条（节选）　县级以上人民政府农业农村、市场监督管理、工业和信息化、生态环境等部门应当按照各自职责，采取定期检查、联合检查等方式，加强对农田地膜生产、销售、使用和废旧农田地膜回收、再利用等情况的监督检查。
机构身份与应办事项记录
-/
def check_dc94de050e7d_18 : Rule :=
  ⟨"县级以上人民政府农业农村、市场监督管理、工业和信息化、生态环境等部门", "按照各自职责，采取定期检查、联合检查等方式，加强对农田地膜生产、销售、使用和废旧农田地膜回收、再利用等情况的监督检查", .duty⟩
theorem rule_dc94de050e7d_18 (e : Evidence) :
    review check_dc94de050e7d_18 e = finding check_dc94de050e7d_18.role true ↔ e.sameCase = true ∧
    e.identity check_dc94de050e7d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc94de050e7d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc94de050e7d_18.office check_dc94de050e7d_18.remit = .yes :=
  seen_iff check_dc94de050e7d_18 e
example : tests check_dc94de050e7d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第四条（节选）　县级以上人民政府应当加强对农田水利工作的组织领导，将农田水利发展纳入国民经济和社会发展规划，加大财政投入，及时研究解决农田水利工作中的重大问题，促进农田水利事业高质量发展。
机构身份与应办事项记录
-/
def check_9c89897a85b7_4 : Rule :=
  ⟨"县级以上人民政府", "加强对农田水利工作的组织领导，将农田水利发展纳入国民经济和社会发展规划，加大财政投入，及时研究解决农田水利工作中的重大问题，促进农田水利事业高质量发展", .duty⟩
theorem rule_9c89897a85b7_4 (e : Evidence) :
    review check_9c89897a85b7_4 e = finding check_9c89897a85b7_4.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_4.office check_9c89897a85b7_4.remit = .yes :=
  seen_iff check_9c89897a85b7_4 e
example : tests check_9c89897a85b7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第七条（节选）　县（市、区）人民政府应当根据农田水利规划组织制定农田水利工程建设年度实施计划，统筹协调与农田水利有关的各类工程建设项目。
机构身份与应办事项记录
-/
def check_9c89897a85b7_7 : Rule :=
  ⟨"县（市、区）人民政府", "根据农田水利规划组织制定农田水利工程建设年度实施计划，统筹协调与农田水利有关的各类工程建设项目", .duty⟩
theorem rule_9c89897a85b7_7 (e : Evidence) :
    review check_9c89897a85b7_7 e = finding check_9c89897a85b7_7.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_7.office check_9c89897a85b7_7.remit = .yes :=
  seen_iff check_9c89897a85b7_7 e
example : tests check_9c89897a85b7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第八条（节选）　县级以上人民政府应当依法保障农田水利工程建设用地需求。
机构身份与应办事项记录
-/
def check_9c89897a85b7_8 : Rule :=
  ⟨"县级以上人民政府", "依法保障农田水利工程建设用地需求", .duty⟩
theorem rule_9c89897a85b7_8 (e : Evidence) :
    review check_9c89897a85b7_8 e = finding check_9c89897a85b7_8.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_8.office check_9c89897a85b7_8.remit = .yes :=
  seen_iff check_9c89897a85b7_8 e
example : tests check_9c89897a85b7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十五条（节选）　县级以上人民政府应当按照有关规定确定农田水利工程管理和保护范围，并依法予以确权、登记发证。
机构身份与应办事项记录
-/
def check_9c89897a85b7_15 : Rule :=
  ⟨"县级以上人民政府", "按照有关规定确定农田水利工程管理和保护范围，并依法予以确权、登记发证", .duty⟩
theorem rule_9c89897a85b7_15 (e : Evidence) :
    review check_9c89897a85b7_15 e = finding check_9c89897a85b7_15.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_15.office check_9c89897a85b7_15.remit = .yes :=
  seen_iff check_9c89897a85b7_15 e
example : tests check_9c89897a85b7_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当采取地表水源替代、节水等措施，逐步削减地下水超采区的地下水灌溉取水量，保护地下水资源可持续利用。
机构身份与应办事项记录
-/
def check_9c89897a85b7_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取地表水源替代、节水等措施，逐步削减地下水超采区的地下水灌溉取水量，保护地下水资源可持续利用", .duty⟩
theorem rule_9c89897a85b7_17 (e : Evidence) :
    review check_9c89897a85b7_17 e = finding check_9c89897a85b7_17.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_17.office check_9c89897a85b7_17.remit = .yes :=
  seen_iff check_9c89897a85b7_17 e
example : tests check_9c89897a85b7_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十八条（节选）　县级以上人民政府应当建立健全农业水价形成机制，合理确定农田灌溉用水价格。
机构身份与应办事项记录
-/
def check_9c89897a85b7_18 : Rule :=
  ⟨"县级以上人民政府", "建立健全农业水价形成机制，合理确定农田灌溉用水价格", .duty⟩
theorem rule_9c89897a85b7_18 (e : Evidence) :
    review check_9c89897a85b7_18 e = finding check_9c89897a85b7_18.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_18.office check_9c89897a85b7_18.remit = .yes :=
  seen_iff check_9c89897a85b7_18 e
example : tests check_9c89897a85b7_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十九条（节选）　县级以上人民政府水行政主管部门负责核定用水户上报的年度用水计划。
机构身份与职责记录
-/
def check_9c89897a85b7_19 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "核定用水户上报的年度用水计划", .responsible⟩
theorem rule_9c89897a85b7_19 (e : Evidence) :
    review check_9c89897a85b7_19 e = finding check_9c89897a85b7_19.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_19.office check_9c89897a85b7_19.remit = .yes :=
  seen_iff check_9c89897a85b7_19 e
example : tests check_9c89897a85b7_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十条（节选）　各级人民政府应当加强节水灌溉的组织、指导和宣传。
机构身份与应办事项记录
-/
def check_9c89897a85b7_20 : Rule :=
  ⟨"各级人民政府", "加强节水灌溉的组织、指导和宣传", .duty⟩
theorem rule_9c89897a85b7_20 (e : Evidence) :
    review check_9c89897a85b7_20 e = finding check_9c89897a85b7_20.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_20.office check_9c89897a85b7_20.remit = .yes :=
  seen_iff check_9c89897a85b7_20 e
example : tests check_9c89897a85b7_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十二条（节选）　县级以上人民政府水行政主管部门、乡镇人民政府应当按照相关规定加强农田水利执法监督检查，依法处理农田水利工作中的违法行为。
机构身份与应办事项记录
-/
def check_9c89897a85b7_22 : Rule :=
  ⟨"县级以上人民政府水行政主管部门、乡镇人民政府", "按照相关规定加强农田水利执法监督检查，依法处理农田水利工作中的违法行为", .duty⟩
theorem rule_9c89897a85b7_22 (e : Evidence) :
    review check_9c89897a85b7_22 e = finding check_9c89897a85b7_22.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_22.office check_9c89897a85b7_22.remit = .yes :=
  seen_iff check_9c89897a85b7_22 e
example : tests check_9c89897a85b7_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十四条（节选）　县级以上人民政府水行政、农业农村、财政、市场监督管理等部门应当按照职责培育和扶持农民用水合作组织建设，支持农民用水合作组织创新发展。
机构身份与应办事项记录
-/
def check_9c89897a85b7_24 : Rule :=
  ⟨"县级以上人民政府水行政、农业农村、财政、市场监督管理等部门", "按照职责培育和扶持农民用水合作组织建设，支持农民用水合作组织创新发展", .duty⟩
theorem rule_9c89897a85b7_24 (e : Evidence) :
    review check_9c89897a85b7_24 e = finding check_9c89897a85b7_24.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_24.office check_9c89897a85b7_24.remit = .yes :=
  seen_iff check_9c89897a85b7_24 e
example : tests check_9c89897a85b7_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十五条（节选）　县级以上人民政府应当加强智慧水利工程建设和管理，鼓励、引导将云计算、物联网、大数据、移动互联、人工智能等现代技术，应用于农田水利工程建设和管理。
机构身份与应办事项记录
-/
def check_9c89897a85b7_25 : Rule :=
  ⟨"县级以上人民政府", "加强智慧水利工程建设和管理，鼓励、引导将云计算、物联网、大数据、移动互联、人工智能等现代技术，应用于农田水利工程建设和管理", .duty⟩
theorem rule_9c89897a85b7_25 (e : Evidence) :
    review check_9c89897a85b7_25 e = finding check_9c89897a85b7_25.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_25.office check_9c89897a85b7_25.remit = .yes :=
  seen_iff check_9c89897a85b7_25 e
example : tests check_9c89897a85b7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十六条（节选）　县级以上人民政府水行政主管部门应当会同发展改革、财政、农业农村、自然资源、生态环境、林业草原等部门建立健全农田水利工程建设、运行维护和管理的信息共建共享机制，为农田水利建设、运行维护提供信息服务。
机构身份与应办事项记录
-/
def check_9c89897a85b7_26 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同发展改革、财政、农业农村、自然资源、生态环境、林业草原等部门建立健全农田水利工程建设、运行维护和管理的信息共建共享机制，为农田水利建设、运行维护提供信息服务", .duty⟩
theorem rule_9c89897a85b7_26 (e : Evidence) :
    review check_9c89897a85b7_26 e = finding check_9c89897a85b7_26.role true ↔ e.sameCase = true ∧
    e.identity check_9c89897a85b7_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c89897a85b7_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c89897a85b7_26.office check_9c89897a85b7_26.remit = .yes :=
  seen_iff check_9c89897a85b7_26 e
example : tests check_9c89897a85b7_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第八条（节选）　乡（镇）人民政府负责本辖区适龄学生入学接受高中阶段教育工作，并采取措施防止适龄学生辍学。
机构身份与职责记录
-/
def check_b0c8c12349de_8 : Rule :=
  ⟨"乡（镇）人民政府", "本辖区适龄学生入学接受高中阶段教育工作，并采取措施防止适龄学生辍学", .responsible⟩
theorem rule_b0c8c12349de_8 (e : Evidence) :
    review check_b0c8c12349de_8 e = finding check_b0c8c12349de_8.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_8.office check_b0c8c12349de_8.remit = .yes :=
  seen_iff check_b0c8c12349de_8 e
example : tests check_b0c8c12349de_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第九条（节选）　县级以上人民政府应当建立以高中阶段教育入学率、巩固率作为主要指标的普及高中阶段教育目标责任制，并纳入绩效考核体系。
机构身份与应办事项记录
-/
def check_b0c8c12349de_9 : Rule :=
  ⟨"县级以上人民政府", "建立以高中阶段教育入学率、巩固率作为主要指标的普及高中阶段教育目标责任制，并纳入绩效考核体系", .duty⟩
theorem rule_b0c8c12349de_9 (e : Evidence) :
    review check_b0c8c12349de_9 e = finding check_b0c8c12349de_9.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_9.office check_b0c8c12349de_9.remit = .yes :=
  seen_iff check_b0c8c12349de_9 e
example : tests check_b0c8c12349de_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十二条（节选）　监察、财政、审计等部门应当对南疆地区普及高中阶段教育经费的使用加强监管。
机构身份与应办事项记录
-/
def check_b0c8c12349de_12 : Rule :=
  ⟨"监察、财政、审计等部门", "对南疆地区普及高中阶段教育经费的使用加强监管", .duty⟩
theorem rule_b0c8c12349de_12 (e : Evidence) :
    review check_b0c8c12349de_12 e = finding check_b0c8c12349de_12.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_12.office check_b0c8c12349de_12.remit = .yes :=
  seen_iff check_b0c8c12349de_12 e
example : tests check_b0c8c12349de_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十五条（节选）　县级以上人民政府应当按照国家和自治区统一部署，与对口援疆省（市）和疆内高中阶段学校建立对口支援工作机制，利用其优质教育资源在专业、课程、实训基地、师资队伍、基础设施建设等方面进行合作。
机构身份与应办事项记录
-/
def check_b0c8c12349de_15 : Rule :=
  ⟨"县级以上人民政府", "按照国家和自治区统一部署，与对口援疆省（市）和疆内高中阶段学校建立对口支援工作机制，利用其优质教育资源在专业、课程、实训基地、师资队伍、基础设施建设等方面进行合作", .duty⟩
theorem rule_b0c8c12349de_15 (e : Evidence) :
    review check_b0c8c12349de_15 e = finding check_b0c8c12349de_15.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_15.office check_b0c8c12349de_15.remit = .yes :=
  seen_iff check_b0c8c12349de_15 e
example : tests check_b0c8c12349de_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十一条（节选）　普通高中学校可以开设地方特色的职业教育课程。
机构身份与可选事项记录
-/
def check_b0c8c12349de_21 : Rule :=
  ⟨"普通高中学校", "开设地方特色的职业教育课程", .permission⟩
theorem rule_b0c8c12349de_21 (e : Evidence) :
    review check_b0c8c12349de_21 e = finding check_b0c8c12349de_21.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_21.office check_b0c8c12349de_21.remit = .yes :=
  seen_iff check_b0c8c12349de_21 e
example : tests check_b0c8c12349de_21 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十二条（节选）　中等职业学校应当建立质量保障体系，按照国家、自治区规定的专业目录、专业教学标准、教学计划、教学大纲或者课程标准、专业仪器设备和规定教材实施教学活动。
机构身份与应办事项记录
-/
def check_b0c8c12349de_22 : Rule :=
  ⟨"中等职业学校", "建立质量保障体系，按照国家、自治区规定的专业目录、专业教学标准、教学计划、教学大纲或者课程标准、专业仪器设备和规定教材实施教学活动", .duty⟩
theorem rule_b0c8c12349de_22 (e : Evidence) :
    review check_b0c8c12349de_22 e = finding check_b0c8c12349de_22.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_22.office check_b0c8c12349de_22.remit = .yes :=
  seen_iff check_b0c8c12349de_22 e
example : tests check_b0c8c12349de_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十七条（节选）　县级以上人民政府应当向本级人民代表大会常务委员会和上一级人民政府报告本行政区域高中阶段教育情况，并接受监督检查。
机构身份与应办事项记录
-/
def check_b0c8c12349de_27 : Rule :=
  ⟨"县级以上人民政府", "向本级人民代表大会常务委员会和上一级人民政府报告本行政区域高中阶段教育情况，并接受监督检查", .duty⟩
theorem rule_b0c8c12349de_27 (e : Evidence) :
    review check_b0c8c12349de_27 e = finding check_b0c8c12349de_27.role true ↔ e.sameCase = true ∧
    e.identity check_b0c8c12349de_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0c8c12349de_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0c8c12349de_27.office check_b0c8c12349de_27.remit = .yes :=
  seen_iff check_b0c8c12349de_27 e
example : tests check_b0c8c12349de_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第五条（节选）　县级以上地方工会和产业工会负责厂务公开的日常工作。
机构身份与职责记录
-/
def check_fcf4b47e77f3_5 : Rule :=
  ⟨"县级以上地方工会和产业工会", "厂务公开的日常工作", .responsible⟩
theorem rule_fcf4b47e77f3_5 (e : Evidence) :
    review check_fcf4b47e77f3_5 e = finding check_fcf4b47e77f3_5.role true ↔ e.sameCase = true ∧
    e.identity check_fcf4b47e77f3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcf4b47e77f3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcf4b47e77f3_5.office check_fcf4b47e77f3_5.remit = .yes :=
  seen_iff check_fcf4b47e77f3_5 e
example : tests check_fcf4b47e77f3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第六条（节选）　企事业单位的工会负责组织职工对厂务公开工作实行民主监督。
机构身份与职责记录
-/
def check_fcf4b47e77f3_6 : Rule :=
  ⟨"企事业单位的工会", "组织职工对厂务公开工作实行民主监督", .responsible⟩
theorem rule_fcf4b47e77f3_6 (e : Evidence) :
    review check_fcf4b47e77f3_6 e = finding check_fcf4b47e77f3_6.role true ↔ e.sameCase = true ∧
    e.identity check_fcf4b47e77f3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcf4b47e77f3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcf4b47e77f3_6.office check_fcf4b47e77f3_6.remit = .yes :=
  seen_iff check_fcf4b47e77f3_6 e
example : tests check_fcf4b47e77f3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第三条（节选）　各级人民政府负责本行政区域历史文化名城、街区、历史建筑的保护和监督管理工作。
机构身份与职责记录
-/
def check_db524b3a98be_3 : Rule :=
  ⟨"各级人民政府", "本行政区域历史文化名城、街区、历史建筑的保护和监督管理工作", .responsible⟩
theorem rule_db524b3a98be_3 (e : Evidence) :
    review check_db524b3a98be_3 e = finding check_db524b3a98be_3.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_3.office check_db524b3a98be_3.remit = .yes :=
  seen_iff check_db524b3a98be_3 e
example : tests check_db524b3a98be_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十一条（节选）　城市、县人民政府应当为历史文化名城、街区、历史建筑设置保护标志。
机构身份与应办事项记录
-/
def check_db524b3a98be_11 : Rule :=
  ⟨"城市、县人民政府", "为历史文化名城、街区、历史建筑设置保护标志", .duty⟩
theorem rule_db524b3a98be_11 (e : Evidence) :
    review check_db524b3a98be_11 e = finding check_db524b3a98be_11.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_11.office check_db524b3a98be_11.remit = .yes :=
  seen_iff check_db524b3a98be_11 e
example : tests check_db524b3a98be_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十二条（节选）　各级人民政府应当组织住房城乡建设、文物等有关部门开展历史文化名城、街区、历史建筑的普查，发掘历史人文资源，积极做好历史文化名城、街区、历史建筑的申报和审批工作。
机构身份与应办事项记录
-/
def check_db524b3a98be_12 : Rule :=
  ⟨"各级人民政府", "组织住房城乡建设、文物等有关部门开展历史文化名城、街区、历史建筑的普查，发掘历史人文资源，积极做好历史文化名城、街区、历史建筑的申报和审批工作", .duty⟩
theorem rule_db524b3a98be_12 (e : Evidence) :
    review check_db524b3a98be_12 e = finding check_db524b3a98be_12.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_12.office check_db524b3a98be_12.remit = .yes :=
  seen_iff check_db524b3a98be_12 e
example : tests check_db524b3a98be_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十九条（节选）　城市、县人民政府住房城乡建设主管部门应当会同有关部门，在历史建筑周围划定保护范围。
机构身份与应办事项记录
-/
def check_db524b3a98be_19 : Rule :=
  ⟨"城市、县人民政府住房城乡建设主管部门", "会同有关部门，在历史建筑周围划定保护范围", .duty⟩
theorem rule_db524b3a98be_19 (e : Evidence) :
    review check_db524b3a98be_19 e = finding check_db524b3a98be_19.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_19.office check_db524b3a98be_19.remit = .yes :=
  seen_iff check_db524b3a98be_19 e
example : tests check_db524b3a98be_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十二条（节选）　城市、县人民政府应当采取有效措施，不断改善历史文化名城基础设施条件，防止环境污染，有计划、有步骤地组织对历史文化名城、街区和历史建筑进行维护，对濒危的或者遭到破坏的历史文化街区和历史建筑，及时组织抢修、整治。
机构身份与应办事项记录
-/
def check_db524b3a98be_22 : Rule :=
  ⟨"城市、县人民政府", "采取有效措施，不断改善历史文化名城基础设施条件，防止环境污染，有计划、有步骤地组织对历史文化名城、街区和历史建筑进行维护，对濒危的或者遭到破坏的历史文化街区和历史建筑，及时组织抢修、整治", .duty⟩
theorem rule_db524b3a98be_22 (e : Evidence) :
    review check_db524b3a98be_22 e = finding check_db524b3a98be_22.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_22.office check_db524b3a98be_22.remit = .yes :=
  seen_iff check_db524b3a98be_22 e
example : tests check_db524b3a98be_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十四条（节选）　城市、县人民政府住房城乡建设主管部门应当建立健全历史文化名城、街区、历史建筑档案，收集有关历史沿革、城市变迁等资料，做好保护工作的记载。
机构身份与应办事项记录
-/
def check_db524b3a98be_24 : Rule :=
  ⟨"城市、县人民政府住房城乡建设主管部门", "建立健全历史文化名城、街区、历史建筑档案，收集有关历史沿革、城市变迁等资料，做好保护工作的记载", .duty⟩
theorem rule_db524b3a98be_24 (e : Evidence) :
    review check_db524b3a98be_24 e = finding check_db524b3a98be_24.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_24.office check_db524b3a98be_24.remit = .yes :=
  seen_iff check_db524b3a98be_24 e
example : tests check_db524b3a98be_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十六条（节选）　县级以上人民政府住房城乡建设主管部门应当配合文物主管部门做好相关的保护工作。
机构身份与应办事项记录
-/
def check_db524b3a98be_26 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "配合文物主管部门做好相关的保护工作", .duty⟩
theorem rule_db524b3a98be_26 (e : Evidence) :
    review check_db524b3a98be_26 e = finding check_db524b3a98be_26.role true ↔ e.sameCase = true ∧
    e.identity check_db524b3a98be_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db524b3a98be_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db524b3a98be_26.office check_db524b3a98be_26.remit = .yes :=
  seen_iff check_db524b3a98be_26 e
example : tests check_db524b3a98be_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十六条（节选）　各级人民政府及其各部门、各单位应当依照各自职责，做好去极端化工作。
机构身份与应办事项记录
-/
def check_5d58f533b518_16 : Rule :=
  ⟨"各级人民政府及其各部门、各单位", "依照各自职责，做好去极端化工作", .duty⟩
theorem rule_5d58f533b518_16 (e : Evidence) :
    review check_5d58f533b518_16 e = finding check_5d58f533b518_16.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_16.office check_5d58f533b518_16.remit = .yes :=
  seen_iff check_5d58f533b518_16 e
example : tests check_5d58f533b518_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十七条（节选）　县级以上人民政府可以设立职业技能教育培训中心等教育转化机构和管理部门，对受极端主义影响人员进行教育转化，做好去极端化工作。
机构身份与可选事项记录
-/
def check_5d58f533b518_17 : Rule :=
  ⟨"县级以上人民政府", "设立职业技能教育培训中心等教育转化机构和管理部门，对受极端主义影响人员进行教育转化，做好去极端化工作", .permission⟩
theorem rule_5d58f533b518_17 (e : Evidence) :
    review check_5d58f533b518_17 e = finding check_5d58f533b518_17.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_17.office check_5d58f533b518_17.remit = .yes :=
  seen_iff check_5d58f533b518_17 e
example : tests check_5d58f533b518_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十八条（节选）　民族、宗教部门应当开展民族宗教政策和民族团结宣传教育活动，开展民族团结进步创建活动，巩固完善宗教人士教育培训和服务管理机制，加强对宗教教职人员、宗教活动场所、宗教活动的服务管理，加强宗教出版物的审核，组织宗教教职人员做好讲经解经工作，引导正信正行。
机构身份与应办事项记录
-/
def check_5d58f533b518_18 : Rule :=
  ⟨"民族、宗教部门", "开展民族宗教政策和民族团结宣传教育活动，开展民族团结进步创建活动，巩固完善宗教人士教育培训和服务管理机制，加强对宗教教职人员、宗教活动场所、宗教活动的服务管理，加强宗教出版物的审核，组织宗教教职人员做好讲经解经工作，引导正信正行", .duty⟩
theorem rule_5d58f533b518_18 (e : Evidence) :
    review check_5d58f533b518_18 e = finding check_5d58f533b518_18.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_18.office check_5d58f533b518_18.remit = .yes :=
  seen_iff check_5d58f533b518_18 e
example : tests check_5d58f533b518_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十九条（节选）　司法行政部门应当组织、指导、协调有关法律法规的宣传工作，开展普法活动，培育和提高各族群众尊法、学法、守法、用法意识。
机构身份与应办事项记录
-/
def check_5d58f533b518_19 : Rule :=
  ⟨"司法行政部门", "组织、指导、协调有关法律法规的宣传工作，开展普法活动，培育和提高各族群众尊法、学法、守法、用法意识", .duty⟩
theorem rule_5d58f533b518_19 (e : Evidence) :
    review check_5d58f533b518_19 e = finding check_5d58f533b518_19.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_19.office check_5d58f533b518_19.remit = .yes :=
  seen_iff check_5d58f533b518_19 e
example : tests check_5d58f533b518_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十一条（节选）　教育转化管理部门应当组织、协调有关部门和职业技能教育培训中心等教育转化机构做好安全管理、教育教学、就业帮扶、回归社会、回归家庭和指导监督等工作，推动教育转化工作法治化制度化规范化。
机构身份与应办事项记录
-/
def check_5d58f533b518_21 : Rule :=
  ⟨"教育转化管理部门", "组织、协调有关部门和职业技能教育培训中心等教育转化机构做好安全管理、教育教学、就业帮扶、回归社会、回归家庭和指导监督等工作，推动教育转化工作法治化制度化规范化", .duty⟩
theorem rule_5d58f533b518_21 (e : Evidence) :
    review check_5d58f533b518_21 e = finding check_5d58f533b518_21.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_21.office check_5d58f533b518_21.remit = .yes :=
  seen_iff check_5d58f533b518_21 e
example : tests check_5d58f533b518_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十二条（节选）　教育部门应当防范极端化干预国民教育，加强对师生进行民族宗教政策、有关法律法规和科学知识教育，引导师生正确认识和对待宗教，加强教材、教学辅导材料审核，防范和抵御极端化向校园渗透。
机构身份与应办事项记录
-/
def check_5d58f533b518_22 : Rule :=
  ⟨"教育部门", "防范极端化干预国民教育，加强对师生进行民族宗教政策、有关法律法规和科学知识教育，引导师生正确认识和对待宗教，加强教材、教学辅导材料审核，防范和抵御极端化向校园渗透", .duty⟩
theorem rule_5d58f533b518_22 (e : Evidence) :
    review check_5d58f533b518_22 e = finding check_5d58f533b518_22.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_22.office check_5d58f533b518_22.remit = .yes :=
  seen_iff check_5d58f533b518_22 e
example : tests check_5d58f533b518_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十三条（节选）　文化部门应当弘扬社会主义核心价值观，倡导进步、开放、包容、文明、科学的理念，创新文化活动，引领文明风尚。
机构身份与应办事项记录
-/
def check_5d58f533b518_23 : Rule :=
  ⟨"文化部门", "弘扬社会主义核心价值观，倡导进步、开放、包容、文明、科学的理念，创新文化活动，引领文明风尚", .duty⟩
theorem rule_5d58f533b518_23 (e : Evidence) :
    review check_5d58f533b518_23 e = finding check_5d58f533b518_23.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_23.office check_5d58f533b518_23.remit = .yes :=
  seen_iff check_5d58f533b518_23 e
example : tests check_5d58f533b518_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十四条（节选）　新闻出版广电部门应当弘扬主旋律，强化去极端化宣传教育，提高出版物、广播影视节目的数量和质量，加强各类节目的审核，加强正面引导，增强各族群众自觉抵御极端化渗透的意识。
机构身份与应办事项记录
-/
def check_5d58f533b518_24 : Rule :=
  ⟨"新闻出版广电部门", "弘扬主旋律，强化去极端化宣传教育，提高出版物、广播影视节目的数量和质量，加强各类节目的审核，加强正面引导，增强各族群众自觉抵御极端化渗透的意识", .duty⟩
theorem rule_5d58f533b518_24 (e : Evidence) :
    review check_5d58f533b518_24 e = finding check_5d58f533b518_24.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_24.office check_5d58f533b518_24.remit = .yes :=
  seen_iff check_5d58f533b518_24 e
example : tests check_5d58f533b518_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十五条（节选）　交通运输部门应当加强去极端化宣传教育，强化行业管理，防范极端化传播和渗透。
机构身份与应办事项记录
-/
def check_5d58f533b518_25 : Rule :=
  ⟨"交通运输部门", "加强去极端化宣传教育，强化行业管理，防范极端化传播和渗透", .duty⟩
theorem rule_5d58f533b518_25 (e : Evidence) :
    review check_5d58f533b518_25 e = finding check_5d58f533b518_25.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_25.office check_5d58f533b518_25.remit = .yes :=
  seen_iff check_5d58f533b518_25 e
example : tests check_5d58f533b518_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十九条（节选）　民政部门应当依法加强婚姻、社会组织的登记和管理，防范和抵御极端化渗透。
机构身份与应办事项记录
-/
def check_5d58f533b518_29 : Rule :=
  ⟨"民政部门", "依法加强婚姻、社会组织的登记和管理，防范和抵御极端化渗透", .duty⟩
theorem rule_5d58f533b518_29 (e : Evidence) :
    review check_5d58f533b518_29 e = finding check_5d58f533b518_29.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_29.office check_5d58f533b518_29.remit = .yes :=
  seen_iff check_5d58f533b518_29 e
example : tests check_5d58f533b518_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十条（节选）　工商行政管理、质量技术监督等部门应当加强经营许可、注册登记和产品的生产经营管理，堵住源头，防止宣扬极端化的物品进入市场，并依法查处市场内宣扬极端化的物品。
机构身份与应办事项记录
-/
def check_5d58f533b518_30 : Rule :=
  ⟨"工商行政管理、质量技术监督等部门", "加强经营许可、注册登记和产品的生产经营管理，堵住源头，防止宣扬极端化的物品进入市场，并依法查处市场内宣扬极端化的物品", .duty⟩
theorem rule_5d58f533b518_30 (e : Evidence) :
    review check_5d58f533b518_30 e = finding check_5d58f533b518_30.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_30.office check_5d58f533b518_30.remit = .yes :=
  seen_iff check_5d58f533b518_30 e
example : tests check_5d58f533b518_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当在上级人民政府领导和有关部门指导下，依法加强宗教事务管理，治理非法宗教活动、非法宗教宣传品等，指导村、居民委员会制定推行新型村规民约、居民公约等，提高法治化水平，建立常态化治理机制，依法做好去极端化工作。
机构身份与应办事项记录
-/
def check_5d58f533b518_31 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "在上级人民政府领导和有关部门指导下，依法加强宗教事务管理，治理非法宗教活动、非法宗教宣传品等，指导村、居民委员会制定推行新型村规民约、居民公约等，提高法治化水平，建立常态化治理机制，依法做好去极端化工作", .duty⟩
theorem rule_5d58f533b518_31 (e : Evidence) :
    review check_5d58f533b518_31 e = finding check_5d58f533b518_31.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_31.office check_5d58f533b518_31.remit = .yes :=
  seen_iff check_5d58f533b518_31 e
example : tests check_5d58f533b518_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十三条（节选）　职业技能教育培训中心等教育转化机构应当开展国家通用语言文字、法律法规和职业技能教育培训工作，组织开展去极端化思想教育、心理矫治、行为矫正，促进受教育培训人员思想转化，回归社会、回归家庭。
机构身份与应办事项记录
-/
def check_5d58f533b518_33 : Rule :=
  ⟨"职业技能教育培训中心等教育转化机构", "开展国家通用语言文字、法律法规和职业技能教育培训工作，组织开展去极端化思想教育、心理矫治、行为矫正，促进受教育培训人员思想转化，回归社会、回归家庭", .duty⟩
theorem rule_5d58f533b518_33 (e : Evidence) :
    review check_5d58f533b518_33 e = finding check_5d58f533b518_33.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_33.office check_5d58f533b518_33.remit = .yes :=
  seen_iff check_5d58f533b518_33 e
example : tests check_5d58f533b518_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
