import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十三条（节选）　县级以上人民政府应当统筹规范心理咨询行业，促进心理咨询行业健康发展。
机构身份与应办事项记录
-/
def check_84890e31113d_13 : Rule :=
  ⟨"县级以上人民政府", "统筹规范心理咨询行业，促进心理咨询行业健康发展", .duty⟩
theorem rule_84890e31113d_13 (e : Evidence) :
    review check_84890e31113d_13 e = finding check_84890e31113d_13.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_13.office check_84890e31113d_13.remit = .yes :=
  seen_iff check_84890e31113d_13 e
example : tests check_84890e31113d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十三条（节选）　县级以上人民政府可以通过购买服务等方式，加大对社会力量举办的精神障碍社区康复机构扶持力度。
机构身份与可选事项记录
-/
def check_84890e31113d_23 : Rule :=
  ⟨"县级以上人民政府", "通过购买服务等方式，加大对社会力量举办的精神障碍社区康复机构扶持力度", .permission⟩
theorem rule_84890e31113d_23 (e : Evidence) :
    review check_84890e31113d_23 e = finding check_84890e31113d_23.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_23.office check_84890e31113d_23.remit = .yes :=
  seen_iff check_84890e31113d_23 e
example : tests check_84890e31113d_23 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十五条（节选）　政府举办的精神卫生社会福利机构和残疾人康复机构应当开展精神障碍社区康复服务。
机构身份与应办事项记录
-/
def check_84890e31113d_25 : Rule :=
  ⟨"政府举办的精神卫生社会福利机构和残疾人康复机构", "开展精神障碍社区康复服务", .duty⟩
theorem rule_84890e31113d_25 (e : Evidence) :
    review check_84890e31113d_25 e = finding check_84890e31113d_25.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_25.office check_84890e31113d_25.remit = .yes :=
  seen_iff check_84890e31113d_25 e
example : tests check_84890e31113d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十八条（节选）　县级人民政府有关部门应当按照国家和自治区有关规定，定期开展严重精神障碍患者筛查工作。
机构身份与应办事项记录
-/
def check_84890e31113d_28 : Rule :=
  ⟨"县级人民政府有关部门", "按照国家和自治区有关规定，定期开展严重精神障碍患者筛查工作", .duty⟩
theorem rule_84890e31113d_28 (e : Evidence) :
    review check_84890e31113d_28 e = finding check_84890e31113d_28.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_28.office check_84890e31113d_28.remit = .yes :=
  seen_iff check_84890e31113d_28 e
example : tests check_84890e31113d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第四条（节选）　红树林资源所在地乡镇人民政府、街道办事处应当协同做好辖区内红树林资源的保护和管理工作，预防、制止和协助调查破坏红树林资源的行为。
机构身份与应办事项记录
-/
def check_22f85990662f_4 : Rule :=
  ⟨"红树林资源所在地乡镇人民政府、街道办事处", "协同做好辖区内红树林资源的保护和管理工作，预防、制止和协助调查破坏红树林资源的行为", .duty⟩
theorem rule_22f85990662f_4 (e : Evidence) :
    review check_22f85990662f_4 e = finding check_22f85990662f_4.role true ↔ e.sameCase = true ∧
    e.identity check_22f85990662f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22f85990662f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22f85990662f_4.office check_22f85990662f_4.remit = .yes :=
  seen_iff check_22f85990662f_4 e
example : tests check_22f85990662f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第九条（节选）　各级人民政府以及林业、广播电视等有关主管部门应当加强红树林资源保护的宣传教育工作，普及红树林资源保护知识，增强社会公众对红树林资源的保护意识。
机构身份与应办事项记录
-/
def check_22f85990662f_9 : Rule :=
  ⟨"各级人民政府以及林业、广播电视等有关主管部门", "加强红树林资源保护的宣传教育工作，普及红树林资源保护知识，增强社会公众对红树林资源的保护意识", .duty⟩
theorem rule_22f85990662f_9 (e : Evidence) :
    review check_22f85990662f_9 e = finding check_22f85990662f_9.role true ↔ e.sameCase = true ∧
    e.identity check_22f85990662f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22f85990662f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22f85990662f_9.office check_22f85990662f_9.remit = .yes :=
  seen_iff check_22f85990662f_9 e
example : tests check_22f85990662f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十一条（节选）　红树林资源所在地设区的市、县级人民政府林业主管部门应当根据上一级人民政府批准的红树林资源保护规划，会同有关主管部门编制本行政区域红树林资源保护规划，报本级人民政府批准后组织实施，并报上一级人民政府林业主管部门和有关主管部门备案。
机构身份与应办事项记录
-/
def check_22f85990662f_11 : Rule :=
  ⟨"红树林资源所在地设区的市、县级人民政府林业主管部门", "根据上一级人民政府批准的红树林资源保护规划，会同有关主管部门编制本行政区域红树林资源保护规划，报本级人民政府批准后组织实施，并报上一级人民政府林业主管部门和有关主管部门备案", .duty⟩
theorem rule_22f85990662f_11 (e : Evidence) :
    review check_22f85990662f_11 e = finding check_22f85990662f_11.role true ↔ e.sameCase = true ∧
    e.identity check_22f85990662f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22f85990662f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22f85990662f_11.office check_22f85990662f_11.remit = .yes :=
  seen_iff check_22f85990662f_11 e
example : tests check_22f85990662f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第七条（节选）　工会、共青团、妇联等群团组织和革命老区建设促进会等社会组织应当发挥各自优势，组织开展红色资源保护传承相关工作。
机构身份与应办事项记录
-/
def check_0e52eec342f2_7 : Rule :=
  ⟨"工会、共青团、妇联等群团组织和革命老区建设促进会等社会组织", "发挥各自优势，组织开展红色资源保护传承相关工作", .duty⟩
theorem rule_0e52eec342f2_7 (e : Evidence) :
    review check_0e52eec342f2_7 e = finding check_0e52eec342f2_7.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_7.office check_0e52eec342f2_7.remit = .yes :=
  seen_iff check_0e52eec342f2_7 e
example : tests check_0e52eec342f2_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十四条（节选）　收藏、研究单位应当尊重捐赠人或者出借人的意愿，对捐赠或者出借的物品妥善收藏、保管和展示。
机构身份与应办事项记录
-/
def check_0e52eec342f2_24 : Rule :=
  ⟨"收藏、研究单位", "尊重捐赠人或者出借人的意愿，对捐赠或者出借的物品妥善收藏、保管和展示", .duty⟩
theorem rule_0e52eec342f2_24 (e : Evidence) :
    review check_0e52eec342f2_24 e = finding check_0e52eec342f2_24.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_24.office check_0e52eec342f2_24.remit = .yes :=
  seen_iff check_0e52eec342f2_24 e
example : tests check_0e52eec342f2_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十七条（节选）　红色资源管理部门应当加强对修缮、修复、复制、拓印、保养的指导。
机构身份与应办事项记录
-/
def check_0e52eec342f2_27 : Rule :=
  ⟨"红色资源管理部门", "加强对修缮、修复、复制、拓印、保养的指导", .duty⟩
theorem rule_0e52eec342f2_27 (e : Evidence) :
    review check_0e52eec342f2_27 e = finding check_0e52eec342f2_27.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_27.office check_0e52eec342f2_27.remit = .yes :=
  seen_iff check_0e52eec342f2_27 e
example : tests check_0e52eec342f2_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十条（节选）　各级人民政府应当挖掘和利用本地红色资源优势，将传承弘扬红色文化纳入公共文化服务体系，开展党史、新中国史、改革开放史和社会主义发展史宣传教育，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。
机构身份与应办事项记录
-/
def check_0e52eec342f2_30 : Rule :=
  ⟨"各级人民政府", "挖掘和利用本地红色资源优势，将传承弘扬红色文化纳入公共文化服务体系，开展党史、新中国史、改革开放史和社会主义发展史宣传教育，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用", .duty⟩
theorem rule_0e52eec342f2_30 (e : Evidence) :
    review check_0e52eec342f2_30 e = finding check_0e52eec342f2_30.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_30.office check_0e52eec342f2_30.remit = .yes :=
  seen_iff check_0e52eec342f2_30 e
example : tests check_0e52eec342f2_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十一条（节选）　有关部门和单位应当强化研究规划，统筹研究力量，加强相关资料整理利用，开展理论研究，挖掘红色资源的历史渊源、思想内涵和时代价值，为传承弘扬红色文化提供理论支撑。
机构身份与应办事项记录
-/
def check_0e52eec342f2_31 : Rule :=
  ⟨"有关部门和单位", "强化研究规划，统筹研究力量，加强相关资料整理利用，开展理论研究，挖掘红色资源的历史渊源、思想内涵和时代价值，为传承弘扬红色文化提供理论支撑", .duty⟩
theorem rule_0e52eec342f2_31 (e : Evidence) :
    review check_0e52eec342f2_31 e = finding check_0e52eec342f2_31.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_31.office check_0e52eec342f2_31.remit = .yes :=
  seen_iff check_0e52eec342f2_31 e
example : tests check_0e52eec342f2_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十七条（节选）　县级以上红色资源保护传承工作联席会议应当统筹协调建立红色资源数据库，运用数字化、网络化、智能化技术，为公众提供线上红色资源信息共享服务。
机构身份与应办事项记录
-/
def check_0e52eec342f2_37 : Rule :=
  ⟨"县级以上红色资源保护传承工作联席会议", "统筹协调建立红色资源数据库，运用数字化、网络化、智能化技术，为公众提供线上红色资源信息共享服务", .duty⟩
