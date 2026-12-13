import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十条（节选）　市人民代表大会可以组织关于特定问题的调查委员会。
机构身份与可选事项记录
-/
def check_04048ecbfdd0_60 : Rule :=
  ⟨"市人民代表大会", "组织关于特定问题的调查委员会", .permission⟩
theorem rule_04048ecbfdd0_60 (e : Evidence) :
    review check_04048ecbfdd0_60 e = finding check_04048ecbfdd0_60.role true ↔ e.sameCase = true ∧
    e.identity check_04048ecbfdd0_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_04048ecbfdd0_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_04048ecbfdd0_60.office check_04048ecbfdd0_60.remit = .yes :=
  seen_iff check_04048ecbfdd0_60 e
example : tests check_04048ecbfdd0_60 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十七条（节选）　上级行政管理部门不得要求申请人重复提供申请材料。
机构身份与禁止事项记录
-/
def check_f9422a839238_27 : Rule :=
  ⟨"上级行政管理部门", "要求申请人重复提供申请材料", .prohibition⟩
theorem rule_f9422a839238_27 (e : Evidence) :
    review check_f9422a839238_27 e = finding check_f9422a839238_27.role true ↔ e.sameCase = true ∧
    e.identity check_f9422a839238_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9422a839238_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9422a839238_27.office check_f9422a839238_27.remit = .yes :=
  seen_iff check_f9422a839238_27 e
example : tests check_f9422a839238_27 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十条（节选）　行政机关、司法机关应当建立健全举报、投诉处理机制。
机构身份与应办事项记录
-/
def check_f9422a839238_60 : Rule :=
  ⟨"行政机关、司法机关", "建立健全举报、投诉处理机制", .duty⟩
theorem rule_f9422a839238_60 (e : Evidence) :
    review check_f9422a839238_60 e = finding check_f9422a839238_60.role true ↔ e.sameCase = true ∧
    e.identity check_f9422a839238_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9422a839238_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9422a839238_60.office check_f9422a839238_60.remit = .yes :=
  seen_iff check_f9422a839238_60 e
example : tests check_f9422a839238_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十一条（节选）　公民、法人和其他组织有权举报、投诉违反本条例的行为。
机构身份与权利行使记录
-/
def check_f9422a839238_61 : Rule :=
  ⟨"公民、法人和其他组织", "举报、投诉违反本条例的行为", .entitlement⟩
theorem rule_f9422a839238_61 (e : Evidence) :
    review check_f9422a839238_61 e = finding check_f9422a839238_61.role true ↔ e.sameCase = true ∧
    e.identity check_f9422a839238_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9422a839238_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9422a839238_61.office check_f9422a839238_61.remit = .yes :=
  seen_iff check_f9422a839238_61 e
example : tests check_f9422a839238_61 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六条（节选）　市人民代表大会常务委员会主任会议应当编制本届常务委员会任期内制定地方性法规规划和年度计划。
机构身份与应办事项记录
-/
def check_3147a4f1ca12_6 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议", "编制本届常务委员会任期内制定地方性法规规划和年度计划", .duty⟩
theorem rule_3147a4f1ca12_6 (e : Evidence) :
    review check_3147a4f1ca12_6 e = finding check_3147a4f1ca12_6.role true ↔ e.sameCase = true ∧
    e.identity check_3147a4f1ca12_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3147a4f1ca12_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3147a4f1ca12_6.office check_3147a4f1ca12_6.remit = .yes :=
  seen_iff check_3147a4f1ca12_6 e
