import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十二条（节选）　未达到国家大气环境质量标准的城市人民政府应当按照国家和自治区大气污染防治目标要求，及时编制大气环境质量限期达标规划，并制定大气污染防治年度实施计划，采取严格的大气污染控制措施，确保按期达到大气环境质量标准。
机构身份与应办事项记录
-/
def check_651d17aa03ad_12 : Rule :=
  ⟨"未达到国家大气环境质量标准的城市人民政府", "按照国家和自治区大气污染防治目标要求，及时编制大气环境质量限期达标规划，并制定大气污染防治年度实施计划，采取严格的大气污染控制措施，确保按期达到大气环境质量标准", .duty⟩
theorem rule_651d17aa03ad_12 (e : Evidence) :
    review check_651d17aa03ad_12 e = finding check_651d17aa03ad_12.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_12.office check_651d17aa03ad_12.remit = .yes :=
  seen_iff check_651d17aa03ad_12 e
example : tests check_651d17aa03ad_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十二条（节选）　各级人民政府应当实行煤炭消费总量控制制度，采取有利于煤炭消费总量削减的经济、技术政策和措施，鼓励和支持清洁能源的开发利用，引导企业开展清洁能源替代，减少煤炭生产、使用、转化过程中的大气污染物排放。
机构身份与应办事项记录
-/
def check_651d17aa03ad_22 : Rule :=
  ⟨"各级人民政府", "实行煤炭消费总量控制制度，采取有利于煤炭消费总量削减的经济、技术政策和措施，鼓励和支持清洁能源的开发利用，引导企业开展清洁能源替代，减少煤炭生产、使用、转化过程中的大气污染物排放", .duty⟩
theorem rule_651d17aa03ad_22 (e : Evidence) :
    review check_651d17aa03ad_22 e = finding check_651d17aa03ad_22.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_22.office check_651d17aa03ad_22.remit = .yes :=
  seen_iff check_651d17aa03ad_22 e
example : tests check_651d17aa03ad_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十三条（节选）　州、市（地）、县（市、区）人民政府发展和改革部门应当会同有关部门，根据煤炭消费总量控制规划和削减目标，制定本区域煤炭消费总量控制计划并组织实施。
机构身份与应办事项记录
-/
def check_651d17aa03ad_23 : Rule :=
  ⟨"州、市（地）、县（市、区）人民政府发展和改革部门", "会同有关部门，根据煤炭消费总量控制规划和削减目标，制定本区域煤炭消费总量控制计划并组织实施", .duty⟩
theorem rule_651d17aa03ad_23 (e : Evidence) :
    review check_651d17aa03ad_23 e = finding check_651d17aa03ad_23.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_23.office check_651d17aa03ad_23.remit = .yes :=
  seen_iff check_651d17aa03ad_23 e
example : tests check_651d17aa03ad_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十四条（节选）　城市人民政府应当限期淘汰不符合国家和自治区规定规模的燃煤锅炉。
机构身份与应办事项记录
-/
def check_651d17aa03ad_24 : Rule :=
  ⟨"城市人民政府", "限期淘汰不符合国家和自治区规定规模的燃煤锅炉", .duty⟩
theorem rule_651d17aa03ad_24 (e : Evidence) :
    review check_651d17aa03ad_24 e = finding check_651d17aa03ad_24.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_24.office check_651d17aa03ad_24.remit = .yes :=
  seen_iff check_651d17aa03ad_24 e
example : tests check_651d17aa03ad_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十九条（节选）　县级以上人民政府应当鼓励产业集聚发展，按照主体功能区划合理规划工业园区的布局，引导工业企业入驻工业园区。
机构身份与应办事项记录
-/
def check_651d17aa03ad_29 : Rule :=
  ⟨"县级以上人民政府", "鼓励产业集聚发展，按照主体功能区划合理规划工业园区的布局，引导工业企业入驻工业园区", .duty⟩
theorem rule_651d17aa03ad_29 (e : Evidence) :
    review check_651d17aa03ad_29 e = finding check_651d17aa03ad_29.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_29.office check_651d17aa03ad_29.remit = .yes :=
  seen_iff check_651d17aa03ad_29 e
example : tests check_651d17aa03ad_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十五条（节选）　县级以上人民政府道路运输管理机构、生态环境主管部门应当加强对机动车维修经营者的监督管理。
机构身份与应办事项记录
-/
def check_651d17aa03ad_35 : Rule :=
  ⟨"县级以上人民政府道路运输管理机构、生态环境主管部门", "加强对机动车维修经营者的监督管理", .duty⟩
theorem rule_651d17aa03ad_35 (e : Evidence) :
    review check_651d17aa03ad_35 e = finding check_651d17aa03ad_35.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_35.office check_651d17aa03ad_35.remit = .yes :=
  seen_iff check_651d17aa03ad_35 e
example : tests check_651d17aa03ad_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十六条（节选）　城市人民政府可以根据大气环境质量状况，实施限制高污染高排放机动车行驶车型、行驶区域和时段的限制通行措施，并向社会公布。
机构身份与可选事项记录
-/
def check_651d17aa03ad_36 : Rule :=
  ⟨"城市人民政府", "根据大气环境质量状况，实施限制高污染高排放机动车行驶车型、行驶区域和时段的限制通行措施，并向社会公布", .permission⟩
theorem rule_651d17aa03ad_36 (e : Evidence) :
    review check_651d17aa03ad_36 e = finding check_651d17aa03ad_36.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_36.office check_651d17aa03ad_36.remit = .yes :=
  seen_iff check_651d17aa03ad_36 e
example : tests check_651d17aa03ad_36 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十七条（节选）　各级人民政府应当加强对建设施工、矿产资源开采、物料运输的扬尘和沙尘污染的治理，保持道路清洁、控制料堆和渣土堆放，科学合理扩大绿地、水面、湿地、地面铺装和防风固沙绿化面积，防治扬尘污染。
机构身份与应办事项记录
-/
def check_651d17aa03ad_37 : Rule :=
  ⟨"各级人民政府", "加强对建设施工、矿产资源开采、物料运输的扬尘和沙尘污染的治理，保持道路清洁、控制料堆和渣土堆放，科学合理扩大绿地、水面、湿地、地面铺装和防风固沙绿化面积，防治扬尘污染", .duty⟩
theorem rule_651d17aa03ad_37 (e : Evidence) :
    review check_651d17aa03ad_37 e = finding check_651d17aa03ad_37.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_37.office check_651d17aa03ad_37.remit = .yes :=
  seen_iff check_651d17aa03ad_37 e
example : tests check_651d17aa03ad_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十二条（节选）　县级以上人民政府住房和城乡建设、园林绿化、水利等部门应当按照职责分别对市政河道以及河道沿线、公共用地的裸露地面，进行绿化或者透水铺装。
机构身份与应办事项记录
-/
def check_651d17aa03ad_42 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设、园林绿化、水利等部门", "按照职责分别对市政河道以及河道沿线、公共用地的裸露地面，进行绿化或者透水铺装", .duty⟩
theorem rule_651d17aa03ad_42 (e : Evidence) :
    review check_651d17aa03ad_42 e = finding check_651d17aa03ad_42.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_42.office check_651d17aa03ad_42.remit = .yes :=
  seen_iff check_651d17aa03ad_42 e
example : tests check_651d17aa03ad_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十五条（节选）　各级人民政府应当推进转变农业发展方式，调整农业结构，发展农业循环经济，大力发展低碳农业，加强对农业生产经营活动排放大气污染物的控制。
机构身份与应办事项记录
-/
def check_651d17aa03ad_45 : Rule :=
  ⟨"各级人民政府", "推进转变农业发展方式，调整农业结构，发展农业循环经济，大力发展低碳农业，加强对农业生产经营活动排放大气污染物的控制", .duty⟩
theorem rule_651d17aa03ad_45 (e : Evidence) :
    review check_651d17aa03ad_45 e = finding check_651d17aa03ad_45.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_45.office check_651d17aa03ad_45.remit = .yes :=
  seen_iff check_651d17aa03ad_45 e
example : tests check_651d17aa03ad_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十九条（节选）　重点区域内的州、市（地）、县（市、区）人民政府生态环境主管部门应当与兵团所属师市生态环境机构开展联合执法、交叉执法，查处大气污染违法行为。
机构身份与应办事项记录
-/
def check_651d17aa03ad_59 : Rule :=
  ⟨"重点区域内的州、市（地）、县（市、区）人民政府生态环境主管部门", "与兵团所属师市生态环境机构开展联合执法、交叉执法，查处大气污染违法行为", .duty⟩
theorem rule_651d17aa03ad_59 (e : Evidence) :
    review check_651d17aa03ad_59 e = finding check_651d17aa03ad_59.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_59.office check_651d17aa03ad_59.remit = .yes :=
  seen_iff check_651d17aa03ad_59 e
example : tests check_651d17aa03ad_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第七条（节选）　天山自然遗产地县级以上人民政府可以通过政府投入、社会各界和国际组织捐赠、捐助等渠道，筹集天山自然遗产地保护专项资金，用于天山自然遗产保护事业。
机构身份与可选事项记录
-/
def check_9ad033b7f82c_7 : Rule :=
  ⟨"天山自然遗产地县级以上人民政府", "通过政府投入、社会各界和国际组织捐赠、捐助等渠道，筹集天山自然遗产地保护专项资金，用于天山自然遗产保护事业", .permission⟩
theorem rule_9ad033b7f82c_7 (e : Evidence) :
    review check_9ad033b7f82c_7 e = finding check_9ad033b7f82c_7.role true ↔ e.sameCase = true ∧
    e.identity check_9ad033b7f82c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ad033b7f82c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ad033b7f82c_7.office check_9ad033b7f82c_7.remit = .yes :=
  seen_iff check_9ad033b7f82c_7 e
