import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第四条（节选）　州、县（市）人民政府应当建立传统村落保护发展协调机制和考核、巡查制度，加强对传统村落保护发展工作的监督管理。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_4 : Rule :=
  ⟨"州、县（市）人民政府", "建立传统村落保护发展协调机制和考核、巡查制度，加强对传统村落保护发展工作的监督管理", .duty⟩
theorem rule_7bc50d582a7c_4 (e : Evidence) :
    review check_7bc50d582a7c_4 e = finding check_7bc50d582a7c_4.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_4.office check_7bc50d582a7c_4.remit = .yes :=
  seen_iff check_7bc50d582a7c_4 e
example : tests check_7bc50d582a7c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第九条（节选）　州、县（市）人民政府及其有关部门、乡（镇）人民政府应当加强传统村落保护宣传工作，增强全社会传统村落保护意识。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_9 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门、乡（镇）人民政府", "加强传统村落保护宣传工作，增强全社会传统村落保护意识", .duty⟩
theorem rule_7bc50d582a7c_9 (e : Evidence) :
    review check_7bc50d582a7c_9 e = finding check_7bc50d582a7c_9.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_9.office check_7bc50d582a7c_9.remit = .yes :=
  seen_iff check_7bc50d582a7c_9 e
example : tests check_7bc50d582a7c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十八条（节选）　州县（市）人民政府可以整合传统村落资源，统筹传统村落集中连片整体保护和合理利用，以传统村落保护发展推进乡村振兴。
机构身份与可选事项记录
-/
def check_7bc50d582a7c_18 : Rule :=
  ⟨"州县（市）人民政府", "整合传统村落资源，统筹传统村落集中连片整体保护和合理利用，以传统村落保护发展推进乡村振兴", .permission⟩
theorem rule_7bc50d582a7c_18 (e : Evidence) :
    review check_7bc50d582a7c_18 e = finding check_7bc50d582a7c_18.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_18.office check_7bc50d582a7c_18.remit = .yes :=
  seen_iff check_7bc50d582a7c_18 e
example : tests check_7bc50d582a7c_18 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十九条（节选）　县（市）人民政府应当在传统村落保护范围的主要出入口设置国家通用语言文字和藏语言文字标志牌。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_19 : Rule :=
  ⟨"县（市）人民政府", "在传统村落保护范围的主要出入口设置国家通用语言文字和藏语言文字标志牌", .duty⟩
theorem rule_7bc50d582a7c_19 (e : Evidence) :
    review check_7bc50d582a7c_19 e = finding check_7bc50d582a7c_19.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_19.office check_7bc50d582a7c_19.remit = .yes :=
  seen_iff check_7bc50d582a7c_19 e
example : tests check_7bc50d582a7c_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十七条（节选）　州、县（市）人民政府应当支持传统村落利用传统建筑、历史文化、传统手工技艺等发展旅游业，在延续传统生产生活方式的基础上，引导、鼓励传统村落村民以入股或者引入第三方等方式开办乡村旅游、民宿餐饮、休闲度假、生态康养、非遗展馆、摄影美术、文化创意、体育赛事等特色经营活动。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_27 : Rule :=
  ⟨"州、县（市）人民政府", "支持传统村落利用传统建筑、历史文化、传统手工技艺等发展旅游业，在延续传统生产生活方式的基础上，引导、鼓励传统村落村民以入股或者引入第三方等方式开办乡村旅游、民宿餐饮、休闲度假、生态康养、非遗展馆、摄影美术、文化创意、体育赛事等特色经营活动", .duty⟩
theorem rule_7bc50d582a7c_27 (e : Evidence) :
    review check_7bc50d582a7c_27 e = finding check_7bc50d582a7c_27.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_27.office check_7bc50d582a7c_27.remit = .yes :=
  seen_iff check_7bc50d582a7c_27 e
example : tests check_7bc50d582a7c_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十八条（节选）　州、县（市）人民政府应当组织搜集、整理、研究传统村落中的藏戏、热贡艺术、达顿宴等非物质文化遗产，推动传统村落非物质文化遗产活态传承和保护发展，鼓励和支持传统村落开展金银铜雕、石刻木雕、藏靴、藏服、堆绣、藏酒、烧馍等传统技艺传承和发展。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_28 : Rule :=
  ⟨"州、县（市）人民政府", "组织搜集、整理、研究传统村落中的藏戏、热贡艺术、达顿宴等非物质文化遗产，推动传统村落非物质文化遗产活态传承和保护发展，鼓励和支持传统村落开展金银铜雕、石刻木雕、藏靴、藏服、堆绣、藏酒、烧馍等传统技艺传承和发展", .duty⟩
theorem rule_7bc50d582a7c_28 (e : Evidence) :
    review check_7bc50d582a7c_28 e = finding check_7bc50d582a7c_28.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_28.office check_7bc50d582a7c_28.remit = .yes :=
  seen_iff check_7bc50d582a7c_28 e
example : tests check_7bc50d582a7c_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十九条（节选）　州、县（市）人民政府应当加强传统村落道路、供水、供电、供暖、通讯、厕所、生活垃圾、污水处理等基础设施建设，改善传统村落人居环境，提高村民生活质量，推动传统民居宜居性改造，为村落保护发展和旅游开发创造条件。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_29 : Rule :=
  ⟨"州、县（市）人民政府", "加强传统村落道路、供水、供电、供暖、通讯、厕所、生活垃圾、污水处理等基础设施建设，改善传统村落人居环境，提高村民生活质量，推动传统民居宜居性改造，为村落保护发展和旅游开发创造条件", .duty⟩