example : tests check_3147a4f1ca12_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十四条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县、区人民代表大会常务委员会可以向市人民代表大会常务委员会提出本市地方性法规的解释要求。
机构身份与可选事项记录
-/
def check_3147a4f1ca12_54 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县、区人民代表大会常务委员会", "向市人民代表大会常务委员会提出本市地方性法规的解释要求", .permission⟩
theorem rule_3147a4f1ca12_54 (e : Evidence) :
    review check_3147a4f1ca12_54 e = finding check_3147a4f1ca12_54.role true ↔ e.sameCase = true ∧
    e.identity check_3147a4f1ca12_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3147a4f1ca12_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3147a4f1ca12_54.office check_3147a4f1ca12_54.remit = .yes :=
  seen_iff check_3147a4f1ca12_54 e
example : tests check_3147a4f1ca12_54 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的地方性法规询问进行研究予以答复，并且报常务委员会备案。
机构身份与可选事项记录
-/
def check_3147a4f1ca12_60 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "对有关具体问题的地方性法规询问进行研究予以答复，并且报常务委员会备案", .permission⟩
theorem rule_3147a4f1ca12_60 (e : Evidence) :
    review check_3147a4f1ca12_60 e = finding check_3147a4f1ca12_60.role true ↔ e.sameCase = true ∧
    e.identity check_3147a4f1ca12_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3147a4f1ca12_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3147a4f1ca12_60.office check_3147a4f1ca12_60.remit = .yes :=
  seen_iff check_3147a4f1ca12_60 e
example : tests check_3147a4f1ca12_60 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十五条（节选）　市人民政府可以采取招标授予、申请授予和委托授予的方式，确定专营公共汽车电车客运线路的经营者。
机构身份与可选事项记录
-/
def check_abe2e8cb0423_15 : Rule :=
  ⟨"市人民政府", "采取招标授予、申请授予和委托授予的方式，确定专营公共汽车电车客运线路的经营者", .permission⟩
theorem rule_abe2e8cb0423_15 (e : Evidence) :
    review check_abe2e8cb0423_15 e = finding check_abe2e8cb0423_15.role true ↔ e.sameCase = true ∧
    e.identity check_abe2e8cb0423_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abe2e8cb0423_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abe2e8cb0423_15.office check_abe2e8cb0423_15.remit = .yes :=
  seen_iff check_abe2e8cb0423_15 e
example : tests check_abe2e8cb0423_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十一条（节选）　客运管理机构和经营者应当建立投诉受理制度，接受对违反本条例行为的投诉和社会监督。
机构身份与应办事项记录
-/
def check_0f9b0e745a36_31 : Rule :=
  ⟨"客运管理机构和经营者", "建立投诉受理制度，接受对违反本条例行为的投诉和社会监督", .duty⟩
theorem rule_0f9b0e745a36_31 (e : Evidence) :
    review check_0f9b0e745a36_31 e = finding check_0f9b0e745a36_31.role true ↔ e.sameCase = true ∧
    e.identity check_0f9b0e745a36_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0f9b0e745a36_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0f9b0e745a36_31.office check_0f9b0e745a36_31.remit = .yes :=
  seen_iff check_0f9b0e745a36_31 e
example : tests check_0f9b0e745a36_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第五条（节选）　市、县（区）人民政府应当将城市水土保持工作列为重要职责，采取措施做好水土流失防治工作。
机构身份与应办事项记录
-/
def check_57e9a59c4355_5 : Rule :=
  ⟨"市、县（区）人民政府", "将城市水土保持工作列为重要职责，采取措施做好水土流失防治工作", .duty⟩
theorem rule_57e9a59c4355_5 (e : Evidence) :
    review check_57e9a59c4355_5 e = finding check_57e9a59c4355_5.role true ↔ e.sameCase = true ∧
    e.identity check_57e9a59c4355_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e9a59c4355_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e9a59c4355_5.office check_57e9a59c4355_5.remit = .yes :=
  seen_iff check_57e9a59c4355_5 e
example : tests check_57e9a59c4355_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第八条（节选）　市、县（区）人民政府应当将城市水土保持规划确定的任务纳入国民经济和社会发展计划，并安排专项资金组织实施。
机构身份与应办事项记录
-/
def check_57e9a59c4355_8 : Rule :=
  ⟨"市、县（区）人民政府", "将城市水土保持规划确定的任务纳入国民经济和社会发展计划，并安排专项资金组织实施", .duty⟩