example : tests check_9ad033b7f82c_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十条（节选）　天山自然遗产管理机构应当在自然遗产地和缓冲区周边设立界桩、界碑。
机构身份与应办事项记录
-/
def check_9ad033b7f82c_10 : Rule :=
  ⟨"天山自然遗产管理机构", "在自然遗产地和缓冲区周边设立界桩、界碑", .duty⟩
theorem rule_9ad033b7f82c_10 (e : Evidence) :
    review check_9ad033b7f82c_10 e = finding check_9ad033b7f82c_10.role true ↔ e.sameCase = true ∧
    e.identity check_9ad033b7f82c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ad033b7f82c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ad033b7f82c_10.office check_9ad033b7f82c_10.remit = .yes :=
  seen_iff check_9ad033b7f82c_10 e
example : tests check_9ad033b7f82c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十一条（节选）　天山自然遗产地县级以上人民政府应当组织有关部门，对分布在本行政区域内的自然遗产资源进行普查、筛选、分类、评价，并建立档案。
机构身份与应办事项记录
-/
def check_9ad033b7f82c_11 : Rule :=
  ⟨"天山自然遗产地县级以上人民政府", "组织有关部门，对分布在本行政区域内的自然遗产资源进行普查、筛选、分类、评价，并建立档案", .duty⟩
theorem rule_9ad033b7f82c_11 (e : Evidence) :
    review check_9ad033b7f82c_11 e = finding check_9ad033b7f82c_11.role true ↔ e.sameCase = true ∧
    e.identity check_9ad033b7f82c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ad033b7f82c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ad033b7f82c_11.office check_9ad033b7f82c_11.remit = .yes :=
  seen_iff check_9ad033b7f82c_11 e
example : tests check_9ad033b7f82c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十二条（节选）　天山自然遗产管理机构应当指导、帮助当地居民采用有益于自然遗产保护的生产和生活方式，优先吸收当地居民参与自然遗产保护、维护等工作。
机构身份与应办事项记录
-/
def check_9ad033b7f82c_22 : Rule :=
  ⟨"天山自然遗产管理机构", "指导、帮助当地居民采用有益于自然遗产保护的生产和生活方式，优先吸收当地居民参与自然遗产保护、维护等工作", .duty⟩
theorem rule_9ad033b7f82c_22 (e : Evidence) :
    review check_9ad033b7f82c_22 e = finding check_9ad033b7f82c_22.role true ↔ e.sameCase = true ∧
    e.identity check_9ad033b7f82c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ad033b7f82c_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ad033b7f82c_22.office check_9ad033b7f82c_22.remit = .yes :=
  seen_iff check_9ad033b7f82c_22 e
example : tests check_9ad033b7f82c_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第四条（节选）　县级以上人民政府应当对本行政区域内乳品质量安全负总责，根据当地资源条件和市场需求，合理编制奶业发展规划，优化奶业产业布局，支持奶畜良种繁育，加强奶业基础设施建设。
机构身份与应办事项记录
-/
def check_501be4bbe817_4 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内乳品质量安全负总责，根据当地资源条件和市场需求，合理编制奶业发展规划，优化奶业产业布局，支持奶畜良种繁育，加强奶业基础设施建设", .duty⟩
theorem rule_501be4bbe817_4 (e : Evidence) :
    review check_501be4bbe817_4 e = finding check_501be4bbe817_4.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_4.office check_501be4bbe817_4.remit = .yes :=
  seen_iff check_501be4bbe817_4 e
example : tests check_501be4bbe817_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第八条（节选）　县级以上人民政府应当建立并推行无公害、绿色、有机乳品认证制度，对通过认证的乳品及时向社会公布。
机构身份与应办事项记录
-/
def check_501be4bbe817_8 : Rule :=
  ⟨"县级以上人民政府", "建立并推行无公害、绿色、有机乳品认证制度，对通过认证的乳品及时向社会公布", .duty⟩
theorem rule_501be4bbe817_8 (e : Evidence) :
    review check_501be4bbe817_8 e = finding check_501be4bbe817_8.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_8.office check_501be4bbe817_8.remit = .yes :=
  seen_iff check_501be4bbe817_8 e
example : tests check_501be4bbe817_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第九条（节选）　县级以上人民政府应当积极推进奶畜标准化、规模化、集约化养殖。
机构身份与应办事项记录
-/
def check_501be4bbe817_9 : Rule :=
  ⟨"县级以上人民政府", "积极推进奶畜标准化、规模化、集约化养殖", .duty⟩
theorem rule_501be4bbe817_9 (e : Evidence) :
    review check_501be4bbe817_9 e = finding check_501be4bbe817_9.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_9.office check_501be4bbe817_9.remit = .yes :=
  seen_iff check_501be4bbe817_9 e
example : tests check_501be4bbe817_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十二条（节选）　县级以上人民政府应当通过实施农业综合开发、退耕(牧)还草和引进、培育优良牧草品种等措施，建立优质饲草料生产基地，加快饲料业发展。
机构身份与应办事项记录
-/
def check_501be4bbe817_12 : Rule :=
  ⟨"县级以上人民政府", "通过实施农业综合开发、退耕(牧)还草和引进、培育优良牧草品种等措施，建立优质饲草料生产基地，加快饲料业发展", .duty⟩
theorem rule_501be4bbe817_12 (e : Evidence) :
    review check_501be4bbe817_12 e = finding check_501be4bbe817_12.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_12.office check_501be4bbe817_12.remit = .yes :=
  seen_iff check_501be4bbe817_12 e
example : tests check_501be4bbe817_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十条（节选）　县级以上人民政府应当建立由价格、畜牧兽医等部门以及行业协会、乳制品生产企业、生鲜乳收购者、奶畜养殖者代表组成的生鲜乳价格协调委员会，根据生鲜乳的生产成本、流通费用、企业加工费用、旺淡季生产需求、质量差异等因素确定生鲜乳交易参考价格，供购销双方签订合同时参考。
机构身份与应办事项记录
-/
def check_501be4bbe817_20 : Rule :=
  ⟨"县级以上人民政府", "建立由价格、畜牧兽医等部门以及行业协会、乳制品生产企业、生鲜乳收购者、奶畜养殖者代表组成的生鲜乳价格协调委员会，根据生鲜乳的生产成本、流通费用、企业加工费用、旺淡季生产需求、质量差异等因素确定生鲜乳交易参考价格，供购销双方签订合同时参考", .duty⟩
theorem rule_501be4bbe817_20 (e : Evidence) :
    review check_501be4bbe817_20 e = finding check_501be4bbe817_20.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_20.office check_501be4bbe817_20.remit = .yes :=
  seen_iff check_501be4bbe817_20 e
example : tests check_501be4bbe817_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十五条（节选）　县级以上人民政府应当加强对散装生鲜乳销售的监督管理，协调有关部门做好指导和服务工作。
机构身份与应办事项记录
-/
def check_501be4bbe817_25 : Rule :=
  ⟨"县级以上人民政府", "加强对散装生鲜乳销售的监督管理，协调有关部门做好指导和服务工作", .duty⟩
theorem rule_501be4bbe817_25 (e : Evidence) :
    review check_501be4bbe817_25 e = finding check_501be4bbe817_25.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_25.office check_501be4bbe817_25.remit = .yes :=
  seen_iff check_501be4bbe817_25 e
example : tests check_501be4bbe817_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十七条（节选）　乳制品生产企业应当有与其加工能力相配套的自有奶源基地或者以合同方式约定的固定奶源基地。
机构身份与应办事项记录
-/
def check_501be4bbe817_27 : Rule :=
  ⟨"乳制品生产企业", "有与其加工能力相配套的自有奶源基地或者以合同方式约定的固定奶源基地", .duty⟩
theorem rule_501be4bbe817_27 (e : Evidence) :
    review check_501be4bbe817_27 e = finding check_501be4bbe817_27.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_27.office check_501be4bbe817_27.remit = .yes :=
  seen_iff check_501be4bbe817_27 e
example : tests check_501be4bbe817_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十五条（节选）　县级以上人民政府应当组织、协调有关部门依法做好奶业发展的监督、管理和服务工作。
机构身份与应办事项记录
-/
def check_501be4bbe817_35 : Rule :=
  ⟨"县级以上人民政府", "组织、协调有关部门依法做好奶业发展的监督、管理和服务工作", .duty⟩
theorem rule_501be4bbe817_35 (e : Evidence) :
    review check_501be4bbe817_35 e = finding check_501be4bbe817_35.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_35.office check_501be4bbe817_35.remit = .yes :=
  seen_iff check_501be4bbe817_35 e
example : tests check_501be4bbe817_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十七条（节选）　奶业协会应当为成员提供生产、销售、信息、技术、培训等服务，依法维护生产经营者的合法权益，加强行业自律，防止无序竞争。
机构身份与应办事项记录
-/
def check_501be4bbe817_37 : Rule :=
  ⟨"奶业协会", "为成员提供生产、销售、信息、技术、培训等服务，依法维护生产经营者的合法权益，加强行业自律，防止无序竞争", .duty⟩
theorem rule_501be4bbe817_37 (e : Evidence) :
    review check_501be4bbe817_37 e = finding check_501be4bbe817_37.role true ↔ e.sameCase = true ∧
    e.identity check_501be4bbe817_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501be4bbe817_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501be4bbe817_37.office check_501be4bbe817_37.remit = .yes :=
  seen_iff check_501be4bbe817_37 e