theorem rule_0e52eec342f2_37 (e : Evidence) :
    review check_0e52eec342f2_37 e = finding check_0e52eec342f2_37.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_37.office check_0e52eec342f2_37.remit = .yes :=
  seen_iff check_0e52eec342f2_37 e
example : tests check_0e52eec342f2_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十八条（节选）　县级以上教育主管部门应当指导各级各类学校根据当地实际情况，将红色资源传承纳入思想政治教育体系，通过现场教学、主题教育、社会实践等方式，开展革命传统教育、爱国主义教育、青少年思想道德教育。
机构身份与应办事项记录
-/
def check_0e52eec342f2_38 : Rule :=
  ⟨"县级以上教育主管部门", "指导各级各类学校根据当地实际情况，将红色资源传承纳入思想政治教育体系，通过现场教学、主题教育、社会实践等方式，开展革命传统教育、爱国主义教育、青少年思想道德教育", .duty⟩
theorem rule_0e52eec342f2_38 (e : Evidence) :
    review check_0e52eec342f2_38 e = finding check_0e52eec342f2_38.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_38.office check_0e52eec342f2_38.remit = .yes :=
  seen_iff check_0e52eec342f2_38 e
example : tests check_0e52eec342f2_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十九条（节选）　各级各类干部教育培训机构应当结合本地实际，将红色资源传承纳入教学内容，依托红色资源开发培训课程，组织开展主题教育。
机构身份与应办事项记录
-/
def check_0e52eec342f2_39 : Rule :=
  ⟨"各级各类干部教育培训机构", "结合本地实际，将红色资源传承纳入教学内容，依托红色资源开发培训课程，组织开展主题教育", .duty⟩
theorem rule_0e52eec342f2_39 (e : Evidence) :
    review check_0e52eec342f2_39 e = finding check_0e52eec342f2_39.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_39.office check_0e52eec342f2_39.remit = .yes :=
  seen_iff check_0e52eec342f2_39 e
example : tests check_0e52eec342f2_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十条（节选）　县级以上人民政府应当因地制宜利用红色资源发展红色旅游，支持红色资源工程项目建设，完善道路交通、信息通讯等基础设施和公共服务设施，打造具有地方特色的红色旅游品牌。
机构身份与应办事项记录
-/
def check_0e52eec342f2_40 : Rule :=
  ⟨"县级以上人民政府", "因地制宜利用红色资源发展红色旅游，支持红色资源工程项目建设，完善道路交通、信息通讯等基础设施和公共服务设施，打造具有地方特色的红色旅游品牌", .duty⟩
theorem rule_0e52eec342f2_40 (e : Evidence) :
    review check_0e52eec342f2_40 e = finding check_0e52eec342f2_40.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_40.office check_0e52eec342f2_40.remit = .yes :=
  seen_iff check_0e52eec342f2_40 e
example : tests check_0e52eec342f2_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十二条（节选）　红色资源管理部门应当对红色资源传承弘扬志愿服务给予指导和支持。
机构身份与应办事项记录
-/
def check_0e52eec342f2_42 : Rule :=
  ⟨"红色资源管理部门", "对红色资源传承弘扬志愿服务给予指导和支持", .duty⟩
theorem rule_0e52eec342f2_42 (e : Evidence) :
    review check_0e52eec342f2_42 e = finding check_0e52eec342f2_42.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_42.office check_0e52eec342f2_42.remit = .yes :=
  seen_iff check_0e52eec342f2_42 e
example : tests check_0e52eec342f2_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十三条（节选）　县级以上人民政府应当加强省际、市际、县际交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动红色资源保护传承协同发展。
机构身份与应办事项记录
-/
def check_0e52eec342f2_43 : Rule :=
  ⟨"县级以上人民政府", "加强省际、市际、县际交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动红色资源保护传承协同发展", .duty⟩
theorem rule_0e52eec342f2_43 (e : Evidence) :
    review check_0e52eec342f2_43 e = finding check_0e52eec342f2_43.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_43.office check_0e52eec342f2_43.remit = .yes :=
  seen_iff check_0e52eec342f2_43 e
example : tests check_0e52eec342f2_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十四条（节选）　县级以上人民政府应当推进红色资源的整体规划、连片保护、统筹展示、示范引领，对左右江片区、长征片区等革命文物保护利用片区和左右江、桂北、桂东南等纪念设施展示群、展示带的红色资源进行整合和推广，开展修缮保护、价值挖掘、传承弘扬等领域深层次合作协作。
机构身份与应办事项记录
-/
def check_0e52eec342f2_44 : Rule :=
  ⟨"县级以上人民政府", "推进红色资源的整体规划、连片保护、统筹展示、示范引领，对左右江片区、长征片区等革命文物保护利用片区和左右江、桂北、桂东南等纪念设施展示群、展示带的红色资源进行整合和推广，开展修缮保护、价值挖掘、传承弘扬等领域深层次合作协作", .duty⟩
theorem rule_0e52eec342f2_44 (e : Evidence) :
    review check_0e52eec342f2_44 e = finding check_0e52eec342f2_44.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_44.office check_0e52eec342f2_44.remit = .yes :=
  seen_iff check_0e52eec342f2_44 e
example : tests check_0e52eec342f2_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十八条（节选）　县级以上文化和旅游主管部门应当加强红色旅游的跨区域合作推广，发挥区域优势，建设红色旅游联盟，提升红色旅游内涵品质。
机构身份与应办事项记录
-/
def check_0e52eec342f2_48 : Rule :=
  ⟨"县级以上文化和旅游主管部门", "加强红色旅游的跨区域合作推广，发挥区域优势，建设红色旅游联盟，提升红色旅游内涵品质", .duty⟩
theorem rule_0e52eec342f2_48 (e : Evidence) :
    review check_0e52eec342f2_48 e = finding check_0e52eec342f2_48.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_48.office check_0e52eec342f2_48.remit = .yes :=
  seen_iff check_0e52eec342f2_48 e
example : tests check_0e52eec342f2_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十九条（节选）　县级以上人民政府应当将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划，所需经费列入本级预算，建立与经济社会发展相适应的经费保障机制。
机构身份与应办事项记录
-/
def check_0e52eec342f2_49 : Rule :=
  ⟨"县级以上人民政府", "将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划，所需经费列入本级预算，建立与经济社会发展相适应的经费保障机制", .duty⟩
theorem rule_0e52eec342f2_49 (e : Evidence) :
    review check_0e52eec342f2_49 e = finding check_0e52eec342f2_49.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_49.office check_0e52eec342f2_49.remit = .yes :=
  seen_iff check_0e52eec342f2_49 e
example : tests check_0e52eec342f2_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十二条（节选）　县级以上人民政府应当建立红色资源保护和传承监督检查机制，依法对有关部门履行职责情况开展监督检查。
机构身份与应办事项记录
-/
def check_0e52eec342f2_52 : Rule :=
  ⟨"县级以上人民政府", "建立红色资源保护和传承监督检查机制，依法对有关部门履行职责情况开展监督检查", .duty⟩
theorem rule_0e52eec342f2_52 (e : Evidence) :
    review check_0e52eec342f2_52 e = finding check_0e52eec342f2_52.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_52.office check_0e52eec342f2_52.remit = .yes :=
  seen_iff check_0e52eec342f2_52 e
example : tests check_0e52eec342f2_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十三条（节选）　县级以上人民政府应当将红色资源保护传承工作作为精神文明创建活动内容，纳入精神文明创建考核评价体系。
机构身份与应办事项记录
-/
def check_0e52eec342f2_53 : Rule :=
  ⟨"县级以上人民政府", "将红色资源保护传承工作作为精神文明创建活动内容，纳入精神文明创建考核评价体系", .duty⟩
theorem rule_0e52eec342f2_53 (e : Evidence) :
    review check_0e52eec342f2_53 e = finding check_0e52eec342f2_53.role true ↔ e.sameCase = true ∧
    e.identity check_0e52eec342f2_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e52eec342f2_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e52eec342f2_53.office check_0e52eec342f2_53.remit = .yes :=
  seen_iff check_0e52eec342f2_53 e
example : tests check_0e52eec342f2_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十五条（节选）　上级人民政府统计机构有权纠正下级人民政府统计机构处理不当的统计违法案件。
机构身份与权利行使记录
-/
def check_a95482820f0a_15 : Rule :=
  ⟨"上级人民政府统计机构", "纠正下级人民政府统计机构处理不当的统计违法案件", .entitlement⟩
theorem rule_a95482820f0a_15 (e : Evidence) :
    review check_a95482820f0a_15 e = finding check_a95482820f0a_15.role true ↔ e.sameCase = true ∧
    e.identity check_a95482820f0a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a95482820f0a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a95482820f0a_15.office check_a95482820f0a_15.remit = .yes :=
  seen_iff check_a95482820f0a_15 e
example : tests check_a95482820f0a_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第四条（节选）　县级以上人民政府应当将职业教育纳入国民经济和社会发展规划，制定本行政区域内的职业教育发展规划，建立职业教育工作部门联席会议制度，统筹协调本行政区域内的职业教育工作，促进职业教育发展。
机构身份与应办事项记录
-/
def check_389391b7d573_4 : Rule :=
  ⟨"县级以上人民政府", "将职业教育纳入国民经济和社会发展规划，制定本行政区域内的职业教育发展规划，建立职业教育工作部门联席会议制度，统筹协调本行政区域内的职业教育工作，促进职业教育发展", .duty⟩
theorem rule_389391b7d573_4 (e : Evidence) :
    review check_389391b7d573_4 e = finding check_389391b7d573_4.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_4.office check_389391b7d573_4.remit = .yes :=
  seen_iff check_389391b7d573_4 e