theorem rule_7bc50d582a7c_29 (e : Evidence) :
    review check_7bc50d582a7c_29 e = finding check_7bc50d582a7c_29.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_29.office check_7bc50d582a7c_29.remit = .yes :=
  seen_iff check_7bc50d582a7c_29 e
example : tests check_7bc50d582a7c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十条（节选）　州、县（市）人民政府住房和城乡建设部门应当会同文体旅游广电、自然资源、农牧、民族宗教、林业和草原等部门，做好本行政区域传统村落普查工作，制作传统村落保护清单，实行名录保护制度，建立逐村按户登记档案，制作卫星云图、录制影像、图片资料、电子文档，建立数字化管理系统，为传统村落保护发展提供基础信息资料。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_30 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设部门", "会同文体旅游广电、自然资源、农牧、民族宗教、林业和草原等部门，做好本行政区域传统村落普查工作，制作传统村落保护清单，实行名录保护制度，建立逐村按户登记档案，制作卫星云图、录制影像、图片资料、电子文档，建立数字化管理系统，为传统村落保护发展提供基础信息资料", .duty⟩
theorem rule_7bc50d582a7c_30 (e : Evidence) :
    review check_7bc50d582a7c_30 e = finding check_7bc50d582a7c_30.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_30.office check_7bc50d582a7c_30.remit = .yes :=
  seen_iff check_7bc50d582a7c_30 e
example : tests check_7bc50d582a7c_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十三条（节选）　县（市）、乡（镇）人民政府应当根据实际工作需要，建立传统村落保护监督员制度，聘请传统村落保护专家、村民担任监督员，对传统村落保护发展规划实施及村落内建设活动进行监督。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_33 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "根据实际工作需要，建立传统村落保护监督员制度，聘请传统村落保护专家、村民担任监督员，对传统村落保护发展规划实施及村落内建设活动进行监督", .duty⟩
theorem rule_7bc50d582a7c_33 (e : Evidence) :
    review check_7bc50d582a7c_33 e = finding check_7bc50d582a7c_33.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_33.office check_7bc50d582a7c_33.remit = .yes :=
  seen_iff check_7bc50d582a7c_33 e
example : tests check_7bc50d582a7c_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十四条（节选）　州、县（市）人大常委会、乡（镇）人大主席团应当通过听取和审议专项工作报告，组织执法检查等方式，加强对传统村落保护发展的监督。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_34 : Rule :=
  ⟨"州、县（市）人大常委会、乡（镇）人大主席团", "通过听取和审议专项工作报告，组织执法检查等方式，加强对传统村落保护发展的监督", .duty⟩
theorem rule_7bc50d582a7c_34 (e : Evidence) :
    review check_7bc50d582a7c_34 e = finding check_7bc50d582a7c_34.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_34.office check_7bc50d582a7c_34.remit = .yes :=
  seen_iff check_7bc50d582a7c_34 e
example : tests check_7bc50d582a7c_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十六条（节选）　接到举报的部门应当及时处理，并将处理结果告知举报人。
机构身份与应办事项记录
-/
def check_7bc50d582a7c_36 : Rule :=
  ⟨"接到举报的部门", "及时处理，并将处理结果告知举报人", .duty⟩
theorem rule_7bc50d582a7c_36 (e : Evidence) :
    review check_7bc50d582a7c_36 e = finding check_7bc50d582a7c_36.role true ↔ e.sameCase = true ∧
    e.identity check_7bc50d582a7c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc50d582a7c_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc50d582a7c_36.office check_7bc50d582a7c_36.remit = .yes :=
  seen_iff check_7bc50d582a7c_36 e
example : tests check_7bc50d582a7c_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第四条（节选）　同仁市人民政府负责历史文化名城保护、传承、利用和管理工作。
机构身份与职责记录
-/
def check_a2c899b65792_4 : Rule :=
  ⟨"同仁市人民政府", "历史文化名城保护、传承、利用和管理工作", .responsible⟩
theorem rule_a2c899b65792_4 (e : Evidence) :
    review check_a2c899b65792_4 e = finding check_a2c899b65792_4.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_4.office check_a2c899b65792_4.remit = .yes :=
  seen_iff check_a2c899b65792_4 e
example : tests check_a2c899b65792_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第五条（节选）　州、市人民政府其他部门应当按照各自职责，负责历史文化名城保护和管理的相关工作。
机构身份与应办事项记录
-/
def check_a2c899b65792_5 : Rule :=
  ⟨"州、市人民政府其他部门", "按照各自职责，负责历史文化名城保护和管理的相关工作", .duty⟩
theorem rule_a2c899b65792_5 (e : Evidence) :
    review check_a2c899b65792_5 e = finding check_a2c899b65792_5.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_5.office check_a2c899b65792_5.remit = .yes :=
  seen_iff check_a2c899b65792_5 e
example : tests check_a2c899b65792_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第八条（节选）　州、市人民政府及其有关部门应当组织开展历史文化名城保护普法宣传，普及保护知识，增强公众保护意识。
机构身份与应办事项记录
-/
def check_a2c899b65792_8 : Rule :=
  ⟨"州、市人民政府及其有关部门", "组织开展历史文化名城保护普法宣传，普及保护知识，增强公众保护意识", .duty⟩