example : tests check_501be4bbe817_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三条（节选）　县级以上人民政府负责本行政区域内妇女权益保障工作，制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，所需经费列入本级财政预算，完善妇女权益保障各项政策措施，协调解决妇女权益保障工作中的重大事项，为妇女依法行使权利提供必要的条件。
机构身份与职责记录
-/
def check_6f3e0f6994b1_3 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内妇女权益保障工作，制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，所需经费列入本级财政预算，完善妇女权益保障各项政策措施，协调解决妇女权益保障工作中的重大事项，为妇女依法行使权利提供必要的条件", .responsible⟩
theorem rule_6f3e0f6994b1_3 (e : Evidence) :
    review check_6f3e0f6994b1_3 e = finding check_6f3e0f6994b1_3.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_3.office check_6f3e0f6994b1_3.remit = .yes :=
  seen_iff check_6f3e0f6994b1_3 e
example : tests check_6f3e0f6994b1_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第五条（节选）　各级妇女联合会应当依法依章程，代表和维护妇女的利益，协助国家机关检查、监督有关保护妇女权益的法律、法规和政策的贯彻实施，提出保护妇女合法权益的意见和建议，依法做好维护妇女权益、促进男女平等和妇女全面发展工作。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_5 : Rule :=
  ⟨"各级妇女联合会", "依法依章程，代表和维护妇女的利益，协助国家机关检查、监督有关保护妇女权益的法律、法规和政策的贯彻实施，提出保护妇女合法权益的意见和建议，依法做好维护妇女权益、促进男女平等和妇女全面发展工作", .duty⟩
theorem rule_6f3e0f6994b1_5 (e : Evidence) :
    review check_6f3e0f6994b1_5 e = finding check_6f3e0f6994b1_5.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_5.office check_6f3e0f6994b1_5.remit = .yes :=
  seen_iff check_6f3e0f6994b1_5 e
example : tests check_6f3e0f6994b1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织应当开展促进男女平等和维护妇女权益的宣传教育和公益活动。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织", "开展促进男女平等和维护妇女权益的宣传教育和公益活动", .duty⟩
theorem rule_6f3e0f6994b1_6 (e : Evidence) :
    review check_6f3e0f6994b1_6 e = finding check_6f3e0f6994b1_6.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_6.office check_6f3e0f6994b1_6.remit = .yes :=
  seen_iff check_6f3e0f6994b1_6 e
example : tests check_6f3e0f6994b1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第九条（节选）　村民委员会、居民委员会应当为妇女参与村民自治、居民自治提供便利、创造条件。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_9 : Rule :=
  ⟨"村民委员会、居民委员会", "为妇女参与村民自治、居民自治提供便利、创造条件", .duty⟩
theorem rule_6f3e0f6994b1_9 (e : Evidence) :
    review check_6f3e0f6994b1_9 e = finding check_6f3e0f6994b1_9.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_9.office check_6f3e0f6994b1_9.remit = .yes :=
  seen_iff check_6f3e0f6994b1_9 e
example : tests check_6f3e0f6994b1_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十二条（节选）　密切接触女性未成年人的单位或者组织应当建立有效预防和科学处置性侵害、性骚扰的工作制度，开展相关教育培训。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_12 : Rule :=
  ⟨"密切接触女性未成年人的单位或者组织", "建立有效预防和科学处置性侵害、性骚扰的工作制度，开展相关教育培训", .duty⟩
theorem rule_6f3e0f6994b1_12 (e : Evidence) :
    review check_6f3e0f6994b1_12 e = finding check_6f3e0f6994b1_12.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_12.office check_6f3e0f6994b1_12.remit = .yes :=
  seen_iff check_6f3e0f6994b1_12 e
example : tests check_6f3e0f6994b1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十八条（节选）　有条件的用人单位可以增加健康检查的次数和项目。
机构身份与可选事项记录
-/
def check_6f3e0f6994b1_18 : Rule :=
  ⟨"有条件的用人单位", "增加健康检查的次数和项目", .permission⟩
theorem rule_6f3e0f6994b1_18 (e : Evidence) :
    review check_6f3e0f6994b1_18 e = finding check_6f3e0f6994b1_18.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_18.office check_6f3e0f6994b1_18.remit = .yes :=
  seen_iff check_6f3e0f6994b1_18 e
example : tests check_6f3e0f6994b1_18 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十条（节选）　各级人民政府和有关部门应当采取措施鼓励社会力量捐资助学，设立助学基金、奖学金，鼓励学校和其他教育机构通过减免、缓交学费、杂费等方式，帮助非义务教育阶段的困难、残疾女学生完成学业。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_20 : Rule :=
  ⟨"各级人民政府和有关部门", "采取措施鼓励社会力量捐资助学，设立助学基金、奖学金，鼓励学校和其他教育机构通过减免、缓交学费、杂费等方式，帮助非义务教育阶段的困难、残疾女学生完成学业", .duty⟩
theorem rule_6f3e0f6994b1_20 (e : Evidence) :
    review check_6f3e0f6994b1_20 e = finding check_6f3e0f6994b1_20.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_20.office check_6f3e0f6994b1_20.remit = .yes :=
  seen_iff check_6f3e0f6994b1_20 e
example : tests check_6f3e0f6994b1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十二条（节选）　各级人民政府和有关部门应当完善就业保障政策措施，防止和纠正就业性别歧视，为妇女创造公平的就业创业环境。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_22 : Rule :=
  ⟨"各级人民政府和有关部门", "完善就业保障政策措施，防止和纠正就业性别歧视，为妇女创造公平的就业创业环境", .duty⟩
theorem rule_6f3e0f6994b1_22 (e : Evidence) :
    review check_6f3e0f6994b1_22 e = finding check_6f3e0f6994b1_22.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_22.office check_6f3e0f6994b1_22.remit = .yes :=
  seen_iff check_6f3e0f6994b1_22 e
example : tests check_6f3e0f6994b1_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十四条（节选）　县级以上人民政府和有关部门应当建立妇女培训工作机制，组织妇女学习国家通用语言文字，接受职业教育和实用技能培训，并优先安排符合条件的产后返岗妇女、失业妇女、残疾妇女、农村留守妇女等参加培训，提高妇女的科学文化素质和劳动技能。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_24 : Rule :=
  ⟨"县级以上人民政府和有关部门", "建立妇女培训工作机制，组织妇女学习国家通用语言文字，接受职业教育和实用技能培训，并优先安排符合条件的产后返岗妇女、失业妇女、残疾妇女、农村留守妇女等参加培训，提高妇女的科学文化素质和劳动技能", .duty⟩
theorem rule_6f3e0f6994b1_24 (e : Evidence) :
    review check_6f3e0f6994b1_24 e = finding check_6f3e0f6994b1_24.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_24.office check_6f3e0f6994b1_24.remit = .yes :=
  seen_iff check_6f3e0f6994b1_24 e
example : tests check_6f3e0f6994b1_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十五条（节选）　用人单位不得对孕期、产期、哺乳期女职工进行不合理的调岗、降薪降职、拖欠工资，逼迫或者变相逼迫其离职。
机构身份与禁止事项记录
-/
def check_6f3e0f6994b1_25 : Rule :=
  ⟨"用人单位", "对孕期、产期、哺乳期女职工进行不合理的调岗、降薪降职、拖欠工资，逼迫或者变相逼迫其离职", .prohibition⟩
theorem rule_6f3e0f6994b1_25 (e : Evidence) :
    review check_6f3e0f6994b1_25 e = finding check_6f3e0f6994b1_25.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_25.office check_6f3e0f6994b1_25.remit = .yes :=
  seen_iff check_6f3e0f6994b1_25 e
example : tests check_6f3e0f6994b1_25 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三十二条（节选）　各级人民政府和有关部门应当通过适当方式，支持心理健康服务机构、家庭教育指导服务机构等专业性社会组织开展心理疏导、家庭关系指导、法律咨询等专业服务。
机构身份与应办事项记录
-/
def check_6f3e0f6994b1_32 : Rule :=
  ⟨"各级人民政府和有关部门", "通过适当方式，支持心理健康服务机构、家庭教育指导服务机构等专业性社会组织开展心理疏导、家庭关系指导、法律咨询等专业服务", .duty⟩
theorem rule_6f3e0f6994b1_32 (e : Evidence) :
    review check_6f3e0f6994b1_32 e = finding check_6f3e0f6994b1_32.role true ↔ e.sameCase = true ∧
    e.identity check_6f3e0f6994b1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f3e0f6994b1_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f3e0f6994b1_32.office check_6f3e0f6994b1_32.remit = .yes :=
  seen_iff check_6f3e0f6994b1_32 e
example : tests check_6f3e0f6994b1_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七条（节选）　各级人民政府应当加强宗教工作，建立健全宗教工作机制，保障工作力量和必要的工作条件，加强基层宗教事务服务管理，听取宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民的意见，为宗教团体、宗教院校和宗教活动场所提供公共服务。
机构身份与应办事项记录
-/
def check_bffa01816302_7 : Rule :=
  ⟨"各级人民政府", "加强宗教工作，建立健全宗教工作机制，保障工作力量和必要的工作条件，加强基层宗教事务服务管理，听取宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民的意见，为宗教团体、宗教院校和宗教活动场所提供公共服务", .duty⟩
theorem rule_bffa01816302_7 (e : Evidence) :
    review check_bffa01816302_7 e = finding check_bffa01816302_7.role true ↔ e.sameCase = true ∧
    e.identity check_bffa01816302_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bffa01816302_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bffa01816302_7.office check_bffa01816302_7.remit = .yes :=
  seen_iff check_bffa01816302_7 e
example : tests check_bffa01816302_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十七条（节选）　旅游经营者应当从门票等收益中提取一定比例给予该宗教活动场所，用于场所的建设、维修、文物保护。
机构身份与应办事项记录
-/
def check_bffa01816302_57 : Rule :=
  ⟨"旅游经营者", "从门票等收益中提取一定比例给予该宗教活动场所，用于场所的建设、维修、文物保护", .duty⟩