example : tests check_389391b7d573_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第五条（节选）　行业组织、企业、事业单位应当依法履行实施职业教育的义务。
机构身份与应办事项记录
-/
def check_389391b7d573_5 : Rule :=
  ⟨"行业组织、企业、事业单位", "依法履行实施职业教育的义务", .duty⟩
theorem rule_389391b7d573_5 (e : Evidence) :
    review check_389391b7d573_5 e = finding check_389391b7d573_5.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_5.office check_389391b7d573_5.remit = .yes :=
  seen_iff check_389391b7d573_5 e
example : tests check_389391b7d573_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第七条（节选）　县级以上人民政府应当积极发展本行政区域内的职业教育，加强对本行政区域内职业教育工作的领导、统筹协调和督导评估，提高职业教育质量。
机构身份与应办事项记录
-/
def check_389391b7d573_7 : Rule :=
  ⟨"县级以上人民政府", "积极发展本行政区域内的职业教育，加强对本行政区域内职业教育工作的领导、统筹协调和督导评估，提高职业教育质量", .duty⟩
theorem rule_389391b7d573_7 (e : Evidence) :
    review check_389391b7d573_7 e = finding check_389391b7d573_7.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_7.office check_389391b7d573_7.remit = .yes :=
  seen_iff check_389391b7d573_7 e
example : tests check_389391b7d573_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第八条（节选）　用人单位应当组织对员工进行职业培训。
机构身份与应办事项记录
-/
def check_389391b7d573_8 : Rule :=
  ⟨"用人单位", "组织对员工进行职业培训", .duty⟩
theorem rule_389391b7d573_8 (e : Evidence) :
    review check_389391b7d573_8 e = finding check_389391b7d573_8.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_8.office check_389391b7d573_8.remit = .yes :=
  seen_iff check_389391b7d573_8 e
example : tests check_389391b7d573_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十条（节选）　其他学校或者教育机构可以根据办学能力，开展面向社会的、多种形式的职业培训。
机构身份与可选事项记录
-/
def check_389391b7d573_10 : Rule :=
  ⟨"其他学校或者教育机构", "根据办学能力，开展面向社会的、多种形式的职业培训", .permission⟩
theorem rule_389391b7d573_10 (e : Evidence) :
    review check_389391b7d573_10 e = finding check_389391b7d573_10.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_10.office check_389391b7d573_10.remit = .yes :=
  seen_iff check_389391b7d573_10 e
example : tests check_389391b7d573_10 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十一条（节选）　县级以上人民政府应当举办发挥骨干和示范作用的职业学校、职业培训机构，对企业、事业单位、社会团体和其他组织及公民个人依法举办的职业学校、职业培训机构给予指导和扶持。
机构身份与应办事项记录
-/
def check_389391b7d573_11 : Rule :=
  ⟨"县级以上人民政府", "举办发挥骨干和示范作用的职业学校、职业培训机构，对企业、事业单位、社会团体和其他组织及公民个人依法举办的职业学校、职业培训机构给予指导和扶持", .duty⟩
theorem rule_389391b7d573_11 (e : Evidence) :
    review check_389391b7d573_11 e = finding check_389391b7d573_11.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_11.office check_389391b7d573_11.remit = .yes :=
  seen_iff check_389391b7d573_11 e
example : tests check_389391b7d573_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十四条（节选）　设立职业学校、职业培训机构应当符合国家规定的条件，依法办理审批手续。
机构身份与应办事项记录
-/
def check_389391b7d573_14 : Rule :=
  ⟨"设立职业学校、职业培训机构", "符合国家规定的条件，依法办理审批手续", .duty⟩
theorem rule_389391b7d573_14 (e : Evidence) :
    review check_389391b7d573_14 e = finding check_389391b7d573_14.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_14.office check_389391b7d573_14.remit = .yes :=
  seen_iff check_389391b7d573_14 e
example : tests check_389391b7d573_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十六条（节选）　县级以上人民政府教育行政部门、人力资源和社会保障行政部门应当根据国家和自治区制定的基本办学条件，对职业学校、职业培训机构的教学质量进行监督检查，定期组织对职业学校、职业培训机构的办学条件、教育教学质量和毕业生就业情况进行评估。
机构身份与应办事项记录
-/
def check_389391b7d573_16 : Rule :=
  ⟨"县级以上人民政府教育行政部门、人力资源和社会保障行政部门", "根据国家和自治区制定的基本办学条件，对职业学校、职业培训机构的教学质量进行监督检查，定期组织对职业学校、职业培训机构的办学条件、教育教学质量和毕业生就业情况进行评估", .duty⟩
theorem rule_389391b7d573_16 (e : Evidence) :
    review check_389391b7d573_16 e = finding check_389391b7d573_16.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_16.office check_389391b7d573_16.remit = .yes :=
  seen_iff check_389391b7d573_16 e
example : tests check_389391b7d573_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十一条（节选）　职业学校应当根据当地经济社会发展和就业市场的需求设置专业，配置满足教学需要的教学设施和设备，建设相应的实习实训基地。
机构身份与应办事项记录
-/
def check_389391b7d573_21 : Rule :=
  ⟨"职业学校", "根据当地经济社会发展和就业市场的需求设置专业，配置满足教学需要的教学设施和设备，建设相应的实习实训基地", .duty⟩
theorem rule_389391b7d573_21 (e : Evidence) :
    review check_389391b7d573_21 e = finding check_389391b7d573_21.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_21.office check_389391b7d573_21.remit = .yes :=
  seen_iff check_389391b7d573_21 e
example : tests check_389391b7d573_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十四条（节选）　县级以上人民政府有关部门应当定期公布人力资源市场需求信息，引导职业学校、职业培训机构合理设置专业。
机构身份与应办事项记录
-/
def check_389391b7d573_24 : Rule :=
  ⟨"县级以上人民政府有关部门", "定期公布人力资源市场需求信息，引导职业学校、职业培训机构合理设置专业", .duty⟩
theorem rule_389391b7d573_24 (e : Evidence) :
    review check_389391b7d573_24 e = finding check_389391b7d573_24.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_24.office check_389391b7d573_24.remit = .yes :=
  seen_iff check_389391b7d573_24 e
example : tests check_389391b7d573_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十五条（节选）　县级以上人民政府应当建立完善职业教育多元投入机制，通过财政拨款、举办者自筹、学费收入、社会资助和捐赠、银行贷款等多种渠道筹集发展职业教育的资金。
机构身份与应办事项记录
-/
def check_389391b7d573_25 : Rule :=
  ⟨"县级以上人民政府", "建立完善职业教育多元投入机制，通过财政拨款、举办者自筹、学费收入、社会资助和捐赠、银行贷款等多种渠道筹集发展职业教育的资金", .duty⟩
theorem rule_389391b7d573_25 (e : Evidence) :
    review check_389391b7d573_25 e = finding check_389391b7d573_25.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_25.office check_389391b7d573_25.remit = .yes :=
  seen_iff check_389391b7d573_25 e
example : tests check_389391b7d573_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十九条（节选）　县级以上人民政府应当按照国家、自治区规定安排资金为接受职业教育学生提供就学资助。
机构身份与应办事项记录
-/
def check_389391b7d573_29 : Rule :=
  ⟨"县级以上人民政府", "按照国家、自治区规定安排资金为接受职业教育学生提供就学资助", .duty⟩
theorem rule_389391b7d573_29 (e : Evidence) :
    review check_389391b7d573_29 e = finding check_389391b7d573_29.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_29.office check_389391b7d573_29.remit = .yes :=
  seen_iff check_389391b7d573_29 e
example : tests check_389391b7d573_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十二条（节选）　职业学校、职业培训机构可以根据专业技能教学和培训的需要，聘请专业技术人员、高级技术工人、有特殊技能的人员担任兼职教师。
机构身份与可选事项记录
-/
def check_389391b7d573_32 : Rule :=
  ⟨"职业学校、职业培训机构", "根据专业技能教学和培训的需要，聘请专业技术人员、高级技术工人、有特殊技能的人员担任兼职教师", .permission⟩
theorem rule_389391b7d573_32 (e : Evidence) :
    review check_389391b7d573_32 e = finding check_389391b7d573_32.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_32.office check_389391b7d573_32.remit = .yes :=
  seen_iff check_389391b7d573_32 e
example : tests check_389391b7d573_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十四条（节选）　县级以上人民政府应当将职业学校、职业培训机构、职业教育公共实训基地的建设用地纳入土地利用总体规划、城乡规划和土地利用年度计划。
机构身份与应办事项记录
-/
def check_389391b7d573_34 : Rule :=
  ⟨"县级以上人民政府", "将职业学校、职业培训机构、职业教育公共实训基地的建设用地纳入土地利用总体规划、城乡规划和土地利用年度计划", .duty⟩
theorem rule_389391b7d573_34 (e : Evidence) :
    review check_389391b7d573_34 e = finding check_389391b7d573_34.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_34.office check_389391b7d573_34.remit = .yes :=
  seen_iff check_389391b7d573_34 e
example : tests check_389391b7d573_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十五条（节选）　县级以上人民政府应当加强职业教育公共实训基地的建设，支持职业学校、职业培训机构举办实习实训基地。
机构身份与应办事项记录
-/
def check_389391b7d573_35 : Rule :=
  ⟨"县级以上人民政府", "加强职业教育公共实训基地的建设，支持职业学校、职业培训机构举办实习实训基地", .duty⟩
theorem rule_389391b7d573_35 (e : Evidence) :
    review check_389391b7d573_35 e = finding check_389391b7d573_35.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_35.office check_389391b7d573_35.remit = .yes :=
  seen_iff check_389391b7d573_35 e