theorem rule_a2c899b65792_8 (e : Evidence) :
    review check_a2c899b65792_8 e = finding check_a2c899b65792_8.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_8.office check_a2c899b65792_8.remit = .yes :=
  seen_iff check_a2c899b65792_8 e
example : tests check_a2c899b65792_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十二条（节选）　州、市人民政府应当保护历史城区的传统格局、传统风貌和空间尺度。
机构身份与应办事项记录
-/
def check_a2c899b65792_12 : Rule :=
  ⟨"州、市人民政府", "保护历史城区的传统格局、传统风貌和空间尺度", .duty⟩
theorem rule_a2c899b65792_12 (e : Evidence) :
    review check_a2c899b65792_12 e = finding check_a2c899b65792_12.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_12.office check_a2c899b65792_12.remit = .yes :=
  seen_iff check_a2c899b65792_12 e
example : tests check_a2c899b65792_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十三条（节选）　州、市人民政府应当加强对历史文化名城中的古寨堡、古城遗址、古塔碉楼、街巷空间、传统民居、文物、非物质文化遗产以及环境景观的完整性保护，保持传统格局、地域特色、历史风貌，严格控制新建项目的建筑体量、建筑高度、建筑风格。
机构身份与应办事项记录
-/
def check_a2c899b65792_13 : Rule :=
  ⟨"州、市人民政府", "加强对历史文化名城中的古寨堡、古城遗址、古塔碉楼、街巷空间、传统民居、文物、非物质文化遗产以及环境景观的完整性保护，保持传统格局、地域特色、历史风貌，严格控制新建项目的建筑体量、建筑高度、建筑风格", .duty⟩
theorem rule_a2c899b65792_13 (e : Evidence) :
    review check_a2c899b65792_13 e = finding check_a2c899b65792_13.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_13.office check_a2c899b65792_13.remit = .yes :=
  seen_iff check_a2c899b65792_13 e
example : tests check_a2c899b65792_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十四条（节选）　州、市人民政府应当对历史文化名城合理利用进行业态策划和指导，鼓励和支持对热贡艺术、工艺美术和民族服饰、特色食品、特色产品制作等传统手工业、传统建筑营造及非物质文化遗产传承和利用，发展与传统文化相协调的特色餐饮、民宿、旅游观光等多样化特色产业。
机构身份与应办事项记录
-/
def check_a2c899b65792_24 : Rule :=
  ⟨"州、市人民政府", "对历史文化名城合理利用进行业态策划和指导，鼓励和支持对热贡艺术、工艺美术和民族服饰、特色食品、特色产品制作等传统手工业、传统建筑营造及非物质文化遗产传承和利用，发展与传统文化相协调的特色餐饮、民宿、旅游观光等多样化特色产业", .duty⟩
theorem rule_a2c899b65792_24 (e : Evidence) :
    review check_a2c899b65792_24 e = finding check_a2c899b65792_24.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_24.office check_a2c899b65792_24.remit = .yes :=
  seen_iff check_a2c899b65792_24 e
example : tests check_a2c899b65792_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十五条（节选）　州、市人民政府应当加强历史文化名城的活态保护，尊重居（村）民生活形态和传统习俗，保障居（村）民合法权益。
机构身份与应办事项记录
-/
def check_a2c899b65792_25 : Rule :=
  ⟨"州、市人民政府", "加强历史文化名城的活态保护，尊重居（村）民生活形态和传统习俗，保障居（村）民合法权益", .duty⟩
theorem rule_a2c899b65792_25 (e : Evidence) :
    review check_a2c899b65792_25 e = finding check_a2c899b65792_25.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_25.office check_a2c899b65792_25.remit = .yes :=
  seen_iff check_a2c899b65792_25 e
example : tests check_a2c899b65792_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十一条（节选）　州、市人民政府应当建立保护资金保障机制，将历史文化名城保护资金列入同级财政预算。
机构身份与应办事项记录
-/
def check_a2c899b65792_31 : Rule :=
  ⟨"州、市人民政府", "建立保护资金保障机制，将历史文化名城保护资金列入同级财政预算", .duty⟩
theorem rule_a2c899b65792_31 (e : Evidence) :
    review check_a2c899b65792_31 e = finding check_a2c899b65792_31.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_31.office check_a2c899b65792_31.remit = .yes :=
  seen_iff check_a2c899b65792_31 e
example : tests check_a2c899b65792_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十四条（节选）　州、市人民政府应当建立健全咨询、论证和评审工作制度，组织历史、文化、建筑、旅游、经济、法律等方面的专家参与历史文化名城保护重大议题的咨询、论证和评审，为历史文化名城保护利用提供智力支持。
机构身份与应办事项记录
-/
def check_a2c899b65792_34 : Rule :=
  ⟨"州、市人民政府", "建立健全咨询、论证和评审工作制度，组织历史、文化、建筑、旅游、经济、法律等方面的专家参与历史文化名城保护重大议题的咨询、论证和评审，为历史文化名城保护利用提供智力支持", .duty⟩
theorem rule_a2c899b65792_34 (e : Evidence) :
    review check_a2c899b65792_34 e = finding check_a2c899b65792_34.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_34.office check_a2c899b65792_34.remit = .yes :=
  seen_iff check_a2c899b65792_34 e
