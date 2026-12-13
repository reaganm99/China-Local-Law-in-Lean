import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四条（节选）　市卫生行政部门主管全市母婴保健工作，区县（自治县）卫生行政部门负责管理本行政区域内的母婴保健工作。
机构身份与职责记录
-/
def check_e957d3c4857e_4 : Rule :=
  ⟨"市卫生行政部门", "全市母婴保健工作，区县（自治县）卫生行政部门负责管理本行政区域内的母婴保健工作", .responsible⟩
theorem rule_e957d3c4857e_4 (e : Evidence) :
    review check_e957d3c4857e_4 e = finding check_e957d3c4857e_4.role true ↔ e.sameCase = true ∧
    e.identity check_e957d3c4857e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e957d3c4857e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e957d3c4857e_4.office check_e957d3c4857e_4.remit = .yes :=
  seen_iff check_e957d3c4857e_4 e
example : tests check_e957d3c4857e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第二十二条（节选）　市旅游、文化行政主管部门应当支持民族自治地方保护和合理开发自然、人文等旅游资源，加强旅游区（点）及其配套设施建设，发展以生态体验和民族文化为特色的旅游业。
机构身份与应办事项记录
-/
def check_637354c87c7d_22 : Rule :=
  ⟨"市旅游、文化行政主管部门", "支持民族自治地方保护和合理开发自然、人文等旅游资源，加强旅游区（点）及其配套设施建设，发展以生态体验和民族文化为特色的旅游业", .duty⟩
theorem rule_637354c87c7d_22 (e : Evidence) :
    review check_637354c87c7d_22 e = finding check_637354c87c7d_22.role true ↔ e.sameCase = true ∧
    e.identity check_637354c87c7d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_637354c87c7d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_637354c87c7d_22.office check_637354c87c7d_22.remit = .yes :=
  seen_iff check_637354c87c7d_22 e
example : tests check_637354c87c7d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三条（节选）　市城市管理主管部门负责全市市政设施管理标准的制定、规划编制、行业指导、监督检查以及由市人民政府确定的市政设施的直接管理工作。
机构身份与职责记录
-/
def check_c13323a40263_3 : Rule :=
  ⟨"市城市管理主管部门", "全市市政设施管理标准的制定、规划编制、行业指导、监督检查以及由市人民政府确定的市政设施的直接管理工作", .responsible⟩
theorem rule_c13323a40263_3 (e : Evidence) :
    review check_c13323a40263_3 e = finding check_c13323a40263_3.role true ↔ e.sameCase = true ∧
    e.identity check_c13323a40263_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c13323a40263_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c13323a40263_3.office check_c13323a40263_3.remit = .yes :=
  seen_iff check_c13323a40263_3 e
example : tests check_c13323a40263_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第四条（节选）　各级人民政府负责领导查禁赌博的工作，督促和检查本条例的实施。
机构身份与职责记录
-/
def check_e75967f0f818_4 : Rule :=
  ⟨"各级人民政府", "领导查禁赌博的工作，督促和检查本条例的实施", .responsible⟩
theorem rule_e75967f0f818_4 (e : Evidence) :
    review check_e75967f0f818_4 e = finding check_e75967f0f818_4.role true ↔ e.sameCase = true ∧
    e.identity check_e75967f0f818_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e75967f0f818_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e75967f0f818_4.office check_e75967f0f818_4.remit = .yes :=
  seen_iff check_e75967f0f818_4 e
example : tests check_e75967f0f818_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四十六条（节选）　市、区县（自治县）总工会、行业工会可以成立劳动争议调解组织，协助劳动争议调解仲裁机构做好劳动争议调解工作。
机构身份与可选事项记录
-/
def check_a8a6f7291199_46 : Rule :=
  ⟨"市、区县（自治县）总工会、行业工会", "成立劳动争议调解组织，协助劳动争议调解仲裁机构做好劳动争议调解工作", .permission⟩
theorem rule_a8a6f7291199_46 (e : Evidence) :
    review check_a8a6f7291199_46 e = finding check_a8a6f7291199_46.role true ↔ e.sameCase = true ∧
    e.identity check_a8a6f7291199_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8a6f7291199_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8a6f7291199_46.office check_a8a6f7291199_46.remit = .yes :=
  seen_iff check_a8a6f7291199_46 e
example : tests check_a8a6f7291199_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十二条（节选）　海事管理机构和生态环境、住房城乡建设、城市管理、交通运输等部门应当对船舶水污染物交付、接收、转运和处置实施联合监管，定期开展联合检查。
机构身份与应办事项记录
-/
def check_f2ca92bce3e8_12 : Rule :=
  ⟨"海事管理机构和生态环境、住房城乡建设、城市管理、交通运输等部门", "对船舶水污染物交付、接收、转运和处置实施联合监管，定期开展联合检查", .duty⟩
theorem rule_f2ca92bce3e8_12 (e : Evidence) :
    review check_f2ca92bce3e8_12 e = finding check_f2ca92bce3e8_12.role true ↔ e.sameCase = true ∧
    e.identity check_f2ca92bce3e8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f2ca92bce3e8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f2ca92bce3e8_12.office check_f2ca92bce3e8_12.remit = .yes :=
  seen_iff check_f2ca92bce3e8_12 e
example : tests check_f2ca92bce3e8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十八条（节选）　有关部门应当督促指导提供住宿、娱乐、洗浴、美容美发等服务的经营者，对其从业人员进行艾滋病防治知识培训，在经营场所公开张贴或者摆放艾滋病防治知识宣传材料。
机构身份与应办事项记录
-/
def check_bf2be12d91e4_18 : Rule :=
  ⟨"有关部门", "督促指导提供住宿、娱乐、洗浴、美容美发等服务的经营者，对其从业人员进行艾滋病防治知识培训，在经营场所公开张贴或者摆放艾滋病防治知识宣传材料", .duty⟩
theorem rule_bf2be12d91e4_18 (e : Evidence) :
    review check_bf2be12d91e4_18 e = finding check_bf2be12d91e4_18.role true ↔ e.sameCase = true ∧
    e.identity check_bf2be12d91e4_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf2be12d91e4_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf2be12d91e4_18.office check_bf2be12d91e4_18.remit = .yes :=
  seen_iff check_bf2be12d91e4_18 e
example : tests check_bf2be12d91e4_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第九条（节选）　市、区县（自治县）人民政府应当组织文化主管部门及其他有关部门对本行政区域内的非物质文化遗产进行调查，通过普查等方式真实、系统、全面记录非物质文化遗产。
机构身份与应办事项记录
-/
def check_004e049e1fa0_9 : Rule :=
  ⟨"市、区县（自治县）人民政府", "组织文化主管部门及其他有关部门对本行政区域内的非物质文化遗产进行调查，通过普查等方式真实、系统、全面记录非物质文化遗产", .duty⟩
theorem rule_004e049e1fa0_9 (e : Evidence) :
    review check_004e049e1fa0_9 e = finding check_004e049e1fa0_9.role true ↔ e.sameCase = true ∧
    e.identity check_004e049e1fa0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_004e049e1fa0_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_004e049e1fa0_9.office check_004e049e1fa0_9.remit = .yes :=
  seen_iff check_004e049e1fa0_9 e
example : tests check_004e049e1fa0_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