example : tests check_389391b7d573_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十六条（节选）　县级以上人民政府应当按照农村经济、科技、教育统筹发展的需要，组织职业学校、职业培训机构举办农村职业教育，开展农村实用技术和劳动力转移就业培训。
机构身份与应办事项记录
-/
def check_389391b7d573_36 : Rule :=
  ⟨"县级以上人民政府", "按照农村经济、科技、教育统筹发展的需要，组织职业学校、职业培训机构举办农村职业教育，开展农村实用技术和劳动力转移就业培训", .duty⟩
theorem rule_389391b7d573_36 (e : Evidence) :
    review check_389391b7d573_36 e = finding check_389391b7d573_36.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_36.office check_389391b7d573_36.remit = .yes :=
  seen_iff check_389391b7d573_36 e
example : tests check_389391b7d573_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十七条（节选）　县级以上人民政府及有关部门应当将残疾人职业教育纳入职业教育发展规划，采取优惠政策和扶持措施，促进残疾人职业教育的发展。
机构身份与应办事项记录
-/
def check_389391b7d573_37 : Rule :=
  ⟨"县级以上人民政府及有关部门", "将残疾人职业教育纳入职业教育发展规划，采取优惠政策和扶持措施，促进残疾人职业教育的发展", .duty⟩
theorem rule_389391b7d573_37 (e : Evidence) :
    review check_389391b7d573_37 e = finding check_389391b7d573_37.role true ↔ e.sameCase = true ∧
    e.identity check_389391b7d573_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_389391b7d573_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_389391b7d573_37.office check_389391b7d573_37.remit = .yes :=
  seen_iff check_389391b7d573_37 e
example : tests check_389391b7d573_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三条（节选）　有关县级以上人民政府应当加强对航道工作的领导，将航道的规划、建设、养护和保护纳入本行政区域国民经济和社会发展规划、国土空间规划，建立健全航道管理的统筹协调机制，在财政预算中合理安排航道建设、养护和保护资金，保障航道功能定位与通航能力，维护航道网络完整和畅通。
机构身份与应办事项记录
-/
def check_d04208e346a6_3 : Rule :=
  ⟨"有关县级以上人民政府", "加强对航道工作的领导，将航道的规划、建设、养护和保护纳入本行政区域国民经济和社会发展规划、国土空间规划，建立健全航道管理的统筹协调机制，在财政预算中合理安排航道建设、养护和保护资金，保障航道功能定位与通航能力，维护航道网络完整和畅通", .duty⟩
theorem rule_d04208e346a6_3 (e : Evidence) :
    review check_d04208e346a6_3 e = finding check_d04208e346a6_3.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_3.office check_d04208e346a6_3.remit = .yes :=
  seen_iff check_d04208e346a6_3 e
example : tests check_d04208e346a6_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第四条（节选）　县级以上人民政府交通运输主管部门主管所辖航道的管理工作，其所属的港航机构承担航道规划、建设、养护和保护的事务性工作。
机构身份与职责记录
-/
def check_d04208e346a6_4 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "所辖航道的管理工作，其所属的港航机构承担航道规划、建设、养护和保护的事务性工作", .responsible⟩
theorem rule_d04208e346a6_4 (e : Evidence) :
    review check_d04208e346a6_4 e = finding check_d04208e346a6_4.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_4.office check_d04208e346a6_4.remit = .yes :=
  seen_iff check_d04208e346a6_4 e
example : tests check_d04208e346a6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第六条（节选）　县级以上人民政府交通运输主管部门与水行政、海洋、气象等部门、单位应当共享航道、水文、气象等相关数据。
机构身份与应办事项记录
-/
def check_d04208e346a6_6 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门与水行政、海洋、气象等部门、单位", "共享航道、水文、气象等相关数据", .duty⟩
theorem rule_d04208e346a6_6 (e : Evidence) :
    review check_d04208e346a6_6 e = finding check_d04208e346a6_6.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_6.office check_d04208e346a6_6.remit = .yes :=
  seen_iff check_d04208e346a6_6 e
example : tests check_d04208e346a6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十六条（节选）　港航机构应当根据航道现状技术等级或者航道自然条件确定并公布航道维护尺度和内河航道图。
机构身份与应办事项记录
-/
def check_d04208e346a6_16 : Rule :=
  ⟨"港航机构", "根据航道现状技术等级或者航道自然条件确定并公布航道维护尺度和内河航道图", .duty⟩
theorem rule_d04208e346a6_16 (e : Evidence) :
    review check_d04208e346a6_16 e = finding check_d04208e346a6_16.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_16.office check_d04208e346a6_16.remit = .yes :=
  seen_iff check_d04208e346a6_16 e
example : tests check_d04208e346a6_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十八条（节选）　港航机构应当根据航道条件和通航需要，按照国家有关规定和技术标准，合理配置和调整内河航标，加强内河航标维护保养，保证内河航标处于良好的使用状态。
机构身份与应办事项记录
-/
def check_d04208e346a6_18 : Rule :=
  ⟨"港航机构", "根据航道条件和通航需要，按照国家有关规定和技术标准，合理配置和调整内河航标，加强内河航标维护保养，保证内河航标处于良好的使用状态", .duty⟩
theorem rule_d04208e346a6_18 (e : Evidence) :
    review check_d04208e346a6_18 e = finding check_d04208e346a6_18.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_18.office check_d04208e346a6_18.remit = .yes :=
  seen_iff check_d04208e346a6_18 e
example : tests check_d04208e346a6_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十条（节选）　通航建筑物运行单位应当按照经交通运输主管部门许可的运行方案和国家技术规范开展通航建筑物维护，保障通航建筑物正常运行。
机构身份与应办事项记录
-/
def check_d04208e346a6_30 : Rule :=
  ⟨"通航建筑物运行单位", "按照经交通运输主管部门许可的运行方案和国家技术规范开展通航建筑物维护，保障通航建筑物正常运行", .duty⟩
theorem rule_d04208e346a6_30 (e : Evidence) :
    review check_d04208e346a6_30 e = finding check_d04208e346a6_30.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_30.office check_d04208e346a6_30.remit = .yes :=
  seen_iff check_d04208e346a6_30 e
example : tests check_d04208e346a6_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十一条（节选）　通航建筑物运行单位应当及时开展闸室、引航道、口门区、连接段、待闸锚地等区域清淤及水上水下碍航物的清理，保障船舶安全航行。
机构身份与应办事项记录
-/
def check_d04208e346a6_31 : Rule :=
  ⟨"通航建筑物运行单位", "及时开展闸室、引航道、口门区、连接段、待闸锚地等区域清淤及水上水下碍航物的清理，保障船舶安全航行", .duty⟩
theorem rule_d04208e346a6_31 (e : Evidence) :
    review check_d04208e346a6_31 e = finding check_d04208e346a6_31.role true ↔ e.sameCase = true ∧
    e.identity check_d04208e346a6_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d04208e346a6_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d04208e346a6_31.office check_d04208e346a6_31.remit = .yes :=
  seen_iff check_d04208e346a6_31 e
example : tests check_d04208e346a6_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府的部署，做好本辖区艾滋病防治工作。
机构身份与应办事项记录
-/
def check_6bd0c9510954_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "按照上级人民政府的部署，做好本辖区艾滋病防治工作", .duty⟩
theorem rule_6bd0c9510954_4 (e : Evidence) :
    review check_6bd0c9510954_4 e = finding check_6bd0c9510954_4.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_4.office check_6bd0c9510954_4.remit = .yes :=
  seen_iff check_6bd0c9510954_4 e
example : tests check_6bd0c9510954_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、红十字会等团体以及居民委员会、村民委员会等群众性自治组织应当协助各级人民政府以及有关部门开展艾滋病防治工作。
机构身份与应办事项记录
-/
def check_6bd0c9510954_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、红十字会等团体以及居民委员会、村民委员会等群众性自治组织", "协助各级人民政府以及有关部门开展艾滋病防治工作", .duty⟩
theorem rule_6bd0c9510954_6 (e : Evidence) :
    review check_6bd0c9510954_6 e = finding check_6bd0c9510954_6.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_6.office check_6bd0c9510954_6.remit = .yes :=
  seen_iff check_6bd0c9510954_6 e
example : tests check_6bd0c9510954_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第七条（节选）　各级人民政府应当加强艾滋病防治的宣传教育工作，制定刊播艾滋病防治知识和公益广告的计划和措施，根据本地特点、不同人群以及民族习惯，组织编印通俗易懂的宣传教育材料，广泛开展艾滋病防治宣传教育活动，普及艾滋病防治知识，提高全社会艾滋病防治意识。
机构身份与应办事项记录
-/
def check_6bd0c9510954_7 : Rule :=
  ⟨"各级人民政府", "加强艾滋病防治的宣传教育工作，制定刊播艾滋病防治知识和公益广告的计划和措施，根据本地特点、不同人群以及民族习惯，组织编印通俗易懂的宣传教育材料，广泛开展艾滋病防治宣传教育活动，普及艾滋病防治知识，提高全社会艾滋病防治意识", .duty⟩
theorem rule_6bd0c9510954_7 (e : Evidence) :
    review check_6bd0c9510954_7 e = finding check_6bd0c9510954_7.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_7.office check_6bd0c9510954_7.remit = .yes :=
  seen_iff check_6bd0c9510954_7 e
example : tests check_6bd0c9510954_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十二条（节选）　县级以上人民政府人力资源社会保障部门应当将艾滋病防治知识纳入劳务输出职业培训的内容。
机构身份与应办事项记录
-/
def check_6bd0c9510954_12 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门", "将艾滋病防治知识纳入劳务输出职业培训的内容", .duty⟩
theorem rule_6bd0c9510954_12 (e : Evidence) :
    review check_6bd0c9510954_12 e = finding check_6bd0c9510954_12.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_12.office check_6bd0c9510954_12.remit = .yes :=
  seen_iff check_6bd0c9510954_12 e