example : tests check_a2c899b65792_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十五条（节选）　州、市人大常委会、乡镇人大主席团应当通过听取和审议工作报告、开展执法检查等方式，加强对历史文化名城保护的工作监督。
机构身份与应办事项记录
-/
def check_a2c899b65792_35 : Rule :=
  ⟨"州、市人大常委会、乡镇人大主席团", "通过听取和审议工作报告、开展执法检查等方式，加强对历史文化名城保护的工作监督", .duty⟩
theorem rule_a2c899b65792_35 (e : Evidence) :
    review check_a2c899b65792_35 e = finding check_a2c899b65792_35.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_35.office check_a2c899b65792_35.remit = .yes :=
  seen_iff check_a2c899b65792_35 e
example : tests check_a2c899b65792_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十六条（节选）　州、市人民政府住房和城乡建设、文物行政等部门应当向社会公布举报电话和方式，及时受理举报并予以反馈。
机构身份与应办事项记录
-/
def check_a2c899b65792_36 : Rule :=
  ⟨"州、市人民政府住房和城乡建设、文物行政等部门", "向社会公布举报电话和方式，及时受理举报并予以反馈", .duty⟩
theorem rule_a2c899b65792_36 (e : Evidence) :
    review check_a2c899b65792_36 e = finding check_a2c899b65792_36.role true ↔ e.sameCase = true ∧
    e.identity check_a2c899b65792_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c899b65792_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c899b65792_36.office check_a2c899b65792_36.remit = .yes :=
  seen_iff check_a2c899b65792_36 e
example : tests check_a2c899b65792_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第九条（节选）　平安建设成员单位应当履行平安建设职责，指导、督促、推进本行业本系统本单位平安建设工作。
机构身份与应办事项记录
-/
def check_f6c8d4063a37_9 : Rule :=
  ⟨"平安建设成员单位", "履行平安建设职责，指导、督促、推进本行业本系统本单位平安建设工作", .duty⟩
theorem rule_f6c8d4063a37_9 (e : Evidence) :
    review check_f6c8d4063a37_9 e = finding check_f6c8d4063a37_9.role true ↔ e.sameCase = true ∧
    e.identity check_f6c8d4063a37_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6c8d4063a37_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6c8d4063a37_9.office check_f6c8d4063a37_9.remit = .yes :=
  seen_iff check_f6c8d4063a37_9 e
example : tests check_f6c8d4063a37_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十五条（节选）　生态环境、自然资源、农牧、林业和草原、水利等部门应当落实生态环境安全监督管理责任，依法保护土地、草原、森林、湿地、河湖、矿产等自然资源，做好自然资源纠纷化解工作，依法查处破坏生态环境的违法行为。
机构身份与应办事项记录
-/
def check_f6c8d4063a37_15 : Rule :=
  ⟨"生态环境、自然资源、农牧、林业和草原、水利等部门", "落实生态环境安全监督管理责任，依法保护土地、草原、森林、湿地、河湖、矿产等自然资源，做好自然资源纠纷化解工作，依法查处破坏生态环境的违法行为", .duty⟩
theorem rule_f6c8d4063a37_15 (e : Evidence) :
    review check_f6c8d4063a37_15 e = finding check_f6c8d4063a37_15.role true ↔ e.sameCase = true ∧
    e.identity check_f6c8d4063a37_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6c8d4063a37_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6c8d4063a37_15.office check_f6c8d4063a37_15.remit = .yes :=
  seen_iff check_f6c8d4063a37_15 e
example : tests check_f6c8d4063a37_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十二条（节选）　信访部门应当畅通和规范群众诉求表达、利益协调、权益保障渠道，健全访调对接机制，依法分类处理信访诉求，跟踪、督促和协调信访事项，及时化解重大、疑难信访案件，解决群众的合法合理诉求。
机构身份与应办事项记录
-/
def check_f6c8d4063a37_32 : Rule :=
  ⟨"信访部门", "畅通和规范群众诉求表达、利益协调、权益保障渠道，健全访调对接机制，依法分类处理信访诉求，跟踪、督促和协调信访事项，及时化解重大、疑难信访案件，解决群众的合法合理诉求", .duty⟩
theorem rule_f6c8d4063a37_32 (e : Evidence) :
    review check_f6c8d4063a37_32 e = finding check_f6c8d4063a37_32.role true ↔ e.sameCase = true ∧
    e.identity check_f6c8d4063a37_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6c8d4063a37_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6c8d4063a37_32.office check_f6c8d4063a37_32.remit = .yes :=
  seen_iff check_f6c8d4063a37_32 e
example : tests check_f6c8d4063a37_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十五条（节选）　人力资源和社会保障、住房和城乡建设、交通运输、水利等部门应当建立劳动争议风险防范机制，及时排查和依法处理招录招聘、劳动关系、拖欠农民工工资、社会保障等领域纠纷，防止纠纷激化引发群体性事件。
机构身份与应办事项记录
-/
def check_f6c8d4063a37_35 : Rule :=
  ⟨"人力资源和社会保障、住房和城乡建设、交通运输、水利等部门", "建立劳动争议风险防范机制，及时排查和依法处理招录招聘、劳动关系、拖欠农民工工资、社会保障等领域纠纷，防止纠纷激化引发群体性事件", .duty⟩
theorem rule_f6c8d4063a37_35 (e : Evidence) :
    review check_f6c8d4063a37_35 e = finding check_f6c8d4063a37_35.role true ↔ e.sameCase = true ∧
    e.identity check_f6c8d4063a37_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6c8d4063a37_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6c8d4063a37_35.office check_f6c8d4063a37_35.remit = .yes :=
  seen_iff check_f6c8d4063a37_35 e