theorem rule_bffa01816302_57 (e : Evidence) :
    review check_bffa01816302_57 e = finding check_bffa01816302_57.role true ↔ e.sameCase = true ∧
    e.identity check_bffa01816302_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bffa01816302_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bffa01816302_57.office check_bffa01816302_57.remit = .yes :=
  seen_iff check_bffa01816302_57 e
example : tests check_bffa01816302_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五条（节选）　县级以上人民政府应当将中小企业发展纳入国民经济和社会发展总体规划，根据国家规定制定促进中小企业发展的配套政策、措施，建立中小企业促进工作协调机制，统筹中小企业促进工作。
机构身份与应办事项记录
-/
def check_161f631e2ab9_5 : Rule :=
  ⟨"县级以上人民政府", "将中小企业发展纳入国民经济和社会发展总体规划，根据国家规定制定促进中小企业发展的配套政策、措施，建立中小企业促进工作协调机制，统筹中小企业促进工作", .duty⟩
theorem rule_161f631e2ab9_5 (e : Evidence) :
    review check_161f631e2ab9_5 e = finding check_161f631e2ab9_5.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_5.office check_161f631e2ab9_5.remit = .yes :=
  seen_iff check_161f631e2ab9_5 e
example : tests check_161f631e2ab9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第六条（节选）　县级以上人民政府工业和信息化主管部门负责综合管理本行政区域内中小企业促进工作，对中小企业促进工作进行服务指导、综合协调和监督检查。
机构身份与职责记录
-/
def check_161f631e2ab9_6 : Rule :=
  ⟨"县级以上人民政府工业和信息化主管部门", "综合管理本行政区域内中小企业促进工作，对中小企业促进工作进行服务指导、综合协调和监督检查", .responsible⟩
theorem rule_161f631e2ab9_6 (e : Evidence) :
    review check_161f631e2ab9_6 e = finding check_161f631e2ab9_6.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_6.office check_161f631e2ab9_6.remit = .yes :=
  seen_iff check_161f631e2ab9_6 e
example : tests check_161f631e2ab9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第八条（节选）　县级以上人民政府应当推进中小企业信用制度建设，依托全国信用信息共享平台（新疆）、国家企业信用信息公示系统（新疆），实现中小企业信用信息查询和共享。
机构身份与应办事项记录
-/
def check_161f631e2ab9_8 : Rule :=
  ⟨"县级以上人民政府", "推进中小企业信用制度建设，依托全国信用信息共享平台（新疆）、国家企业信用信息公示系统（新疆），实现中小企业信用信息查询和共享", .duty⟩
theorem rule_161f631e2ab9_8 (e : Evidence) :
    review check_161f631e2ab9_8 e = finding check_161f631e2ab9_8.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_8.office check_161f631e2ab9_8.remit = .yes :=
  seen_iff check_161f631e2ab9_8 e
example : tests check_161f631e2ab9_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十三条（节选）　县级以上人民政府发展和改革、财政、税务等有关部门应当落实国家和自治区促进中小企业发展的税收、行政事业性收费等优惠政策，简化和规范税收征管程序，减轻中小企业税费负担。
机构身份与应办事项记录
-/
def check_161f631e2ab9_13 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政、税务等有关部门", "落实国家和自治区促进中小企业发展的税收、行政事业性收费等优惠政策，简化和规范税收征管程序，减轻中小企业税费负担", .duty⟩
theorem rule_161f631e2ab9_13 (e : Evidence) :
    review check_161f631e2ab9_13 e = finding check_161f631e2ab9_13.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_13.office check_161f631e2ab9_13.remit = .yes :=
  seen_iff check_161f631e2ab9_13 e
example : tests check_161f631e2ab9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十四条（节选）　各类金融机构应当发挥服务实体经济的功能，落实国家经济金融方针政策，优化信贷结构，创新金融产品，改善小型微型企业的融资环境，为中小企业提供高效、公平的金融服务。
机构身份与应办事项记录
-/
def check_161f631e2ab9_14 : Rule :=
  ⟨"各类金融机构", "发挥服务实体经济的功能，落实国家经济金融方针政策，优化信贷结构，创新金融产品，改善小型微型企业的融资环境，为中小企业提供高效、公平的金融服务", .duty⟩
theorem rule_161f631e2ab9_14 (e : Evidence) :
    review check_161f631e2ab9_14 e = finding check_161f631e2ab9_14.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_14.office check_161f631e2ab9_14.remit = .yes :=
  seen_iff check_161f631e2ab9_14 e
example : tests check_161f631e2ab9_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十五条（节选）　县级以上人民政府应当组织建立有关部门、金融监管机构、金融机构、中小企业等多方参与的联系对接机制，研究、协调中小企业融资问题。
机构身份与应办事项记录
-/
def check_161f631e2ab9_15 : Rule :=
  ⟨"县级以上人民政府", "组织建立有关部门、金融监管机构、金融机构、中小企业等多方参与的联系对接机制，研究、协调中小企业融资问题", .duty⟩
theorem rule_161f631e2ab9_15 (e : Evidence) :
    review check_161f631e2ab9_15 e = finding check_161f631e2ab9_15.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_15.office check_161f631e2ab9_15.remit = .yes :=
  seen_iff check_161f631e2ab9_15 e
example : tests check_161f631e2ab9_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十七条（节选）　县级以上人民政府应当培育中小企业上市资源，完善上市服务体系，建立多层次、差异化的辅导和激励机制，引导证券、会计、法律等专业服务机构为符合条件的中小企业上市挂牌、实施股权融资和发行债券提供指导和服务。
机构身份与应办事项记录
-/
def check_161f631e2ab9_17 : Rule :=
  ⟨"县级以上人民政府", "培育中小企业上市资源，完善上市服务体系，建立多层次、差异化的辅导和激励机制，引导证券、会计、法律等专业服务机构为符合条件的中小企业上市挂牌、实施股权融资和发行债券提供指导和服务", .duty⟩
theorem rule_161f631e2ab9_17 (e : Evidence) :
    review check_161f631e2ab9_17 e = finding check_161f631e2ab9_17.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_17.office check_161f631e2ab9_17.remit = .yes :=
  seen_iff check_161f631e2ab9_17 e
example : tests check_161f631e2ab9_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十条（节选）　县级以上人民政府及其有关部门应当健全完善中小企业信用担保体系，落实国家与自治区有关信用担保的优惠和扶持政策，完善信用评估和风险控制制度，加强对信用担保机构的监管。
机构身份与应办事项记录
-/
def check_161f631e2ab9_20 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "健全完善中小企业信用担保体系，落实国家与自治区有关信用担保的优惠和扶持政策，完善信用评估和风险控制制度，加强对信用担保机构的监管", .duty⟩
theorem rule_161f631e2ab9_20 (e : Evidence) :
    review check_161f631e2ab9_20 e = finding check_161f631e2ab9_20.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_20.office check_161f631e2ab9_20.remit = .yes :=
  seen_iff check_161f631e2ab9_20 e
example : tests check_161f631e2ab9_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十五条（节选）　县级以上人民政府应当组织有关部门建立信贷激励和信贷风险补偿机制，引导金融机构扩大对中小企业的信贷支持，为中小企业信贷提供便利。
机构身份与应办事项记录
-/
def check_161f631e2ab9_25 : Rule :=
  ⟨"县级以上人民政府", "组织有关部门建立信贷激励和信贷风险补偿机制，引导金融机构扩大对中小企业的信贷支持，为中小企业信贷提供便利", .duty⟩
theorem rule_161f631e2ab9_25 (e : Evidence) :
    review check_161f631e2ab9_25 e = finding check_161f631e2ab9_25.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_25.office check_161f631e2ab9_25.remit = .yes :=
  seen_iff check_161f631e2ab9_25 e
example : tests check_161f631e2ab9_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十六条（节选）　县级以上人民政府应当加大对中小企业创业的扶持力度，鼓励自主创业，建立完善鼓励创业的政策支持体系，开展创业服务，改善创业环境，降低创业成本。
机构身份与应办事项记录
-/
def check_161f631e2ab9_26 : Rule :=
  ⟨"县级以上人民政府", "加大对中小企业创业的扶持力度，鼓励自主创业，建立完善鼓励创业的政策支持体系，开展创业服务，改善创业环境，降低创业成本", .duty⟩
theorem rule_161f631e2ab9_26 (e : Evidence) :
    review check_161f631e2ab9_26 e = finding check_161f631e2ab9_26.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_26.office check_161f631e2ab9_26.remit = .yes :=
  seen_iff check_161f631e2ab9_26 e
example : tests check_161f631e2ab9_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十八条（节选）　县级以上人民政府应当根据中小企业发展需要在国土空间规划中安排必要的场地和设施，为中小企业获得生产经营场所提供便利。
机构身份与应办事项记录
-/
def check_161f631e2ab9_28 : Rule :=
  ⟨"县级以上人民政府", "根据中小企业发展需要在国土空间规划中安排必要的场地和设施，为中小企业获得生产经营场所提供便利", .duty⟩
theorem rule_161f631e2ab9_28 (e : Evidence) :
    review check_161f631e2ab9_28 e = finding check_161f631e2ab9_28.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_28.office check_161f631e2ab9_28.remit = .yes :=
  seen_iff check_161f631e2ab9_28 e