example : tests check_6bd0c9510954_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十一条（节选）　县级以上人民政府应当将艾滋病预防、控制、监督工作所需经费纳入本级财政预算，并根据防治工作需要增加经费投入。
机构身份与应办事项记录
-/
def check_6bd0c9510954_41 : Rule :=
  ⟨"县级以上人民政府", "将艾滋病预防、控制、监督工作所需经费纳入本级财政预算，并根据防治工作需要增加经费投入", .duty⟩
theorem rule_6bd0c9510954_41 (e : Evidence) :
    review check_6bd0c9510954_41 e = finding check_6bd0c9510954_41.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_41.office check_6bd0c9510954_41.remit = .yes :=
  seen_iff check_6bd0c9510954_41 e
example : tests check_6bd0c9510954_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十四条（节选）　县级以上人民政府以及有关部门可以通过政府购买服务的方式，鼓励和支持有关组织和个人在艾滋病防治的宣传教育、预防干预、关怀救助等方面开展工作。
机构身份与可选事项记录
-/
def check_6bd0c9510954_44 : Rule :=
  ⟨"县级以上人民政府以及有关部门", "通过政府购买服务的方式，鼓励和支持有关组织和个人在艾滋病防治的宣传教育、预防干预、关怀救助等方面开展工作", .permission⟩
theorem rule_6bd0c9510954_44 (e : Evidence) :
    review check_6bd0c9510954_44 e = finding check_6bd0c9510954_44.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_44.office check_6bd0c9510954_44.remit = .yes :=
  seen_iff check_6bd0c9510954_44 e
example : tests check_6bd0c9510954_44 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二条（节选）　设区的市人民政府著作权行政管理部门负责本行政区域的著作权行政管理工作，业务上接受自治区人民政府著作权行政管理部门的指导。
机构身份与职责记录
-/
def check_efda952372af_2 : Rule :=
  ⟨"设区的市人民政府著作权行政管理部门", "本行政区域的著作权行政管理工作，业务上接受自治区人民政府著作权行政管理部门的指导", .responsible⟩
theorem rule_efda952372af_2 (e : Evidence) :
    review check_efda952372af_2 e = finding check_efda952372af_2.role true ↔ e.sameCase = true ∧
    e.identity check_efda952372af_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efda952372af_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efda952372af_2.office check_efda952372af_2.remit = .yes :=
  seen_iff check_efda952372af_2 e
example : tests check_efda952372af_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第四条（节选）　国家机关、企事业单位、大中专院校、科研单位、社会团体应当对公民进行著作权法律知识的教育，增强著作权意识，依法维护自己的合法权益。
机构身份与应办事项记录
-/
def check_efda952372af_4 : Rule :=
  ⟨"国家机关、企事业单位、大中专院校、科研单位、社会团体", "对公民进行著作权法律知识的教育，增强著作权意识，依法维护自己的合法权益", .duty⟩
theorem rule_efda952372af_4 (e : Evidence) :
    review check_efda952372af_4 e = finding check_efda952372af_4.role true ↔ e.sameCase = true ∧
    e.identity check_efda952372af_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efda952372af_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efda952372af_4.office check_efda952372af_4.remit = .yes :=
  seen_iff check_efda952372af_4 e
example : tests check_efda952372af_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十七条（节选）　各级人民政府著作权行政管理部门负责监督、检查本行政区域内执行著作权法律、法规的情况，依法查处侵犯著作权的行为。
机构身份与职责记录
-/
def check_efda952372af_17 : Rule :=
  ⟨"各级人民政府著作权行政管理部门", "监督、检查本行政区域内执行著作权法律、法规的情况，依法查处侵犯著作权的行为", .responsible⟩
theorem rule_efda952372af_17 (e : Evidence) :
    review check_efda952372af_17 e = finding check_efda952372af_17.role true ↔ e.sameCase = true ∧
    e.identity check_efda952372af_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efda952372af_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efda952372af_17.office check_efda952372af_17.remit = .yes :=
  seen_iff check_efda952372af_17 e
example : tests check_efda952372af_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十八条（节选）　设区的市人民政府著作权行政管理部门负责查处本行政区域的侵犯著作权的行为。
机构身份与职责记录
-/
def check_efda952372af_18 : Rule :=
  ⟨"设区的市人民政府著作权行政管理部门", "查处本行政区域的侵犯著作权的行为", .responsible⟩
theorem rule_efda952372af_18 (e : Evidence) :
    review check_efda952372af_18 e = finding check_efda952372af_18.role true ↔ e.sameCase = true ∧
    e.identity check_efda952372af_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efda952372af_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efda952372af_18.office check_efda952372af_18.remit = .yes :=
  seen_iff check_efda952372af_18 e
example : tests check_efda952372af_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十条（节选）　著作权行政管理部门可以根据被侵权人、利害关系人的申请或者其他知情人的举报立案查处侵犯著作权的行为。
机构身份与可选事项记录
-/
def check_efda952372af_20 : Rule :=
  ⟨"著作权行政管理部门", "根据被侵权人、利害关系人的申请或者其他知情人的举报立案查处侵犯著作权的行为", .permission⟩
theorem rule_efda952372af_20 (e : Evidence) :
    review check_efda952372af_20 e = finding check_efda952372af_20.role true ↔ e.sameCase = true ∧
    e.identity check_efda952372af_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efda952372af_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efda952372af_20.office check_efda952372af_20.remit = .yes :=
  seen_iff check_efda952372af_20 e
example : tests check_efda952372af_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十三条（节选）　著作权行政管理部门执法人员可以对图书、报刊、音像制品、电子出版物、计算机软件等出版、复制和销售单位以及与著作权保护有关的场所进行监督检查。
机构身份与可选事项记录
-/
def check_efda952372af_23 : Rule :=
  ⟨"著作权行政管理部门执法人员", "对图书、报刊、音像制品、电子出版物、计算机软件等出版、复制和销售单位以及与著作权保护有关的场所进行监督检查", .permission⟩
theorem rule_efda952372af_23 (e : Evidence) :
    review check_efda952372af_23 e = finding check_efda952372af_23.role true ↔ e.sameCase = true ∧
    e.identity check_efda952372af_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efda952372af_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efda952372af_23.office check_efda952372af_23.remit = .yes :=
  seen_iff check_efda952372af_23 e
example : tests check_efda952372af_23 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内蚕种的监督管理工作。
机构身份与职责记录
-/
def check_8917d8171631_4 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "本行政区域内蚕种的监督管理工作", .responsible⟩
theorem rule_8917d8171631_4 (e : Evidence) :
    review check_8917d8171631_4 e = finding check_8917d8171631_4.role true ↔ e.sameCase = true ∧
    e.identity check_8917d8171631_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8917d8171631_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8917d8171631_4.office check_8917d8171631_4.remit = .yes :=
  seen_iff check_8917d8171631_4 e
example : tests check_8917d8171631_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第五条（节选）　蚕种生产经营者可以依法自愿成立行业协会。
机构身份与可选事项记录
-/
def check_8917d8171631_5 : Rule :=
  ⟨"蚕种生产经营者", "依法自愿成立行业协会", .permission⟩
theorem rule_8917d8171631_5 (e : Evidence) :
    review check_8917d8171631_5 e = finding check_8917d8171631_5.role true ↔ e.sameCase = true ∧
    e.identity check_8917d8171631_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8917d8171631_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8917d8171631_5.office check_8917d8171631_5.remit = .yes :=
  seen_iff check_8917d8171631_5 e
example : tests check_8917d8171631_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十八条（节选）　生产经营者应当向使用者说明情况并加强技术服务。
机构身份与应办事项记录
-/
def check_8917d8171631_28 : Rule :=
  ⟨"生产经营者", "向使用者说明情况并加强技术服务", .duty⟩
theorem rule_8917d8171631_28 (e : Evidence) :
    review check_8917d8171631_28 e = finding check_8917d8171631_28.role true ↔ e.sameCase = true ∧
    e.identity check_8917d8171631_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8917d8171631_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8917d8171631_28.office check_8917d8171631_28.remit = .yes :=
  seen_iff check_8917d8171631_28 e
example : tests check_8917d8171631_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十四条（节选）　各设区的市、县（市、区）财政、价格主管部门应当编制本地区执行的行政事业性收费项目和收费标准目录，通过政府网站或者财政、价格部门网站对社会公布。
机构身份与应办事项记录
-/
def check_78251c3ff5b0_14 : Rule :=
  ⟨"各设区的市、县（市、区）财政、价格主管部门", "编制本地区执行的行政事业性收费项目和收费标准目录，通过政府网站或者财政、价格部门网站对社会公布", .duty⟩
theorem rule_78251c3ff5b0_14 (e : Evidence) :
    review check_78251c3ff5b0_14 e = finding check_78251c3ff5b0_14.role true ↔ e.sameCase = true ∧
    e.identity check_78251c3ff5b0_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78251c3ff5b0_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78251c3ff5b0_14.office check_78251c3ff5b0_14.remit = .yes :=
  seen_iff check_78251c3ff5b0_14 e
example : tests check_78251c3ff5b0_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十九条（节选）　价格、财政和审计主管部门应当按照有关规定，对行政事业性收费进行定期或者不定期的检查。
机构身份与应办事项记录
-/
def check_78251c3ff5b0_19 : Rule :=
  ⟨"价格、财政和审计主管部门", "按照有关规定，对行政事业性收费进行定期或者不定期的检查", .duty⟩