theorem rule_57e9a59c4355_8 (e : Evidence) :
    review check_57e9a59c4355_8 e = finding check_57e9a59c4355_8.role true ↔ e.sameCase = true ∧
    e.identity check_57e9a59c4355_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e9a59c4355_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e9a59c4355_8.office check_57e9a59c4355_8.remit = .yes :=
  seen_iff check_57e9a59c4355_8 e
example : tests check_57e9a59c4355_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第九条（节选）　市、县（区）人民政府应当加强城市水土保持的宣传教育，鼓励采用城市水土保持的先进技术。
机构身份与应办事项记录
-/
def check_57e9a59c4355_9 : Rule :=
  ⟨"市、县（区）人民政府", "加强城市水土保持的宣传教育，鼓励采用城市水土保持的先进技术", .duty⟩
theorem rule_57e9a59c4355_9 (e : Evidence) :
    review check_57e9a59c4355_9 e = finding check_57e9a59c4355_9.role true ↔ e.sameCase = true ∧
    e.identity check_57e9a59c4355_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e9a59c4355_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e9a59c4355_9.office check_57e9a59c4355_9.remit = .yes :=
  seen_iff check_57e9a59c4355_9 e
example : tests check_57e9a59c4355_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十八条（节选）　市、县（区）人民政府应当按照城市水土保持规划，有计划地对水土流失进行治理。
机构身份与应办事项记录
-/
def check_57e9a59c4355_18 : Rule :=
  ⟨"市、县（区）人民政府", "按照城市水土保持规划，有计划地对水土流失进行治理", .duty⟩
theorem rule_57e9a59c4355_18 (e : Evidence) :
    review check_57e9a59c4355_18 e = finding check_57e9a59c4355_18.role true ↔ e.sameCase = true ∧
    e.identity check_57e9a59c4355_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e9a59c4355_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e9a59c4355_18.office check_57e9a59c4355_18.remit = .yes :=
  seen_iff check_57e9a59c4355_18 e
example : tests check_57e9a59c4355_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十九条（节选）　市、县（区）人民政府应当安排治理水土流失专项经费，用于治理因自然因素造成的水土流失或者投资建设公共水土保持设施。
机构身份与应办事项记录
-/
def check_57e9a59c4355_19 : Rule :=
  ⟨"市、县（区）人民政府", "安排治理水土流失专项经费，用于治理因自然因素造成的水土流失或者投资建设公共水土保持设施", .duty⟩
theorem rule_57e9a59c4355_19 (e : Evidence) :
    review check_57e9a59c4355_19 e = finding check_57e9a59c4355_19.role true ↔ e.sameCase = true ∧
    e.identity check_57e9a59c4355_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e9a59c4355_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e9a59c4355_19.office check_57e9a59c4355_19.remit = .yes :=
  seen_iff check_57e9a59c4355_19 e
example : tests check_57e9a59c4355_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四条（节选）　市、区人民政府应当把城市绿化作为重要职责，纳入国民经济和社会发展计划，按照城市总体规划确定的绿化规划要求，实行领导任期绿化目标责任制，提高城市绿地率、绿化覆盖率，增加人均公共绿地面积。
机构身份与应办事项记录
-/
def check_a6ecceefda9d_4 : Rule :=
  ⟨"市、区人民政府", "把城市绿化作为重要职责，纳入国民经济和社会发展计划，按照城市总体规划确定的绿化规划要求，实行领导任期绿化目标责任制，提高城市绿地率、绿化覆盖率，增加人均公共绿地面积", .duty⟩
