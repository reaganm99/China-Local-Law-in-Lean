import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四条（节选）　州、县（市）人民政府应当加强对本行政区域内传统村落保护工作的领导，将传统村落保护纳入国民经济和社会发展规划，制定政策措施，统筹解决传统村落保护中的重大问题。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对本行政区域内传统村落保护工作的领导，将传统村落保护纳入国民经济和社会发展规划，制定政策措施，统筹解决传统村落保护中的重大问题", .duty⟩
theorem rule_2523b0ec3d4b_4 (e : Evidence) :
    review check_2523b0ec3d4b_4 e = finding check_2523b0ec3d4b_4.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_4.office check_2523b0ec3d4b_4.remit = .yes :=
  seen_iff check_2523b0ec3d4b_4 e
example : tests check_2523b0ec3d4b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第九条（节选）　州、县（市）人民政府及其有关部门应当加强传统村落保护宣传工作，提高全社会对传统村落的保护意识。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_9 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "加强传统村落保护宣传工作，提高全社会对传统村落的保护意识", .duty⟩
theorem rule_2523b0ec3d4b_9 (e : Evidence) :
    review check_2523b0ec3d4b_9 e = finding check_2523b0ec3d4b_9.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_9.office check_2523b0ec3d4b_9.remit = .yes :=
  seen_iff check_2523b0ec3d4b_9 e
example : tests check_2523b0ec3d4b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十条（节选）　县（市）人民政府住房和城乡建设主管部门应当会同文化和旅游等部门，对传统村落的自然、历史、人文资源、现状以及建村年代等基本情况进行普查登记，并建立传统村落档案，为申报、认定县级以上传统村落提供支撑。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_10 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设主管部门", "会同文化和旅游等部门，对传统村落的自然、历史、人文资源、现状以及建村年代等基本情况进行普查登记，并建立传统村落档案，为申报、认定县级以上传统村落提供支撑", .duty⟩
theorem rule_2523b0ec3d4b_10 (e : Evidence) :
    review check_2523b0ec3d4b_10 e = finding check_2523b0ec3d4b_10.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_10.office check_2523b0ec3d4b_10.remit = .yes :=
  seen_iff check_2523b0ec3d4b_10 e
example : tests check_2523b0ec3d4b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十一条（节选）　州、县（市）人民政府住房和城乡建设主管部门应当会同文化和旅游等主管部门，建立传统村落名录，对符合认定条件、已由本级人民政府批准公布的传统村落分别列入州级、县级传统村落名录，并制作分布图。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_11 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "会同文化和旅游等主管部门，建立传统村落名录，对符合认定条件、已由本级人民政府批准公布的传统村落分别列入州级、县级传统村落名录，并制作分布图", .duty⟩
theorem rule_2523b0ec3d4b_11 (e : Evidence) :
    review check_2523b0ec3d4b_11 e = finding check_2523b0ec3d4b_11.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_11.office check_2523b0ec3d4b_11.remit = .yes :=
  seen_iff check_2523b0ec3d4b_11 e
example : tests check_2523b0ec3d4b_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十条（节选）　州、县（市）人民政府应当完善传统村落道路、供水供电、通信、公共照明、生活垃圾、污水处理等基础设施，并与传统村落整体风貌相协调。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_30 : Rule :=
  ⟨"州、县（市）人民政府", "完善传统村落道路、供水供电、通信、公共照明、生活垃圾、污水处理等基础设施，并与传统村落整体风貌相协调", .duty⟩
theorem rule_2523b0ec3d4b_30 (e : Evidence) :
    review check_2523b0ec3d4b_30 e = finding check_2523b0ec3d4b_30.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_30.office check_2523b0ec3d4b_30.remit = .yes :=
  seen_iff check_2523b0ec3d4b_30 e
example : tests check_2523b0ec3d4b_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十三条（节选）　州、县（市）人民政府住房和城乡建设主管部门应当会同文化和旅游等主管部门，组织州内外有关专家、学者等，研究挖掘传统村落在聚落选址、空间布局、建筑理念、建筑造型、建筑艺术、与周围环境和谐关系等方面的历史文化价值和精神内涵，并根据当地居民生活和社会经济发展需求拓展使用功能。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_33 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "会同文化和旅游等主管部门，组织州内外有关专家、学者等，研究挖掘传统村落在聚落选址、空间布局、建筑理念、建筑造型、建筑艺术、与周围环境和谐关系等方面的历史文化价值和精神内涵，并根据当地居民生活和社会经济发展需求拓展使用功能", .duty⟩
theorem rule_2523b0ec3d4b_33 (e : Evidence) :
    review check_2523b0ec3d4b_33 e = finding check_2523b0ec3d4b_33.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_33.office check_2523b0ec3d4b_33.remit = .yes :=
  seen_iff check_2523b0ec3d4b_33 e
example : tests check_2523b0ec3d4b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十八条（节选）　州、县（市）人民政府应当加强传统技艺传承人和本地传统建筑工匠的专业技能和安全知识等方面的培训，鼓励和支持传统建筑工匠开展传统技艺传承活动。
机构身份与应办事项记录
-/
def check_2523b0ec3d4b_38 : Rule :=
  ⟨"州、县（市）人民政府", "加强传统技艺传承人和本地传统建筑工匠的专业技能和安全知识等方面的培训，鼓励和支持传统建筑工匠开展传统技艺传承活动", .duty⟩
theorem rule_2523b0ec3d4b_38 (e : Evidence) :
    review check_2523b0ec3d4b_38 e = finding check_2523b0ec3d4b_38.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_38.office check_2523b0ec3d4b_38.remit = .yes :=
  seen_iff check_2523b0ec3d4b_38 e
example : tests check_2523b0ec3d4b_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四条（节选）　州、县（市）人民政府应当加强对国际生态旅游目的地建设工作的领导，建立政府引导、部门协同、上下联动、社会参与、市场运作、行业自律、合力共建的运行协调机制，加强与三江源国家公园管理机构的有效衔接，统筹做好国际生态旅游目的地建设的相关工作。
机构身份与应办事项记录
-/
def check_767f05af29a5_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对国际生态旅游目的地建设工作的领导，建立政府引导、部门协同、上下联动、社会参与、市场运作、行业自律、合力共建的运行协调机制，加强与三江源国家公园管理机构的有效衔接，统筹做好国际生态旅游目的地建设的相关工作", .duty⟩
theorem rule_767f05af29a5_4 (e : Evidence) :
    review check_767f05af29a5_4 e = finding check_767f05af29a5_4.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_4.office check_767f05af29a5_4.remit = .yes :=
  seen_iff check_767f05af29a5_4 e
example : tests check_767f05af29a5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第六条（节选）　旅游行业协会应当按照法律、法规和本协会的章程开展活动，为国际生态旅游目的地建设提供服务。
机构身份与应办事项记录
-/
def check_767f05af29a5_6 : Rule :=
  ⟨"旅游行业协会", "按照法律、法规和本协会的章程开展活动，为国际生态旅游目的地建设提供服务", .duty⟩
theorem rule_767f05af29a5_6 (e : Evidence) :
    review check_767f05af29a5_6 e = finding check_767f05af29a5_6.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_6.office check_767f05af29a5_6.remit = .yes :=
  seen_iff check_767f05af29a5_6 e
