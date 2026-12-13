import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十条（节选）　人事行政部门和有关主管部门、行业组织应当依托高等院校、科研院所、学术团体、大中型企业的培训机构，建立继续教育基地，完善继续教育实施网络，利用现代信息网络技术和现有教育资源，大力发展远程教育，办好远程教育网站。
机构身份与应办事项记录
-/
def check_580fd4d878e2_10 : Rule :=
  ⟨"人事行政部门和有关主管部门、行业组织", "依托高等院校、科研院所、学术团体、大中型企业的培训机构，建立继续教育基地，完善继续教育实施网络，利用现代信息网络技术和现有教育资源，大力发展远程教育，办好远程教育网站", .duty⟩
theorem rule_580fd4d878e2_10 (e : Evidence) :
    review check_580fd4d878e2_10 e = finding check_580fd4d878e2_10.role true ↔ e.sameCase = true ∧
    e.identity check_580fd4d878e2_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_580fd4d878e2_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_580fd4d878e2_10.office check_580fd4d878e2_10.remit = .yes :=
  seen_iff check_580fd4d878e2_10 e
example : tests check_580fd4d878e2_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十七条（节选）　各级财政部门应当将继续教育工作经费列入年度财政预算。
机构身份与应办事项记录
-/
def check_580fd4d878e2_17 : Rule :=
  ⟨"各级财政部门", "将继续教育工作经费列入年度财政预算", .duty⟩
theorem rule_580fd4d878e2_17 (e : Evidence) :
    review check_580fd4d878e2_17 e = finding check_580fd4d878e2_17.role true ↔ e.sameCase = true ∧
    e.identity check_580fd4d878e2_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_580fd4d878e2_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_580fd4d878e2_17.office check_580fd4d878e2_17.remit = .yes :=
  seen_iff check_580fd4d878e2_17 e
example : tests check_580fd4d878e2_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四条（节选）　各级人民政府及有关部门应当积极推行产品质量奖励制度。
机构身份与应办事项记录
-/
def check_1b117e7da3da_4 : Rule :=
  ⟨"各级人民政府及有关部门", "积极推行产品质量奖励制度", .duty⟩
theorem rule_1b117e7da3da_4 (e : Evidence) :
    review check_1b117e7da3da_4 e = finding check_1b117e7da3da_4.role true ↔ e.sameCase = true ∧
    e.identity check_1b117e7da3da_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b117e7da3da_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b117e7da3da_4.office check_1b117e7da3da_4.remit = .yes :=
  seen_iff check_1b117e7da3da_4 e
example : tests check_1b117e7da3da_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十七条（节选）　听证机构可以根据本条例和每次举行立法听证会的情况，制定具体的听证规则和会场纪律。
机构身份与可选事项记录
-/
def check_56df9d197ce4_17 : Rule :=
  ⟨"听证机构", "根据本条例和每次举行立法听证会的情况，制定具体的听证规则和会场纪律", .permission⟩
theorem rule_56df9d197ce4_17 (e : Evidence) :
    review check_56df9d197ce4_17 e = finding check_56df9d197ce4_17.role true ↔ e.sameCase = true ∧
    e.identity check_56df9d197ce4_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56df9d197ce4_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56df9d197ce4_17.office check_56df9d197ce4_17.remit = .yes :=
  seen_iff check_56df9d197ce4_17 e
example : tests check_56df9d197ce4_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十五条（节选）　常委会主任会议和常委会会议应当重视听证报告提出的意见和建议，将报告内容作为审查、修改地方性法规草案的重要依据。
机构身份与应办事项记录
-/
def check_56df9d197ce4_25 : Rule :=
  ⟨"常委会主任会议和常委会会议", "重视听证报告提出的意见和建议，将报告内容作为审查、修改地方性法规草案的重要依据", .duty⟩
theorem rule_56df9d197ce4_25 (e : Evidence) :
    review check_56df9d197ce4_25 e = finding check_56df9d197ce4_25.role true ↔ e.sameCase = true ∧
    e.identity check_56df9d197ce4_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56df9d197ce4_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56df9d197ce4_25.office check_56df9d197ce4_25.remit = .yes :=
  seen_iff check_56df9d197ce4_25 e
example : tests check_56df9d197ce4_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十二条（节选）　各级人民政府和有关部门应当构建亲清新型政商关系，建立政府和企业沟通机制，依法协调解决市场主体生产经营中的困难和问题。
机构身份与应办事项记录
-/
def check_5c38f80eb4a8_42 : Rule :=
  ⟨"各级人民政府和有关部门", "构建亲清新型政商关系，建立政府和企业沟通机制，依法协调解决市场主体生产经营中的困难和问题", .duty⟩
theorem rule_5c38f80eb4a8_42 (e : Evidence) :
    review check_5c38f80eb4a8_42 e = finding check_5c38f80eb4a8_42.role true ↔ e.sameCase = true ∧
    e.identity check_5c38f80eb4a8_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c38f80eb4a8_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c38f80eb4a8_42.office check_5c38f80eb4a8_42.remit = .yes :=
  seen_iff check_5c38f80eb4a8_42 e
example : tests check_5c38f80eb4a8_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十九条（节选）　消费者组织应当自收到消费者投诉之日起5日内作出是否受理的决定。
机构身份与应办事项记录
-/
def check_3bcca7453f14_29 : Rule :=
  ⟨"消费者组织", "自收到消费者投诉之日起5日内作出是否受理的决定", .duty⟩
theorem rule_3bcca7453f14_29 (e : Evidence) :
    review check_3bcca7453f14_29 e = finding check_3bcca7453f14_29.role true ↔ e.sameCase = true ∧
    e.identity check_3bcca7453f14_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3bcca7453f14_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3bcca7453f14_29.office check_3bcca7453f14_29.remit = .yes :=
  seen_iff check_3bcca7453f14_29 e
example : tests check_3bcca7453f14_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十五条（节选）　审计、财政部门应当按照国家有关规定，对政府投资设立或者接受政府补助、补贴的养老机构的资金使用情况进行监督，并依法向社会公布。
机构身份与应办事项记录
-/
def check_89febef5e369_45 : Rule :=
  ⟨"审计、财政部门", "按照国家有关规定，对政府投资设立或者接受政府补助、补贴的养老机构的资金使用情况进行监督，并依法向社会公布", .duty⟩
theorem rule_89febef5e369_45 (e : Evidence) :
    review check_89febef5e369_45 e = finding check_89febef5e369_45.role true ↔ e.sameCase = true ∧
    e.identity check_89febef5e369_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89febef5e369_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89febef5e369_45.office check_89febef5e369_45.remit = .yes :=
  seen_iff check_89febef5e369_45 e
example : tests check_89febef5e369_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第六条（节选）　各级人民政府应当引导和扶持发展多种形式的农业机械化服务组织，做好农业机械推广和服务工作。
机构身份与应办事项记录
-/
def check_7e82613b92be_6 : Rule :=
  ⟨"各级人民政府", "引导和扶持发展多种形式的农业机械化服务组织，做好农业机械推广和服务工作", .duty⟩
theorem rule_7e82613b92be_6 (e : Evidence) :
    review check_7e82613b92be_6 e = finding check_7e82613b92be_6.role true ↔ e.sameCase = true ∧
    e.identity check_7e82613b92be_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e82613b92be_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e82613b92be_6.office check_7e82613b92be_6.remit = .yes :=
  seen_iff check_7e82613b92be_6 e
example : tests check_7e82613b92be_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十条（节选）　县级以上人民政府应当鼓励、引导农业机械集约化生产，培育和规范农业机械销售、维修和作业等服务市场，扶持农业机械合作组织和专业户，加大对农村机耕道路、农业机械集中存放库棚等基础设施的建设和社会化服务的投入。
机构身份与应办事项记录
-/
def check_7e82613b92be_20 : Rule :=
  ⟨"县级以上人民政府", "鼓励、引导农业机械集约化生产，培育和规范农业机械销售、维修和作业等服务市场，扶持农业机械合作组织和专业户，加大对农村机耕道路、农业机械集中存放库棚等基础设施的建设和社会化服务的投入", .duty⟩
theorem rule_7e82613b92be_20 (e : Evidence) :
    review check_7e82613b92be_20 e = finding check_7e82613b92be_20.role true ↔ e.sameCase = true ∧
    e.identity check_7e82613b92be_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e82613b92be_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e82613b92be_20.office check_7e82613b92be_20.remit = .yes :=
  seen_iff check_7e82613b92be_20 e
example : tests check_7e82613b92be_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十一条（节选）　农业机械服务组织应当向农民、农业生产经营组织提供农业机械示范推广、实用技术培训、维修、信息、中介等社会化服务。
机构身份与应办事项记录
-/
def check_7e82613b92be_21 : Rule :=
  ⟨"农业机械服务组织", "向农民、农业生产经营组织提供农业机械示范推广、实用技术培训、维修、信息、中介等社会化服务", .duty⟩
theorem rule_7e82613b92be_21 (e : Evidence) :
    review check_7e82613b92be_21 e = finding check_7e82613b92be_21.role true ↔ e.sameCase = true ∧
    e.identity check_7e82613b92be_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e82613b92be_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e82613b92be_21.office check_7e82613b92be_21.remit = .yes :=
  seen_iff check_7e82613b92be_21 e