example : tests check_161f631e2ab9_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十九条（节选）　县级以上人民政府应当依托开发区（园区）、高等学校、科研机构的基础条件，加快建设中小企业创业创新基地和企业孵化器，通过创造良好创业环境，提供优质服务，吸引中小企业向园区聚集。
机构身份与应办事项记录
-/
def check_161f631e2ab9_29 : Rule :=
  ⟨"县级以上人民政府", "依托开发区（园区）、高等学校、科研机构的基础条件，加快建设中小企业创业创新基地和企业孵化器，通过创造良好创业环境，提供优质服务，吸引中小企业向园区聚集", .duty⟩
theorem rule_161f631e2ab9_29 (e : Evidence) :
    review check_161f631e2ab9_29 e = finding check_161f631e2ab9_29.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_29.office check_161f631e2ab9_29.remit = .yes :=
  seen_iff check_161f631e2ab9_29 e
example : tests check_161f631e2ab9_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当拓宽渠道，采取补贴、培训、推送就业政策和岗位信息、举办校企招聘活动等措施，引导高等学校毕业生到中小企业就业，帮助中小企业引进创新人才。
机构身份与应办事项记录
-/
def check_161f631e2ab9_34 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "拓宽渠道，采取补贴、培训、推送就业政策和岗位信息、举办校企招聘活动等措施，引导高等学校毕业生到中小企业就业，帮助中小企业引进创新人才", .duty⟩
theorem rule_161f631e2ab9_34 (e : Evidence) :
    review check_161f631e2ab9_34 e = finding check_161f631e2ab9_34.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_34.office check_161f631e2ab9_34.remit = .yes :=
  seen_iff check_161f631e2ab9_34 e
example : tests check_161f631e2ab9_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当定期开展大型企业和中小企业之间的项目、技术、供需等交流活动，促进中小企业的产品和服务进入大型企业的产业链或者采购系统，构建大型企业与中小企业协同创新、共享资源、融通发展的产业生态。
机构身份与应办事项记录
-/
def check_161f631e2ab9_37 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "定期开展大型企业和中小企业之间的项目、技术、供需等交流活动，促进中小企业的产品和服务进入大型企业的产业链或者采购系统，构建大型企业与中小企业协同创新、共享资源、融通发展的产业生态", .duty⟩
theorem rule_161f631e2ab9_37 (e : Evidence) :
    review check_161f631e2ab9_37 e = finding check_161f631e2ab9_37.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_37.office check_161f631e2ab9_37.remit = .yes :=
  seen_iff check_161f631e2ab9_37 e
example : tests check_161f631e2ab9_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十九条（节选）　县级以上人民政府有关部门应当为中小企业开展自营进出口业务提供指导和服务。
机构身份与应办事项记录
-/
def check_161f631e2ab9_39 : Rule :=
  ⟨"县级以上人民政府有关部门", "为中小企业开展自营进出口业务提供指导和服务", .duty⟩
theorem rule_161f631e2ab9_39 (e : Evidence) :
    review check_161f631e2ab9_39 e = finding check_161f631e2ab9_39.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_39.office check_161f631e2ab9_39.remit = .yes :=
  seen_iff check_161f631e2ab9_39 e
example : tests check_161f631e2ab9_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当支持中小企业优化质量管理，指导和支持中小企业开展质量管理体系认证、环境管理体系认证、职业健康管理体系认证和产品认证。
机构身份与应办事项记录
-/
def check_161f631e2ab9_41 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持中小企业优化质量管理，指导和支持中小企业开展质量管理体系认证、环境管理体系认证、职业健康管理体系认证和产品认证", .duty⟩
theorem rule_161f631e2ab9_41 (e : Evidence) :
    review check_161f631e2ab9_41 e = finding check_161f631e2ab9_41.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_41.office check_161f631e2ab9_41.remit = .yes :=
  seen_iff check_161f631e2ab9_41 e
example : tests check_161f631e2ab9_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当坚持社会化的原则，推动中小企业公共服务体系建设，引导和协调各类社会服务机构在创业培训与辅导、知识产权保护、管理咨询、信息化应用、信用服务、市场营销、项目开发、投资融资、财会税务、产权交易、技术支持、人才引进、对外合作、展览展销、法律咨询等领域为中小企业提供服务。
机构身份与应办事项记录
-/
def check_161f631e2ab9_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "坚持社会化的原则，推动中小企业公共服务体系建设，引导和协调各类社会服务机构在创业培训与辅导、知识产权保护、管理咨询、信息化应用、信用服务、市场营销、项目开发、投资融资、财会税务、产权交易、技术支持、人才引进、对外合作、展览展销、法律咨询等领域为中小企业提供服务", .duty⟩
theorem rule_161f631e2ab9_42 (e : Evidence) :
    review check_161f631e2ab9_42 e = finding check_161f631e2ab9_42.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_42.office check_161f631e2ab9_42.remit = .yes :=
  seen_iff check_161f631e2ab9_42 e
example : tests check_161f631e2ab9_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十三条（节选）　县级以上人民政府应当根据实际需要建立和完善中小企业公共服务机构，为中小企业提供公益性服务。
机构身份与应办事项记录
-/
def check_161f631e2ab9_43 : Rule :=
  ⟨"县级以上人民政府", "根据实际需要建立和完善中小企业公共服务机构，为中小企业提供公益性服务", .duty⟩
theorem rule_161f631e2ab9_43 (e : Evidence) :
    review check_161f631e2ab9_43 e = finding check_161f631e2ab9_43.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_43.office check_161f631e2ab9_43.remit = .yes :=
  seen_iff check_161f631e2ab9_43 e
example : tests check_161f631e2ab9_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十四条（节选）　县级以上人民政府有关部门应当建立健全中小企业经营管理人员能力提升机制，培训中小企业经营管理、市场营销、专业技术等方面的人员。
机构身份与应办事项记录
-/
def check_161f631e2ab9_44 : Rule :=
  ⟨"县级以上人民政府有关部门", "建立健全中小企业经营管理人员能力提升机制，培训中小企业经营管理、市场营销、专业技术等方面的人员", .duty⟩
theorem rule_161f631e2ab9_44 (e : Evidence) :
    review check_161f631e2ab9_44 e = finding check_161f631e2ab9_44.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_44.office check_161f631e2ab9_44.remit = .yes :=
  seen_iff check_161f631e2ab9_44 e
example : tests check_161f631e2ab9_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十五条（节选）　县级以上人民政府有关部门应当指导和协助中小企业建立行业协会、商会等自律性组织，支持其维护中小企业的合法权益，为中小企业开拓市场、提高经营管理能力提供服务。
机构身份与应办事项记录
-/
def check_161f631e2ab9_45 : Rule :=
  ⟨"县级以上人民政府有关部门", "指导和协助中小企业建立行业协会、商会等自律性组织，支持其维护中小企业的合法权益，为中小企业开拓市场、提高经营管理能力提供服务", .duty⟩
theorem rule_161f631e2ab9_45 (e : Evidence) :
    review check_161f631e2ab9_45 e = finding check_161f631e2ab9_45.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_45.office check_161f631e2ab9_45.remit = .yes :=
  seen_iff check_161f631e2ab9_45 e
example : tests check_161f631e2ab9_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十条（节选）　县级以上人民政府及其有关部门应当依法依规公开涉企收费目录清单，并实行动态化调整、常态化公示、规范化管理。
机构身份与应办事项记录
-/
def check_161f631e2ab9_50 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "依法依规公开涉企收费目录清单，并实行动态化调整、常态化公示、规范化管理", .duty⟩
theorem rule_161f631e2ab9_50 (e : Evidence) :
    review check_161f631e2ab9_50 e = finding check_161f631e2ab9_50.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_50.office check_161f631e2ab9_50.remit = .yes :=
  seen_iff check_161f631e2ab9_50 e
example : tests check_161f631e2ab9_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十二条（节选）　县级以上人民政府及其有关部门应当建立投诉举报制度，公布投诉举报电话和电子信箱，畅通投诉举报渠道，依法受理中小企业的投诉、举报，及时调查处理，并进行书面答复。
机构身份与应办事项记录
-/
def check_161f631e2ab9_52 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立投诉举报制度，公布投诉举报电话和电子信箱，畅通投诉举报渠道，依法受理中小企业的投诉、举报，及时调查处理，并进行书面答复", .duty⟩
theorem rule_161f631e2ab9_52 (e : Evidence) :
    review check_161f631e2ab9_52 e = finding check_161f631e2ab9_52.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_52.office check_161f631e2ab9_52.remit = .yes :=
  seen_iff check_161f631e2ab9_52 e
example : tests check_161f631e2ab9_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十三条（节选）　县级以上人民政府应当建立专门渠道，听取中小企业对政府相关管理工作的意见和建议，并及时向有关部门反馈，督促改进。
机构身份与应办事项记录
-/
def check_161f631e2ab9_53 : Rule :=
  ⟨"县级以上人民政府", "建立专门渠道，听取中小企业对政府相关管理工作的意见和建议，并及时向有关部门反馈，督促改进", .duty⟩
theorem rule_161f631e2ab9_53 (e : Evidence) :
    review check_161f631e2ab9_53 e = finding check_161f631e2ab9_53.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_53.office check_161f631e2ab9_53.remit = .yes :=
  seen_iff check_161f631e2ab9_53 e
example : tests check_161f631e2ab9_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十五条（节选）　各级人民政府可以根据实际情况委托第三方机构开展中小企业发展环境评估。
机构身份与可选事项记录
-/
def check_161f631e2ab9_55 : Rule :=
  ⟨"各级人民政府", "根据实际情况委托第三方机构开展中小企业发展环境评估", .permission⟩
theorem rule_161f631e2ab9_55 (e : Evidence) :
    review check_161f631e2ab9_55 e = finding check_161f631e2ab9_55.role true ↔ e.sameCase = true ∧
    e.identity check_161f631e2ab9_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_161f631e2ab9_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_161f631e2ab9_55.office check_161f631e2ab9_55.remit = .yes :=
  seen_iff check_161f631e2ab9_55 e