example : tests check_767f05af29a5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第七条（节选）　州、县（市）人民政府及其有关部门和乡（镇）人民政府应当采取多种形式，广泛宣传国际生态旅游目的地建设相关法律法规和政策，营造良好建设氛围。
机构身份与应办事项记录
-/
def check_767f05af29a5_7 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门和乡（镇）人民政府", "采取多种形式，广泛宣传国际生态旅游目的地建设相关法律法规和政策，营造良好建设氛围", .duty⟩
theorem rule_767f05af29a5_7 (e : Evidence) :
    review check_767f05af29a5_7 e = finding check_767f05af29a5_7.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_7.office check_767f05af29a5_7.remit = .yes :=
  seen_iff check_767f05af29a5_7 e
example : tests check_767f05af29a5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第八条（节选）　州、县（市）人民政府应当对促进国际生态旅游目的地建设作出突出贡献的单位和个人，依照有关规定给予表彰和奖励。
机构身份与应办事项记录
-/
def check_767f05af29a5_8 : Rule :=
  ⟨"州、县（市）人民政府", "对促进国际生态旅游目的地建设作出突出贡献的单位和个人，依照有关规定给予表彰和奖励", .duty⟩
theorem rule_767f05af29a5_8 (e : Evidence) :
    review check_767f05af29a5_8 e = finding check_767f05af29a5_8.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_8.office check_767f05af29a5_8.remit = .yes :=
  seen_iff check_767f05af29a5_8 e
example : tests check_767f05af29a5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第九条（节选）　州、县（市）人民政府应当按照国民经济和社会发展规划以及上一级文化和旅游发展规划，编制本行政区域的文化和旅游发展规划，统筹安排国际生态旅游目的地建设。
机构身份与应办事项记录
-/
def check_767f05af29a5_9 : Rule :=
  ⟨"州、县（市）人民政府", "按照国民经济和社会发展规划以及上一级文化和旅游发展规划，编制本行政区域的文化和旅游发展规划，统筹安排国际生态旅游目的地建设", .duty⟩
theorem rule_767f05af29a5_9 (e : Evidence) :
    review check_767f05af29a5_9 e = finding check_767f05af29a5_9.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_9.office check_767f05af29a5_9.remit = .yes :=
  seen_iff check_767f05af29a5_9 e
example : tests check_767f05af29a5_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十条（节选）　州人民政府应当以国际视野、生态视野、文化视野，制定与国际生态旅游标准和国家及省相关标准相衔接、具有玉树特色的生态旅游产品标准、生态旅游景区开发与经营管理规范、生态旅游解说服务质量规范、生态旅游者行为准则等标准，细化量化建设指标，明确规范评价体系，运用标准化、规范化方式促进国际生态旅游目的地建设。
机构身份与应办事项记录
-/
def check_767f05af29a5_10 : Rule :=
  ⟨"州人民政府", "以国际视野、生态视野、文化视野，制定与国际生态旅游标准和国家及省相关标准相衔接、具有玉树特色的生态旅游产品标准、生态旅游景区开发与经营管理规范、生态旅游解说服务质量规范、生态旅游者行为准则等标准，细化量化建设指标，明确规范评价体系，运用标准化、规范化方式促进国际生态旅游目的地建设", .duty⟩
theorem rule_767f05af29a5_10 (e : Evidence) :
    review check_767f05af29a5_10 e = finding check_767f05af29a5_10.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_10.office check_767f05af29a5_10.remit = .yes :=
  seen_iff check_767f05af29a5_10 e
example : tests check_767f05af29a5_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十三条（节选）　州、县（市）人民政府应当在旅游重点城镇建立旅游集散中心，在公共交通枢纽、旅游集散地、旅游景区（点）建立游客服务中心。
机构身份与应办事项记录
-/
def check_767f05af29a5_13 : Rule :=
  ⟨"州、县（市）人民政府", "在旅游重点城镇建立旅游集散中心，在公共交通枢纽、旅游集散地、旅游景区（点）建立游客服务中心", .duty⟩
theorem rule_767f05af29a5_13 (e : Evidence) :
    review check_767f05af29a5_13 e = finding check_767f05af29a5_13.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_13.office check_767f05af29a5_13.remit = .yes :=
  seen_iff check_767f05af29a5_13 e
example : tests check_767f05af29a5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十五条（节选）　州、县（市）人民政府应当推进具有鲜明文化主题和地域特色，具备旅游休闲、文化体验和公共服务等功能，融合观光、餐饮、娱乐、购物、住宿、休闲等业态的旅游休闲街区建设。
机构身份与应办事项记录
-/
def check_767f05af29a5_15 : Rule :=
  ⟨"州、县（市）人民政府", "推进具有鲜明文化主题和地域特色，具备旅游休闲、文化体验和公共服务等功能，融合观光、餐饮、娱乐、购物、住宿、休闲等业态的旅游休闲街区建设", .duty⟩
theorem rule_767f05af29a5_15 (e : Evidence) :
    review check_767f05af29a5_15 e = finding check_767f05af29a5_15.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_15.office check_767f05af29a5_15.remit = .yes :=
  seen_iff check_767f05af29a5_15 e
example : tests check_767f05af29a5_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十六条（节选）　州、县（市）人民政府旅游主管部门应当对本行政区域内的生态旅游资源进行普查、登记、评估，建立生态旅游资源信息库和生态旅游建设项目库，并实时动态调整。
机构身份与应办事项记录
-/
def check_767f05af29a5_16 : Rule :=
  ⟨"州、县（市）人民政府旅游主管部门", "对本行政区域内的生态旅游资源进行普查、登记、评估，建立生态旅游资源信息库和生态旅游建设项目库，并实时动态调整", .duty⟩
theorem rule_767f05af29a5_16 (e : Evidence) :
    review check_767f05af29a5_16 e = finding check_767f05af29a5_16.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_16.office check_767f05af29a5_16.remit = .yes :=
  seen_iff check_767f05af29a5_16 e
example : tests check_767f05af29a5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十条（节选）　州、县（市）人民政府应当依据当地国土空间总体规划，优化生态旅游发展空间布局，推出全域生态旅游环线、三江源生态体验线、长江历史文化带、唐蕃古道历史文化廊道等生态旅游精品线路、生态旅游带和生态旅游廊道，并加强与省内、毗邻地区、湄公河流域国家旅游线路和文化旅游活动的串联设计，促进大区域、大流域文化旅游联动发展。
机构身份与应办事项记录
-/
def check_767f05af29a5_20 : Rule :=
  ⟨"州、县（市）人民政府", "依据当地国土空间总体规划，优化生态旅游发展空间布局，推出全域生态旅游环线、三江源生态体验线、长江历史文化带、唐蕃古道历史文化廊道等生态旅游精品线路、生态旅游带和生态旅游廊道，并加强与省内、毗邻地区、湄公河流域国家旅游线路和文化旅游活动的串联设计，促进大区域、大流域文化旅游联动发展", .duty⟩
theorem rule_767f05af29a5_20 (e : Evidence) :
    review check_767f05af29a5_20 e = finding check_767f05af29a5_20.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_20.office check_767f05af29a5_20.remit = .yes :=
  seen_iff check_767f05af29a5_20 e
example : tests check_767f05af29a5_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十一条（节选）　州、县（市）人民政府应当在三江源国家公园、自然保护区、自然公园、生态旅游景区（点）以及博物馆、图书馆、文化馆（站）等场所内向游客普及生态环境保护知识，传播生态文明理念。
机构身份与应办事项记录
-/
def check_767f05af29a5_21 : Rule :=
  ⟨"州、县（市）人民政府", "在三江源国家公园、自然保护区、自然公园、生态旅游景区（点）以及博物馆、图书馆、文化馆（站）等场所内向游客普及生态环境保护知识，传播生态文明理念", .duty⟩