example : tests check_7e82613b92be_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十二条（节选）　县级以上人民政府及其农业机械行政主管部门应当建立和完善农业机械化信息网络，为农民和农业生产经营组织无偿提供农业机械产品供求、作业市场需求、新产品新技术推广和农业机械管理等信息服务。
机构身份与应办事项记录
-/
def check_7e82613b92be_22 : Rule :=
  ⟨"县级以上人民政府及其农业机械行政主管部门", "建立和完善农业机械化信息网络，为农民和农业生产经营组织无偿提供农业机械产品供求、作业市场需求、新产品新技术推广和农业机械管理等信息服务", .duty⟩
theorem rule_7e82613b92be_22 (e : Evidence) :
    review check_7e82613b92be_22 e = finding check_7e82613b92be_22.role true ↔ e.sameCase = true ∧
    e.identity check_7e82613b92be_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e82613b92be_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e82613b92be_22.office check_7e82613b92be_22.remit = .yes :=
  seen_iff check_7e82613b92be_22 e
example : tests check_7e82613b92be_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十三条（节选）　县级以上人民政府农业机械行政主管部门应当鼓励和扶持农村集体经济组织以及其他单位、个人兴办多种形式的农业机械服务组织和专业合作组织，开展农业机械社会化服务。
机构身份与应办事项记录
-/
def check_7e82613b92be_23 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门", "鼓励和扶持农村集体经济组织以及其他单位、个人兴办多种形式的农业机械服务组织和专业合作组织，开展农业机械社会化服务", .duty⟩
theorem rule_7e82613b92be_23 (e : Evidence) :
    review check_7e82613b92be_23 e = finding check_7e82613b92be_23.role true ↔ e.sameCase = true ∧
    e.identity check_7e82613b92be_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e82613b92be_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e82613b92be_23.office check_7e82613b92be_23.remit = .yes :=
  seen_iff check_7e82613b92be_23 e
example : tests check_7e82613b92be_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十八条（节选）　县级以上人民政府农业机械行政主管部门应当对农业机械跨行政区域作业进行协调和服务管理，支持农业机械跨行政区域作业。
机构身份与应办事项记录
-/
def check_7e82613b92be_28 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门", "对农业机械跨行政区域作业进行协调和服务管理，支持农业机械跨行政区域作业", .duty⟩
theorem rule_7e82613b92be_28 (e : Evidence) :
    review check_7e82613b92be_28 e = finding check_7e82613b92be_28.role true ↔ e.sameCase = true ∧
    e.identity check_7e82613b92be_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e82613b92be_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e82613b92be_28.office check_7e82613b92be_28.remit = .yes :=
  seen_iff check_7e82613b92be_28 e
example : tests check_7e82613b92be_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第六条（节选）　县级人民政府交通运输主管部门负责本行政区域内的农村公路工作，其所属的公路管理机构具体承担农村公路管理和养护工作。
机构身份与职责记录
-/
def check_3fc55f51e8dd_6 : Rule :=
  ⟨"县级人民政府交通运输主管部门", "本行政区域内的农村公路工作，其所属的公路管理机构具体承担农村公路管理和养护工作", .responsible⟩
theorem rule_3fc55f51e8dd_6 (e : Evidence) :
    review check_3fc55f51e8dd_6 e = finding check_3fc55f51e8dd_6.role true ↔ e.sameCase = true ∧
    e.identity check_3fc55f51e8dd_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fc55f51e8dd_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fc55f51e8dd_6.office check_3fc55f51e8dd_6.remit = .yes :=
  seen_iff check_3fc55f51e8dd_6 e
example : tests check_3fc55f51e8dd_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第七条（节选）　劳动保障行政部门应当加强对违反劳动合同制度行为的监督检查，建立健全举报投诉制度，切实保障劳动合同当事人的合法权益。
机构身份与应办事项记录
-/
def check_99e644f36e45_7 : Rule :=
  ⟨"劳动保障行政部门", "加强对违反劳动合同制度行为的监督检查，建立健全举报投诉制度，切实保障劳动合同当事人的合法权益", .duty⟩
theorem rule_99e644f36e45_7 (e : Evidence) :
    review check_99e644f36e45_7 e = finding check_99e644f36e45_7.role true ↔ e.sameCase = true ∧
    e.identity check_99e644f36e45_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e644f36e45_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e644f36e45_7.office check_99e644f36e45_7.remit = .yes :=
  seen_iff check_99e644f36e45_7 e
example : tests check_99e644f36e45_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第九条（节选）　用人单位应当能够支付劳动报酬，缴纳社会保险费，提供劳动保护条件，并能够独立承担相应的民事责任。
机构身份与应办事项记录
-/
def check_99e644f36e45_9 : Rule :=
  ⟨"用人单位", "能够支付劳动报酬，缴纳社会保险费，提供劳动保护条件，并能够独立承担相应的民事责任", .duty⟩
theorem rule_99e644f36e45_9 (e : Evidence) :
    review check_99e644f36e45_9 e = finding check_99e644f36e45_9.role true ↔ e.sameCase = true ∧
    e.identity check_99e644f36e45_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e644f36e45_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e644f36e45_9.office check_99e644f36e45_9.remit = .yes :=
  seen_iff check_99e644f36e45_9 e
example : tests check_99e644f36e45_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十三条（节选）　用人单位应当自签订劳动合同之日起十五日内，到县级以上人民政府劳动保障行政部门办理用工登记。
机构身份与应办事项记录
-/
def check_99e644f36e45_13 : Rule :=
  ⟨"用人单位", "自签订劳动合同之日起十五日内，到县级以上人民政府劳动保障行政部门办理用工登记", .duty⟩
theorem rule_99e644f36e45_13 (e : Evidence) :
    review check_99e644f36e45_13 e = finding check_99e644f36e45_13.role true ↔ e.sameCase = true ∧
    e.identity check_99e644f36e45_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e644f36e45_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e644f36e45_13.office check_99e644f36e45_13.remit = .yes :=
  seen_iff check_99e644f36e45_13 e
example : tests check_99e644f36e45_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十八条（节选）　用人单位应当自解除或者终止劳动合同之日起五日内，向劳动者出具解除或者终止劳动合同的证明，并在劳动者履行完必要手续之日起十日内，办结劳动者档案转移、社会保险等手续。
机构身份与应办事项记录
-/
def check_99e644f36e45_38 : Rule :=
  ⟨"用人单位", "自解除或者终止劳动合同之日起五日内，向劳动者出具解除或者终止劳动合同的证明，并在劳动者履行完必要手续之日起十日内，办结劳动者档案转移、社会保险等手续", .duty⟩
theorem rule_99e644f36e45_38 (e : Evidence) :
    review check_99e644f36e45_38 e = finding check_99e644f36e45_38.role true ↔ e.sameCase = true ∧
    e.identity check_99e644f36e45_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e644f36e45_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e644f36e45_38.office check_99e644f36e45_38.remit = .yes :=
  seen_iff check_99e644f36e45_38 e
example : tests check_99e644f36e45_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十一条（节选）　用人单位应当自解除或者终止劳动合同之日起十五日内，一次性支付劳动者经济补偿金。
机构身份与应办事项记录
-/
def check_99e644f36e45_41 : Rule :=
  ⟨"用人单位", "自解除或者终止劳动合同之日起十五日内，一次性支付劳动者经济补偿金", .duty⟩
theorem rule_99e644f36e45_41 (e : Evidence) :
    review check_99e644f36e45_41 e = finding check_99e644f36e45_41.role true ↔ e.sameCase = true ∧
    e.identity check_99e644f36e45_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e644f36e45_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e644f36e45_41.office check_99e644f36e45_41.remit = .yes :=
  seen_iff check_99e644f36e45_41 e
example : tests check_99e644f36e45_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十四条（节选）　用人单位应当按照非全日制劳动合同的约定，按时足额支付劳动者的工资。
机构身份与应办事项记录
-/
def check_99e644f36e45_44 : Rule :=
  ⟨"用人单位", "按照非全日制劳动合同的约定，按时足额支付劳动者的工资", .duty⟩
theorem rule_99e644f36e45_44 (e : Evidence) :
    review check_99e644f36e45_44 e = finding check_99e644f36e45_44.role true ↔ e.sameCase = true ∧
    e.identity check_99e644f36e45_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e644f36e45_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e644f36e45_44.office check_99e644f36e45_44.remit = .yes :=
  seen_iff check_99e644f36e45_44 e
example : tests check_99e644f36e45_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第五条（节选）　地方各级人民政府应当加强市场管理，采取措施，制止不正当竞争行为，为公平竞争创造良好的环境和条件。
机构身份与应办事项记录
-/
def check_3d6bc906a97c_5 : Rule :=
  ⟨"地方各级人民政府", "加强市场管理，采取措施，制止不正当竞争行为，为公平竞争创造良好的环境和条件", .duty⟩
theorem rule_3d6bc906a97c_5 (e : Evidence) :
    review check_3d6bc906a97c_5 e = finding check_3d6bc906a97c_5.role true ↔ e.sameCase = true ∧
    e.identity check_3d6bc906a97c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d6bc906a97c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d6bc906a97c_5.office check_3d6bc906a97c_5.remit = .yes :=
  seen_iff check_3d6bc906a97c_5 e
example : tests check_3d6bc906a97c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十五条（节选）　地方各级政府及其所属部门不得滥用行政权力，限定他人购买其指定的经营者的商品，限制其他经营者正当的经营活动。
机构身份与禁止事项记录
-/
def check_3d6bc906a97c_25 : Rule :=
  ⟨"地方各级政府及其所属部门", "滥用行政权力，限定他人购买其指定的经营者的商品，限制其他经营者正当的经营活动", .prohibition⟩