example : tests check_f6c8d4063a37_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十八条（节选）　机关、团体、企业事业单位以及其他社会组织应当协同和配合本地区本系统平安建设，建立健全内部安全责任制度，维护本单位工作、生产、经营、教学和科研秩序。
机构身份与应办事项记录
-/
def check_f6c8d4063a37_38 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他社会组织", "协同和配合本地区本系统平安建设，建立健全内部安全责任制度，维护本单位工作、生产、经营、教学和科研秩序", .duty⟩
theorem rule_f6c8d4063a37_38 (e : Evidence) :
    review check_f6c8d4063a37_38 e = finding check_f6c8d4063a37_38.role true ↔ e.sameCase = true ∧
    e.identity check_f6c8d4063a37_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6c8d4063a37_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6c8d4063a37_38.office check_f6c8d4063a37_38.remit = .yes :=
  seen_iff check_f6c8d4063a37_38 e
example : tests check_f6c8d4063a37_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十九条（节选）　工会、共青团、妇联、残联等人民团体应当结合各自职责和工作特点，协同做好平安建设相关工作，教育引导职工、青少年、妇女、残疾人等群体正确处理工作、学习、恋爱、婚姻、家庭等方面关系，依法维护其合法权益。
机构身份与应办事项记录
-/
def check_f6c8d4063a37_39 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", "结合各自职责和工作特点，协同做好平安建设相关工作，教育引导职工、青少年、妇女、残疾人等群体正确处理工作、学习、恋爱、婚姻、家庭等方面关系，依法维护其合法权益", .duty⟩
theorem rule_f6c8d4063a37_39 (e : Evidence) :
    review check_f6c8d4063a37_39 e = finding check_f6c8d4063a37_39.role true ↔ e.sameCase = true ∧
    e.identity check_f6c8d4063a37_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6c8d4063a37_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6c8d4063a37_39.office check_f6c8d4063a37_39.remit = .yes :=
  seen_iff check_f6c8d4063a37_39 e
example : tests check_f6c8d4063a37_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四条（节选）　州、县（市）人民政府应当加强水资源保护工作，将其纳入国民经济和社会发展规划，建立和完善水资源保护机制，实施水资源保护目标绩效考核，加大对水资源保护的财政投入。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强水资源保护工作，将其纳入国民经济和社会发展规划，建立和完善水资源保护机制，实施水资源保护目标绩效考核，加大对水资源保护的财政投入", .duty⟩
theorem rule_77c69c4c8cf1_4 (e : Evidence) :
    review check_77c69c4c8cf1_4 e = finding check_77c69c4c8cf1_4.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_4.office check_77c69c4c8cf1_4.remit = .yes :=
  seen_iff check_77c69c4c8cf1_4 e
example : tests check_77c69c4c8cf1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第五条（节选）　州、县（市）人民政府水行政主管部门负责本行政区域内水资源保护的组织实施和监督管理工作。
机构身份与职责记录
-/
def check_77c69c4c8cf1_5 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "本行政区域内水资源保护的组织实施和监督管理工作", .responsible⟩
theorem rule_77c69c4c8cf1_5 (e : Evidence) :
    review check_77c69c4c8cf1_5 e = finding check_77c69c4c8cf1_5.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_5.office check_77c69c4c8cf1_5.remit = .yes :=
  seen_iff check_77c69c4c8cf1_5 e
example : tests check_77c69c4c8cf1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十一条（节选）　州人民政府生态环境主管部门应当会同同级水行政主管部门以及其他有关部门，根据水资源保护规划和经济社会发展要求，按照管辖权限对本行政区域内河道、湖泊等水域拟定水功能区划，报本级人民政府批准。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_11 : Rule :=
  ⟨"州人民政府生态环境主管部门", "会同同级水行政主管部门以及其他有关部门，根据水资源保护规划和经济社会发展要求，按照管辖权限对本行政区域内河道、湖泊等水域拟定水功能区划，报本级人民政府批准", .duty⟩
theorem rule_77c69c4c8cf1_11 (e : Evidence) :
    review check_77c69c4c8cf1_11 e = finding check_77c69c4c8cf1_11.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_11.office check_77c69c4c8cf1_11.remit = .yes :=
  seen_iff check_77c69c4c8cf1_11 e
example : tests check_77c69c4c8cf1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十二条（节选）　州、县（市）人民政府水行政主管部门应当会同生态环境主管部门制定保障生态流量的水量调度方案，确定河流的合理流量和湖泊、水库的合理水位。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_12 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "会同生态环境主管部门制定保障生态流量的水量调度方案，确定河流的合理流量和湖泊、水库的合理水位", .duty⟩
theorem rule_77c69c4c8cf1_12 (e : Evidence) :
    review check_77c69c4c8cf1_12 e = finding check_77c69c4c8cf1_12.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_12.office check_77c69c4c8cf1_12.remit = .yes :=
  seen_iff check_77c69c4c8cf1_12 e
example : tests check_77c69c4c8cf1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十四条（节选）　州、县（市）人民政府应当严守生态保护红线，加强对重要水资源地的保护和监督管理。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_14 : Rule :=
  ⟨"州、县（市）人民政府", "严守生态保护红线，加强对重要水资源地的保护和监督管理", .duty⟩
theorem rule_77c69c4c8cf1_14 (e : Evidence) :
    review check_77c69c4c8cf1_14 e = finding check_77c69c4c8cf1_14.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_14.office check_77c69c4c8cf1_14.remit = .yes :=
  seen_iff check_77c69c4c8cf1_14 e