theorem rule_767f05af29a5_21 (e : Evidence) :
    review check_767f05af29a5_21 e = finding check_767f05af29a5_21.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_21.office check_767f05af29a5_21.remit = .yes :=
  seen_iff check_767f05af29a5_21 e
example : tests check_767f05af29a5_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十二条（节选）　州、县（市）人民政府应当保护民族文化遗产、历史遗迹，挖掘生态文化内涵，打造特色文化品牌，加强藏族文化（玉树）生态保护实验区等文化工程项目建设，推进文物保护、非物质文化遗产活化利用、优秀传统文化保护传承与生态旅游融合发展。
机构身份与应办事项记录
-/
def check_767f05af29a5_22 : Rule :=
  ⟨"州、县（市）人民政府", "保护民族文化遗产、历史遗迹，挖掘生态文化内涵，打造特色文化品牌，加强藏族文化（玉树）生态保护实验区等文化工程项目建设，推进文物保护、非物质文化遗产活化利用、优秀传统文化保护传承与生态旅游融合发展", .duty⟩
theorem rule_767f05af29a5_22 (e : Evidence) :
    review check_767f05af29a5_22 e = finding check_767f05af29a5_22.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_22.office check_767f05af29a5_22.remit = .yes :=
  seen_iff check_767f05af29a5_22 e
example : tests check_767f05af29a5_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十三条（节选）　州、县（市）人民政府应当鼓励和支持民族服饰、石刻、奇石、唐卡、泥塑、藏黑（红）陶、藏香、藏刀等文化创意产品的研发，开发具有地方特色的农畜产品、食品、红盐、芫根、冬虫夏草等旅游商品，丰富旅游消费市场。
机构身份与应办事项记录
-/
def check_767f05af29a5_23 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励和支持民族服饰、石刻、奇石、唐卡、泥塑、藏黑（红）陶、藏香、藏刀等文化创意产品的研发，开发具有地方特色的农畜产品、食品、红盐、芫根、冬虫夏草等旅游商品，丰富旅游消费市场", .duty⟩
theorem rule_767f05af29a5_23 (e : Evidence) :
    review check_767f05af29a5_23 e = finding check_767f05af29a5_23.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_23.office check_767f05af29a5_23.remit = .yes :=
  seen_iff check_767f05af29a5_23 e
example : tests check_767f05af29a5_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十四条（节选）　州、县（市）人民政府应当鼓励和支持发展乡村旅游，挖掘乡村自然资源和特色民俗文化，加强传统村落保护利用，建设特色小镇、美丽乡村，培育乡村旅游重点村，推出乡村旅游精品线路，建设乡村旅游接待点，推进乡村旅游与乡村振兴融合发展。
机构身份与应办事项记录
-/
def check_767f05af29a5_24 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励和支持发展乡村旅游，挖掘乡村自然资源和特色民俗文化，加强传统村落保护利用，建设特色小镇、美丽乡村，培育乡村旅游重点村，推出乡村旅游精品线路，建设乡村旅游接待点，推进乡村旅游与乡村振兴融合发展", .duty⟩
theorem rule_767f05af29a5_24 (e : Evidence) :
    review check_767f05af29a5_24 e = finding check_767f05af29a5_24.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_24.office check_767f05af29a5_24.remit = .yes :=
  seen_iff check_767f05af29a5_24 e
example : tests check_767f05af29a5_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十六条（节选）　州、县（市）人民政府应当整合红色资源，创建红色旅游经典景区，提升红色旅游服务水平，促进红色旅游与研学旅游、乡村旅游、生态旅游等融合发展。
机构身份与应办事项记录
-/
def check_767f05af29a5_26 : Rule :=
  ⟨"州、县（市）人民政府", "整合红色资源，创建红色旅游经典景区，提升红色旅游服务水平，促进红色旅游与研学旅游、乡村旅游、生态旅游等融合发展", .duty⟩
theorem rule_767f05af29a5_26 (e : Evidence) :
    review check_767f05af29a5_26 e = finding check_767f05af29a5_26.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_26.office check_767f05af29a5_26.remit = .yes :=
  seen_iff check_767f05af29a5_26 e
example : tests check_767f05af29a5_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十九条（节选）　州、县（市）人民政府应当加强与周边地区、长江黄河澜沧江流域等地区的合作交流，推进州、县（市）内外生态旅游市场互联互通，联合开展生态旅游市场营销、产品研发、生态环境保护等活动，推动区域旅游协同发展。
机构身份与应办事项记录
-/
def check_767f05af29a5_29 : Rule :=
  ⟨"州、县（市）人民政府", "加强与周边地区、长江黄河澜沧江流域等地区的合作交流，推进州、县（市）内外生态旅游市场互联互通，联合开展生态旅游市场营销、产品研发、生态环境保护等活动，推动区域旅游协同发展", .duty⟩
theorem rule_767f05af29a5_29 (e : Evidence) :
    review check_767f05af29a5_29 e = finding check_767f05af29a5_29.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_29.office check_767f05af29a5_29.remit = .yes :=
  seen_iff check_767f05af29a5_29 e
example : tests check_767f05af29a5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十条（节选）　州、县（市）人民政府应当加强与对口支援、东西部协作地区的合作交流，在基础设施建设、重点生态旅游景区（点）建设、市场营销、人才培训、宣传推广生态旅游品牌以及生态旅游产品等方面争取支持，促进双方互利共赢。
机构身份与应办事项记录
-/
def check_767f05af29a5_30 : Rule :=
  ⟨"州、县（市）人民政府", "加强与对口支援、东西部协作地区的合作交流，在基础设施建设、重点生态旅游景区（点）建设、市场营销、人才培训、宣传推广生态旅游品牌以及生态旅游产品等方面争取支持，促进双方互利共赢", .duty⟩
theorem rule_767f05af29a5_30 (e : Evidence) :
    review check_767f05af29a5_30 e = finding check_767f05af29a5_30.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_30.office check_767f05af29a5_30.remit = .yes :=
  seen_iff check_767f05af29a5_30 e
example : tests check_767f05af29a5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十二条（节选）　州人民政府应当设计国际生态旅游目的地形象标识，树立形象大使，制作多语种宣传品，充分运用新兴媒体，借助国际性推广平台，开展国际生态旅游目的地对外推介活动，提升国际营销水平。
机构身份与应办事项记录
-/
def check_767f05af29a5_32 : Rule :=
  ⟨"州人民政府", "设计国际生态旅游目的地形象标识，树立形象大使，制作多语种宣传品，充分运用新兴媒体，借助国际性推广平台，开展国际生态旅游目的地对外推介活动，提升国际营销水平", .duty⟩
theorem rule_767f05af29a5_32 (e : Evidence) :
    review check_767f05af29a5_32 e = finding check_767f05af29a5_32.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_32.office check_767f05af29a5_32.remit = .yes :=
  seen_iff check_767f05af29a5_32 e
example : tests check_767f05af29a5_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十七条（节选）　州、县（市）人民政府文化和旅游主管部门应当加强导游导览、推介、志愿者等服务队伍建设，强化队伍管理和多语种培训。
机构身份与应办事项记录
-/
def check_767f05af29a5_37 : Rule :=
  ⟨"州、县（市）人民政府文化和旅游主管部门", "加强导游导览、推介、志愿者等服务队伍建设，强化队伍管理和多语种培训", .duty⟩
theorem rule_767f05af29a5_37 (e : Evidence) :
    review check_767f05af29a5_37 e = finding check_767f05af29a5_37.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_37.office check_767f05af29a5_37.remit = .yes :=
  seen_iff check_767f05af29a5_37 e