theorem rule_a6ecceefda9d_4 (e : Evidence) :
    review check_a6ecceefda9d_4 e = finding check_a6ecceefda9d_4.role true ↔ e.sameCase = true ∧
    e.identity check_a6ecceefda9d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6ecceefda9d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6ecceefda9d_4.office check_a6ecceefda9d_4.remit = .yes :=
  seen_iff check_a6ecceefda9d_4 e
example : tests check_a6ecceefda9d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十条（节选）　监理单位应当具有相应的资质证书。
机构身份与应办事项记录
-/
def check_a6ecceefda9d_20 : Rule :=
  ⟨"监理单位", "具有相应的资质证书", .duty⟩
theorem rule_a6ecceefda9d_20 (e : Evidence) :
    review check_a6ecceefda9d_20 e = finding check_a6ecceefda9d_20.role true ↔ e.sameCase = true ∧
    e.identity check_a6ecceefda9d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6ecceefda9d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6ecceefda9d_20.office check_a6ecceefda9d_20.remit = .yes :=
  seen_iff check_a6ecceefda9d_20 e
example : tests check_a6ecceefda9d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十三条（节选）　市、区人民政府应当鼓励单位和个人以投资、捐资、认建、认养、认管等形式，兴建、养护公共绿地、生产绿地、古树名木及行道树，引导和组织群众兴建纪念林，种植纪念树。
机构身份与应办事项记录
-/
def check_a6ecceefda9d_23 : Rule :=
  ⟨"市、区人民政府", "鼓励单位和个人以投资、捐资、认建、认养、认管等形式，兴建、养护公共绿地、生产绿地、古树名木及行道树，引导和组织群众兴建纪念林，种植纪念树", .duty⟩
theorem rule_a6ecceefda9d_23 (e : Evidence) :
    review check_a6ecceefda9d_23 e = finding check_a6ecceefda9d_23.role true ↔ e.sameCase = true ∧
    e.identity check_a6ecceefda9d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6ecceefda9d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6ecceefda9d_23.office check_a6ecceefda9d_23.remit = .yes :=
  seen_iff check_a6ecceefda9d_23 e
example : tests check_a6ecceefda9d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十二条（节选）　市、区人民政府应当组织水主管部门加强对防洪工程设施的定期检查和监督管理。
机构身份与应办事项记录
-/
def check_0baf3510cd0c_12 : Rule :=
  ⟨"市、区人民政府", "组织水主管部门加强对防洪工程设施的定期检查和监督管理", .duty⟩
theorem rule_0baf3510cd0c_12 (e : Evidence) :
    review check_0baf3510cd0c_12 e = finding check_0baf3510cd0c_12.role true ↔ e.sameCase = true ∧
    e.identity check_0baf3510cd0c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0baf3510cd0c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0baf3510cd0c_12.office check_0baf3510cd0c_12.remit = .yes :=
  seen_iff check_0baf3510cd0c_12 e
example : tests check_0baf3510cd0c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四十一条（节选）　市、区人民政府应当采取措施，提高城市防洪投入的总体水平。
机构身份与应办事项记录
-/
def check_0baf3510cd0c_41 : Rule :=
  ⟨"市、区人民政府", "采取措施，提高城市防洪投入的总体水平", .duty⟩
theorem rule_0baf3510cd0c_41 (e : Evidence) :
    review check_0baf3510cd0c_41 e = finding check_0baf3510cd0c_41.role true ↔ e.sameCase = true ∧
    e.identity check_0baf3510cd0c_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0baf3510cd0c_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0baf3510cd0c_41.office check_0baf3510cd0c_41.remit = .yes :=
  seen_iff check_0baf3510cd0c_41 e
example : tests check_0baf3510cd0c_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四十二条（节选）　市、区人民政府应当按照城市防洪规划的要求，从本级财政中安排资金，保证城市防洪工程设施建设和维护的需要。
机构身份与应办事项记录
-/
def check_0baf3510cd0c_42 : Rule :=
  ⟨"市、区人民政府", "按照城市防洪规划的要求，从本级财政中安排资金，保证城市防洪工程设施建设和维护的需要", .duty⟩