theorem rule_3d6bc906a97c_25 (e : Evidence) :
    review check_3d6bc906a97c_25 e = finding check_3d6bc906a97c_25.role true ↔ e.sameCase = true ∧
    e.identity check_3d6bc906a97c_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d6bc906a97c_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d6bc906a97c_25.office check_3d6bc906a97c_25.remit = .yes :=
  seen_iff check_3d6bc906a97c_25 e
example : tests check_3d6bc906a97c_25 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第五条（节选）　各级人民政府应当加强对中医工作的领导，坚持中西医并重的方针，将发展中医事业纳入经济和社会发展规划，并采取相应措施，为发展中医事业提供条件和保障。
机构身份与应办事项记录
-/
def check_b10012f1c9bd_5 : Rule :=
  ⟨"各级人民政府", "加强对中医工作的领导，坚持中西医并重的方针，将发展中医事业纳入经济和社会发展规划，并采取相应措施，为发展中医事业提供条件和保障", .duty⟩
theorem rule_b10012f1c9bd_5 (e : Evidence) :
    review check_b10012f1c9bd_5 e = finding check_b10012f1c9bd_5.role true ↔ e.sameCase = true ∧
    e.identity check_b10012f1c9bd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10012f1c9bd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10012f1c9bd_5.office check_b10012f1c9bd_5.remit = .yes :=
  seen_iff check_b10012f1c9bd_5 e
example : tests check_b10012f1c9bd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十条（节选）　县级以上人民政府卫生行政部门应当做好挖掘、整理、研究、利用中医文献和民间验方、秘方工作，加强疑难病医案的收集和研究，提高和推广确有独特疗效的中医诊疗技术，并在资金、人员等方面予以保证。
机构身份与应办事项记录
-/
def check_b10012f1c9bd_10 : Rule :=
  ⟨"县级以上人民政府卫生行政部门", "做好挖掘、整理、研究、利用中医文献和民间验方、秘方工作，加强疑难病医案的收集和研究，提高和推广确有独特疗效的中医诊疗技术，并在资金、人员等方面予以保证", .duty⟩
theorem rule_b10012f1c9bd_10 (e : Evidence) :
    review check_b10012f1c9bd_10 e = finding check_b10012f1c9bd_10.role true ↔ e.sameCase = true ∧
    e.identity check_b10012f1c9bd_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10012f1c9bd_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10012f1c9bd_10.office check_b10012f1c9bd_10.remit = .yes :=
  seen_iff check_b10012f1c9bd_10 e
example : tests check_b10012f1c9bd_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十二条（节选）　各级人民政府应当将发展中医专项经费纳入财政预算，增加中医事业费的投入，保证中医事业费的适度增长。
机构身份与应办事项记录
-/
def check_b10012f1c9bd_12 : Rule :=
  ⟨"各级人民政府", "将发展中医专项经费纳入财政预算，增加中医事业费的投入，保证中医事业费的适度增长", .duty⟩
theorem rule_b10012f1c9bd_12 (e : Evidence) :
    review check_b10012f1c9bd_12 e = finding check_b10012f1c9bd_12.role true ↔ e.sameCase = true ∧
    e.identity check_b10012f1c9bd_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10012f1c9bd_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10012f1c9bd_12.office check_b10012f1c9bd_12.remit = .yes :=
  seen_iff check_b10012f1c9bd_12 e
example : tests check_b10012f1c9bd_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十二条（节选）　各级人民政府应当把中医科研纳入科技发展规划，加强中医科研机构建设，扶持中医理论的研究，加快中医科技成果的推广、应用和转化。
机构身份与应办事项记录
-/
def check_b10012f1c9bd_32 : Rule :=
  ⟨"各级人民政府", "把中医科研纳入科技发展规划，加强中医科研机构建设，扶持中医理论的研究，加快中医科技成果的推广、应用和转化", .duty⟩
theorem rule_b10012f1c9bd_32 (e : Evidence) :
    review check_b10012f1c9bd_32 e = finding check_b10012f1c9bd_32.role true ↔ e.sameCase = true ∧
    e.identity check_b10012f1c9bd_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10012f1c9bd_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10012f1c9bd_32.office check_b10012f1c9bd_32.remit = .yes :=
  seen_iff check_b10012f1c9bd_32 e
example : tests check_b10012f1c9bd_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十三条（节选）　县级以上人民政府卫生行政部门应当按照国家和自治区的有关规定，根据本地区中医资源和人才优势，积极开展国际间、地区间中医对外交流与合作，建立双边多边合作关系，促进学术、技术和人才交流。
机构身份与应办事项记录
-/
def check_b10012f1c9bd_33 : Rule :=
  ⟨"县级以上人民政府卫生行政部门", "按照国家和自治区的有关规定，根据本地区中医资源和人才优势，积极开展国际间、地区间中医对外交流与合作，建立双边多边合作关系，促进学术、技术和人才交流", .duty⟩
theorem rule_b10012f1c9bd_33 (e : Evidence) :
    review check_b10012f1c9bd_33 e = finding check_b10012f1c9bd_33.role true ↔ e.sameCase = true ∧
    e.identity check_b10012f1c9bd_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10012f1c9bd_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10012f1c9bd_33.office check_b10012f1c9bd_33.remit = .yes :=
  seen_iff check_b10012f1c9bd_33 e
example : tests check_b10012f1c9bd_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十七条（节选）　县级以上人民政府应当统筹安排资金，用于高标准农田建设、土地综合整治、耕地保护补偿等工作。
机构身份与应办事项记录
-/
def check_ff1f1d0a0ad6_27 : Rule :=
  ⟨"县级以上人民政府", "统筹安排资金，用于高标准农田建设、土地综合整治、耕地保护补偿等工作", .duty⟩
theorem rule_ff1f1d0a0ad6_27 (e : Evidence) :
    review check_ff1f1d0a0ad6_27 e = finding check_ff1f1d0a0ad6_27.role true ↔ e.sameCase = true ∧
    e.identity check_ff1f1d0a0ad6_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff1f1d0a0ad6_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff1f1d0a0ad6_27.office check_ff1f1d0a0ad6_27.remit = .yes :=
  seen_iff check_ff1f1d0a0ad6_27 e
example : tests check_ff1f1d0a0ad6_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十七条（节选）　县级以上人民政府应当采取措施，确保土地利用总体规划确定的本行政区域内基本农田的数量不减少。
机构身份与应办事项记录
-/
def check_8cc958491582_17 : Rule :=
  ⟨"县级以上人民政府", "采取措施，确保土地利用总体规划确定的本行政区域内基本农田的数量不减少", .duty⟩
theorem rule_8cc958491582_17 (e : Evidence) :
    review check_8cc958491582_17 e = finding check_8cc958491582_17.role true ↔ e.sameCase = true ∧
    e.identity check_8cc958491582_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cc958491582_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cc958491582_17.office check_8cc958491582_17.remit = .yes :=
  seen_iff check_8cc958491582_17 e
example : tests check_8cc958491582_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十九条（节选）　县级以上人民政府应当建立基本农田保护监督检查制度，定期组织土地行政主管部门、农业行政主管部门以及其他有关部门对基本农田保护情况进行检查，并将检查情况书面报告上一级人民政府。
机构身份与应办事项记录
-/
def check_8cc958491582_19 : Rule :=
  ⟨"县级以上人民政府", "建立基本农田保护监督检查制度，定期组织土地行政主管部门、农业行政主管部门以及其他有关部门对基本农田保护情况进行检查，并将检查情况书面报告上一级人民政府", .duty⟩
theorem rule_8cc958491582_19 (e : Evidence) :
    review check_8cc958491582_19 e = finding check_8cc958491582_19.role true ↔ e.sameCase = true ∧
    e.identity check_8cc958491582_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cc958491582_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cc958491582_19.office check_8cc958491582_19.remit = .yes :=
  seen_iff check_8cc958491582_19 e
example : tests check_8cc958491582_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第五条（节选）　各级人民政府应当鼓励和支持农业技术推广机构、农业科研单位、有关学校、群众性科技服务组织、农业生产经营组织和农业技术人员，按照有关规定，开展多层次、多渠道、多形式的技术开发、技术转让、技术服务活动，搞活农业技术市场。
机构身份与应办事项记录
-/
def check_70da0b228b39_5 : Rule :=
  ⟨"各级人民政府", "鼓励和支持农业技术推广机构、农业科研单位、有关学校、群众性科技服务组织、农业生产经营组织和农业技术人员，按照有关规定，开展多层次、多渠道、多形式的技术开发、技术转让、技术服务活动，搞活农业技术市场", .duty⟩
theorem rule_70da0b228b39_5 (e : Evidence) :
    review check_70da0b228b39_5 e = finding check_70da0b228b39_5.role true ↔ e.sameCase = true ∧
    e.identity check_70da0b228b39_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70da0b228b39_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70da0b228b39_5.office check_70da0b228b39_5.remit = .yes :=
  seen_iff check_70da0b228b39_5 e
example : tests check_70da0b228b39_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十条（节选）　各级国家农业技术推广机构应当履行本办法第八条规定的公益性职责，向农业劳动者和农业生产经营组织推广农业技术，实行无偿服务。
机构身份与应办事项记录
-/
def check_70da0b228b39_20 : Rule :=
  ⟨"各级国家农业技术推广机构", "履行本办法第八条规定的公益性职责，向农业劳动者和农业生产经营组织推广农业技术，实行无偿服务", .duty⟩