example : tests check_767f05af29a5_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十八条（节选）　州、县（市）人民政府应当建立健全与国际标准相衔接的旅游要素服务体系，推进吃住行游购娱旅游要素升级，推动旅游服务国际化、标准化、数字化，提升景区（点）、住宿、餐饮、交通、旅行社、娱乐购物等行业国际服务水准。
机构身份与应办事项记录
-/
def check_767f05af29a5_38 : Rule :=
  ⟨"州、县（市）人民政府", "建立健全与国际标准相衔接的旅游要素服务体系，推进吃住行游购娱旅游要素升级，推动旅游服务国际化、标准化、数字化，提升景区（点）、住宿、餐饮、交通、旅行社、娱乐购物等行业国际服务水准", .duty⟩
theorem rule_767f05af29a5_38 (e : Evidence) :
    review check_767f05af29a5_38 e = finding check_767f05af29a5_38.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_38.office check_767f05af29a5_38.remit = .yes :=
  seen_iff check_767f05af29a5_38 e
example : tests check_767f05af29a5_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十九条（节选）　州、县（市）人民政府应当加强智慧旅游建设，建立和完善数字文化旅游大数据平台，以数字化方式为游客在导游导览、门票预约、食宿预订、交通出行等方面提供便捷服务。
机构身份与应办事项记录
-/
def check_767f05af29a5_39 : Rule :=
  ⟨"州、县（市）人民政府", "加强智慧旅游建设，建立和完善数字文化旅游大数据平台，以数字化方式为游客在导游导览、门票预约、食宿预订、交通出行等方面提供便捷服务", .duty⟩
theorem rule_767f05af29a5_39 (e : Evidence) :
    review check_767f05af29a5_39 e = finding check_767f05af29a5_39.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_39.office check_767f05af29a5_39.remit = .yes :=
  seen_iff check_767f05af29a5_39 e
example : tests check_767f05af29a5_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十一条（节选）　州、县（市）人民政府应当鼓励和支持创办本地文化旅游企业，培育优势企业，扶持中小企业和特色旅游企业，依法引进国际国内品牌旅游企业，并依法平等保护各种所有制企业的产权和自主经营权，营造市场化、法治化、国际化的营商环境。
机构身份与应办事项记录
-/
def check_767f05af29a5_41 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励和支持创办本地文化旅游企业，培育优势企业，扶持中小企业和特色旅游企业，依法引进国际国内品牌旅游企业，并依法平等保护各种所有制企业的产权和自主经营权，营造市场化、法治化、国际化的营商环境", .duty⟩
theorem rule_767f05af29a5_41 (e : Evidence) :
    review check_767f05af29a5_41 e = finding check_767f05af29a5_41.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_41.office check_767f05af29a5_41.remit = .yes :=
  seen_iff check_767f05af29a5_41 e
example : tests check_767f05af29a5_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十二条（节选）　州、县（市）人民政府应当建立健全生态旅游补偿、有偿使用、特许经营等机制，推行绿色旅游企业和绿色旅游产品认证制度。
机构身份与应办事项记录
-/
def check_767f05af29a5_42 : Rule :=
  ⟨"州、县（市）人民政府", "建立健全生态旅游补偿、有偿使用、特许经营等机制，推行绿色旅游企业和绿色旅游产品认证制度", .duty⟩
theorem rule_767f05af29a5_42 (e : Evidence) :
    review check_767f05af29a5_42 e = finding check_767f05af29a5_42.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_42.office check_767f05af29a5_42.remit = .yes :=
  seen_iff check_767f05af29a5_42 e
example : tests check_767f05af29a5_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十三条（节选）　州、县（市）人民政府应当建立社会参与和利益共享机制，推进生态旅游与社区（村）居民就业相结合，推动农牧区公共服务设施与生态旅游景区（点）同步建设、同步发展，带动群众增收致富。
机构身份与应办事项记录
-/
def check_767f05af29a5_43 : Rule :=
  ⟨"州、县（市）人民政府", "建立社会参与和利益共享机制，推进生态旅游与社区（村）居民就业相结合，推动农牧区公共服务设施与生态旅游景区（点）同步建设、同步发展，带动群众增收致富", .duty⟩
theorem rule_767f05af29a5_43 (e : Evidence) :
    review check_767f05af29a5_43 e = finding check_767f05af29a5_43.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_43.office check_767f05af29a5_43.remit = .yes :=
  seen_iff check_767f05af29a5_43 e
example : tests check_767f05af29a5_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第九条（节选）　机关、团体、企事业单位和村（居）民委员会应当开展城镇管理法治宣传教育。
机构身份与应办事项记录
-/
def check_925c3ed63582_9 : Rule :=
  ⟨"机关、团体、企事业单位和村（居）民委员会", "开展城镇管理法治宣传教育", .duty⟩
theorem rule_925c3ed63582_9 (e : Evidence) :
    review check_925c3ed63582_9 e = finding check_925c3ed63582_9.role true ↔ e.sameCase = true ∧
    e.identity check_925c3ed63582_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_925c3ed63582_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_925c3ed63582_9.office check_925c3ed63582_9.remit = .yes :=
  seen_iff check_925c3ed63582_9 e
example : tests check_925c3ed63582_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十八条（节选）　县（市）人民政府应当按照城镇管理的目标，依法实施城镇道路两侧建（构）筑物的综合改造。
机构身份与应办事项记录
-/
def check_925c3ed63582_18 : Rule :=
  ⟨"县（市）人民政府", "按照城镇管理的目标，依法实施城镇道路两侧建（构）筑物的综合改造", .duty⟩
theorem rule_925c3ed63582_18 (e : Evidence) :
    review check_925c3ed63582_18 e = finding check_925c3ed63582_18.role true ↔ e.sameCase = true ∧
    e.identity check_925c3ed63582_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_925c3ed63582_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_925c3ed63582_18.office check_925c3ed63582_18.remit = .yes :=
  seen_iff check_925c3ed63582_18 e
example : tests check_925c3ed63582_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十六条（节选）　亮化设施的产权单位应当保持亮化设施完好、运行正常，并按照城镇管理主管部门规定的时间启闭景观灯光。
机构身份与应办事项记录
-/
def check_925c3ed63582_26 : Rule :=
  ⟨"亮化设施的产权单位", "保持亮化设施完好、运行正常，并按照城镇管理主管部门规定的时间启闭景观灯光", .duty⟩
theorem rule_925c3ed63582_26 (e : Evidence) :
    review check_925c3ed63582_26 e = finding check_925c3ed63582_26.role true ↔ e.sameCase = true ∧
    e.identity check_925c3ed63582_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_925c3ed63582_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_925c3ed63582_26.office check_925c3ed63582_26.remit = .yes :=
  seen_iff check_925c3ed63582_26 e
example : tests check_925c3ed63582_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十七条（节选）　城镇管理主管部门应当会同有关部门建立健全执法协作和联动机制。
机构身份与应办事项记录
-/
def check_925c3ed63582_57 : Rule :=
  ⟨"城镇管理主管部门", "会同有关部门建立健全执法协作和联动机制", .duty⟩
theorem rule_925c3ed63582_57 (e : Evidence) :
    review check_925c3ed63582_57 e = finding check_925c3ed63582_57.role true ↔ e.sameCase = true ∧
    e.identity check_925c3ed63582_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_925c3ed63582_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_925c3ed63582_57.office check_925c3ed63582_57.remit = .yes :=
  seen_iff check_925c3ed63582_57 e