example : tests check_161f631e2ab9_55 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十四条（节选）　县级以上人民政府可以通过财政后补助等措施，支持各类科技型企业孵化器、科技园、众创空间等孵化机构发展，引导孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发、管理咨询、融资和市场开发等服务。
机构身份与可选事项记录
-/
def check_949a73e321a1_14 : Rule :=
  ⟨"县级以上人民政府", "通过财政后补助等措施，支持各类科技型企业孵化器、科技园、众创空间等孵化机构发展，引导孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发、管理咨询、融资和市场开发等服务", .permission⟩
theorem rule_949a73e321a1_14 (e : Evidence) :
    review check_949a73e321a1_14 e = finding check_949a73e321a1_14.role true ↔ e.sameCase = true ∧
    e.identity check_949a73e321a1_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_949a73e321a1_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_949a73e321a1_14.office check_949a73e321a1_14.remit = .yes :=
  seen_iff check_949a73e321a1_14 e
example : tests check_949a73e321a1_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十三条（节选）　县级以上人民政府应当合理安排财政资金投入，支持开展科技成果转化相关工作。
机构身份与应办事项记录
-/
def check_949a73e321a1_23 : Rule :=
  ⟨"县级以上人民政府", "合理安排财政资金投入，支持开展科技成果转化相关工作", .duty⟩
theorem rule_949a73e321a1_23 (e : Evidence) :
    review check_949a73e321a1_23 e = finding check_949a73e321a1_23.role true ↔ e.sameCase = true ∧
    e.identity check_949a73e321a1_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_949a73e321a1_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_949a73e321a1_23.office check_949a73e321a1_23.remit = .yes :=
  seen_iff check_949a73e321a1_23 e
example : tests check_949a73e321a1_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十五条（节选）　县级以上人民政府应当落实国家规定的企业研发费用税收优惠政策，支持和引导企业增加研发投入，开展科技成果转化相关活动。
机构身份与应办事项记录
-/
def check_949a73e321a1_25 : Rule :=
  ⟨"县级以上人民政府", "落实国家规定的企业研发费用税收优惠政策，支持和引导企业增加研发投入，开展科技成果转化相关活动", .duty⟩
theorem rule_949a73e321a1_25 (e : Evidence) :
    review check_949a73e321a1_25 e = finding check_949a73e321a1_25.role true ↔ e.sameCase = true ∧
    e.identity check_949a73e321a1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_949a73e321a1_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_949a73e321a1_25.office check_949a73e321a1_25.remit = .yes :=
  seen_iff check_949a73e321a1_25 e
example : tests check_949a73e321a1_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十一条（节选）　科技成果完成单位应当按照规定或者与科技人员的约定，对完成、转化科技成果做出重要贡献的人员给予奖励和报酬。
机构身份与应办事项记录
-/
def check_949a73e321a1_31 : Rule :=
  ⟨"科技成果完成单位", "按照规定或者与科技人员的约定，对完成、转化科技成果做出重要贡献的人员给予奖励和报酬", .duty⟩
theorem rule_949a73e321a1_31 (e : Evidence) :
    review check_949a73e321a1_31 e = finding check_949a73e321a1_31.role true ↔ e.sameCase = true ∧
    e.identity check_949a73e321a1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_949a73e321a1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_949a73e321a1_31.office check_949a73e321a1_31.remit = .yes :=
  seen_iff check_949a73e321a1_31 e
example : tests check_949a73e321a1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第三条（节选）　县级以上人民政府应当将公路建设纳入国民经济和社会发展规划，采取有力措施扶持和促进公路建设。
机构身份与应办事项记录
-/
def check_abedd4760fa5_3 : Rule :=
  ⟨"县级以上人民政府", "将公路建设纳入国民经济和社会发展规划，采取有力措施扶持和促进公路建设", .duty⟩
theorem rule_abedd4760fa5_3 (e : Evidence) :
    review check_abedd4760fa5_3 e = finding check_abedd4760fa5_3.role true ↔ e.sameCase = true ∧
    e.identity check_abedd4760fa5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abedd4760fa5_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abedd4760fa5_3.office check_abedd4760fa5_3.remit = .yes :=
  seen_iff check_abedd4760fa5_3 e
example : tests check_abedd4760fa5_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十六条（节选）　县级以上人民政府应当重视和加强公路养护工作，将公路养护资金列入本级财政预算，坚持建设与养护并重、提高质量、注重效率原则，实行公路养护管理和养护作业分离制度。
机构身份与应办事项记录
-/
def check_abedd4760fa5_16 : Rule :=
  ⟨"县级以上人民政府", "重视和加强公路养护工作，将公路养护资金列入本级财政预算，坚持建设与养护并重、提高质量、注重效率原则，实行公路养护管理和养护作业分离制度", .duty⟩
theorem rule_abedd4760fa5_16 (e : Evidence) :
    review check_abedd4760fa5_16 e = finding check_abedd4760fa5_16.role true ↔ e.sameCase = true ∧
    e.identity check_abedd4760fa5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abedd4760fa5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abedd4760fa5_16.office check_abedd4760fa5_16.remit = .yes :=
  seen_iff check_abedd4760fa5_16 e
example : tests check_abedd4760fa5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十九条（节选）　县级以上人民政府交通运输主管部门应当依法做好公路保护工作。
机构身份与应办事项记录
-/
def check_abedd4760fa5_19 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "依法做好公路保护工作", .duty⟩
theorem rule_abedd4760fa5_19 (e : Evidence) :
    review check_abedd4760fa5_19 e = finding check_abedd4760fa5_19.role true ↔ e.sameCase = true ∧
    e.identity check_abedd4760fa5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abedd4760fa5_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abedd4760fa5_19.office check_abedd4760fa5_19.remit = .yes :=
  seen_iff check_abedd4760fa5_19 e
example : tests check_abedd4760fa5_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十三条（节选）　县级以上人民政府交通运输主管部门应当加强对煤炭、矿石、水泥等货物集散地以及货运站等场所的现场检查和远程监管，制止不符合国家和自治区有关载运标准的车辆出场（站）。
机构身份与应办事项记录
-/
def check_abedd4760fa5_23 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "加强对煤炭、矿石、水泥等货物集散地以及货运站等场所的现场检查和远程监管，制止不符合国家和自治区有关载运标准的车辆出场（站）", .duty⟩
theorem rule_abedd4760fa5_23 (e : Evidence) :
    review check_abedd4760fa5_23 e = finding check_abedd4760fa5_23.role true ↔ e.sameCase = true ∧
    e.identity check_abedd4760fa5_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abedd4760fa5_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abedd4760fa5_23.office check_abedd4760fa5_23.remit = .yes :=
  seen_iff check_abedd4760fa5_23 e
example : tests check_abedd4760fa5_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十九条（节选）　县级以上人民政府交通运输主管部门应当完善公路服务设施，加强管理，增强服务意识，提高服务质量。
机构身份与应办事项记录
-/
def check_abedd4760fa5_29 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "完善公路服务设施，加强管理，增强服务意识，提高服务质量", .duty⟩
theorem rule_abedd4760fa5_29 (e : Evidence) :
    review check_abedd4760fa5_29 e = finding check_abedd4760fa5_29.role true ↔ e.sameCase = true ∧
    e.identity check_abedd4760fa5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abedd4760fa5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abedd4760fa5_29.office check_abedd4760fa5_29.remit = .yes :=
  seen_iff check_abedd4760fa5_29 e
example : tests check_abedd4760fa5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第三条（节选）　各级人民政府应当加强对农业技术推广工作的领导，保障农业技术推广资金，加强农科教结合和科教兴农工作，制定并落实具体政策措施，保证和促进农业技术推广事业的发展，振兴农村经济。
机构身份与应办事项记录
-/
def check_66632dc0095a_3 : Rule :=
  ⟨"各级人民政府", "加强对农业技术推广工作的领导，保障农业技术推广资金，加强农科教结合和科教兴农工作，制定并落实具体政策措施，保证和促进农业技术推广事业的发展，振兴农村经济", .duty⟩
theorem rule_66632dc0095a_3 (e : Evidence) :
    review check_66632dc0095a_3 e = finding check_66632dc0095a_3.role true ↔ e.sameCase = true ∧
    e.identity check_66632dc0095a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66632dc0095a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66632dc0095a_3.office check_66632dc0095a_3.remit = .yes :=
  seen_iff check_66632dc0095a_3 e
example : tests check_66632dc0095a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第五条（节选）　农业技术推广机构应当依法履行公益性职责。
机构身份与应办事项记录
-/
def check_66632dc0095a_5 : Rule :=
  ⟨"农业技术推广机构", "依法履行公益性职责", .duty⟩
theorem rule_66632dc0095a_5 (e : Evidence) :
    review check_66632dc0095a_5 e = finding check_66632dc0095a_5.role true ↔ e.sameCase = true ∧
    e.identity check_66632dc0095a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66632dc0095a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66632dc0095a_5.office check_66632dc0095a_5.remit = .yes :=
  seen_iff check_66632dc0095a_5 e
example : tests check_66632dc0095a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第十三条（节选）　供销合作社、农用工业、农产品加工、流通等企业事业单位应当支持和参与农业技术推广工作，并为其提供必要的条件和资助。
机构身份与应办事项记录
-/
def check_66632dc0095a_13 : Rule :=
  ⟨"供销合作社、农用工业、农产品加工、流通等企业事业单位", "支持和参与农业技术推广工作，并为其提供必要的条件和资助", .duty⟩