example : tests check_77c69c4c8cf1_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十六条（节选）　县级以上人民政府生态环境主管部门应当在水功能区边界设立明显标志，明确水质保护目标。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_16 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "在水功能区边界设立明显标志，明确水质保护目标", .duty⟩
theorem rule_77c69c4c8cf1_16 (e : Evidence) :
    review check_77c69c4c8cf1_16 e = finding check_77c69c4c8cf1_16.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_16.office check_77c69c4c8cf1_16.remit = .yes :=
  seen_iff check_77c69c4c8cf1_16 e
example : tests check_77c69c4c8cf1_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十条（节选）　州、县（市）人民政府应当对本行政区域内的用水实行总量控制。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_20 : Rule :=
  ⟨"州、县（市）人民政府", "对本行政区域内的用水实行总量控制", .duty⟩
theorem rule_77c69c4c8cf1_20 (e : Evidence) :
    review check_77c69c4c8cf1_20 e = finding check_77c69c4c8cf1_20.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_20.office check_77c69c4c8cf1_20.remit = .yes :=
  seen_iff check_77c69c4c8cf1_20 e
example : tests check_77c69c4c8cf1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十一条（节选）　州、县（市）人民政府应当加快城乡供水工程建设，推进城乡一体化供水，保障城乡居民饮用水水质和水量。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_21 : Rule :=
  ⟨"州、县（市）人民政府", "加快城乡供水工程建设，推进城乡一体化供水，保障城乡居民饮用水水质和水量", .duty⟩
theorem rule_77c69c4c8cf1_21 (e : Evidence) :
    review check_77c69c4c8cf1_21 e = finding check_77c69c4c8cf1_21.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_21.office check_77c69c4c8cf1_21.remit = .yes :=
  seen_iff check_77c69c4c8cf1_21 e
example : tests check_77c69c4c8cf1_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十七条（节选）　州、县（市）人民政府水行政主管部门应当加强对废弃水井实施封填处理措施的监督。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_27 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "加强对废弃水井实施封填处理措施的监督", .duty⟩
theorem rule_77c69c4c8cf1_27 (e : Evidence) :
    review check_77c69c4c8cf1_27 e = finding check_77c69c4c8cf1_27.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_27.office check_77c69c4c8cf1_27.remit = .yes :=
  seen_iff check_77c69c4c8cf1_27 e
example : tests check_77c69c4c8cf1_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十九条（节选）　州、县（市）人民政府应当依法加强黄河流域水源涵养区的保护，开展生态脆弱地区水生态修复工程建设，建立生态保护与修复维护管理机制，维护生态环境安全。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_29 : Rule :=
  ⟨"州、县（市）人民政府", "依法加强黄河流域水源涵养区的保护，开展生态脆弱地区水生态修复工程建设，建立生态保护与修复维护管理机制，维护生态环境安全", .duty⟩
theorem rule_77c69c4c8cf1_29 (e : Evidence) :
    review check_77c69c4c8cf1_29 e = finding check_77c69c4c8cf1_29.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_29.office check_77c69c4c8cf1_29.remit = .yes :=
  seen_iff check_77c69c4c8cf1_29 e
example : tests check_77c69c4c8cf1_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十一条（节选）　州、县（市）人民政府水行政主管部门应当会同生态环境等主管部门提出饮用水水源地名录和管理单位名录，报本级人民政府核准后向社会公布。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_31 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "会同生态环境等主管部门提出饮用水水源地名录和管理单位名录，报本级人民政府核准后向社会公布", .duty⟩
theorem rule_77c69c4c8cf1_31 (e : Evidence) :
    review check_77c69c4c8cf1_31 e = finding check_77c69c4c8cf1_31.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_31.office check_77c69c4c8cf1_31.remit = .yes :=
  seen_iff check_77c69c4c8cf1_31 e
example : tests check_77c69c4c8cf1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十三条（节选）　州、县（市）人民政府应当加强水源地保护区水源涵养林和护岸林的保护，并纳入当地林业发展规划和公益林保护管理，建立公益林补偿机制。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_33 : Rule :=
  ⟨"州、县（市）人民政府", "加强水源地保护区水源涵养林和护岸林的保护，并纳入当地林业发展规划和公益林保护管理，建立公益林补偿机制", .duty⟩
theorem rule_77c69c4c8cf1_33 (e : Evidence) :
    review check_77c69c4c8cf1_33 e = finding check_77c69c4c8cf1_33.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_33.office check_77c69c4c8cf1_33.remit = .yes :=
  seen_iff check_77c69c4c8cf1_33 e
example : tests check_77c69c4c8cf1_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十四条（节选）　饮用水水源地管理单位、取水单位应当按照各自职责建立、健全巡查制度，对饮用水水源地及相关设施进行巡查，并做好巡查记录。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_34 : Rule :=
  ⟨"饮用水水源地管理单位、取水单位", "按照各自职责建立、健全巡查制度，对饮用水水源地及相关设施进行巡查，并做好巡查记录", .duty⟩
theorem rule_77c69c4c8cf1_34 (e : Evidence) :
    review check_77c69c4c8cf1_34 e = finding check_77c69c4c8cf1_34.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_34.office check_77c69c4c8cf1_34.remit = .yes :=
  seen_iff check_77c69c4c8cf1_34 e