theorem rule_70da0b228b39_20 (e : Evidence) :
    review check_70da0b228b39_20 e = finding check_70da0b228b39_20.role true ↔ e.sameCase = true ∧
    e.identity check_70da0b228b39_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70da0b228b39_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70da0b228b39_20.office check_70da0b228b39_20.remit = .yes :=
  seen_iff check_70da0b228b39_20 e
example : tests check_70da0b228b39_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十一条（节选）　各级人民政府应当逐步提高对农业技术推广的资金投入，使该项资金逐年增长。
机构身份与应办事项记录
-/
def check_70da0b228b39_21 : Rule :=
  ⟨"各级人民政府", "逐步提高对农业技术推广的资金投入，使该项资金逐年增长", .duty⟩
theorem rule_70da0b228b39_21 (e : Evidence) :
    review check_70da0b228b39_21 e = finding check_70da0b228b39_21.role true ↔ e.sameCase = true ∧
    e.identity check_70da0b228b39_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70da0b228b39_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70da0b228b39_21.office check_70da0b228b39_21.remit = .yes :=
  seen_iff check_70da0b228b39_21 e
example : tests check_70da0b228b39_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十六条（节选）　各级人民政府应当采取措施，努力改善国家农业技术推广人员的工作、学习和生活条件。
机构身份与应办事项记录
-/
def check_70da0b228b39_26 : Rule :=
  ⟨"各级人民政府", "采取措施，努力改善国家农业技术推广人员的工作、学习和生活条件", .duty⟩
theorem rule_70da0b228b39_26 (e : Evidence) :
    review check_70da0b228b39_26 e = finding check_70da0b228b39_26.role true ↔ e.sameCase = true ∧
    e.identity check_70da0b228b39_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70da0b228b39_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70da0b228b39_26.office check_70da0b228b39_26.remit = .yes :=
  seen_iff check_70da0b228b39_26 e
example : tests check_70da0b228b39_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十条（节选）　国家农业技术推广机构以外的单位可以开展有利于促进农业生产发展和农业技术推广工作的经营服务活动。
机构身份与可选事项记录
-/
def check_70da0b228b39_30 : Rule :=
  ⟨"国家农业技术推广机构以外的单位", "开展有利于促进农业生产发展和农业技术推广工作的经营服务活动", .permission⟩
theorem rule_70da0b228b39_30 (e : Evidence) :
    review check_70da0b228b39_30 e = finding check_70da0b228b39_30.role true ↔ e.sameCase = true ∧
    e.identity check_70da0b228b39_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70da0b228b39_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70da0b228b39_30.office check_70da0b228b39_30.remit = .yes :=
  seen_iff check_70da0b228b39_30 e
example : tests check_70da0b228b39_30 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十六条（节选）　各级人民政府及其有关部门应当对归侨、侨眷及其子女的就业给予照顾，提供必要的指导和服务。
机构身份与应办事项记录
-/
def check_a65552261a7d_16 : Rule :=
  ⟨"各级人民政府及其有关部门", "对归侨、侨眷及其子女的就业给予照顾，提供必要的指导和服务", .duty⟩
theorem rule_a65552261a7d_16 (e : Evidence) :
    review check_a65552261a7d_16 e = finding check_a65552261a7d_16.role true ↔ e.sameCase = true ∧
    e.identity check_a65552261a7d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a65552261a7d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a65552261a7d_16.office check_a65552261a7d_16.remit = .yes :=
  seen_iff check_a65552261a7d_16 e
example : tests check_a65552261a7d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十一条（节选）　各级人民政府及其有关行政部门应当对优秀教师给予表彰和奖励。
机构身份与应办事项记录
-/
def check_0b1039559448_11 : Rule :=
  ⟨"各级人民政府及其有关行政部门", "对优秀教师给予表彰和奖励", .duty⟩
theorem rule_0b1039559448_11 (e : Evidence) :
    review check_0b1039559448_11 e = finding check_0b1039559448_11.role true ↔ e.sameCase = true ∧
    e.identity check_0b1039559448_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b1039559448_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b1039559448_11.office check_0b1039559448_11.remit = .yes :=
  seen_iff check_0b1039559448_11 e
example : tests check_0b1039559448_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十七条（节选）　教育行政部门、学校和其他教育机构应当保证按时、足额缴纳教师的住房公积金。
机构身份与应办事项记录
-/
def check_0b1039559448_17 : Rule :=
  ⟨"教育行政部门、学校和其他教育机构", "保证按时、足额缴纳教师的住房公积金", .duty⟩
theorem rule_0b1039559448_17 (e : Evidence) :
    review check_0b1039559448_17 e = finding check_0b1039559448_17.role true ↔ e.sameCase = true ∧
    e.identity check_0b1039559448_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b1039559448_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b1039559448_17.office check_0b1039559448_17.remit = .yes :=
  seen_iff check_0b1039559448_17 e
example : tests check_0b1039559448_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十九条（节选）　学校和其他教育机构应当定期组织教师进行健康检查，适当安排教师疗养，所需费用分别由各级人民政府和办学部门予以保障。
机构身份与应办事项记录
-/
def check_0b1039559448_19 : Rule :=
  ⟨"学校和其他教育机构", "定期组织教师进行健康检查，适当安排教师疗养，所需费用分别由各级人民政府和办学部门予以保障", .duty⟩
theorem rule_0b1039559448_19 (e : Evidence) :
    review check_0b1039559448_19 e = finding check_0b1039559448_19.role true ↔ e.sameCase = true ∧
    e.identity check_0b1039559448_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b1039559448_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b1039559448_19.office check_0b1039559448_19.remit = .yes :=
  seen_iff check_0b1039559448_19 e
example : tests check_0b1039559448_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第四条（节选）　县级以上人民政府应当将文物保护事业纳入本级国民经济和社会发展规划、土地利用总体规划和城乡建设规划，将文物保护事业所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_c16c85cf3155_4 : Rule :=
  ⟨"县级以上人民政府", "将文物保护事业纳入本级国民经济和社会发展规划、土地利用总体规划和城乡建设规划，将文物保护事业所需经费列入本级财政预算", .duty⟩
theorem rule_c16c85cf3155_4 (e : Evidence) :
    review check_c16c85cf3155_4 e = finding check_c16c85cf3155_4.role true ↔ e.sameCase = true ∧
    e.identity check_c16c85cf3155_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c16c85cf3155_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c16c85cf3155_4.office check_c16c85cf3155_4.remit = .yes :=
  seen_iff check_c16c85cf3155_4 e
example : tests check_c16c85cf3155_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第五条（节选）　地方各级人民政府应当加强对标准化工作的领导，将标准化工作纳入国民经济和社会发展计划。
机构身份与应办事项记录
-/
def check_f50ca03f939c_5 : Rule :=
  ⟨"地方各级人民政府", "加强对标准化工作的领导，将标准化工作纳入国民经济和社会发展计划", .duty⟩
theorem rule_f50ca03f939c_5 (e : Evidence) :
    review check_f50ca03f939c_5 e = finding check_f50ca03f939c_5.role true ↔ e.sameCase = true ∧
    e.identity check_f50ca03f939c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f50ca03f939c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f50ca03f939c_5.office check_f50ca03f939c_5.remit = .yes :=
  seen_iff check_f50ca03f939c_5 e
example : tests check_f50ca03f939c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三条（节选）　县级以上人民政府应当加强对市容环境卫生管理工作的领导，把市容环境卫生事业纳入国民经济和社会发展规划，完善市容环境卫生设施，保障市容环境卫生事业经费。
机构身份与应办事项记录
-/
def check_788d88d6087e_3 : Rule :=
  ⟨"县级以上人民政府", "加强对市容环境卫生管理工作的领导，把市容环境卫生事业纳入国民经济和社会发展规划，完善市容环境卫生设施，保障市容环境卫生事业经费", .duty⟩
theorem rule_788d88d6087e_3 (e : Evidence) :
    review check_788d88d6087e_3 e = finding check_788d88d6087e_3.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_3.office check_788d88d6087e_3.remit = .yes :=
  seen_iff check_788d88d6087e_3 e
example : tests check_788d88d6087e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第五条（节选）　各级人民政府应当加强市容环境卫生科学知识的宣传教育，提高公民的市容环境卫生意识。
机构身份与应办事项记录
-/
def check_788d88d6087e_5 : Rule :=
  ⟨"各级人民政府", "加强市容环境卫生科学知识的宣传教育，提高公民的市容环境卫生意识", .duty⟩
theorem rule_788d88d6087e_5 (e : Evidence) :
    review check_788d88d6087e_5 e = finding check_788d88d6087e_5.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_5.office check_788d88d6087e_5.remit = .yes :=
  seen_iff check_788d88d6087e_5 e
example : tests check_788d88d6087e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十条（节选）　县级以上人民政府应当将环境卫生设施建设纳入城市总体规划，使环境卫生设施的规划、建设与城市人口增长、城市发展趋势以及市容环境卫生管理技术的更新相协调。
机构身份与应办事项记录
-/
def check_788d88d6087e_10 : Rule :=
  ⟨"县级以上人民政府", "将环境卫生设施建设纳入城市总体规划，使环境卫生设施的规划、建设与城市人口增长、城市发展趋势以及市容环境卫生管理技术的更新相协调", .duty⟩
theorem rule_788d88d6087e_10 (e : Evidence) :
    review check_788d88d6087e_10 e = finding check_788d88d6087e_10.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_10.office check_788d88d6087e_10.remit = .yes :=
  seen_iff check_788d88d6087e_10 e