theorem rule_66632dc0095a_13 (e : Evidence) :
    review check_66632dc0095a_13 e = finding check_66632dc0095a_13.role true ↔ e.sameCase = true ∧
    e.identity check_66632dc0095a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66632dc0095a_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66632dc0095a_13.office check_66632dc0095a_13.remit = .yes :=
  seen_iff check_66632dc0095a_13 e
example : tests check_66632dc0095a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第七条（节选）　农产品生产经营者应当遵守有关法律、法规，依照农产品质量安全标准从事生产经营活动。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_7 : Rule :=
  ⟨"农产品生产经营者", "遵守有关法律、法规，依照农产品质量安全标准从事生产经营活动", .duty⟩
theorem rule_45f2a7fda67e_7 (e : Evidence) :
    review check_45f2a7fda67e_7 e = finding check_45f2a7fda67e_7.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_7.office check_45f2a7fda67e_7.remit = .yes :=
  seen_iff check_45f2a7fda67e_7 e
example : tests check_45f2a7fda67e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第九条（节选）　县级以上人民政府农产品质量安全监管部门应当建立严格的农产品认证管理制度，对通过认证的产品及时向社会公布。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_9 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "建立严格的农产品认证管理制度，对通过认证的产品及时向社会公布", .duty⟩
theorem rule_45f2a7fda67e_9 (e : Evidence) :
    review check_45f2a7fda67e_9 e = finding check_45f2a7fda67e_9.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_9.office check_45f2a7fda67e_9.remit = .yes :=
  seen_iff check_45f2a7fda67e_9 e
example : tests check_45f2a7fda67e_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十一条（节选）　县级以上人民政府农产品质量安全监管部门应当会同同级生态环境、自然资源等部门根据本区域农产品品种特性和产地安全状况，进行农产品产地划分、规划和监督管理。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_11 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "会同同级生态环境、自然资源等部门根据本区域农产品品种特性和产地安全状况，进行农产品产地划分、规划和监督管理", .duty⟩
theorem rule_45f2a7fda67e_11 (e : Evidence) :
    review check_45f2a7fda67e_11 e = finding check_45f2a7fda67e_11.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_11.office check_45f2a7fda67e_11.remit = .yes :=
  seen_iff check_45f2a7fda67e_11 e
example : tests check_45f2a7fda67e_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十六条（节选）　县级以上人民政府农产品质量安全监管部门应当加强对农产品质量安全的监督管理，对生产、销售的农产品及其包装标识进行检查，对农产品质量安全状况进行追溯。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_26 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "加强对农产品质量安全的监督管理，对生产、销售的农产品及其包装标识进行检查，对农产品质量安全状况进行追溯", .duty⟩
theorem rule_45f2a7fda67e_26 (e : Evidence) :
    review check_45f2a7fda67e_26 e = finding check_45f2a7fda67e_26.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_26.office check_45f2a7fda67e_26.remit = .yes :=
  seen_iff check_45f2a7fda67e_26 e
example : tests check_45f2a7fda67e_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十七条（节选）　县级以上人民政府农产品质量安全监管部门应当加强农产品质量安全监管信息网络建设，按照有关规定及时发布农产品质量安全日常监督检查等信息。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_27 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "加强农产品质量安全监管信息网络建设，按照有关规定及时发布农产品质量安全日常监督检查等信息", .duty⟩
theorem rule_45f2a7fda67e_27 (e : Evidence) :
    review check_45f2a7fda67e_27 e = finding check_45f2a7fda67e_27.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_27.office check_45f2a7fda67e_27.remit = .yes :=
  seen_iff check_45f2a7fda67e_27 e
example : tests check_45f2a7fda67e_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十条（节选）　县级以上人民政府农产品质量安全监管等部门应当加强农产品质量安全追溯和信用体系建设。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_30 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管等部门", "加强农产品质量安全追溯和信用体系建设", .duty⟩
theorem rule_45f2a7fda67e_30 (e : Evidence) :
    review check_45f2a7fda67e_30 e = finding check_45f2a7fda67e_30.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_30.office check_45f2a7fda67e_30.remit = .yes :=
  seen_iff check_45f2a7fda67e_30 e
example : tests check_45f2a7fda67e_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十一条（节选）　县级以上人民政府农产品质量安全监管部门应当建立和完善农产品质量安全的投诉、举报受理制度，公布举报方式，及时查处违法行为。
机构身份与应办事项记录
-/
def check_45f2a7fda67e_31 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "建立和完善农产品质量安全的投诉、举报受理制度，公布举报方式，及时查处违法行为", .duty⟩
theorem rule_45f2a7fda67e_31 (e : Evidence) :
    review check_45f2a7fda67e_31 e = finding check_45f2a7fda67e_31.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_31.office check_45f2a7fda67e_31.remit = .yes :=
  seen_iff check_45f2a7fda67e_31 e
example : tests check_45f2a7fda67e_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三条（节选）　县级以上人民政府应当对承包经营的土地加强用途管理，建立健全监管机制，确保农地农用。
机构身份与应办事项记录
-/
def check_1a0bd231b1a7_3 : Rule :=
  ⟨"县级以上人民政府", "对承包经营的土地加强用途管理，建立健全监管机制，确保农地农用", .duty⟩
theorem rule_1a0bd231b1a7_3 (e : Evidence) :
    review check_1a0bd231b1a7_3 e = finding check_1a0bd231b1a7_3.role true ↔ e.sameCase = true ∧
    e.identity check_1a0bd231b1a7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a0bd231b1a7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a0bd231b1a7_3.office check_1a0bd231b1a7_3.remit = .yes :=
  seen_iff check_1a0bd231b1a7_3 e
example : tests check_1a0bd231b1a7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第四条（节选）　乡（镇）人民政府负责本行政区域内农村土地承包经营及承包经营合同管理，并安排专人承担具体工作。
机构身份与职责记录
-/
def check_1a0bd231b1a7_4 : Rule :=
  ⟨"乡（镇）人民政府", "本行政区域内农村土地承包经营及承包经营合同管理，并安排专人承担具体工作", .responsible⟩
theorem rule_1a0bd231b1a7_4 (e : Evidence) :
    review check_1a0bd231b1a7_4 e = finding check_1a0bd231b1a7_4.role true ↔ e.sameCase = true ∧
    e.identity check_1a0bd231b1a7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a0bd231b1a7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a0bd231b1a7_4.office check_1a0bd231b1a7_4.remit = .yes :=
  seen_iff check_1a0bd231b1a7_4 e
example : tests check_1a0bd231b1a7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十四条（节选）　乡（镇）人民政府应当加强对土地经营权流转的监督，建立农村土地经营权流转台账，及时准确记载流转情况，对农村土地经营权流转合同以及有关文件、文本、资料等进行归档并妥善保管。
机构身份与应办事项记录
-/
def check_1a0bd231b1a7_24 : Rule :=
  ⟨"乡（镇）人民政府", "加强对土地经营权流转的监督，建立农村土地经营权流转台账，及时准确记载流转情况，对农村土地经营权流转合同以及有关文件、文本、资料等进行归档并妥善保管", .duty⟩
theorem rule_1a0bd231b1a7_24 (e : Evidence) :
    review check_1a0bd231b1a7_24 e = finding check_1a0bd231b1a7_24.role true ↔ e.sameCase = true ∧
    e.identity check_1a0bd231b1a7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a0bd231b1a7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a0bd231b1a7_24.office check_1a0bd231b1a7_24.remit = .yes :=
  seen_iff check_1a0bd231b1a7_24 e
example : tests check_1a0bd231b1a7_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十五条（节选）　县级以上人民政府应当按照国家有关规定，建立工商企业等社会资本通过流转取得土地经营权的资格审查、项目审核和风险防范制度。
机构身份与应办事项记录
-/
def check_1a0bd231b1a7_25 : Rule :=
  ⟨"县级以上人民政府", "按照国家有关规定，建立工商企业等社会资本通过流转取得土地经营权的资格审查、项目审核和风险防范制度", .duty⟩
theorem rule_1a0bd231b1a7_25 (e : Evidence) :
    review check_1a0bd231b1a7_25 e = finding check_1a0bd231b1a7_25.role true ↔ e.sameCase = true ∧
    e.identity check_1a0bd231b1a7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a0bd231b1a7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a0bd231b1a7_25.office check_1a0bd231b1a7_25.remit = .yes :=
  seen_iff check_1a0bd231b1a7_25 e
example : tests check_1a0bd231b1a7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第六条（节选）　县级以上人民政府应当建立综合协调机制，统筹指导、协调、推动农民专业合作社规模经营，促进农业产业化发展。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_6 : Rule :=
  ⟨"县级以上人民政府", "建立综合协调机制，统筹指导、协调、推动农民专业合作社规模经营，促进农业产业化发展", .duty⟩
theorem rule_1bb28c7ffae0_6 (e : Evidence) :
    review check_1bb28c7ffae0_6 e = finding check_1bb28c7ffae0_6.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_6.office check_1bb28c7ffae0_6.remit = .yes :=
  seen_iff check_1bb28c7ffae0_6 e
example : tests check_1bb28c7ffae0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第七条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农民专业合作社指导、扶持、服务工作，组织开展业务指导、宣传培训、示范培育、法律政策咨询、项目扶持、信息服务等活动。
机构身份与职责记录
-/
def check_1bb28c7ffae0_7 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "本行政区域内农民专业合作社指导、扶持、服务工作，组织开展业务指导、宣传培训、示范培育、法律政策咨询、项目扶持、信息服务等活动", .responsible⟩
theorem rule_1bb28c7ffae0_7 (e : Evidence) :
    review check_1bb28c7ffae0_7 e = finding check_1bb28c7ffae0_7.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_7.office check_1bb28c7ffae0_7.remit = .yes :=
  seen_iff check_1bb28c7ffae0_7 e