example : tests check_925c3ed63582_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十八条（节选）　城镇管理主管部门应当加强城镇管理行政执法队伍建设，建立健全城镇管理行政执法人员教育培训制度，提高执法水平。
机构身份与应办事项记录
-/
def check_925c3ed63582_58 : Rule :=
  ⟨"城镇管理主管部门", "加强城镇管理行政执法队伍建设，建立健全城镇管理行政执法人员教育培训制度，提高执法水平", .duty⟩
theorem rule_925c3ed63582_58 (e : Evidence) :
    review check_925c3ed63582_58 e = finding check_925c3ed63582_58.role true ↔ e.sameCase = true ∧
    e.identity check_925c3ed63582_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_925c3ed63582_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_925c3ed63582_58.office check_925c3ed63582_58.remit = .yes :=
  seen_iff check_925c3ed63582_58 e
example : tests check_925c3ed63582_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四条（节选）　州、县（市）人民政府应当加强对无废城市建设的领导，将无废城市建设纳入本级国民经济和社会发展规划，建立统筹协调机制，研究解决规划衔接、设施建设、资金保障、区域协作以及重大风险防范等重大问题。
机构身份与应办事项记录
-/
def check_6fea64d53765_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对无废城市建设的领导，将无废城市建设纳入本级国民经济和社会发展规划，建立统筹协调机制，研究解决规划衔接、设施建设、资金保障、区域协作以及重大风险防范等重大问题", .duty⟩
theorem rule_6fea64d53765_4 (e : Evidence) :
    review check_6fea64d53765_4 e = finding check_6fea64d53765_4.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_4.office check_6fea64d53765_4.remit = .yes :=
  seen_iff check_6fea64d53765_4 e
example : tests check_6fea64d53765_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第六条（节选）　州、县（市）人民政府及其有关部门应当与三江源国家公园管理机构建立相关协作机制，协同推进固体废物的源头减量、资源化利用和无害化处置，并对跨区域固体废物污染环境违法行为进行协同处置。
机构身份与应办事项记录
-/
def check_6fea64d53765_6 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "与三江源国家公园管理机构建立相关协作机制，协同推进固体废物的源头减量、资源化利用和无害化处置，并对跨区域固体废物污染环境违法行为进行协同处置", .duty⟩
theorem rule_6fea64d53765_6 (e : Evidence) :
    review check_6fea64d53765_6 e = finding check_6fea64d53765_6.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_6.office check_6fea64d53765_6.remit = .yes :=
  seen_iff check_6fea64d53765_6 e
example : tests check_6fea64d53765_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第七条（节选）　国家机关、企业事业单位和其他生产经营者应当采取有效措施，节约集约利用资源，履行绿色低碳发展义务，从源头减少固体废物产生，推进固体废物资源化利用和无害化处置。
机构身份与应办事项记录
-/
def check_6fea64d53765_7 : Rule :=
  ⟨"国家机关、企业事业单位和其他生产经营者", "采取有效措施，节约集约利用资源，履行绿色低碳发展义务，从源头减少固体废物产生，推进固体废物资源化利用和无害化处置", .duty⟩
theorem rule_6fea64d53765_7 (e : Evidence) :
    review check_6fea64d53765_7 e = finding check_6fea64d53765_7.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_7.office check_6fea64d53765_7.remit = .yes :=
  seen_iff check_6fea64d53765_7 e
example : tests check_6fea64d53765_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第八条（节选）　州、县（市）人民政府及其有关部门应当加强无废城市建设的宣传和知识普及，结合世界环境日、国际零废物日、全国生态日、全国低碳日等重要节点，使用国家通用语言文字和藏语言文字开展无废城市建设法治宣传教育，传承弘扬本土优秀传统生态文化，增强公众的生态环境保护意识和法治素养。
机构身份与应办事项记录
-/
def check_6fea64d53765_8 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "加强无废城市建设的宣传和知识普及，结合世界环境日、国际零废物日、全国生态日、全国低碳日等重要节点，使用国家通用语言文字和藏语言文字开展无废城市建设法治宣传教育，传承弘扬本土优秀传统生态文化，增强公众的生态环境保护意识和法治素养", .duty⟩
theorem rule_6fea64d53765_8 (e : Evidence) :
    review check_6fea64d53765_8 e = finding check_6fea64d53765_8.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_8.office check_6fea64d53765_8.remit = .yes :=
  seen_iff check_6fea64d53765_8 e
example : tests check_6fea64d53765_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十二条（节选）　州、县（市）人民政府应当坚持源头减量原则，推动生产、流通、消费各环节落实固体废物减量化要求，最大限度降低固体废物产生量。
机构身份与应办事项记录
-/
def check_6fea64d53765_12 : Rule :=
  ⟨"州、县（市）人民政府", "坚持源头减量原则，推动生产、流通、消费各环节落实固体废物减量化要求，最大限度降低固体废物产生量", .duty⟩
theorem rule_6fea64d53765_12 (e : Evidence) :
    review check_6fea64d53765_12 e = finding check_6fea64d53765_12.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_12.office check_6fea64d53765_12.remit = .yes :=
  seen_iff check_6fea64d53765_12 e
example : tests check_6fea64d53765_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十三条（节选）　州、县（市）人民政府应当依法落实生态环境分区管控和产业准入要求，合理控制固体废物产生量大、资源化利用率低的项目建设，鼓励发展清洁能源、生态畜牧业等绿色产业。
机构身份与应办事项记录
-/
def check_6fea64d53765_13 : Rule :=
  ⟨"州、县（市）人民政府", "依法落实生态环境分区管控和产业准入要求，合理控制固体废物产生量大、资源化利用率低的项目建设，鼓励发展清洁能源、生态畜牧业等绿色产业", .duty⟩
theorem rule_6fea64d53765_13 (e : Evidence) :
    review check_6fea64d53765_13 e = finding check_6fea64d53765_13.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_13.office check_6fea64d53765_13.remit = .yes :=
  seen_iff check_6fea64d53765_13 e
example : tests check_6fea64d53765_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十六条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家规定，向所在地县（市）人民政府工业商务和信息化、邮政管理等部门报告一次性塑料制品的使用、回收情况。
机构身份与应办事项记录
-/
def check_6fea64d53765_16 : Rule :=
  ⟨"商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家规定，向所在地县（市）人民政府工业商务和信息化、邮政管理等部门报告一次性塑料制品的使用、回收情况", .duty⟩
theorem rule_6fea64d53765_16 (e : Evidence) :
    review check_6fea64d53765_16 e = finding check_6fea64d53765_16.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_16.office check_6fea64d53765_16.remit = .yes :=
  seen_iff check_6fea64d53765_16 e
example : tests check_6fea64d53765_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十九条（节选）　餐饮、娱乐、宾馆等服务性企业应当按照国家规定，采用节能、节水、节材等有利于保护生态环境的技术、设备和设施，提供绿色低碳产品，减少使用或者不使用浪费资源、污染环境的消费品。
机构身份与应办事项记录
-/
def check_6fea64d53765_19 : Rule :=
  ⟨"餐饮、娱乐、宾馆等服务性企业", "按照国家规定，采用节能、节水、节材等有利于保护生态环境的技术、设备和设施，提供绿色低碳产品，减少使用或者不使用浪费资源、污染环境的消费品", .duty⟩
theorem rule_6fea64d53765_19 (e : Evidence) :
    review check_6fea64d53765_19 e = finding check_6fea64d53765_19.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_19.office check_6fea64d53765_19.remit = .yes :=
  seen_iff check_6fea64d53765_19 e