example : tests check_788d88d6087e_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十五条（节选）　市容环境卫生行政主管部门应当会同政府有关部门组织编制市容环境卫生设施建设专业规划、环境卫生设施建设定额指标和设置标准，报人民政府批准后实施。
机构身份与应办事项记录
-/
def check_788d88d6087e_15 : Rule :=
  ⟨"市容环境卫生行政主管部门", "会同政府有关部门组织编制市容环境卫生设施建设专业规划、环境卫生设施建设定额指标和设置标准，报人民政府批准后实施", .duty⟩
theorem rule_788d88d6087e_15 (e : Evidence) :
    review check_788d88d6087e_15 e = finding check_788d88d6087e_15.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_15.office check_788d88d6087e_15.remit = .yes :=
  seen_iff check_788d88d6087e_15 e
example : tests check_788d88d6087e_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十五条（节选）　县级以上人民政府应当向社会公开市容环境卫生作业项目，对所有的公开项目实行招标。
机构身份与应办事项记录
-/
def check_788d88d6087e_35 : Rule :=
  ⟨"县级以上人民政府", "向社会公开市容环境卫生作业项目，对所有的公开项目实行招标", .duty⟩
theorem rule_788d88d6087e_35 (e : Evidence) :
    review check_788d88d6087e_35 e = finding check_788d88d6087e_35.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_35.office check_788d88d6087e_35.remit = .yes :=
  seen_iff check_788d88d6087e_35 e
example : tests check_788d88d6087e_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十六条（节选）　市容环境卫生作业企业应当执行城市市容环境卫生标准，遵守作业规范，履行合同约定的清扫、收集、运输和处理废弃物的事项。
机构身份与应办事项记录
-/
def check_788d88d6087e_36 : Rule :=
  ⟨"市容环境卫生作业企业", "执行城市市容环境卫生标准，遵守作业规范，履行合同约定的清扫、收集、运输和处理废弃物的事项", .duty⟩
theorem rule_788d88d6087e_36 (e : Evidence) :
    review check_788d88d6087e_36 e = finding check_788d88d6087e_36.role true ↔ e.sameCase = true ∧
    e.identity check_788d88d6087e_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_788d88d6087e_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_788d88d6087e_36.office check_788d88d6087e_36.remit = .yes :=
  seen_iff check_788d88d6087e_36 e
example : tests check_788d88d6087e_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十条（节选）　建设工程勘察、设计单位必须按照工程建设强制性标准进行勘察、设计，并对其勘察、设计的质量负责。
机构身份与应办事项记录
-/
def check_6ee58cbdb214_20 : Rule :=
  ⟨"建设工程勘察、设计单位", "按照工程建设强制性标准进行勘察、设计，并对其勘察、设计的质量负责", .duty⟩
theorem rule_6ee58cbdb214_20 (e : Evidence) :
    review check_6ee58cbdb214_20 e = finding check_6ee58cbdb214_20.role true ↔ e.sameCase = true ∧
    e.identity check_6ee58cbdb214_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ee58cbdb214_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ee58cbdb214_20.office check_6ee58cbdb214_20.remit = .yes :=
  seen_iff check_6ee58cbdb214_20 e
example : tests check_6ee58cbdb214_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十条（节选）　具有相应建设工程监理资质的建设工程勘察、设计单位不得监理与工程施工单位有隶属关系或者其他利害关系的建设工程。
机构身份与禁止事项记录
-/
def check_6ee58cbdb214_30 : Rule :=
  ⟨"具有相应建设工程监理资质的建设工程勘察、设计单位", "监理与工程施工单位有隶属关系或者其他利害关系的建设工程", .prohibition⟩
theorem rule_6ee58cbdb214_30 (e : Evidence) :
    review check_6ee58cbdb214_30 e = finding check_6ee58cbdb214_30.role true ↔ e.sameCase = true ∧
    e.identity check_6ee58cbdb214_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ee58cbdb214_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ee58cbdb214_30.office check_6ee58cbdb214_30.remit = .yes :=
  seen_iff check_6ee58cbdb214_30 e
example : tests check_6ee58cbdb214_30 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十一条（节选）　建设行政主管部门应当会同其他有关主管部门加强对建设工程勘察、设计质量的监督检查，并向社会公布检查结果。
机构身份与应办事项记录
-/
def check_6ee58cbdb214_31 : Rule :=
  ⟨"建设行政主管部门", "会同其他有关主管部门加强对建设工程勘察、设计质量的监督检查，并向社会公布检查结果", .duty⟩
theorem rule_6ee58cbdb214_31 (e : Evidence) :
    review check_6ee58cbdb214_31 e = finding check_6ee58cbdb214_31.role true ↔ e.sameCase = true ∧
    e.identity check_6ee58cbdb214_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ee58cbdb214_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ee58cbdb214_31.office check_6ee58cbdb214_31.remit = .yes :=
  seen_iff check_6ee58cbdb214_31 e
example : tests check_6ee58cbdb214_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十八条（节选）　技术市场主管部门应当依照法律、法规、规章的有关规定，对技术合同和有关材料进行审查和认定登记。
机构身份与应办事项记录
-/
def check_3a00ab540ea8_18 : Rule :=
  ⟨"技术市场主管部门", "依照法律、法规、规章的有关规定，对技术合同和有关材料进行审查和认定登记", .duty⟩
theorem rule_3a00ab540ea8_18 (e : Evidence) :
    review check_3a00ab540ea8_18 e = finding check_3a00ab540ea8_18.role true ↔ e.sameCase = true ∧
    e.identity check_3a00ab540ea8_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a00ab540ea8_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a00ab540ea8_18.office check_3a00ab540ea8_18.remit = .yes :=
  seen_iff check_3a00ab540ea8_18 e
example : tests check_3a00ab540ea8_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十二条（节选）　技术交易机构可以凭技术合同登记证明，从技术交易净收入中按适当比例提取一定金额，用于奖励直接参与该项目研究的科技人员和促成技术交易的有功人员。
机构身份与可选事项记录
-/
def check_3a00ab540ea8_22 : Rule :=
  ⟨"技术交易机构", "凭技术合同登记证明，从技术交易净收入中按适当比例提取一定金额，用于奖励直接参与该项目研究的科技人员和促成技术交易的有功人员", .permission⟩
theorem rule_3a00ab540ea8_22 (e : Evidence) :
    review check_3a00ab540ea8_22 e = finding check_3a00ab540ea8_22.role true ↔ e.sameCase = true ∧
    e.identity check_3a00ab540ea8_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a00ab540ea8_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a00ab540ea8_22.office check_3a00ab540ea8_22.remit = .yes :=
  seen_iff check_3a00ab540ea8_22 e
example : tests check_3a00ab540ea8_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第五条（节选）　县级以上人民政府应当设立教育督导机构。
机构身份与应办事项记录
-/
def check_333fa1257d65_5 : Rule :=
  ⟨"县级以上人民政府", "设立教育督导机构", .duty⟩
theorem rule_333fa1257d65_5 (e : Evidence) :
    review check_333fa1257d65_5 e = finding check_333fa1257d65_5.role true ↔ e.sameCase = true ∧
    e.identity check_333fa1257d65_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_333fa1257d65_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_333fa1257d65_5.office check_333fa1257d65_5.remit = .yes :=
  seen_iff check_333fa1257d65_5 e
example : tests check_333fa1257d65_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第六条（节选）　县级以上人民政府应当根据教育督导机构的职责和任务，配备教育督导人员，保障办公条件和督导经费。
机构身份与应办事项记录
-/
def check_333fa1257d65_6 : Rule :=
  ⟨"县级以上人民政府", "根据教育督导机构的职责和任务，配备教育督导人员，保障办公条件和督导经费", .duty⟩
theorem rule_333fa1257d65_6 (e : Evidence) :
    review check_333fa1257d65_6 e = finding check_333fa1257d65_6.role true ↔ e.sameCase = true ∧
    e.identity check_333fa1257d65_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_333fa1257d65_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_333fa1257d65_6.office check_333fa1257d65_6.remit = .yes :=
  seen_iff check_333fa1257d65_6 e
example : tests check_333fa1257d65_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第七条（节选）　县级以上人民政府可以聘请特聘教育督学。
机构身份与可选事项记录
-/
def check_333fa1257d65_7 : Rule :=
  ⟨"县级以上人民政府", "聘请特聘教育督学", .permission⟩
theorem rule_333fa1257d65_7 (e : Evidence) :
    review check_333fa1257d65_7 e = finding check_333fa1257d65_7.role true ↔ e.sameCase = true ∧
    e.identity check_333fa1257d65_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_333fa1257d65_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_333fa1257d65_7.office check_333fa1257d65_7.remit = .yes :=
  seen_iff check_333fa1257d65_7 e
example : tests check_333fa1257d65_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十条（节选）　教育督导机构应当加强对民族教育工作的督导，促进民族教育事业的发展。
机构身份与应办事项记录
-/
def check_333fa1257d65_10 : Rule :=
  ⟨"教育督导机构", "加强对民族教育工作的督导，促进民族教育事业的发展", .duty⟩
theorem rule_333fa1257d65_10 (e : Evidence) :
    review check_333fa1257d65_10 e = finding check_333fa1257d65_10.role true ↔ e.sameCase = true ∧
    e.identity check_333fa1257d65_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_333fa1257d65_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_333fa1257d65_10.office check_333fa1257d65_10.remit = .yes :=
  seen_iff check_333fa1257d65_10 e