theorem rule_78251c3ff5b0_19 (e : Evidence) :
    review check_78251c3ff5b0_19 e = finding check_78251c3ff5b0_19.role true ↔ e.sameCase = true ∧
    e.identity check_78251c3ff5b0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78251c3ff5b0_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78251c3ff5b0_19.office check_78251c3ff5b0_19.remit = .yes :=
  seen_iff check_78251c3ff5b0_19 e
example : tests check_78251c3ff5b0_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十三条（节选）　主管部门或者监察部门应当在接到处分建议书之日起两个月内作出答复。
机构身份与应办事项记录
-/
def check_78251c3ff5b0_23 : Rule :=
  ⟨"主管部门或者监察部门", "在接到处分建议书之日起两个月内作出答复", .duty⟩
theorem rule_78251c3ff5b0_23 (e : Evidence) :
    review check_78251c3ff5b0_23 e = finding check_78251c3ff5b0_23.role true ↔ e.sameCase = true ∧
    e.identity check_78251c3ff5b0_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78251c3ff5b0_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78251c3ff5b0_23.office check_78251c3ff5b0_23.remit = .yes :=
  seen_iff check_78251c3ff5b0_23 e
example : tests check_78251c3ff5b0_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三条（节选）　县级以上质量技术监督行政部门是同级人民政府负责计量监督管理工作的主管部门，对本行政区域内的计量活动实施监督管理。
机构身份与职责记录
-/
def check_0e9ac936dafa_3 : Rule :=
  ⟨"县级以上质量技术监督行政部门是同级人民政府", "计量监督管理工作的主管部门，对本行政区域内的计量活动实施监督管理", .responsible⟩
theorem rule_0e9ac936dafa_3 (e : Evidence) :
    review check_0e9ac936dafa_3 e = finding check_0e9ac936dafa_3.role true ↔ e.sameCase = true ∧
    e.identity check_0e9ac936dafa_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e9ac936dafa_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e9ac936dafa_3.office check_0e9ac936dafa_3.remit = .yes :=
  seen_iff check_0e9ac936dafa_3 e
example : tests check_0e9ac936dafa_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第四条（节选）　财政部门主管本行政区域内的财政监督工作，其所属的财政监督检查机构负责具体组织实施。
机构身份与职责记录
-/
def check_39c6fad0c7ba_4 : Rule :=
  ⟨"财政部门", "本行政区域内的财政监督工作，其所属的财政监督检查机构负责具体组织实施", .responsible⟩
theorem rule_39c6fad0c7ba_4 (e : Evidence) :
    review check_39c6fad0c7ba_4 e = finding check_39c6fad0c7ba_4.role true ↔ e.sameCase = true ∧
    e.identity check_39c6fad0c7ba_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39c6fad0c7ba_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39c6fad0c7ba_4.office check_39c6fad0c7ba_4.remit = .yes :=
  seen_iff check_39c6fad0c7ba_4 e
example : tests check_39c6fad0c7ba_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第六条（节选）　财政部门应当向本级人民政府和上一级财政部门报告财政监督工作情况。
机构身份与应办事项记录
-/
def check_39c6fad0c7ba_6 : Rule :=
  ⟨"财政部门", "向本级人民政府和上一级财政部门报告财政监督工作情况", .duty⟩
theorem rule_39c6fad0c7ba_6 (e : Evidence) :
    review check_39c6fad0c7ba_6 e = finding check_39c6fad0c7ba_6.role true ↔ e.sameCase = true ∧
    e.identity check_39c6fad0c7ba_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39c6fad0c7ba_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39c6fad0c7ba_6.office check_39c6fad0c7ba_6.remit = .yes :=
  seen_iff check_39c6fad0c7ba_6 e
example : tests check_39c6fad0c7ba_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十五条（节选）　拍卖单位应当在赃物拍卖完毕五天内，将赃物拍卖款移送委托单位上交同级国库。
机构身份与应办事项记录
-/
def check_fb53560c8771_15 : Rule :=
  ⟨"拍卖单位", "在赃物拍卖完毕五天内，将赃物拍卖款移送委托单位上交同级国库", .duty⟩
theorem rule_fb53560c8771_15 (e : Evidence) :
    review check_fb53560c8771_15 e = finding check_fb53560c8771_15.role true ↔ e.sameCase = true ∧
    e.identity check_fb53560c8771_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb53560c8771_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb53560c8771_15.office check_fb53560c8771_15.remit = .yes :=
  seen_iff check_fb53560c8771_15 e
example : tests check_fb53560c8771_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三条（节选）　县级以上人民政府应当加强对道路交通安全管理工作的领导，实行道路交通安全责任制，建立城市建设项目交通影响评价制度和道路交通安全管理工作协调机制。
机构身份与应办事项记录
-/
def check_2ae4e0e4396f_3 : Rule :=
  ⟨"县级以上人民政府", "加强对道路交通安全管理工作的领导，实行道路交通安全责任制，建立城市建设项目交通影响评价制度和道路交通安全管理工作协调机制", .duty⟩
theorem rule_2ae4e0e4396f_3 (e : Evidence) :
    review check_2ae4e0e4396f_3 e = finding check_2ae4e0e4396f_3.role true ↔ e.sameCase = true ∧
    e.identity check_2ae4e0e4396f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ae4e0e4396f_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ae4e0e4396f_3.office check_2ae4e0e4396f_3.remit = .yes :=
  seen_iff check_2ae4e0e4396f_3 e
example : tests check_2ae4e0e4396f_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四条（节选）　县级以上人民政府应当根据本行政区域经济建设、社会发展以及道路交通安全、畅通的需要，依照道路交通安全法律、法规和其他有关法律、法规以及国家有关政策，制定道路交通安全管理规划，并组织实施。
机构身份与应办事项记录
-/
def check_2ae4e0e4396f_4 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域经济建设、社会发展以及道路交通安全、畅通的需要，依照道路交通安全法律、法规和其他有关法律、法规以及国家有关政策，制定道路交通安全管理规划，并组织实施", .duty⟩
theorem rule_2ae4e0e4396f_4 (e : Evidence) :
    review check_2ae4e0e4396f_4 e = finding check_2ae4e0e4396f_4.role true ↔ e.sameCase = true ∧
    e.identity check_2ae4e0e4396f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ae4e0e4396f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ae4e0e4396f_4.office check_2ae4e0e4396f_4.remit = .yes :=
  seen_iff check_2ae4e0e4396f_4 e
example : tests check_2ae4e0e4396f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十二条（节选）　道路主管部门应当根据道路环境情况、车流量等，对道路设定的限速值进行论证，适当调整限速规定。
机构身份与应办事项记录
-/
def check_2ae4e0e4396f_32 : Rule :=
  ⟨"道路主管部门", "根据道路环境情况、车流量等，对道路设定的限速值进行论证，适当调整限速规定", .duty⟩
theorem rule_2ae4e0e4396f_32 (e : Evidence) :
    review check_2ae4e0e4396f_32 e = finding check_2ae4e0e4396f_32.role true ↔ e.sameCase = true ∧
    e.identity check_2ae4e0e4396f_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ae4e0e4396f_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ae4e0e4396f_32.office check_2ae4e0e4396f_32.remit = .yes :=
  seen_iff check_2ae4e0e4396f_32 e
example : tests check_2ae4e0e4396f_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三条（节选）　县级以上人民政府交通运输主管部门主管本行政区域内的道路运输管理工作，县级以上道路运输管理机构负责具体实施道路运输管理工作。
机构身份与职责记录
-/
def check_80f6237fcd7d_3 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "本行政区域内的道路运输管理工作，县级以上道路运输管理机构负责具体实施道路运输管理工作", .responsible⟩
theorem rule_80f6237fcd7d_3 (e : Evidence) :
    review check_80f6237fcd7d_3 e = finding check_80f6237fcd7d_3.role true ↔ e.sameCase = true ∧
    e.identity check_80f6237fcd7d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f6237fcd7d_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f6237fcd7d_3.office check_80f6237fcd7d_3.remit = .yes :=
  seen_iff check_80f6237fcd7d_3 e
example : tests check_80f6237fcd7d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第四条（节选）　县级以上人民政府交通运输主管部门应当根据国民经济和社会发展的需要，制定道路运输发展规划，对道路运输发展实行宏观调控。
机构身份与应办事项记录
-/
def check_80f6237fcd7d_4 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "根据国民经济和社会发展的需要，制定道路运输发展规划，对道路运输发展实行宏观调控", .duty⟩
theorem rule_80f6237fcd7d_4 (e : Evidence) :
    review check_80f6237fcd7d_4 e = finding check_80f6237fcd7d_4.role true ↔ e.sameCase = true ∧
    e.identity check_80f6237fcd7d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f6237fcd7d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f6237fcd7d_4.office check_80f6237fcd7d_4.remit = .yes :=
  seen_iff check_80f6237fcd7d_4 e
example : tests check_80f6237fcd7d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十一条（节选）　机动车驾驶员培训机构应当聘用符合国家规定条件的教练员从事机动车驾驶员培训教学工作。
机构身份与应办事项记录
-/
def check_80f6237fcd7d_21 : Rule :=
  ⟨"机动车驾驶员培训机构", "聘用符合国家规定条件的教练员从事机动车驾驶员培训教学工作", .duty⟩
theorem rule_80f6237fcd7d_21 (e : Evidence) :
    review check_80f6237fcd7d_21 e = finding check_80f6237fcd7d_21.role true ↔ e.sameCase = true ∧
    e.identity check_80f6237fcd7d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f6237fcd7d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f6237fcd7d_21.office check_80f6237fcd7d_21.remit = .yes :=
  seen_iff check_80f6237fcd7d_21 e