example : tests check_6fea64d53765_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十三条（节选）　州、县（市）人民政府应当建立健全草原、河湖、林地、湿地、公路沿线以及村庄等重点区域的常态化保洁机制，组织生态管护员、保洁员等开展垃圾清理工作。
机构身份与应办事项记录
-/
def check_6fea64d53765_23 : Rule :=
  ⟨"州、县（市）人民政府", "建立健全草原、河湖、林地、湿地、公路沿线以及村庄等重点区域的常态化保洁机制，组织生态管护员、保洁员等开展垃圾清理工作", .duty⟩
theorem rule_6fea64d53765_23 (e : Evidence) :
    review check_6fea64d53765_23 e = finding check_6fea64d53765_23.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_23.office check_6fea64d53765_23.remit = .yes :=
  seen_iff check_6fea64d53765_23 e
example : tests check_6fea64d53765_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十七条（节选）　州、县（市）人民政府应当建立符合农牧区实际的生活垃圾收运处置体系，构建户分类、村收集、乡镇转运、县（市）统筹的生活垃圾处置模式，健全生活垃圾分类宣传与激励机制，提升生活垃圾资源化利用率和无害化处理率。
机构身份与应办事项记录
-/
def check_6fea64d53765_27 : Rule :=
  ⟨"州、县（市）人民政府", "建立符合农牧区实际的生活垃圾收运处置体系，构建户分类、村收集、乡镇转运、县（市）统筹的生活垃圾处置模式，健全生活垃圾分类宣传与激励机制，提升生活垃圾资源化利用率和无害化处理率", .duty⟩
theorem rule_6fea64d53765_27 (e : Evidence) :
    review check_6fea64d53765_27 e = finding check_6fea64d53765_27.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_27.office check_6fea64d53765_27.remit = .yes :=
  seen_iff check_6fea64d53765_27 e
example : tests check_6fea64d53765_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十三条（节选）　州、县（市）人民政府应当健全再生资源回收体系，科学规划社区、乡村、学校、机关、商场、园区、宗教活动场所等区域的回收站点布局，促进生活垃圾分类收集点与再生资源回收点的有效衔接。
机构身份与应办事项记录
-/
def check_6fea64d53765_33 : Rule :=
  ⟨"州、县（市）人民政府", "健全再生资源回收体系，科学规划社区、乡村、学校、机关、商场、园区、宗教活动场所等区域的回收站点布局，促进生活垃圾分类收集点与再生资源回收点的有效衔接", .duty⟩
theorem rule_6fea64d53765_33 (e : Evidence) :
    review check_6fea64d53765_33 e = finding check_6fea64d53765_33.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_33.office check_6fea64d53765_33.remit = .yes :=
  seen_iff check_6fea64d53765_33 e
example : tests check_6fea64d53765_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十四条（节选）　州、县（市）人民政府及其有关部门应当加大无废城市建设力度，强化规划、土地、人才、价格等政策措施，健全多元化、多层次、多渠道的无废城市建设保障体系。
机构身份与应办事项记录
-/
def check_6fea64d53765_34 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "加大无废城市建设力度，强化规划、土地、人才、价格等政策措施，健全多元化、多层次、多渠道的无废城市建设保障体系", .duty⟩
theorem rule_6fea64d53765_34 (e : Evidence) :
    review check_6fea64d53765_34 e = finding check_6fea64d53765_34.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_34.office check_6fea64d53765_34.remit = .yes :=
  seen_iff check_6fea64d53765_34 e
example : tests check_6fea64d53765_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十五条（节选）　州人民政府应当根据国家和省有关要求，组织编制无废城市建设实施方案，明确建设目标、指标体系、重点任务、重点项目、责任分工和保障措施。
机构身份与应办事项记录
-/
def check_6fea64d53765_35 : Rule :=
  ⟨"州人民政府", "根据国家和省有关要求，组织编制无废城市建设实施方案，明确建设目标、指标体系、重点任务、重点项目、责任分工和保障措施", .duty⟩
theorem rule_6fea64d53765_35 (e : Evidence) :
    review check_6fea64d53765_35 e = finding check_6fea64d53765_35.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_35.office check_6fea64d53765_35.remit = .yes :=
  seen_iff check_6fea64d53765_35 e
example : tests check_6fea64d53765_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十六条（节选）　州人民政府应当定期组织评估无废城市建设实施方案的落实情况以及指标完成情况，评估结果依法向社会公开。
机构身份与应办事项记录
-/
def check_6fea64d53765_36 : Rule :=
  ⟨"州人民政府", "定期组织评估无废城市建设实施方案的落实情况以及指标完成情况，评估结果依法向社会公开", .duty⟩
theorem rule_6fea64d53765_36 (e : Evidence) :
    review check_6fea64d53765_36 e = finding check_6fea64d53765_36.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_36.office check_6fea64d53765_36.remit = .yes :=
  seen_iff check_6fea64d53765_36 e
example : tests check_6fea64d53765_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十七条（节选）　州、县（市）人民政府及其有关部门应当建立健全无废城市建设网格化管理机制，制定网格化设置方案、管理制度等，推动无废城市建设网格与现有社会综合治理、城镇管理等基层网格融合发展。
机构身份与应办事项记录
-/
def check_6fea64d53765_37 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "建立健全无废城市建设网格化管理机制，制定网格化设置方案、管理制度等，推动无废城市建设网格与现有社会综合治理、城镇管理等基层网格融合发展", .duty⟩
theorem rule_6fea64d53765_37 (e : Evidence) :
    review check_6fea64d53765_37 e = finding check_6fea64d53765_37.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_37.office check_6fea64d53765_37.remit = .yes :=
  seen_iff check_6fea64d53765_37 e
example : tests check_6fea64d53765_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十二条（节选）　州、县（市）人民政府及其有关部门应当支持志愿服务组织和志愿者依法参与无废城市建设的科普宣讲、示范引导、垃圾清理等志愿服务活动。
机构身份与应办事项记录
-/
def check_6fea64d53765_42 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "支持志愿服务组织和志愿者依法参与无废城市建设的科普宣讲、示范引导、垃圾清理等志愿服务活动", .duty⟩
theorem rule_6fea64d53765_42 (e : Evidence) :
    review check_6fea64d53765_42 e = finding check_6fea64d53765_42.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_42.office check_6fea64d53765_42.remit = .yes :=
  seen_iff check_6fea64d53765_42 e
example : tests check_6fea64d53765_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十四条（节选）　州、县（市）人民政府应当将无废城市建设情况纳入生态环境状况和生态环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
机构身份与应办事项记录
-/
def check_6fea64d53765_44 : Rule :=
  ⟨"州、县（市）人民政府", "将无废城市建设情况纳入生态环境状况和生态环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告", .duty⟩
theorem rule_6fea64d53765_44 (e : Evidence) :
    review check_6fea64d53765_44 e = finding check_6fea64d53765_44.role true ↔ e.sameCase = true ∧
    e.identity check_6fea64d53765_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fea64d53765_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fea64d53765_44.office check_6fea64d53765_44.remit = .yes :=
  seen_iff check_6fea64d53765_44 e
example : tests check_6fea64d53765_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第四条（节选）　州、县（市）人民政府应当加强水资源保护工作，建立健全协调联系和信息共享机制，实行最严格水资源管理制度，将水资源保护纳入国民经济和社会发展规划，保障资金投入，实现水资源的可持续利用。
机构身份与应办事项记录
-/
def check_5548bee23828_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强水资源保护工作，建立健全协调联系和信息共享机制，实行最严格水资源管理制度，将水资源保护纳入国民经济和社会发展规划，保障资金投入，实现水资源的可持续利用", .duty⟩
theorem rule_5548bee23828_4 (e : Evidence) :
    review check_5548bee23828_4 e = finding check_5548bee23828_4.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_4.office check_5548bee23828_4.remit = .yes :=
  seen_iff check_5548bee23828_4 e