example : tests check_333fa1257d65_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第二十一条（节选）　教育督导机构应当将督导结论通报同级组织、人事、教育等相关部门。
机构身份与应办事项记录
-/
def check_333fa1257d65_21 : Rule :=
  ⟨"教育督导机构", "将督导结论通报同级组织、人事、教育等相关部门", .duty⟩
theorem rule_333fa1257d65_21 (e : Evidence) :
    review check_333fa1257d65_21 e = finding check_333fa1257d65_21.role true ↔ e.sameCase = true ∧
    e.identity check_333fa1257d65_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_333fa1257d65_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_333fa1257d65_21.office check_333fa1257d65_21.remit = .yes :=
  seen_iff check_333fa1257d65_21 e
example : tests check_333fa1257d65_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四条（节选）　各级人民政府应当将水工程的建设列入本级国民经济和社会发展计划。
机构身份与应办事项记录
-/
def check_1c7120a31bcb_4 : Rule :=
  ⟨"各级人民政府", "将水工程的建设列入本级国民经济和社会发展计划", .duty⟩
theorem rule_1c7120a31bcb_4 (e : Evidence) :
    review check_1c7120a31bcb_4 e = finding check_1c7120a31bcb_4.role true ↔ e.sameCase = true ∧
    e.identity check_1c7120a31bcb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c7120a31bcb_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c7120a31bcb_4.office check_1c7120a31bcb_4.remit = .yes :=
  seen_iff check_1c7120a31bcb_4 e
example : tests check_1c7120a31bcb_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十一条（节选）　各级人民政府或者水行政主管部门应当确定辖区内水工程管理的责任主体。
机构身份与应办事项记录
-/
def check_1c7120a31bcb_11 : Rule :=
  ⟨"各级人民政府或者水行政主管部门", "确定辖区内水工程管理的责任主体", .duty⟩
theorem rule_1c7120a31bcb_11 (e : Evidence) :
    review check_1c7120a31bcb_11 e = finding check_1c7120a31bcb_11.role true ↔ e.sameCase = true ∧
    e.identity check_1c7120a31bcb_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c7120a31bcb_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c7120a31bcb_11.office check_1c7120a31bcb_11.remit = .yes :=
  seen_iff check_1c7120a31bcb_11 e
example : tests check_1c7120a31bcb_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十一条（节选）　各级人民政府应当推广节约用水技术，提高用水效率。
机构身份与应办事项记录
-/
def check_1c7120a31bcb_31 : Rule :=
  ⟨"各级人民政府", "推广节约用水技术，提高用水效率", .duty⟩
theorem rule_1c7120a31bcb_31 (e : Evidence) :
    review check_1c7120a31bcb_31 e = finding check_1c7120a31bcb_31.role true ↔ e.sameCase = true ∧
    e.identity check_1c7120a31bcb_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c7120a31bcb_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c7120a31bcb_31.office check_1c7120a31bcb_31.remit = .yes :=
  seen_iff check_1c7120a31bcb_31 e
example : tests check_1c7120a31bcb_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第六条（节选）　县级以上人民政府负责本行政区域内法制宣传教育工作的统一规划，并组织实施。
机构身份与职责记录
-/
def check_e83f645c482c_6 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内法制宣传教育工作的统一规划，并组织实施", .responsible⟩
theorem rule_e83f645c482c_6 (e : Evidence) :
    review check_e83f645c482c_6 e = finding check_e83f645c482c_6.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_6.office check_e83f645c482c_6.remit = .yes :=
  seen_iff check_e83f645c482c_6 e
example : tests check_e83f645c482c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第九条（节选）　司法人员和行政执法人员应当熟练掌握和运用与本职工作相关的法律、法规和规章，提高自身法律素质，做到文明、严格、公正执法。
机构身份与应办事项记录
-/
def check_e83f645c482c_9 : Rule :=
  ⟨"司法人员和行政执法人员", "熟练掌握和运用与本职工作相关的法律、法规和规章，提高自身法律素质，做到文明、严格、公正执法", .duty⟩
theorem rule_e83f645c482c_9 (e : Evidence) :
    review check_e83f645c482c_9 e = finding check_e83f645c482c_9.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_9.office check_e83f645c482c_9.remit = .yes :=
  seen_iff check_e83f645c482c_9 e
example : tests check_e83f645c482c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十二条（节选）　各级人民政府应当将法制宣传教育作为社会主义精神文明和民主法制建设的重要组成部分，组织实施，建立健全法制宣传教育工作目标管理责任制。
机构身份与应办事项记录
-/
def check_e83f645c482c_12 : Rule :=
  ⟨"各级人民政府", "将法制宣传教育作为社会主义精神文明和民主法制建设的重要组成部分，组织实施，建立健全法制宣传教育工作目标管理责任制", .duty⟩
theorem rule_e83f645c482c_12 (e : Evidence) :
    review check_e83f645c482c_12 e = finding check_e83f645c482c_12.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_12.office check_e83f645c482c_12.remit = .yes :=
  seen_iff check_e83f645c482c_12 e
example : tests check_e83f645c482c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十五条（节选）　文化、新闻、出版、广播、电视部门和大众传播媒介、文艺演出团体、图书音像出版等单位应当开展经常性的法制宣传教育。
机构身份与应办事项记录
-/
def check_e83f645c482c_15 : Rule :=
  ⟨"文化、新闻、出版、广播、电视部门和大众传播媒介、文艺演出团体、图书音像出版等单位", "开展经常性的法制宣传教育", .duty⟩
theorem rule_e83f645c482c_15 (e : Evidence) :
    review check_e83f645c482c_15 e = finding check_e83f645c482c_15.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_15.office check_e83f645c482c_15.remit = .yes :=
  seen_iff check_e83f645c482c_15 e
example : tests check_e83f645c482c_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十六条（节选）　人事行政部门、政府法制部门应当加强国家公务员的依法行政、法制宣传教育工作，加强行政执法人员法律知识的培训、考核工作。
机构身份与应办事项记录
-/
def check_e83f645c482c_16 : Rule :=
  ⟨"人事行政部门、政府法制部门", "加强国家公务员的依法行政、法制宣传教育工作，加强行政执法人员法律知识的培训、考核工作", .duty⟩
theorem rule_e83f645c482c_16 (e : Evidence) :
    review check_e83f645c482c_16 e = finding check_e83f645c482c_16.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_16.office check_e83f645c482c_16.remit = .yes :=
  seen_iff check_e83f645c482c_16 e
example : tests check_e83f645c482c_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十八条（节选）　工商行政管理部门应当将法制宣传教育工作列入私营经济组织和个体工商户管理的重要内容，有计划地组织开展相关的法律知识的宣传教育活动。
机构身份与应办事项记录
-/
def check_e83f645c482c_18 : Rule :=
  ⟨"工商行政管理部门", "将法制宣传教育工作列入私营经济组织和个体工商户管理的重要内容，有计划地组织开展相关的法律知识的宣传教育活动", .duty⟩
theorem rule_e83f645c482c_18 (e : Evidence) :
    review check_e83f645c482c_18 e = finding check_e83f645c482c_18.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_18.office check_e83f645c482c_18.remit = .yes :=
  seen_iff check_e83f645c482c_18 e
example : tests check_e83f645c482c_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十一条（节选）　居民委员会、村民委员会应当采取多种形式，开展经常性的法制宣传教育工作。
机构身份与应办事项记录
-/
def check_e83f645c482c_21 : Rule :=
  ⟨"居民委员会、村民委员会", "采取多种形式，开展经常性的法制宣传教育工作", .duty⟩
theorem rule_e83f645c482c_21 (e : Evidence) :
    review check_e83f645c482c_21 e = finding check_e83f645c482c_21.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_21.office check_e83f645c482c_21.remit = .yes :=
  seen_iff check_e83f645c482c_21 e
example : tests check_e83f645c482c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十三条（节选）　国家机关、社会团体、企业事业单位和其他组织应当将工作人员的学法、执法、守法情况列为年度考核的内容之一。
机构身份与应办事项记录
-/
def check_e83f645c482c_23 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", "将工作人员的学法、执法、守法情况列为年度考核的内容之一", .duty⟩
theorem rule_e83f645c482c_23 (e : Evidence) :
    review check_e83f645c482c_23 e = finding check_e83f645c482c_23.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_23.office check_e83f645c482c_23.remit = .yes :=
  seen_iff check_e83f645c482c_23 e
example : tests check_e83f645c482c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当定期向本级人民代表大会常务委员会报告法制宣传教育工作情况，接受监督检查。
机构身份与应办事项记录
-/
def check_e83f645c482c_26 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "定期向本级人民代表大会常务委员会报告法制宣传教育工作情况，接受监督检查", .duty⟩
theorem rule_e83f645c482c_26 (e : Evidence) :
    review check_e83f645c482c_26 e = finding check_e83f645c482c_26.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_26.office check_e83f645c482c_26.remit = .yes :=
  seen_iff check_e83f645c482c_26 e
example : tests check_e83f645c482c_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十七条（节选）　县级以上人民政府司法行政部门应当加强对本行政区域法制宣传教育工作的组织、指导、督促和检查。
机构身份与应办事项记录
-/
def check_e83f645c482c_27 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "加强对本行政区域法制宣传教育工作的组织、指导、督促和检查", .duty⟩
theorem rule_e83f645c482c_27 (e : Evidence) :
    review check_e83f645c482c_27 e = finding check_e83f645c482c_27.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_27.office check_e83f645c482c_27.remit = .yes :=
  seen_iff check_e83f645c482c_27 e