example : tests check_77c69c4c8cf1_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十五条（节选）　州、县（市）人民政府应当坚持厉行节约、合理开发，降低水资源消耗和损失，实施全社会节水行动。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_35 : Rule :=
  ⟨"州、县（市）人民政府", "坚持厉行节约、合理开发，降低水资源消耗和损失，实施全社会节水行动", .duty⟩
theorem rule_77c69c4c8cf1_35 (e : Evidence) :
    review check_77c69c4c8cf1_35 e = finding check_77c69c4c8cf1_35.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_35.office check_77c69c4c8cf1_35.remit = .yes :=
  seen_iff check_77c69c4c8cf1_35 e
example : tests check_77c69c4c8cf1_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十六条（节选）　州、县（市）人民政府应当采取有效措施，鼓励收集利用雨水、雪水，补充生产和生活用水。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_36 : Rule :=
  ⟨"州、县（市）人民政府", "采取有效措施，鼓励收集利用雨水、雪水，补充生产和生活用水", .duty⟩
theorem rule_77c69c4c8cf1_36 (e : Evidence) :
    review check_77c69c4c8cf1_36 e = finding check_77c69c4c8cf1_36.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_36.office check_77c69c4c8cf1_36.remit = .yes :=
  seen_iff check_77c69c4c8cf1_36 e
example : tests check_77c69c4c8cf1_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十七条（节选）　州、县（市）人民政府水行政主管部门应当建立用水档案，建立健全统计资料管理制度。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_37 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "建立用水档案，建立健全统计资料管理制度", .duty⟩
theorem rule_77c69c4c8cf1_37 (e : Evidence) :
    review check_77c69c4c8cf1_37 e = finding check_77c69c4c8cf1_37.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_37.office check_77c69c4c8cf1_37.remit = .yes :=
  seen_iff check_77c69c4c8cf1_37 e
example : tests check_77c69c4c8cf1_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十八条（节选）　新建、扩建、改建建设项目建设单位应当配套建设节水设施。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_38 : Rule :=
  ⟨"新建、扩建、改建建设项目建设单位", "配套建设节水设施", .duty⟩
theorem rule_77c69c4c8cf1_38 (e : Evidence) :
    review check_77c69c4c8cf1_38 e = finding check_77c69c4c8cf1_38.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_38.office check_77c69c4c8cf1_38.remit = .yes :=
  seen_iff check_77c69c4c8cf1_38 e
example : tests check_77c69c4c8cf1_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十九条（节选）　州、县（市）人民政府及有关部门应当采取措施，降低供水管网漏失率，鼓励和支持节水技术的开发，推广节水技术、工艺、设备和产品，提高节水水平和效能。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_39 : Rule :=
  ⟨"州、县（市）人民政府及有关部门", "采取措施，降低供水管网漏失率，鼓励和支持节水技术的开发，推广节水技术、工艺、设备和产品，提高节水水平和效能", .duty⟩
theorem rule_77c69c4c8cf1_39 (e : Evidence) :
    review check_77c69c4c8cf1_39 e = finding check_77c69c4c8cf1_39.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_39.office check_77c69c4c8cf1_39.remit = .yes :=
  seen_iff check_77c69c4c8cf1_39 e
example : tests check_77c69c4c8cf1_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第六条（节选）　县林业和草原行政主管部门应当每年抽查本行政区域内草畜平衡情况，每三年核定一次草原载畜量。
机构身份与应办事项记录
-/
def check_d4116681597b_6 : Rule :=
  ⟨"县林业和草原行政主管部门", "每年抽查本行政区域内草畜平衡情况，每三年核定一次草原载畜量", .duty⟩
theorem rule_d4116681597b_6 (e : Evidence) :
    review check_d4116681597b_6 e = finding check_d4116681597b_6.role true ↔ e.sameCase = true ∧
    e.identity check_d4116681597b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4116681597b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4116681597b_6.office check_d4116681597b_6.remit = .yes :=
  seen_iff check_d4116681597b_6 e
example : tests check_d4116681597b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十二条（节选）　县人民政府应当在禁牧、休牧区设立管护站点和公益性管理岗位，并优先安排原草原承包经营者从事管护工作。
机构身份与应办事项记录
-/
def check_d4116681597b_12 : Rule :=
  ⟨"县人民政府", "在禁牧、休牧区设立管护站点和公益性管理岗位，并优先安排原草原承包经营者从事管护工作", .duty⟩
theorem rule_d4116681597b_12 (e : Evidence) :
    review check_d4116681597b_12 e = finding check_d4116681597b_12.role true ↔ e.sameCase = true ∧
    e.identity check_d4116681597b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4116681597b_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4116681597b_12.office check_d4116681597b_12.remit = .yes :=
  seen_iff check_d4116681597b_12 e
example : tests check_d4116681597b_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十四条（节选）　村集体经济组织、草原承包经营者应当按照草原保护建设利用规划建立饲草料基地，储备草料。
机构身份与应办事项记录
-/
def check_d4116681597b_14 : Rule :=
  ⟨"村集体经济组织、草原承包经营者", "按照草原保护建设利用规划建立饲草料基地，储备草料", .duty⟩
theorem rule_d4116681597b_14 (e : Evidence) :
    review check_d4116681597b_14 e = finding check_d4116681597b_14.role true ↔ e.sameCase = true ∧
    e.identity check_d4116681597b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4116681597b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4116681597b_14.office check_d4116681597b_14.remit = .yes :=
  seen_iff check_d4116681597b_14 e