example : tests check_5548bee23828_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第六条（节选）　州、县（市）、乡镇人民政府应当完善河湖长制，分级分段组织领导本行政区域内江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
机构身份与应办事项记录
-/
def check_5548bee23828_6 : Rule :=
  ⟨"州、县（市）、乡镇人民政府", "完善河湖长制，分级分段组织领导本行政区域内江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作", .duty⟩
theorem rule_5548bee23828_6 (e : Evidence) :
    review check_5548bee23828_6 e = finding check_5548bee23828_6.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_6.office check_5548bee23828_6.remit = .yes :=
  seen_iff check_5548bee23828_6 e
example : tests check_5548bee23828_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第七条（节选）　州、县（市）人民政府应当鼓励、支持单位和个人依法挖掘、整理、保护和传承传统优秀水文化，举办水生态文明建设研讨交流、水文化节、漂流、山水摄影等活动。
机构身份与应办事项记录
-/
def check_5548bee23828_7 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励、支持单位和个人依法挖掘、整理、保护和传承传统优秀水文化，举办水生态文明建设研讨交流、水文化节、漂流、山水摄影等活动", .duty⟩
theorem rule_5548bee23828_7 (e : Evidence) :
    review check_5548bee23828_7 e = finding check_5548bee23828_7.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_7.office check_5548bee23828_7.remit = .yes :=
  seen_iff check_5548bee23828_7 e
example : tests check_5548bee23828_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十四条（节选）　州、县（市）人民政府应当加强本行政区域内长江、黄河、澜沧江流域水源涵养区生态公益林、自然植被和湿地等的保护和水生态环境的系统治理，建立水生态修复维护长效机制，防治水土流失和水体污染。
机构身份与应办事项记录
-/
def check_5548bee23828_14 : Rule :=
  ⟨"州、县（市）人民政府", "加强本行政区域内长江、黄河、澜沧江流域水源涵养区生态公益林、自然植被和湿地等的保护和水生态环境的系统治理，建立水生态修复维护长效机制，防治水土流失和水体污染", .duty⟩
theorem rule_5548bee23828_14 (e : Evidence) :
    review check_5548bee23828_14 e = finding check_5548bee23828_14.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_14.office check_5548bee23828_14.remit = .yes :=
  seen_iff check_5548bee23828_14 e
example : tests check_5548bee23828_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十条（节选）　州、县（市）人民政府水行政主管部门应当会同生态环境主管部门制定保障生态流量的水量调度方案，维持江河的合理流量和湖泊、水库以及地下水的合理水位，维护水体的自然净化能力。
机构身份与应办事项记录
-/
def check_5548bee23828_20 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "会同生态环境主管部门制定保障生态流量的水量调度方案，维持江河的合理流量和湖泊、水库以及地下水的合理水位，维护水体的自然净化能力", .duty⟩
theorem rule_5548bee23828_20 (e : Evidence) :
    review check_5548bee23828_20 e = finding check_5548bee23828_20.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_20.office check_5548bee23828_20.remit = .yes :=
  seen_iff check_5548bee23828_20 e
example : tests check_5548bee23828_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十一条（节选）　州、县（市）人民政府水行政主管部门应当会同统计等主管部门，建立健全用水统计调查制度，保证用水统计资料真实、准确、完整和及时，并定期公布用水统计信息。
机构身份与应办事项记录
-/
def check_5548bee23828_21 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "会同统计等主管部门，建立健全用水统计调查制度，保证用水统计资料真实、准确、完整和及时，并定期公布用水统计信息", .duty⟩
theorem rule_5548bee23828_21 (e : Evidence) :
    review check_5548bee23828_21 e = finding check_5548bee23828_21.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_21.office check_5548bee23828_21.remit = .yes :=
  seen_iff check_5548bee23828_21 e
example : tests check_5548bee23828_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十二条（节选）　州、县（市）人民政府应当严格限制开采地下水。
机构身份与应办事项记录
-/
def check_5548bee23828_22 : Rule :=
  ⟨"州、县（市）人民政府", "严格限制开采地下水", .duty⟩
theorem rule_5548bee23828_22 (e : Evidence) :
    review check_5548bee23828_22 e = finding check_5548bee23828_22.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_22.office check_5548bee23828_22.remit = .yes :=
  seen_iff check_5548bee23828_22 e
example : tests check_5548bee23828_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十四条（节选）　州、县（市）人民政府应当采取措施，改善城乡居民的饮用水条件，建立饮用水水源地安全评估制度，开展饮用水水源地安全保障建设。
机构身份与应办事项记录
-/
def check_5548bee23828_24 : Rule :=
  ⟨"州、县（市）人民政府", "采取措施，改善城乡居民的饮用水条件，建立饮用水水源地安全评估制度，开展饮用水水源地安全保障建设", .duty⟩
theorem rule_5548bee23828_24 (e : Evidence) :
    review check_5548bee23828_24 e = finding check_5548bee23828_24.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_24.office check_5548bee23828_24.remit = .yes :=
  seen_iff check_5548bee23828_24 e
example : tests check_5548bee23828_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十八条（节选）　州、县（市）人民政府及其水行政主管部门应当加强水资源保护队伍建设，对从业人员进行水资源保护法律法规和专业知识培训。
机构身份与应办事项记录
-/
def check_5548bee23828_28 : Rule :=
  ⟨"州、县（市）人民政府及其水行政主管部门", "加强水资源保护队伍建设，对从业人员进行水资源保护法律法规和专业知识培训", .duty⟩
theorem rule_5548bee23828_28 (e : Evidence) :
    review check_5548bee23828_28 e = finding check_5548bee23828_28.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_28.office check_5548bee23828_28.remit = .yes :=
  seen_iff check_5548bee23828_28 e
example : tests check_5548bee23828_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十九条（节选）　州、县（市）人民政府水行政主管部门应当加强水资源保护执法检查，及时查处违法行为。
机构身份与应办事项记录
-/
def check_5548bee23828_29 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "加强水资源保护执法检查，及时查处违法行为", .duty⟩
theorem rule_5548bee23828_29 (e : Evidence) :
    review check_5548bee23828_29 e = finding check_5548bee23828_29.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_29.office check_5548bee23828_29.remit = .yes :=
  seen_iff check_5548bee23828_29 e
example : tests check_5548bee23828_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十条（节选）　州、县（市）人民政府及其有关部门应当加强节约用水管理，实行用水总量和用水强度控制制度，推广应用节约用水新技术、新工艺、新设备，发展节水型农牧业、工业和服务业，推进节水型社会建设。
机构身份与应办事项记录
-/
def check_5548bee23828_30 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "加强节约用水管理，实行用水总量和用水强度控制制度，推广应用节约用水新技术、新工艺、新设备，发展节水型农牧业、工业和服务业，推进节水型社会建设", .duty⟩
theorem rule_5548bee23828_30 (e : Evidence) :
    review check_5548bee23828_30 e = finding check_5548bee23828_30.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_30.office check_5548bee23828_30.remit = .yes :=
  seen_iff check_5548bee23828_30 e