theorem rule_0baf3510cd0c_42 (e : Evidence) :
    review check_0baf3510cd0c_42 e = finding check_0baf3510cd0c_42.role true ↔ e.sameCase = true ∧
    e.identity check_0baf3510cd0c_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0baf3510cd0c_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0baf3510cd0c_42.office check_0baf3510cd0c_42.remit = .yes :=
  seen_iff check_0baf3510cd0c_42 e
example : tests check_0baf3510cd0c_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十四条（节选）　市、县（区）人民政府及其有关部门应当培育和发展为居家老年人服务的志愿服务组织，建立养老服务时间银行激励制度，完善志愿服务认证、评估体系，对志愿者的服务时间、服务内容、服务质量等方面进行记录与认定，建立志愿服务奖励、回馈、互助等激励机制。
机构身份与应办事项记录
-/
def check_4883b5fc2504_34 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "培育和发展为居家老年人服务的志愿服务组织，建立养老服务时间银行激励制度，完善志愿服务认证、评估体系，对志愿者的服务时间、服务内容、服务质量等方面进行记录与认定，建立志愿服务奖励、回馈、互助等激励机制", .duty⟩
theorem rule_4883b5fc2504_34 (e : Evidence) :
    review check_4883b5fc2504_34 e = finding check_4883b5fc2504_34.role true ↔ e.sameCase = true ∧
    e.identity check_4883b5fc2504_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4883b5fc2504_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4883b5fc2504_34.office check_4883b5fc2504_34.remit = .yes :=
  seen_iff check_4883b5fc2504_34 e
example : tests check_4883b5fc2504_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四十一条（节选）　市、县（区）人民政府民政主管部门应当建立养老服务举报投诉制度，公布举报电话、信箱、电子邮箱等，受理举报和投诉，并及时处理。
机构身份与应办事项记录
-/
def check_4883b5fc2504_41 : Rule :=
  ⟨"市、县（区）人民政府民政主管部门", "建立养老服务举报投诉制度，公布举报电话、信箱、电子邮箱等，受理举报和投诉，并及时处理", .duty⟩
theorem rule_4883b5fc2504_41 (e : Evidence) :
    review check_4883b5fc2504_41 e = finding check_4883b5fc2504_41.role true ↔ e.sameCase = true ∧
    e.identity check_4883b5fc2504_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4883b5fc2504_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4883b5fc2504_41.office check_4883b5fc2504_41.remit = .yes :=
  seen_iff check_4883b5fc2504_41 e
example : tests check_4883b5fc2504_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十一条（节选）　市、县（区）人民政府及精神文明建设工作机构应当建立、健全文明行为促进目标责任制和考评制度，将机关、社会团体、企业事业单位依照本条例开展文明行为促进工作的情况纳入年度考核体系和文明单位考评奖励体系，对各责任单位的工作进行检查、考核。
机构身份与应办事项记录
-/
def check_ba6bf778f9ca_41 : Rule :=
  ⟨"市、县（区）人民政府及精神文明建设工作机构", "建立、健全文明行为促进目标责任制和考评制度，将机关、社会团体、企业事业单位依照本条例开展文明行为促进工作的情况纳入年度考核体系和文明单位考评奖励体系，对各责任单位的工作进行检查、考核", .duty⟩
theorem rule_ba6bf778f9ca_41 (e : Evidence) :
    review check_ba6bf778f9ca_41 e = finding check_ba6bf778f9ca_41.role true ↔ e.sameCase = true ∧
    e.identity check_ba6bf778f9ca_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ba6bf778f9ca_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ba6bf778f9ca_41.office check_ba6bf778f9ca_41.remit = .yes :=
  seen_iff check_ba6bf778f9ca_41 e