example : tests check_d4116681597b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十五条（节选）　县人民政府应当实行禁牧区草原动态管理机制，根据有关规定确定禁牧草原和期限并予以公布。
机构身份与应办事项记录
-/
def check_d4116681597b_15 : Rule :=
  ⟨"县人民政府", "实行禁牧区草原动态管理机制，根据有关规定确定禁牧草原和期限并予以公布", .duty⟩
theorem rule_d4116681597b_15 (e : Evidence) :
    review check_d4116681597b_15 e = finding check_d4116681597b_15.role true ↔ e.sameCase = true ∧
    e.identity check_d4116681597b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4116681597b_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4116681597b_15.office check_d4116681597b_15.remit = .yes :=
  seen_iff check_d4116681597b_15 e
example : tests check_d4116681597b_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十六条（节选）　县林业和草原行政主管部门、乡（镇）人民政府、村集体经济组织应当加强对草原承包经营者或者草原使用者冬夏转场放牧迁移时间的监督管理。
机构身份与应办事项记录
-/
def check_d4116681597b_16 : Rule :=
  ⟨"县林业和草原行政主管部门、乡（镇）人民政府、村集体经济组织", "加强对草原承包经营者或者草原使用者冬夏转场放牧迁移时间的监督管理", .duty⟩
theorem rule_d4116681597b_16 (e : Evidence) :
    review check_d4116681597b_16 e = finding check_d4116681597b_16.role true ↔ e.sameCase = true ∧
    e.identity check_d4116681597b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4116681597b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4116681597b_16.office check_d4116681597b_16.remit = .yes :=
  seen_iff check_d4116681597b_16 e
example : tests check_d4116681597b_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第五条（节选）　热贡文化生态保护区管理机构负责保护区内非物质文化遗产区域性整体保护的管理、协调和监督工作。
机构身份与职责记录
-/
def check_dd80a416f643_5 : Rule :=
  ⟨"热贡文化生态保护区管理机构", "保护区内非物质文化遗产区域性整体保护的管理、协调和监督工作", .responsible⟩
theorem rule_dd80a416f643_5 (e : Evidence) :
    review check_dd80a416f643_5 e = finding check_dd80a416f643_5.role true ↔ e.sameCase = true ∧
    e.identity check_dd80a416f643_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd80a416f643_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd80a416f643_5.office check_dd80a416f643_5.remit = .yes :=
  seen_iff check_dd80a416f643_5 e
example : tests check_dd80a416f643_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十三条（节选）　中小学校、职业技术学校应当按照教育主管部门的规定，开展相关的非物质文化遗产教育，传承和弘扬中华优秀传统文化，支持职业技术学校建立非物质文化遗产实训基地。
机构身份与应办事项记录
-/
def check_dd80a416f643_23 : Rule :=
  ⟨"中小学校、职业技术学校", "按照教育主管部门的规定，开展相关的非物质文化遗产教育，传承和弘扬中华优秀传统文化，支持职业技术学校建立非物质文化遗产实训基地", .duty⟩
theorem rule_dd80a416f643_23 (e : Evidence) :
    review check_dd80a416f643_23 e = finding check_dd80a416f643_23.role true ↔ e.sameCase = true ∧
    e.identity check_dd80a416f643_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd80a416f643_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd80a416f643_23.office check_dd80a416f643_23.remit = .yes :=
  seen_iff check_dd80a416f643_23 e
example : tests check_dd80a416f643_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十五条（节选）　县（市）人民政府可以利用现有黄河支流及其湿地资源，加快地形地貌整理、背景绿化、植被恢复等，保护和恢复水系及其湿地生态系统的完整性。
机构身份与可选事项记录
-/
def check_9b4c7cf3796f_15 : Rule :=
  ⟨"县（市）人民政府", "利用现有黄河支流及其湿地资源，加快地形地貌整理、背景绿化、植被恢复等，保护和恢复水系及其湿地生态系统的完整性", .permission⟩
theorem rule_9b4c7cf3796f_15 (e : Evidence) :
    review check_9b4c7cf3796f_15 e = finding check_9b4c7cf3796f_15.role true ↔ e.sameCase = true ∧
    e.identity check_9b4c7cf3796f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b4c7cf3796f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b4c7cf3796f_15.office check_9b4c7cf3796f_15.remit = .yes :=
  seen_iff check_9b4c7cf3796f_15 e
example : tests check_9b4c7cf3796f_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十一条（节选）　县（市）人民政府应当在黄河支流重点污染防治河段、污水处理厂尾水排放口等区域，因地制宜规划建设必要的人工湿地或者氧化塘，净化水质，保持水体生态安全。
机构身份与应办事项记录
-/
def check_9b4c7cf3796f_21 : Rule :=
  ⟨"县（市）人民政府", "在黄河支流重点污染防治河段、污水处理厂尾水排放口等区域，因地制宜规划建设必要的人工湿地或者氧化塘，净化水质，保持水体生态安全", .duty⟩
theorem rule_9b4c7cf3796f_21 (e : Evidence) :
    review check_9b4c7cf3796f_21 e = finding check_9b4c7cf3796f_21.role true ↔ e.sameCase = true ∧
    e.identity check_9b4c7cf3796f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b4c7cf3796f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b4c7cf3796f_21.office check_9b4c7cf3796f_21.remit = .yes :=
  seen_iff check_9b4c7cf3796f_21 e
example : tests check_9b4c7cf3796f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