example : tests check_5548bee23828_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十一条（节选）　州、县（市）人民政府水行政主管部门应当在相关规划编制、建设项目立项、取水许可中开展节水评价，合理确定规划和建设项目用水规模和结构，促进水资源合理开发利用。
机构身份与应办事项记录
-/
def check_5548bee23828_31 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "在相关规划编制、建设项目立项、取水许可中开展节水评价，合理确定规划和建设项目用水规模和结构，促进水资源合理开发利用", .duty⟩
theorem rule_5548bee23828_31 (e : Evidence) :
    review check_5548bee23828_31 e = finding check_5548bee23828_31.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_31.office check_5548bee23828_31.remit = .yes :=
  seen_iff check_5548bee23828_31 e
example : tests check_5548bee23828_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十五条（节选）　州、县（市）人民政府应当加强服务业用水管理，严格控制洗浴、洗车、游泳、人造水景观和娱水场所、宾馆等高耗水服务业的用水。
机构身份与应办事项记录
-/
def check_5548bee23828_35 : Rule :=
  ⟨"州、县（市）人民政府", "加强服务业用水管理，严格控制洗浴、洗车、游泳、人造水景观和娱水场所、宾馆等高耗水服务业的用水", .duty⟩
theorem rule_5548bee23828_35 (e : Evidence) :
    review check_5548bee23828_35 e = finding check_5548bee23828_35.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_35.office check_5548bee23828_35.remit = .yes :=
  seen_iff check_5548bee23828_35 e
example : tests check_5548bee23828_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十七条（节选）　街道办事处、居民委员会应当加强对辖区内物业公司和居民生活节约用水的指导，建设节水型居民小区。
机构身份与应办事项记录
-/
def check_5548bee23828_37 : Rule :=
  ⟨"街道办事处、居民委员会", "加强对辖区内物业公司和居民生活节约用水的指导，建设节水型居民小区", .duty⟩
theorem rule_5548bee23828_37 (e : Evidence) :
    review check_5548bee23828_37 e = finding check_5548bee23828_37.role true ↔ e.sameCase = true ∧
    e.identity check_5548bee23828_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5548bee23828_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5548bee23828_37.office check_5548bee23828_37.remit = .yes :=
  seen_iff check_5548bee23828_37 e
example : tests check_5548bee23828_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当将石刻文化保护管理工作纳入工作范围，确定专（兼）职人员负责保护管理工作。
机构身份与应办事项记录
-/
def check_1d3a9db63382_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "将石刻文化保护管理工作纳入工作范围，确定专（兼）职人员负责保护管理工作", .duty⟩
theorem rule_1d3a9db63382_5 (e : Evidence) :
    review check_1d3a9db63382_5 e = finding check_1d3a9db63382_5.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_5.office check_1d3a9db63382_5.remit = .yes :=
  seen_iff check_1d3a9db63382_5 e
example : tests check_1d3a9db63382_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第七条（节选）　州、县（市）人民政府及其文化主管部门应当全面调查了解本行政区域内石刻文化的基本情况，分类建立石刻文化中的物质和非物质文化遗产记录档案、名录、代表性项目及数据库，并根据不同石刻文化遗产的保护需要，进行分类保护管理。
机构身份与应办事项记录
-/
def check_1d3a9db63382_7 : Rule :=
  ⟨"州、县（市）人民政府及其文化主管部门", "全面调查了解本行政区域内石刻文化的基本情况，分类建立石刻文化中的物质和非物质文化遗产记录档案、名录、代表性项目及数据库，并根据不同石刻文化遗产的保护需要，进行分类保护管理", .duty⟩
theorem rule_1d3a9db63382_7 (e : Evidence) :
    review check_1d3a9db63382_7 e = finding check_1d3a9db63382_7.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_7.office check_1d3a9db63382_7.remit = .yes :=
  seen_iff check_1d3a9db63382_7 e
example : tests check_1d3a9db63382_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十条（节选）　单位、个人和其他组织不得以收藏名义藏匿或者非法侵占国有石刻文物。
机构身份与禁止事项记录
-/
def check_1d3a9db63382_10 : Rule :=
  ⟨"单位、个人和其他组织", "以收藏名义藏匿或者非法侵占国有石刻文物", .prohibition⟩
theorem rule_1d3a9db63382_10 (e : Evidence) :
    review check_1d3a9db63382_10 e = finding check_1d3a9db63382_10.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_10.office check_1d3a9db63382_10.remit = .yes :=
  seen_iff check_1d3a9db63382_10 e
example : tests check_1d3a9db63382_10 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十一条（节选）　州、县（市）人民政府文化主管部门应当协同其他有关部门制定相应制度，对本行政区域内新刻岩画、摩崖造像等活动进行监督管理。
机构身份与应办事项记录
-/
def check_1d3a9db63382_11 : Rule :=
  ⟨"州、县（市）人民政府文化主管部门", "协同其他有关部门制定相应制度，对本行政区域内新刻岩画、摩崖造像等活动进行监督管理", .duty⟩
theorem rule_1d3a9db63382_11 (e : Evidence) :
    review check_1d3a9db63382_11 e = finding check_1d3a9db63382_11.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_11.office check_1d3a9db63382_11.remit = .yes :=
  seen_iff check_1d3a9db63382_11 e
example : tests check_1d3a9db63382_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十六条（节选）　州、县（市）人民政府应当加强同国内外有关文化、科研机构和组织的交流与合作，依法开展石刻文化的综合研究和传承利用，注重新方法、新技术的应用，提高保护水平。
机构身份与应办事项记录
-/
def check_1d3a9db63382_16 : Rule :=
  ⟨"州、县（市）人民政府", "加强同国内外有关文化、科研机构和组织的交流与合作，依法开展石刻文化的综合研究和传承利用，注重新方法、新技术的应用，提高保护水平", .duty⟩
theorem rule_1d3a9db63382_16 (e : Evidence) :
    review check_1d3a9db63382_16 e = finding check_1d3a9db63382_16.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_16.office check_1d3a9db63382_16.remit = .yes :=
  seen_iff check_1d3a9db63382_16 e
example : tests check_1d3a9db63382_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十八条（节选）　州、县（市）人民政府应当鼓励公民、法人或者其他组织依托当地石刻资源，依法开发经营石刻文化创意产品和旅游项目，促进石刻文化和旅游产业融合发展。
机构身份与应办事项记录
-/
def check_1d3a9db63382_18 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励公民、法人或者其他组织依托当地石刻资源，依法开发经营石刻文化创意产品和旅游项目，促进石刻文化和旅游产业融合发展", .duty⟩
theorem rule_1d3a9db63382_18 (e : Evidence) :
    review check_1d3a9db63382_18 e = finding check_1d3a9db63382_18.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_18.office check_1d3a9db63382_18.remit = .yes :=
  seen_iff check_1d3a9db63382_18 e
example : tests check_1d3a9db63382_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十九条（节选）　州、县（市）人民政府应当支持博物馆增强收藏能力，建设石刻文化数据库共享平台及石刻文化数字化展示系统，提升宣传展示水平，促进石刻文化走进大众文化生活。
机构身份与应办事项记录
-/
def check_1d3a9db63382_19 : Rule :=
  ⟨"州、县（市）人民政府", "支持博物馆增强收藏能力，建设石刻文化数据库共享平台及石刻文化数字化展示系统，提升宣传展示水平，促进石刻文化走进大众文化生活", .duty⟩
theorem rule_1d3a9db63382_19 (e : Evidence) :
    review check_1d3a9db63382_19 e = finding check_1d3a9db63382_19.role true ↔ e.sameCase = true ∧
    e.identity check_1d3a9db63382_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d3a9db63382_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d3a9db63382_19.office check_1d3a9db63382_19.remit = .yes :=
  seen_iff check_1d3a9db63382_19 e
example : tests check_1d3a9db63382_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