example : tests check_ba6bf778f9ca_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第四条（节选）　市林业行政主管部门负责全市森林公园管理工作。
机构身份与职责记录
-/
def check_edc15a268f3c_4 : Rule :=
  ⟨"市林业行政主管部门", "全市森林公园管理工作", .responsible⟩
theorem rule_edc15a268f3c_4 (e : Evidence) :
    review check_edc15a268f3c_4 e = finding check_edc15a268f3c_4.role true ↔ e.sameCase = true ∧
    e.identity check_edc15a268f3c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edc15a268f3c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edc15a268f3c_4.office check_edc15a268f3c_4.remit = .yes :=
  seen_iff check_edc15a268f3c_4 e
example : tests check_edc15a268f3c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十条（节选）　市城市管理主管部门应当定期组织对青山湖湖床和排水渠清淤、疏浚。
机构身份与应办事项记录
-/
def check_69694ad9599f_10 : Rule :=
  ⟨"市城市管理主管部门", "定期组织对青山湖湖床和排水渠清淤、疏浚", .duty⟩
theorem rule_69694ad9599f_10 (e : Evidence) :
    review check_69694ad9599f_10 e = finding check_69694ad9599f_10.role true ↔ e.sameCase = true ∧
    e.identity check_69694ad9599f_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_69694ad9599f_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_69694ad9599f_10.office check_69694ad9599f_10.remit = .yes :=
  seen_iff check_69694ad9599f_10 e
example : tests check_69694ad9599f_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十四条（节选）　市人民政府应当对青山湖水域的水质治理制定中长期规划和整治目标，并且采取措施，逐步减少和防止因防洪排涝向青山湖水域排放渍水。
机构身份与应办事项记录
-/
def check_69694ad9599f_14 : Rule :=
  ⟨"市人民政府", "对青山湖水域的水质治理制定中长期规划和整治目标，并且采取措施，逐步减少和防止因防洪排涝向青山湖水域排放渍水", .duty⟩
theorem rule_69694ad9599f_14 (e : Evidence) :
    review check_69694ad9599f_14 e = finding check_69694ad9599f_14.role true ↔ e.sameCase = true ∧
    e.identity check_69694ad9599f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_69694ad9599f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_69694ad9599f_14.office check_69694ad9599f_14.remit = .yes :=
  seen_iff check_69694ad9599f_14 e
example : tests check_69694ad9599f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第八条（节选）　有关县、区人民政府和市人民政府行政管理部门应当支持开发区管委会的工作。
机构身份与应办事项记录
-/
def check_7a9ee90f8115_8 : Rule :=
  ⟨"有关县、区人民政府和市人民政府行政管理部门", "支持开发区管委会的工作", .duty⟩
theorem rule_7a9ee90f8115_8 (e : Evidence) :
    review check_7a9ee90f8115_8 e = finding check_7a9ee90f8115_8.role true ↔ e.sameCase = true ∧
    e.identity check_7a9ee90f8115_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9ee90f8115_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9ee90f8115_8.office check_7a9ee90f8115_8.remit = .yes :=
  seen_iff check_7a9ee90f8115_8 e
example : tests check_7a9ee90f8115_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五条（节选）　高新区及区内的高新技术企业可以享受国家以及省、市扶持高新技术产业发展的各项优惠政策。
机构身份与可选事项记录
-/
def check_047e107cf487_5 : Rule :=
  ⟨"高新区及区内的高新技术企业", "享受国家以及省、市扶持高新技术产业发展的各项优惠政策", .permission⟩
theorem rule_047e107cf487_5 (e : Evidence) :
    review check_047e107cf487_5 e = finding check_047e107cf487_5.role true ↔ e.sameCase = true ∧
    e.identity check_047e107cf487_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_047e107cf487_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_047e107cf487_5.office check_047e107cf487_5.remit = .yes :=
  seen_iff check_047e107cf487_5 e
example : tests check_047e107cf487_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