example : tests check_e83f645c482c_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十八条（节选）　各级人民政府应当将法制宣传教育工作所需经费列入本级财政预算，予以保证。
机构身份与应办事项记录
-/
def check_e83f645c482c_28 : Rule :=
  ⟨"各级人民政府", "将法制宣传教育工作所需经费列入本级财政预算，予以保证", .duty⟩
theorem rule_e83f645c482c_28 (e : Evidence) :
    review check_e83f645c482c_28 e = finding check_e83f645c482c_28.role true ↔ e.sameCase = true ∧
    e.identity check_e83f645c482c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e83f645c482c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e83f645c482c_28.office check_e83f645c482c_28.remit = .yes :=
  seen_iff check_e83f645c482c_28 e
example : tests check_e83f645c482c_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第九条（节选）　司法人员和行政执法人员应当熟练掌握和运用与本职工作相关的法律、法规和规章，提升自身法治素养，做到严格规范公正文明执法、严格公正司法。
机构身份与应办事项记录
-/
def check_66198c7e8493_9 : Rule :=
  ⟨"司法人员和行政执法人员", "熟练掌握和运用与本职工作相关的法律、法规和规章，提升自身法治素养，做到严格规范公正文明执法、严格公正司法", .duty⟩
theorem rule_66198c7e8493_9 (e : Evidence) :
    review check_66198c7e8493_9 e = finding check_66198c7e8493_9.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_9.office check_66198c7e8493_9.remit = .yes :=
  seen_iff check_66198c7e8493_9 e
example : tests check_66198c7e8493_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十二条（节选）　各级人民政府应当将法治宣传教育作为社会主义精神文明和法治建设的重要组成部分，组织实施，建立健全法治宣传教育工作机制。
机构身份与应办事项记录
-/
def check_66198c7e8493_12 : Rule :=
  ⟨"各级人民政府", "将法治宣传教育作为社会主义精神文明和法治建设的重要组成部分，组织实施，建立健全法治宣传教育工作机制", .duty⟩
theorem rule_66198c7e8493_12 (e : Evidence) :
    review check_66198c7e8493_12 e = finding check_66198c7e8493_12.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_12.office check_66198c7e8493_12.remit = .yes :=
  seen_iff check_66198c7e8493_12 e
example : tests check_66198c7e8493_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十五条（节选）　新闻出版、文化和旅游、广播电视等部门应当开展经常性的法治宣传教育。
机构身份与应办事项记录
-/
def check_66198c7e8493_15 : Rule :=
  ⟨"新闻出版、文化和旅游、广播电视等部门", "开展经常性的法治宣传教育", .duty⟩
theorem rule_66198c7e8493_15 (e : Evidence) :
    review check_66198c7e8493_15 e = finding check_66198c7e8493_15.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_15.office check_66198c7e8493_15.remit = .yes :=
  seen_iff check_66198c7e8493_15 e
example : tests check_66198c7e8493_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十六条（节选）　公务员主管部门、司法行政等部门应当加强国家工作人员的依法行政、法治宣传教育工作，加强行政执法人员法律知识的培训、考核工作。
机构身份与应办事项记录
-/
def check_66198c7e8493_16 : Rule :=
  ⟨"公务员主管部门、司法行政等部门", "加强国家工作人员的依法行政、法治宣传教育工作，加强行政执法人员法律知识的培训、考核工作", .duty⟩
theorem rule_66198c7e8493_16 (e : Evidence) :
    review check_66198c7e8493_16 e = finding check_66198c7e8493_16.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_16.office check_66198c7e8493_16.remit = .yes :=
  seen_iff check_66198c7e8493_16 e
example : tests check_66198c7e8493_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十七条（节选）　教育行政部门应当将法治宣传教育的内容列入教学大纲，并组织实施，做到计划、教材、课时、师资落实。
机构身份与应办事项记录
-/
def check_66198c7e8493_17 : Rule :=
  ⟨"教育行政部门", "将法治宣传教育的内容列入教学大纲，并组织实施，做到计划、教材、课时、师资落实", .duty⟩
theorem rule_66198c7e8493_17 (e : Evidence) :
    review check_66198c7e8493_17 e = finding check_66198c7e8493_17.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_17.office check_66198c7e8493_17.remit = .yes :=
  seen_iff check_66198c7e8493_17 e
example : tests check_66198c7e8493_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十八条（节选）　工业和信息化部门、市场监督管理部门应当将法治宣传教育工作列入企业和个体工商户管理的重要内容，有计划地组织开展相关的法律知识的宣传教育活动。
机构身份与应办事项记录
-/
def check_66198c7e8493_18 : Rule :=
  ⟨"工业和信息化部门、市场监督管理部门", "将法治宣传教育工作列入企业和个体工商户管理的重要内容，有计划地组织开展相关的法律知识的宣传教育活动", .duty⟩
theorem rule_66198c7e8493_18 (e : Evidence) :
    review check_66198c7e8493_18 e = finding check_66198c7e8493_18.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_18.office check_66198c7e8493_18.remit = .yes :=
  seen_iff check_66198c7e8493_18 e
example : tests check_66198c7e8493_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十三条（节选）　国家机关、社会团体、企业事业单位和其他组织应当将相关工作人员的学法、执法、守法情况列为年度考核的内容之一。
机构身份与应办事项记录
-/
def check_66198c7e8493_23 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", "将相关工作人员的学法、执法、守法情况列为年度考核的内容之一", .duty⟩
theorem rule_66198c7e8493_23 (e : Evidence) :
    review check_66198c7e8493_23 e = finding check_66198c7e8493_23.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_23.office check_66198c7e8493_23.remit = .yes :=
  seen_iff check_66198c7e8493_23 e
example : tests check_66198c7e8493_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当定期向本级人民代表大会常务委员会报告法治宣传教育工作情况，接受监督检查。
机构身份与应办事项记录
-/
def check_66198c7e8493_26 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "定期向本级人民代表大会常务委员会报告法治宣传教育工作情况，接受监督检查", .duty⟩
theorem rule_66198c7e8493_26 (e : Evidence) :
    review check_66198c7e8493_26 e = finding check_66198c7e8493_26.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_26.office check_66198c7e8493_26.remit = .yes :=
  seen_iff check_66198c7e8493_26 e
example : tests check_66198c7e8493_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十七条（节选）　县级以上人民政府司法行政部门应当加强对本行政区域法治宣传教育工作的组织、指导、督促和检查。
机构身份与应办事项记录
-/
def check_66198c7e8493_27 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "加强对本行政区域法治宣传教育工作的组织、指导、督促和检查", .duty⟩
theorem rule_66198c7e8493_27 (e : Evidence) :
    review check_66198c7e8493_27 e = finding check_66198c7e8493_27.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_27.office check_66198c7e8493_27.remit = .yes :=
  seen_iff check_66198c7e8493_27 e
example : tests check_66198c7e8493_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十八条（节选）　各级人民政府应当将法治宣传教育工作所需经费列入本级财政预算，予以保证。
机构身份与应办事项记录
-/
def check_66198c7e8493_28 : Rule :=
  ⟨"各级人民政府", "将法治宣传教育工作所需经费列入本级财政预算，予以保证", .duty⟩
theorem rule_66198c7e8493_28 (e : Evidence) :
    review check_66198c7e8493_28 e = finding check_66198c7e8493_28.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_28.office check_66198c7e8493_28.remit = .yes :=
  seen_iff check_66198c7e8493_28 e
example : tests check_66198c7e8493_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门负责电动自行车、蓄电池、充电设施等有关产品的质量以及相关销售行为的监督管理。
机构身份与职责记录
-/
def check_780393bb079a_4 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "电动自行车、蓄电池、充电设施等有关产品的质量以及相关销售行为的监督管理", .responsible⟩
theorem rule_780393bb079a_4 (e : Evidence) :
    review check_780393bb079a_4 e = finding check_780393bb079a_4.role true ↔ e.sameCase = true ∧
    e.identity check_780393bb079a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_780393bb079a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_780393bb079a_4.office check_780393bb079a_4.remit = .yes :=
  seen_iff check_780393bb079a_4 e
example : tests check_780393bb079a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第五条（节选）　私营企业应当支持职工从开业之日起三个月内依法建立工会。
机构身份与应办事项记录
-/
def check_7c3127bc424e_5 : Rule :=
  ⟨"私营企业", "支持职工从开业之日起三个月内依法建立工会", .duty⟩
theorem rule_7c3127bc424e_5 (e : Evidence) :
    review check_7c3127bc424e_5 e = finding check_7c3127bc424e_5.role true ↔ e.sameCase = true ∧
    e.identity check_7c3127bc424e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c3127bc424e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c3127bc424e_5.office check_7c3127bc424e_5.remit = .yes :=
  seen_iff check_7c3127bc424e_5 e
example : tests check_7c3127bc424e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十六条（节选）　私营企业应当为工会办公和职工开展活动提供必要的场所、设施等物质条件。
机构身份与应办事项记录
-/
def check_7c3127bc424e_16 : Rule :=
  ⟨"私营企业", "为工会办公和职工开展活动提供必要的场所、设施等物质条件", .duty⟩
theorem rule_7c3127bc424e_16 (e : Evidence) :
    review check_7c3127bc424e_16 e = finding check_7c3127bc424e_16.role true ↔ e.sameCase = true ∧
    e.identity check_7c3127bc424e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c3127bc424e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c3127bc424e_16.office check_7c3127bc424e_16.remit = .yes :=
  seen_iff check_7c3127bc424e_16 e