example : tests check_80f6237fcd7d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十二条（节选）　机动车驾驶员培训机构应当向培训结业的人员签发培训记录。
机构身份与应办事项记录
-/
def check_80f6237fcd7d_22 : Rule :=
  ⟨"机动车驾驶员培训机构", "向培训结业的人员签发培训记录", .duty⟩
theorem rule_80f6237fcd7d_22 (e : Evidence) :
    review check_80f6237fcd7d_22 e = finding check_80f6237fcd7d_22.role true ↔ e.sameCase = true ∧
    e.identity check_80f6237fcd7d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f6237fcd7d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f6237fcd7d_22.office check_80f6237fcd7d_22.remit = .yes :=
  seen_iff check_80f6237fcd7d_22 e
example : tests check_80f6237fcd7d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十五条（节选）　道路运输管理机构应当建立客运货运机动车驾驶员考核制度，对其进行管理。
机构身份与应办事项记录
-/
def check_80f6237fcd7d_25 : Rule :=
  ⟨"道路运输管理机构", "建立客运货运机动车驾驶员考核制度，对其进行管理", .duty⟩
theorem rule_80f6237fcd7d_25 (e : Evidence) :
    review check_80f6237fcd7d_25 e = finding check_80f6237fcd7d_25.role true ↔ e.sameCase = true ∧
    e.identity check_80f6237fcd7d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f6237fcd7d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f6237fcd7d_25.office check_80f6237fcd7d_25.remit = .yes :=
  seen_iff check_80f6237fcd7d_25 e
example : tests check_80f6237fcd7d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十条（节选）　货运代理经营者应当将受理的货物交由具备经营资格的承运人承运。
机构身份与应办事项记录
-/
def check_80f6237fcd7d_30 : Rule :=
  ⟨"货运代理经营者", "将受理的货物交由具备经营资格的承运人承运", .duty⟩
theorem rule_80f6237fcd7d_30 (e : Evidence) :
    review check_80f6237fcd7d_30 e = finding check_80f6237fcd7d_30.role true ↔ e.sameCase = true ∧
    e.identity check_80f6237fcd7d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f6237fcd7d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f6237fcd7d_30.office check_80f6237fcd7d_30.remit = .yes :=
  seen_iff check_80f6237fcd7d_30 e
example : tests check_80f6237fcd7d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三条（节选）　县级以上人民政府应当将邮政业纳入国民经济和社会发展规划，加快邮政设施建设，提高邮政普遍服务水平，鼓励快递企业发展，满足社会需要，并结合当地实际情况，建立邮政企业提供邮政普遍服务、特殊服务的资金补贴机制，重点扶持农村和边远地区邮政企业提供邮政普遍服务设施的建设。
机构身份与应办事项记录
-/
def check_395b168e7eb3_3 : Rule :=
  ⟨"县级以上人民政府", "将邮政业纳入国民经济和社会发展规划，加快邮政设施建设，提高邮政普遍服务水平，鼓励快递企业发展，满足社会需要，并结合当地实际情况，建立邮政企业提供邮政普遍服务、特殊服务的资金补贴机制，重点扶持农村和边远地区邮政企业提供邮政普遍服务设施的建设", .duty⟩
theorem rule_395b168e7eb3_3 (e : Evidence) :
    review check_395b168e7eb3_3 e = finding check_395b168e7eb3_3.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_3.office check_395b168e7eb3_3.remit = .yes :=
  seen_iff check_395b168e7eb3_3 e
example : tests check_395b168e7eb3_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第五条（节选）　县级以上人民政府及其自然资源、住房城乡建设、交通运输等有关部门应当将邮政网络、邮政设施布局和建设纳入城乡规划和综合交通运输体系发展规划。
机构身份与应办事项记录
-/
def check_395b168e7eb3_5 : Rule :=
  ⟨"县级以上人民政府及其自然资源、住房城乡建设、交通运输等有关部门", "将邮政网络、邮政设施布局和建设纳入城乡规划和综合交通运输体系发展规划", .duty⟩
theorem rule_395b168e7eb3_5 (e : Evidence) :
    review check_395b168e7eb3_5 e = finding check_395b168e7eb3_5.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_5.office check_395b168e7eb3_5.remit = .yes :=
  seen_iff check_395b168e7eb3_5 e
example : tests check_395b168e7eb3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第八条（节选）　县级人民政府应当在行政村和有条件的村屯设置村邮站或者接收邮件的场所。
机构身份与应办事项记录
-/
def check_395b168e7eb3_8 : Rule :=
  ⟨"县级人民政府", "在行政村和有条件的村屯设置村邮站或者接收邮件的场所", .duty⟩
theorem rule_395b168e7eb3_8 (e : Evidence) :
    review check_395b168e7eb3_8 e = finding check_395b168e7eb3_8.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_8.office check_395b168e7eb3_8.remit = .yes :=
  seen_iff check_395b168e7eb3_8 e
example : tests check_395b168e7eb3_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十四条（节选）　邮政企业应当按照国家有关规定承担提供邮政普遍服务义务。
机构身份与应办事项记录
-/
def check_395b168e7eb3_14 : Rule :=
  ⟨"邮政企业", "按照国家有关规定承担提供邮政普遍服务义务", .duty⟩
theorem rule_395b168e7eb3_14 (e : Evidence) :
    review check_395b168e7eb3_14 e = finding check_395b168e7eb3_14.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_14.office check_395b168e7eb3_14.remit = .yes :=
  seen_iff check_395b168e7eb3_14 e
example : tests check_395b168e7eb3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十五条（节选）　邮政企业应当在邮筒（箱）上标明开筒（箱）的频次和时间，并按照标明的频次和时间开启邮筒（箱）收取信件。
机构身份与应办事项记录
-/
def check_395b168e7eb3_15 : Rule :=
  ⟨"邮政企业", "在邮筒（箱）上标明开筒（箱）的频次和时间，并按照标明的频次和时间开启邮筒（箱）收取信件", .duty⟩
theorem rule_395b168e7eb3_15 (e : Evidence) :
    review check_395b168e7eb3_15 e = finding check_395b168e7eb3_15.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_15.office check_395b168e7eb3_15.remit = .yes :=
  seen_iff check_395b168e7eb3_15 e
example : tests check_395b168e7eb3_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十二条（节选）　快递服务组织不得擅自中止或者终止提供快递服务。
机构身份与禁止事项记录
-/
def check_395b168e7eb3_32 : Rule :=
  ⟨"快递服务组织", "擅自中止或者终止提供快递服务", .prohibition⟩
theorem rule_395b168e7eb3_32 (e : Evidence) :
    review check_395b168e7eb3_32 e = finding check_395b168e7eb3_32.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_32.office check_395b168e7eb3_32.remit = .yes :=
  seen_iff check_395b168e7eb3_32 e
example : tests check_395b168e7eb3_32 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十六条（节选）　邮政管理部门应当建立健全监督检查制度，加强邮政普遍服务和邮政市场的监督检查，按照国家规定对邮政普遍服务、特殊服务补贴资金使用实施监督管理，及时受理用户的申诉、举报，依法查处违反邮政法律、法规的行为。
机构身份与应办事项记录
-/
def check_395b168e7eb3_36 : Rule :=
  ⟨"邮政管理部门", "建立健全监督检查制度，加强邮政普遍服务和邮政市场的监督检查，按照国家规定对邮政普遍服务、特殊服务补贴资金使用实施监督管理，及时受理用户的申诉、举报，依法查处违反邮政法律、法规的行为", .duty⟩
theorem rule_395b168e7eb3_36 (e : Evidence) :
    review check_395b168e7eb3_36 e = finding check_395b168e7eb3_36.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_36.office check_395b168e7eb3_36.remit = .yes :=
  seen_iff check_395b168e7eb3_36 e
example : tests check_395b168e7eb3_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十七条（节选）　邮政管理部门应当建立邮政普遍服务质量评价体系，对邮政企业提供的邮政普遍服务质量每年作出评价，并向社会公布，接受社会的监督。
机构身份与应办事项记录
-/
def check_395b168e7eb3_37 : Rule :=
  ⟨"邮政管理部门", "建立邮政普遍服务质量评价体系，对邮政企业提供的邮政普遍服务质量每年作出评价，并向社会公布，接受社会的监督", .duty⟩
theorem rule_395b168e7eb3_37 (e : Evidence) :
    review check_395b168e7eb3_37 e = finding check_395b168e7eb3_37.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_37.office check_395b168e7eb3_37.remit = .yes :=
  seen_iff check_395b168e7eb3_37 e
example : tests check_395b168e7eb3_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十八条（节选）　邮政企业、快递企业应当向社会公布业务查询和服务监督电话，并按照服务标准的要求答复或者处理。
机构身份与应办事项记录
-/
def check_395b168e7eb3_38 : Rule :=
  ⟨"邮政企业、快递企业", "向社会公布业务查询和服务监督电话，并按照服务标准的要求答复或者处理", .duty⟩
theorem rule_395b168e7eb3_38 (e : Evidence) :
    review check_395b168e7eb3_38 e = finding check_395b168e7eb3_38.role true ↔ e.sameCase = true ∧
    e.identity check_395b168e7eb3_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_395b168e7eb3_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_395b168e7eb3_38.office check_395b168e7eb3_38.remit = .yes :=
  seen_iff check_395b168e7eb3_38 e