example : tests check_1bb28c7ffae0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第八条（节选）　农民专业合作社应当经所在地的县（市、区）市场监督管理主管部门登记，取得营业执照，登记类型为农民专业合作社。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_8 : Rule :=
  ⟨"农民专业合作社", "经所在地的县（市、区）市场监督管理主管部门登记，取得营业执照，登记类型为农民专业合作社", .duty⟩
theorem rule_1bb28c7ffae0_8 (e : Evidence) :
    review check_1bb28c7ffae0_8 e = finding check_1bb28c7ffae0_8.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_8.office check_1bb28c7ffae0_8.remit = .yes :=
  seen_iff check_1bb28c7ffae0_8 e
example : tests check_1bb28c7ffae0_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第九条（节选）　农民专业合作社应当依法制定章程，章程对合作社和成员、理事、监事、管理人员等具有约束力。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_9 : Rule :=
  ⟨"农民专业合作社", "依法制定章程，章程对合作社和成员、理事、监事、管理人员等具有约束力", .duty⟩
theorem rule_1bb28c7ffae0_9 (e : Evidence) :
    review check_1bb28c7ffae0_9 e = finding check_1bb28c7ffae0_9.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_9.office check_1bb28c7ffae0_9.remit = .yes :=
  seen_iff check_1bb28c7ffae0_9 e
example : tests check_1bb28c7ffae0_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十五条（节选）　农民专业合作社应当依法严格财务管理，配备财务会计，设置会计账簿。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_15 : Rule :=
  ⟨"农民专业合作社", "依法严格财务管理，配备财务会计，设置会计账簿", .duty⟩
theorem rule_1bb28c7ffae0_15 (e : Evidence) :
    review check_1bb28c7ffae0_15 e = finding check_1bb28c7ffae0_15.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_15.office check_1bb28c7ffae0_15.remit = .yes :=
  seen_iff check_1bb28c7ffae0_15 e
example : tests check_1bb28c7ffae0_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十六条（节选）　农民专业合作社应当按照财务会计制度进行会计核算，按时进行财务年度决算。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_16 : Rule :=
  ⟨"农民专业合作社", "按照财务会计制度进行会计核算，按时进行财务年度决算", .duty⟩
theorem rule_1bb28c7ffae0_16 (e : Evidence) :
    review check_1bb28c7ffae0_16 e = finding check_1bb28c7ffae0_16.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_16.office check_1bb28c7ffae0_16.remit = .yes :=
  seen_iff check_1bb28c7ffae0_16 e
example : tests check_1bb28c7ffae0_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十七条（节选）　农民专业合作社应当建立社务公开制度，每年定期向成员公布生产经营、财务状况及其他重大事项，及时公开国家财政直接补助、他人捐赠以及合法取得的其他资产到账和使用情况，接受成员监督。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_17 : Rule :=
  ⟨"农民专业合作社", "建立社务公开制度，每年定期向成员公布生产经营、财务状况及其他重大事项，及时公开国家财政直接补助、他人捐赠以及合法取得的其他资产到账和使用情况，接受成员监督", .duty⟩
theorem rule_1bb28c7ffae0_17 (e : Evidence) :
    review check_1bb28c7ffae0_17 e = finding check_1bb28c7ffae0_17.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_17.office check_1bb28c7ffae0_17.remit = .yes :=
  seen_iff check_1bb28c7ffae0_17 e
example : tests check_1bb28c7ffae0_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十二条（节选）　县级以上人民政府财政部门应当安排资金,支持农民专业合作社开展成员培训、农业生产基础设施建设、农产品质量认证、优势产品品牌培育、市场营销、技术推广等服务活动。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_22 : Rule :=
  ⟨"县级以上人民政府财政部门", "安排资金,支持农民专业合作社开展成员培训、农业生产基础设施建设、农产品质量认证、优势产品品牌培育、市场营销、技术推广等服务活动", .duty⟩
theorem rule_1bb28c7ffae0_22 (e : Evidence) :
    review check_1bb28c7ffae0_22 e = finding check_1bb28c7ffae0_22.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_22.office check_1bb28c7ffae0_22.remit = .yes :=
  seen_iff check_1bb28c7ffae0_22 e
example : tests check_1bb28c7ffae0_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十四条（节选）　县级以上人民政府农业农村等主管部门应当将农民专业合作社人才队伍建设纳入农村实用人才建设规划,定期对农民专业合作社负责人及其骨干成员开展产业政策、法律知识、生产技术、经营管理等知识培训。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_24 : Rule :=
  ⟨"县级以上人民政府农业农村等主管部门", "将农民专业合作社人才队伍建设纳入农村实用人才建设规划,定期对农民专业合作社负责人及其骨干成员开展产业政策、法律知识、生产技术、经营管理等知识培训", .duty⟩
theorem rule_1bb28c7ffae0_24 (e : Evidence) :
    review check_1bb28c7ffae0_24 e = finding check_1bb28c7ffae0_24.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_24.office check_1bb28c7ffae0_24.remit = .yes :=
  seen_iff check_1bb28c7ffae0_24 e
example : tests check_1bb28c7ffae0_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十五条（节选）　政策性金融机构应当按照国家有关政策，为农民专业合作社、联合社提供多渠道的资金支持。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_25 : Rule :=
  ⟨"政策性金融机构", "按照国家有关政策，为农民专业合作社、联合社提供多渠道的资金支持", .duty⟩
theorem rule_1bb28c7ffae0_25 (e : Evidence) :
    review check_1bb28c7ffae0_25 e = finding check_1bb28c7ffae0_25.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_25.office check_1bb28c7ffae0_25.remit = .yes :=
  seen_iff check_1bb28c7ffae0_25 e
example : tests check_1bb28c7ffae0_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十七条（节选）　县级以上人民政府农业农村主管部门及其相关部门应当建立农民专业合作社信用评价体系，并将示范社创建纳入评价体系。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_27 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门及其相关部门", "建立农民专业合作社信用评价体系，并将示范社创建纳入评价体系", .duty⟩
theorem rule_1bb28c7ffae0_27 (e : Evidence) :
    review check_1bb28c7ffae0_27 e = finding check_1bb28c7ffae0_27.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_27.office check_1bb28c7ffae0_27.remit = .yes :=
  seen_iff check_1bb28c7ffae0_27 e
example : tests check_1bb28c7ffae0_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十一条（节选）　农民专业合作社可以作为农业和农村经济建设项目的实施单位，独立申报、承担各类农业和农村经济建设项目。
机构身份与可选事项记录
-/
def check_1bb28c7ffae0_31 : Rule :=
  ⟨"农民专业合作社", "作为农业和农村经济建设项目的实施单位，独立申报、承担各类农业和农村经济建设项目", .permission⟩
theorem rule_1bb28c7ffae0_31 (e : Evidence) :
    review check_1bb28c7ffae0_31 e = finding check_1bb28c7ffae0_31.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_31.office check_1bb28c7ffae0_31.remit = .yes :=
  seen_iff check_1bb28c7ffae0_31 e
example : tests check_1bb28c7ffae0_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十二条（节选）　政府有关部门和有关组织应当给予指导、扶持和帮助。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_32 : Rule :=
  ⟨"政府有关部门和有关组织", "给予指导、扶持和帮助", .duty⟩
theorem rule_1bb28c7ffae0_32 (e : Evidence) :
    review check_1bb28c7ffae0_32 e = finding check_1bb28c7ffae0_32.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_32.office check_1bb28c7ffae0_32.remit = .yes :=
  seen_iff check_1bb28c7ffae0_32 e
example : tests check_1bb28c7ffae0_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十三条（节选）　县级以上人民政府农业农村主管部门以及其他有关部门应当加强农民专业合作社信息服务网络和市场营销平台建设，提供公共政策咨询、农产品价格、市场供求、科技服务等信息。
机构身份与应办事项记录
-/
def check_1bb28c7ffae0_33 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门以及其他有关部门", "加强农民专业合作社信息服务网络和市场营销平台建设，提供公共政策咨询、农产品价格、市场供求、科技服务等信息", .duty⟩
theorem rule_1bb28c7ffae0_33 (e : Evidence) :
    review check_1bb28c7ffae0_33 e = finding check_1bb28c7ffae0_33.role true ↔ e.sameCase = true ∧
    e.identity check_1bb28c7ffae0_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb28c7ffae0_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb28c7ffae0_33.office check_1bb28c7ffae0_33.remit = .yes :=
  seen_iff check_1bb28c7ffae0_33 e
example : tests check_1bb28c7ffae0_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四条（节选）　人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
机构身份与应办事项记录
-/
def check_6b08f83b555a_4 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", .duty⟩
theorem rule_6b08f83b555a_4 (e : Evidence) :
    review check_6b08f83b555a_4 e = finding check_6b08f83b555a_4.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_4.office check_6b08f83b555a_4.remit = .yes :=
  seen_iff check_6b08f83b555a_4 e
example : tests check_6b08f83b555a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五条（节选）　常务委员会应当发挥代表作用，运用代表家站、基层联系点，开展代表小组活动、组织代表视察调研等方式，扩大人民代表大会代表对监督工作的参与。
机构身份与应办事项记录
-/
def check_6b08f83b555a_5 : Rule :=
  ⟨"常务委员会", "发挥代表作用，运用代表家站、基层联系点，开展代表小组活动、组织代表视察调研等方式，扩大人民代表大会代表对监督工作的参与", .duty⟩
theorem rule_6b08f83b555a_5 (e : Evidence) :
    review check_6b08f83b555a_5 e = finding check_6b08f83b555a_5.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_5.office check_6b08f83b555a_5.remit = .yes :=
  seen_iff check_6b08f83b555a_5 e
example : tests check_6b08f83b555a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