example : tests check_7c3127bc424e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第八条（节选）　各级人民政府及其有关部门应当重视和支持科协工作，采取有效措施，为科协开展工作提供必要条件。
机构身份与应办事项记录
-/
def check_ae48ca3e0447_8 : Rule :=
  ⟨"各级人民政府及其有关部门", "重视和支持科协工作，采取有效措施，为科协开展工作提供必要条件", .duty⟩
theorem rule_ae48ca3e0447_8 (e : Evidence) :
    review check_ae48ca3e0447_8 e = finding check_ae48ca3e0447_8.role true ↔ e.sameCase = true ∧
    e.identity check_ae48ca3e0447_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae48ca3e0447_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae48ca3e0447_8.office check_ae48ca3e0447_8.remit = .yes :=
  seen_iff check_ae48ca3e0447_8 e
example : tests check_ae48ca3e0447_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十五条（节选）　科协所属学会办事机构所在单位应当为学会开展工作配备专职或者兼职工作人员，提供活动经费、办公场所及设备等必要条件，并保持办事机构、工作人员的相对稳定，支持学会依法开展各类业务活动和经营活动。
机构身份与应办事项记录
-/
def check_ae48ca3e0447_25 : Rule :=
  ⟨"科协所属学会办事机构所在单位", "为学会开展工作配备专职或者兼职工作人员，提供活动经费、办公场所及设备等必要条件，并保持办事机构、工作人员的相对稳定，支持学会依法开展各类业务活动和经营活动", .duty⟩
theorem rule_ae48ca3e0447_25 (e : Evidence) :
    review check_ae48ca3e0447_25 e = finding check_ae48ca3e0447_25.role true ↔ e.sameCase = true ∧
    e.identity check_ae48ca3e0447_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae48ca3e0447_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae48ca3e0447_25.office check_ae48ca3e0447_25.remit = .yes :=
  seen_iff check_ae48ca3e0447_25 e
example : tests check_ae48ca3e0447_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十三条（节选）　心理咨询机构应当依法登记注册成立。
机构身份与应办事项记录
-/
def check_375cf2a653a3_13 : Rule :=
  ⟨"心理咨询机构", "依法登记注册成立", .duty⟩
theorem rule_375cf2a653a3_13 (e : Evidence) :
    review check_375cf2a653a3_13 e = finding check_375cf2a653a3_13.role true ↔ e.sameCase = true ∧
    e.identity check_375cf2a653a3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_375cf2a653a3_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_375cf2a653a3_13.office check_375cf2a653a3_13.remit = .yes :=
  seen_iff check_375cf2a653a3_13 e
example : tests check_375cf2a653a3_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第五条（节选）　县级以上人民政府及其统计部门应当加强统计指标体系的科学研究，不断改进统计调查方法，加强统计信息采集、传输、加工、应用和数据库系统的现代化建设，提高统计的科学性、准确性、真实性。
机构身份与应办事项记录
-/
def check_08ed4e88bc27_5 : Rule :=
  ⟨"县级以上人民政府及其统计部门", "加强统计指标体系的科学研究，不断改进统计调查方法，加强统计信息采集、传输、加工、应用和数据库系统的现代化建设，提高统计的科学性、准确性、真实性", .duty⟩
theorem rule_08ed4e88bc27_5 (e : Evidence) :
    review check_08ed4e88bc27_5 e = finding check_08ed4e88bc27_5.role true ↔ e.sameCase = true ∧
    e.identity check_08ed4e88bc27_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_08ed4e88bc27_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_08ed4e88bc27_5.office check_08ed4e88bc27_5.remit = .yes :=
  seen_iff check_08ed4e88bc27_5 e
example : tests check_08ed4e88bc27_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十八条（节选）　县级以上人民政府统计部门应当加强对统计信息服务的管理，改进服务方式，扩大服务范围，发挥统计信息资源的作用。
机构身份与应办事项记录
-/
def check_08ed4e88bc27_18 : Rule :=
  ⟨"县级以上人民政府统计部门", "加强对统计信息服务的管理，改进服务方式，扩大服务范围，发挥统计信息资源的作用", .duty⟩
theorem rule_08ed4e88bc27_18 (e : Evidence) :
    review check_08ed4e88bc27_18 e = finding check_08ed4e88bc27_18.role true ↔ e.sameCase = true ∧
    e.identity check_08ed4e88bc27_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_08ed4e88bc27_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_08ed4e88bc27_18.office check_08ed4e88bc27_18.remit = .yes :=
  seen_iff check_08ed4e88bc27_18 e
example : tests check_08ed4e88bc27_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第七条（节选）　行政执法监督机关应当加强行政执法监督工作，配备与行政执法监督工作相适应的专职行政执法监督人员。
机构身份与应办事项记录
-/
def check_59a581020a34_7 : Rule :=
  ⟨"行政执法监督机关", "加强行政执法监督工作，配备与行政执法监督工作相适应的专职行政执法监督人员", .duty⟩
theorem rule_59a581020a34_7 (e : Evidence) :
    review check_59a581020a34_7 e = finding check_59a581020a34_7.role true ↔ e.sameCase = true ∧
    e.identity check_59a581020a34_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_59a581020a34_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_59a581020a34_7.office check_59a581020a34_7.remit = .yes :=
  seen_iff check_59a581020a34_7 e
example : tests check_59a581020a34_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十七条（节选）　县级以上人民政府应当及时对见义勇为人员进行表彰奖励。
机构身份与应办事项记录
-/
def check_d13b2347e786_17 : Rule :=
  ⟨"县级以上人民政府", "及时对见义勇为人员进行表彰奖励", .duty⟩
theorem rule_d13b2347e786_17 (e : Evidence) :
    review check_d13b2347e786_17 e = finding check_d13b2347e786_17.role true ↔ e.sameCase = true ∧
    e.identity check_d13b2347e786_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d13b2347e786_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d13b2347e786_17.office check_d13b2347e786_17.remit = .yes :=
  seen_iff check_d13b2347e786_17 e
example : tests check_d13b2347e786_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十五条（节选）　各级政府教育行政部门应当建立解决义务教育阶段未成年学生辍学问题岗位责任制。
机构身份与应办事项记录
-/
def check_73080d1649fa_15 : Rule :=
  ⟨"各级政府教育行政部门", "建立解决义务教育阶段未成年学生辍学问题岗位责任制", .duty⟩
theorem rule_73080d1649fa_15 (e : Evidence) :
    review check_73080d1649fa_15 e = finding check_73080d1649fa_15.role true ↔ e.sameCase = true ∧
    e.identity check_73080d1649fa_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73080d1649fa_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73080d1649fa_15.office check_73080d1649fa_15.remit = .yes :=
  seen_iff check_73080d1649fa_15 e
example : tests check_73080d1649fa_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十七条（节选）　县级以上人民政府民政部门应当建立、完善和落实未成年人救助制度，逐步开通未成年人救助服务热线，加强对生活无着落的未成年人的救助。
机构身份与应办事项记录
-/
def check_73080d1649fa_17 : Rule :=
  ⟨"县级以上人民政府民政部门", "建立、完善和落实未成年人救助制度，逐步开通未成年人救助服务热线，加强对生活无着落的未成年人的救助", .duty⟩
theorem rule_73080d1649fa_17 (e : Evidence) :
    review check_73080d1649fa_17 e = finding check_73080d1649fa_17.role true ↔ e.sameCase = true ∧
    e.identity check_73080d1649fa_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73080d1649fa_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73080d1649fa_17.office check_73080d1649fa_17.remit = .yes :=
  seen_iff check_73080d1649fa_17 e
example : tests check_73080d1649fa_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十九条（节选）　县级以上人民政府应当合理规划和建设青少年宫、儿童活动中心、科技馆、图书馆、体育场馆等适合未成年人活动的公共文化体育场所。
机构身份与应办事项记录
-/
def check_73080d1649fa_19 : Rule :=
  ⟨"县级以上人民政府", "合理规划和建设青少年宫、儿童活动中心、科技馆、图书馆、体育场馆等适合未成年人活动的公共文化体育场所", .duty⟩
theorem rule_73080d1649fa_19 (e : Evidence) :
    review check_73080d1649fa_19 e = finding check_73080d1649fa_19.role true ↔ e.sameCase = true ∧
    e.identity check_73080d1649fa_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73080d1649fa_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73080d1649fa_19.office check_73080d1649fa_19.remit = .yes :=
  seen_iff check_73080d1649fa_19 e
example : tests check_73080d1649fa_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十二条（节选）　新闻出版、广播、电影、电视、文化、信息产业等行政部门应当采取措施，鼓励、支持有利于未成年人身心健康的书刊、音像制品、电子出版物的创作、制作和出版。
机构身份与应办事项记录
-/
def check_73080d1649fa_22 : Rule :=
  ⟨"新闻出版、广播、电影、电视、文化、信息产业等行政部门", "采取措施，鼓励、支持有利于未成年人身心健康的书刊、音像制品、电子出版物的创作、制作和出版", .duty⟩
theorem rule_73080d1649fa_22 (e : Evidence) :
    review check_73080d1649fa_22 e = finding check_73080d1649fa_22.role true ↔ e.sameCase = true ∧
    e.identity check_73080d1649fa_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73080d1649fa_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73080d1649fa_22.office check_73080d1649fa_22.remit = .yes :=
  seen_iff check_73080d1649fa_22 e
example : tests check_73080d1649fa_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