example : tests check_395b168e7eb3_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十五条（节选）　钟乳石洞穴旅游经营者应当在洞穴入口处和主要景点设置保护说明和醒目的保护标志牌。
机构身份与应办事项记录
-/
def check_411729dea105_15 : Rule :=
  ⟨"钟乳石洞穴旅游经营者", "在洞穴入口处和主要景点设置保护说明和醒目的保护标志牌", .duty⟩
theorem rule_411729dea105_15 (e : Evidence) :
    review check_411729dea105_15 e = finding check_411729dea105_15.role true ↔ e.sameCase = true ∧
    e.identity check_411729dea105_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_411729dea105_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_411729dea105_15.office check_411729dea105_15.remit = .yes :=
  seen_iff check_411729dea105_15 e
example : tests check_411729dea105_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十八条（节选）　钟乳石经营者应当在其经营的钟乳石上标明来源、采集的时间、地点和钟乳石类型，并随附该钟乳石的采集人依法取得的采矿许可证复印件。
机构身份与应办事项记录
-/
def check_411729dea105_18 : Rule :=
  ⟨"钟乳石经营者", "在其经营的钟乳石上标明来源、采集的时间、地点和钟乳石类型，并随附该钟乳石的采集人依法取得的采矿许可证复印件", .duty⟩
theorem rule_411729dea105_18 (e : Evidence) :
    review check_411729dea105_18 e = finding check_411729dea105_18.role true ↔ e.sameCase = true ∧
    e.identity check_411729dea105_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_411729dea105_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_411729dea105_18.office check_411729dea105_18.remit = .yes :=
  seen_iff check_411729dea105_18 e
example : tests check_411729dea105_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十二条（节选）　铁路运输企业应当按照规定公开涉及铁路安全相关事项的办理渠道、流程、期限和费用标准，公示办理单位及联系方式，派员对可能影响铁路安全的施工现场实行安全监督。
机构身份与应办事项记录
-/
def check_2defe9659d0d_12 : Rule :=
  ⟨"铁路运输企业", "按照规定公开涉及铁路安全相关事项的办理渠道、流程、期限和费用标准，公示办理单位及联系方式，派员对可能影响铁路安全的施工现场实行安全监督", .duty⟩
theorem rule_2defe9659d0d_12 (e : Evidence) :
    review check_2defe9659d0d_12 e = finding check_2defe9659d0d_12.role true ↔ e.sameCase = true ∧
    e.identity check_2defe9659d0d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2defe9659d0d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2defe9659d0d_12.office check_2defe9659d0d_12.remit = .yes :=
  seen_iff check_2defe9659d0d_12 e
example : tests check_2defe9659d0d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十八条（节选）　铁路运输企业或者铁路建设单位应当积极配合，及时提供相关技术资料。
机构身份与应办事项记录
-/
def check_2defe9659d0d_28 : Rule :=
  ⟨"铁路运输企业或者铁路建设单位", "积极配合，及时提供相关技术资料", .duty⟩
theorem rule_2defe9659d0d_28 (e : Evidence) :
    review check_2defe9659d0d_28 e = finding check_2defe9659d0d_28.role true ↔ e.sameCase = true ∧
    e.identity check_2defe9659d0d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2defe9659d0d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2defe9659d0d_28.office check_2defe9659d0d_28.remit = .yes :=
  seen_iff check_2defe9659d0d_28 e
example : tests check_2defe9659d0d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十一条（节选）　铁路运输企业应当根据铁路桥梁周边生产、生活环境，按照确保铁路设施设备安全的要求，对铁路桥梁下方铁路用地进行封闭管理或者保护性利用管理。
机构身份与应办事项记录
-/
def check_2defe9659d0d_31 : Rule :=
  ⟨"铁路运输企业", "根据铁路桥梁周边生产、生活环境，按照确保铁路设施设备安全的要求，对铁路桥梁下方铁路用地进行封闭管理或者保护性利用管理", .duty⟩
theorem rule_2defe9659d0d_31 (e : Evidence) :
    review check_2defe9659d0d_31 e = finding check_2defe9659d0d_31.role true ↔ e.sameCase = true ∧
    e.identity check_2defe9659d0d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2defe9659d0d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2defe9659d0d_31.office check_2defe9659d0d_31.remit = .yes :=
  seen_iff check_2defe9659d0d_31 e
example : tests check_2defe9659d0d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十七条（节选）　铁路线路安全保护区和安全保护区以外一百米范围内既有杆塔、烟囱等设施的产权人或者管理人应当加强管理，防止危及铁路安全。
机构身份与应办事项记录
-/
def check_2defe9659d0d_37 : Rule :=
  ⟨"铁路线路安全保护区和安全保护区以外一百米范围内既有杆塔、烟囱等设施的产权人或者管理人", "加强管理，防止危及铁路安全", .duty⟩
theorem rule_2defe9659d0d_37 (e : Evidence) :
    review check_2defe9659d0d_37 e = finding check_2defe9659d0d_37.role true ↔ e.sameCase = true ∧
    e.identity check_2defe9659d0d_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2defe9659d0d_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2defe9659d0d_37.office check_2defe9659d0d_37.remit = .yes :=
  seen_iff check_2defe9659d0d_37 e
example : tests check_2defe9659d0d_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十条（节选）　有关部门和铁路运输企业应当按规定对严重失信行为实施联合惩戒。
机构身份与应办事项记录
-/
def check_2defe9659d0d_50 : Rule :=
  ⟨"有关部门和铁路运输企业", "按规定对严重失信行为实施联合惩戒", .duty⟩
theorem rule_2defe9659d0d_50 (e : Evidence) :
    review check_2defe9659d0d_50 e = finding check_2defe9659d0d_50.role true ↔ e.sameCase = true ∧
    e.identity check_2defe9659d0d_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2defe9659d0d_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2defe9659d0d_50.office check_2defe9659d0d_50.remit = .yes :=
  seen_iff check_2defe9659d0d_50 e
example : tests check_2defe9659d0d_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四条（节选）　县级以上人民政府应当将防震减灾工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并建立与经济社会发展水平相适应的防震减灾投入增长机制。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_4 : Rule :=
  ⟨"县级以上人民政府", "将防震减灾工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并建立与经济社会发展水平相适应的防震减灾投入增长机制", .duty⟩
theorem rule_1bc0869c33b6_4 (e : Evidence) :
    review check_1bc0869c33b6_4 e = finding check_1bc0869c33b6_4.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_4.office check_1bc0869c33b6_4.remit = .yes :=
  seen_iff check_1bc0869c33b6_4 e
example : tests check_1bc0869c33b6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第六条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作由本级地震工作主管部门承担。
机构身份与职责记录
-/
def check_1bc0869c33b6_6 : Rule :=
  ⟨"县级以上人民政府抗震救灾指挥机构", "统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作由本级地震工作主管部门承担", .responsible⟩
theorem rule_1bc0869c33b6_6 (e : Evidence) :
    review check_1bc0869c33b6_6 e = finding check_1bc0869c33b6_6.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_6.office check_1bc0869c33b6_6.remit = .yes :=
  seen_iff check_1bc0869c33b6_6 e
example : tests check_1bc0869c33b6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第八条（节选）　各级人民政府应当组织开展防震减灾知识的宣传教育，建立健全防震减灾宣传教育的长效机制，增强公民的防震减灾意识，鼓励、引导志愿者参加防震减灾活动，提高全社会的防震减灾能力。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_8 : Rule :=
  ⟨"各级人民政府", "组织开展防震减灾知识的宣传教育，建立健全防震减灾宣传教育的长效机制，增强公民的防震减灾意识，鼓励、引导志愿者参加防震减灾活动，提高全社会的防震减灾能力", .duty⟩
theorem rule_1bc0869c33b6_8 (e : Evidence) :
    review check_1bc0869c33b6_8 e = finding check_1bc0869c33b6_8.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_8.office check_1bc0869c33b6_8.remit = .yes :=
  seen_iff check_1bc0869c33b6_8 e
example : tests check_1bc0869c33b6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十条（节选）　县级以上人民政府应当组织编制本行政区域防震减灾规划，将其列为本级人民政府的专项规划，并采取措施保证防震减灾规划的实施。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_10 : Rule :=
  ⟨"县级以上人民政府", "组织编制本行政区域防震减灾规划，将其列为本级人民政府的专项规划，并采取措施保证防震减灾规划的实施", .duty⟩
theorem rule_1bc0869c33b6_10 (e : Evidence) :
    review check_1bc0869c33b6_10 e = finding check_1bc0869c33b6_10.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_10.office check_1bc0869c33b6_10.remit = .yes :=
  seen_iff check_1bc0869c33b6_10 e
example : tests check_1bc0869c33b6_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十一条（节选）　县级以上人民政府地震工作主管部门应当根据上一级防震减灾规划和本行政区域实际情况，会同发展改革、民政、国土资源、住房城乡建设(规划)等有关部门组织编制本行政区域防震减灾规划，报本级人民政府批准后组织实施，并报上一级人民政府地震工作主管部门备案。
机构身份与应办事项记录
-/
def check_1bc0869c33b6_11 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门", "根据上一级防震减灾规划和本行政区域实际情况，会同发展改革、民政、国土资源、住房城乡建设(规划)等有关部门组织编制本行政区域防震减灾规划，报本级人民政府批准后组织实施，并报上一级人民政府地震工作主管部门备案", .duty⟩
theorem rule_1bc0869c33b6_11 (e : Evidence) :
    review check_1bc0869c33b6_11 e = finding check_1bc0869c33b6_11.role true ↔ e.sameCase = true ∧
    e.identity check_1bc0869c33b6_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bc0869c33b6_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bc0869c33b6_11.office check_1bc0869c33b6_11.remit = .yes :=
  seen_iff check_1bc0869c33b6_11 e
example : tests check_1bc0869c33b6_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
