import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十九条（节选）　各级人民政府应当鼓励和推广新型建筑材料和建筑构配件的标准化、产业化生产，提高建筑质量，降低建设成本。
机构身份与应办事项记录
-/
def check_0506156c8070_29 : Rule :=
  ⟨"各级人民政府", "鼓励和推广新型建筑材料和建筑构配件的标准化、产业化生产，提高建筑质量，降低建设成本", .duty⟩
theorem rule_0506156c8070_29 (e : Evidence) :
    review check_0506156c8070_29 e = finding check_0506156c8070_29.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_29.office check_0506156c8070_29.remit = .yes :=
  seen_iff check_0506156c8070_29 e
example : tests check_0506156c8070_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十二条（节选）　乡（镇）规划建设管理机构应当对建设工程的施工质量进行监督指导。
机构身份与应办事项记录
-/
def check_0506156c8070_32 : Rule :=
  ⟨"乡（镇）规划建设管理机构", "对建设工程的施工质量进行监督指导", .duty⟩
theorem rule_0506156c8070_32 (e : Evidence) :
    review check_0506156c8070_32 e = finding check_0506156c8070_32.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_32.office check_0506156c8070_32.remit = .yes :=
  seen_iff check_0506156c8070_32 e
example : tests check_0506156c8070_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十三条（节选）　县级以上人民政府建设主管部门应当组织对农村建筑工匠开展技术指导、服务和免费培训，颁发农村建筑工匠培训证书。
机构身份与应办事项记录
-/
def check_0506156c8070_33 : Rule :=
  ⟨"县级以上人民政府建设主管部门", "组织对农村建筑工匠开展技术指导、服务和免费培训，颁发农村建筑工匠培训证书", .duty⟩
theorem rule_0506156c8070_33 (e : Evidence) :
    review check_0506156c8070_33 e = finding check_0506156c8070_33.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_33.office check_0506156c8070_33.remit = .yes :=
  seen_iff check_0506156c8070_33 e
example : tests check_0506156c8070_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十四条（节选）　县级人民政府、乡（镇）人民政府应当引导自然条件良好、人口较多、具有区位优势和发展潜力的村庄，采取扩建、改造等方式吸引本村散居村民向该地聚居。
机构身份与应办事项记录
-/
def check_0506156c8070_34 : Rule :=
  ⟨"县级人民政府、乡（镇）人民政府", "引导自然条件良好、人口较多、具有区位优势和发展潜力的村庄，采取扩建、改造等方式吸引本村散居村民向该地聚居", .duty⟩
theorem rule_0506156c8070_34 (e : Evidence) :
    review check_0506156c8070_34 e = finding check_0506156c8070_34.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_34.office check_0506156c8070_34.remit = .yes :=
  seen_iff check_0506156c8070_34 e
example : tests check_0506156c8070_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十四条（节选）　供电、供水单位不得为未取得乡村建设规划许可或者用地审批、农用地转用审批的建设工程提供供电、供水服务。
机构身份与禁止事项记录
-/
def check_0506156c8070_44 : Rule :=
  ⟨"供电、供水单位", "为未取得乡村建设规划许可或者用地审批、农用地转用审批的建设工程提供供电、供水服务", .prohibition⟩
theorem rule_0506156c8070_44 (e : Evidence) :
    review check_0506156c8070_44 e = finding check_0506156c8070_44.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_44.office check_0506156c8070_44.remit = .yes :=
  seen_iff check_0506156c8070_44 e
example : tests check_0506156c8070_44 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十五条（节选）　各级人民政府应当统筹安排城乡公共设施建设，推动城乡公共设施共建共享、互联互通。
机构身份与应办事项记录
-/
def check_0506156c8070_45 : Rule :=
  ⟨"各级人民政府", "统筹安排城乡公共设施建设，推动城乡公共设施共建共享、互联互通", .duty⟩
theorem rule_0506156c8070_45 (e : Evidence) :
    review check_0506156c8070_45 e = finding check_0506156c8070_45.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_45.office check_0506156c8070_45.remit = .yes :=
  seen_iff check_0506156c8070_45 e
example : tests check_0506156c8070_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十六条（节选）　乡（镇）人民政府和村民委员会可以依法利用集体建设用地建设乡村公共设施。
机构身份与可选事项记录
-/
def check_0506156c8070_46 : Rule :=
  ⟨"乡（镇）人民政府和村民委员会", "依法利用集体建设用地建设乡村公共设施", .permission⟩
theorem rule_0506156c8070_46 (e : Evidence) :
    review check_0506156c8070_46 e = finding check_0506156c8070_46.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_46.office check_0506156c8070_46.remit = .yes :=
  seen_iff check_0506156c8070_46 e
example : tests check_0506156c8070_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十七条（节选）　县级以上人民政府应当安排专项资金，用于乡村公共设施的建设和维护。
机构身份与应办事项记录
-/
def check_0506156c8070_47 : Rule :=
  ⟨"县级以上人民政府", "安排专项资金，用于乡村公共设施的建设和维护", .duty⟩
theorem rule_0506156c8070_47 (e : Evidence) :
    review check_0506156c8070_47 e = finding check_0506156c8070_47.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_47.office check_0506156c8070_47.remit = .yes :=
  seen_iff check_0506156c8070_47 e
example : tests check_0506156c8070_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十九条（节选）　县级人民政府应当统筹规划建设乡村内外综合交通设施，做好内外交通的有效衔接，加强管理和维护。
机构身份与应办事项记录
-/
def check_0506156c8070_49 : Rule :=
  ⟨"县级人民政府", "统筹规划建设乡村内外综合交通设施，做好内外交通的有效衔接，加强管理和维护", .duty⟩
theorem rule_0506156c8070_49 (e : Evidence) :
    review check_0506156c8070_49 e = finding check_0506156c8070_49.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_49.office check_0506156c8070_49.remit = .yes :=
  seen_iff check_0506156c8070_49 e
example : tests check_0506156c8070_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十条（节选）　乡（镇）人民政府和村民委员会应当加强对乡村公共设施的管理和维护，保证正常使用。
机构身份与应办事项记录
-/
def check_0506156c8070_50 : Rule :=
  ⟨"乡（镇）人民政府和村民委员会", "加强对乡村公共设施的管理和维护，保证正常使用", .duty⟩
theorem rule_0506156c8070_50 (e : Evidence) :
    review check_0506156c8070_50 e = finding check_0506156c8070_50.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_50.office check_0506156c8070_50.remit = .yes :=
  seen_iff check_0506156c8070_50 e
example : tests check_0506156c8070_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十二条（节选）　县级以上人民政府城乡规划、建设主管部门应当加强对村民住宅设计、建设的指导，根据不同地域民居特点，无偿向村民推荐住宅设计图，并推广使用新材料、新技术、新工艺，为村民建房采取节能措施提供技术支持。
机构身份与应办事项记录
-/
def check_0506156c8070_52 : Rule :=
  ⟨"县级以上人民政府城乡规划、建设主管部门", "加强对村民住宅设计、建设的指导，根据不同地域民居特点，无偿向村民推荐住宅设计图，并推广使用新材料、新技术、新工艺，为村民建房采取节能措施提供技术支持", .duty⟩
theorem rule_0506156c8070_52 (e : Evidence) :
    review check_0506156c8070_52 e = finding check_0506156c8070_52.role true ↔ e.sameCase = true ∧
    e.identity check_0506156c8070_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0506156c8070_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0506156c8070_52.office check_0506156c8070_52.remit = .yes :=
  seen_iff check_0506156c8070_52 e
example : tests check_0506156c8070_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第三条（节选）　县级以上人民政府应当加强对产品质量监督管理工作的领导，组织协调有关部门做好产品质量监督管理工作。
机构身份与应办事项记录
-/
def check_b689571f0aea_3 : Rule :=
  ⟨"县级以上人民政府", "加强对产品质量监督管理工作的领导，组织协调有关部门做好产品质量监督管理工作", .duty⟩
theorem rule_b689571f0aea_3 (e : Evidence) :
    review check_b689571f0aea_3 e = finding check_b689571f0aea_3.role true ↔ e.sameCase = true ∧
    e.identity check_b689571f0aea_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b689571f0aea_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b689571f0aea_3.office check_b689571f0aea_3.remit = .yes :=
  seen_iff check_b689571f0aea_3 e
example : tests check_b689571f0aea_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第五条（节选）　市场监督管理部门应当引导、督促生产者建立运行质量管理体系和健全管理制度，并建立相关信息报送溯源和现场检查相结合的监督机制。
机构身份与应办事项记录
-/
def check_b689571f0aea_5 : Rule :=
  ⟨"市场监督管理部门", "引导、督促生产者建立运行质量管理体系和健全管理制度，并建立相关信息报送溯源和现场检查相结合的监督机制", .duty⟩
theorem rule_b689571f0aea_5 (e : Evidence) :
    review check_b689571f0aea_5 e = finding check_b689571f0aea_5.role true ↔ e.sameCase = true ∧
    e.identity check_b689571f0aea_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b689571f0aea_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b689571f0aea_5.office check_b689571f0aea_5.remit = .yes :=
  seen_iff check_b689571f0aea_5 e
example : tests check_b689571f0aea_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五条（节选）　县级以上人民政府应当将人力资源市场建设纳入国民经济和社会发展规划，加强统筹协调和政策引导，建设统一开放、竞争有序的人力资源市场体系，加强大数据、智能化等技术在人力资源市场的应用，推动人力资源与实体经济、科技创新、现代金融协同发展，提升人力资源服务业发展水平。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_5 : Rule :=
  ⟨"县级以上人民政府", "将人力资源市场建设纳入国民经济和社会发展规划，加强统筹协调和政策引导，建设统一开放、竞争有序的人力资源市场体系，加强大数据、智能化等技术在人力资源市场的应用，推动人力资源与实体经济、科技创新、现代金融协同发展，提升人力资源服务业发展水平", .duty⟩
theorem rule_9384ca51bc0b_5 (e : Evidence) :
    review check_9384ca51bc0b_5 e = finding check_9384ca51bc0b_5.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_5.office check_9384ca51bc0b_5.remit = .yes :=
  seen_iff check_9384ca51bc0b_5 e
example : tests check_9384ca51bc0b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第七条（节选）　县级以上人民政府人力资源社会保障行政部门应当加强对人力资源服务行业协会的指导和监督。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_7 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "加强对人力资源服务行业协会的指导和监督", .duty⟩
theorem rule_9384ca51bc0b_7 (e : Evidence) :
    review check_9384ca51bc0b_7 e = finding check_9384ca51bc0b_7.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_7.office check_9384ca51bc0b_7.remit = .yes :=
  seen_iff check_9384ca51bc0b_7 e
example : tests check_9384ca51bc0b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第九条（节选）　县级以上人民政府应当综合运用区域、产业、土地、教育、财政、税收、金融、就业创业、社会保障等政策，推进人力资源市场建设，培育和发展专业性、行业性、多层次、多元化的人力资源市场和重要的人力资源服务产业集聚区，支持并规范高端人力资源服务等业态发展。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_9 : Rule :=
  ⟨"县级以上人民政府", "综合运用区域、产业、土地、教育、财政、税收、金融、就业创业、社会保障等政策，推进人力资源市场建设，培育和发展专业性、行业性、多层次、多元化的人力资源市场和重要的人力资源服务产业集聚区，支持并规范高端人力资源服务等业态发展", .duty⟩
theorem rule_9384ca51bc0b_9 (e : Evidence) :
    review check_9384ca51bc0b_9 e = finding check_9384ca51bc0b_9.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_9.office check_9384ca51bc0b_9.remit = .yes :=
  seen_iff check_9384ca51bc0b_9 e
example : tests check_9384ca51bc0b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十条（节选）　县级以上人民政府应当按照规定统筹使用就业补助资金、人才发展资金、服务业发展专项资金等资金，支持人力资源服务业发展。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_10 : Rule :=
  ⟨"县级以上人民政府", "按照规定统筹使用就业补助资金、人才发展资金、服务业发展专项资金等资金，支持人力资源服务业发展", .duty⟩
theorem rule_9384ca51bc0b_10 (e : Evidence) :
    review check_9384ca51bc0b_10 e = finding check_9384ca51bc0b_10.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_10.office check_9384ca51bc0b_10.remit = .yes :=
  seen_iff check_9384ca51bc0b_10 e
example : tests check_9384ca51bc0b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十四条（节选）　县级以上人民政府及其有关部门应当鼓励人力资源服务机构、用人单位、科研机构、高等院校、职业（技工）院校等各类组织和个人开发人力资源服务软件、数据模型等产品，加强人力资源服务产品知识产权保护。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "鼓励人力资源服务机构、用人单位、科研机构、高等院校、职业（技工）院校等各类组织和个人开发人力资源服务软件、数据模型等产品，加强人力资源服务产品知识产权保护", .duty⟩
theorem rule_9384ca51bc0b_14 (e : Evidence) :
    review check_9384ca51bc0b_14 e = finding check_9384ca51bc0b_14.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_14.office check_9384ca51bc0b_14.remit = .yes :=
  seen_iff check_9384ca51bc0b_14 e
example : tests check_9384ca51bc0b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十六条（节选）　县级以上人民政府可以通过政府购买服务等方式，支持经营性人力资源服务机构参与或者承接公共就业、人才引进等公益性人力资源服务领域相关活动和项目。
机构身份与可选事项记录
-/
def check_9384ca51bc0b_16 : Rule :=
  ⟨"县级以上人民政府", "通过政府购买服务等方式，支持经营性人力资源服务机构参与或者承接公共就业、人才引进等公益性人力资源服务领域相关活动和项目", .permission⟩
theorem rule_9384ca51bc0b_16 (e : Evidence) :
    review check_9384ca51bc0b_16 e = finding check_9384ca51bc0b_16.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_16.office check_9384ca51bc0b_16.remit = .yes :=
  seen_iff check_9384ca51bc0b_16 e
example : tests check_9384ca51bc0b_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十九条（节选）　县级以上人民政府及其人力资源社会保障行政部门应当建立覆盖城乡和各行业的人力资源市场供求信息系统，完善市场信息发布制度，实现人力资源信息共享，推动与粤港澳大湾区、台湾地区、区域全面经济伙伴关系协定成员国以及“一带一路”沿线国家和地区等人力资源市场供求信息对接联通。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_19 : Rule :=
  ⟨"县级以上人民政府及其人力资源社会保障行政部门", "建立覆盖城乡和各行业的人力资源市场供求信息系统，完善市场信息发布制度，实现人力资源信息共享，推动与粤港澳大湾区、台湾地区、区域全面经济伙伴关系协定成员国以及“一带一路”沿线国家和地区等人力资源市场供求信息对接联通", .duty⟩
theorem rule_9384ca51bc0b_19 (e : Evidence) :
    review check_9384ca51bc0b_19 e = finding check_9384ca51bc0b_19.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_19.office check_9384ca51bc0b_19.remit = .yes :=
  seen_iff check_9384ca51bc0b_19 e
example : tests check_9384ca51bc0b_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十二条（节选）　公共人力资源服务机构应当根据本级政府确定的就业创业和人才工作目标任务，履行人力资源公共服务职能。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_22 : Rule :=
  ⟨"公共人力资源服务机构", "根据本级政府确定的就业创业和人才工作目标任务，履行人力资源公共服务职能", .duty⟩
theorem rule_9384ca51bc0b_22 (e : Evidence) :
    review check_9384ca51bc0b_22 e = finding check_9384ca51bc0b_22.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_22.office check_9384ca51bc0b_22.remit = .yes :=
  seen_iff check_9384ca51bc0b_22 e
example : tests check_9384ca51bc0b_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十三条（节选）　县级以上人民政府应当加强公共人力资源服务机构和基层公共人力资源服务平台建设，将服务经费纳入本级预算。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_23 : Rule :=
  ⟨"县级以上人民政府", "加强公共人力资源服务机构和基层公共人力资源服务平台建设，将服务经费纳入本级预算", .duty⟩
theorem rule_9384ca51bc0b_23 (e : Evidence) :
    review check_9384ca51bc0b_23 e = finding check_9384ca51bc0b_23.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_23.office check_9384ca51bc0b_23.remit = .yes :=
  seen_iff check_9384ca51bc0b_23 e
example : tests check_9384ca51bc0b_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十条（节选）　设区的市、县级人民政府人力资源社会保障行政部门应当在作出行政许可决定、接受备案以及收到书面报告后三个工作日内，向社会公布取得行政许可或者经过备案的经营性人力资源服务机构名单及其设立分支机构、变更、注销、延续等情况。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_30 : Rule :=
  ⟨"设区的市、县级人民政府人力资源社会保障行政部门", "在作出行政许可决定、接受备案以及收到书面报告后三个工作日内，向社会公布取得行政许可或者经过备案的经营性人力资源服务机构名单及其设立分支机构、变更、注销、延续等情况", .duty⟩
theorem rule_9384ca51bc0b_30 (e : Evidence) :
    review check_9384ca51bc0b_30 e = finding check_9384ca51bc0b_30.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_30.office check_9384ca51bc0b_30.remit = .yes :=
  seen_iff check_9384ca51bc0b_30 e
example : tests check_9384ca51bc0b_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十一条（节选）　县级以上人民政府人力资源社会保障行政部门应当编制行政许可、备案、书面报告等事项的办事指南和示范文本，并在行政许可受理窗口、政务服务平台和人力资源社会保障行政部门门户网站等渠道一次性公示告知。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_31 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "编制行政许可、备案、书面报告等事项的办事指南和示范文本，并在行政许可受理窗口、政务服务平台和人力资源社会保障行政部门门户网站等渠道一次性公示告知", .duty⟩
theorem rule_9384ca51bc0b_31 (e : Evidence) :
    review check_9384ca51bc0b_31 e = finding check_9384ca51bc0b_31.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_31.office check_9384ca51bc0b_31.remit = .yes :=
  seen_iff check_9384ca51bc0b_31 e
example : tests check_9384ca51bc0b_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十八条（节选）　人力资源服务机构应当建立健全信息发布审查和投诉处理机制，查验用人单位营业执照或者有关部门批准设立的文件等材料，规范信息发布流程，确保发布的信息真实、合法、有效。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_38 : Rule :=
  ⟨"人力资源服务机构", "建立健全信息发布审查和投诉处理机制，查验用人单位营业执照或者有关部门批准设立的文件等材料，规范信息发布流程，确保发布的信息真实、合法、有效", .duty⟩
theorem rule_9384ca51bc0b_38 (e : Evidence) :
    review check_9384ca51bc0b_38 e = finding check_9384ca51bc0b_38.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_38.office check_9384ca51bc0b_38.remit = .yes :=
  seen_iff check_9384ca51bc0b_38 e
example : tests check_9384ca51bc0b_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十条（节选）　县级以上人民政府应当建立健全公共就业和人才服务体系，统筹规划布局服务网点，推动公共就业服务机构向乡村延伸，构建覆盖城乡和各类用人单位的公共人力资源服务网络，完善公共就业服务功能，提供一站式基本公共服务。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_40 : Rule :=
  ⟨"县级以上人民政府", "建立健全公共就业和人才服务体系，统筹规划布局服务网点，推动公共就业服务机构向乡村延伸，构建覆盖城乡和各类用人单位的公共人力资源服务网络，完善公共就业服务功能，提供一站式基本公共服务", .duty⟩
theorem rule_9384ca51bc0b_40 (e : Evidence) :
    review check_9384ca51bc0b_40 e = finding check_9384ca51bc0b_40.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_40.office check_9384ca51bc0b_40.remit = .yes :=
  seen_iff check_9384ca51bc0b_40 e
example : tests check_9384ca51bc0b_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十二条（节选）　县级以上人民政府人力资源社会保障行政部门应当加强流动人员人事档案公共服务及基础设施建设，制定流动人员人事档案管理制度，规范档案的收集、整理、保管、利用、转递等工作。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_42 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "加强流动人员人事档案公共服务及基础设施建设，制定流动人员人事档案管理制度，规范档案的收集、整理、保管、利用、转递等工作", .duty⟩
theorem rule_9384ca51bc0b_42 (e : Evidence) :
    review check_9384ca51bc0b_42 e = finding check_9384ca51bc0b_42.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_42.office check_9384ca51bc0b_42.remit = .yes :=
  seen_iff check_9384ca51bc0b_42 e
example : tests check_9384ca51bc0b_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十四条（节选）　县级以上人民政府人力资源社会保障行政部门应当按照有关规定，加强对公共人力资源服务机构的监督管理，督促其履行人力资源公共服务职能，提高公共服务质量和水平。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_44 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "按照有关规定，加强对公共人力资源服务机构的监督管理，督促其履行人力资源公共服务职能，提高公共服务质量和水平", .duty⟩
theorem rule_9384ca51bc0b_44 (e : Evidence) :
    review check_9384ca51bc0b_44 e = finding check_9384ca51bc0b_44.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_44.office check_9384ca51bc0b_44.remit = .yes :=
  seen_iff check_9384ca51bc0b_44 e
example : tests check_9384ca51bc0b_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十五条（节选）　县级以上人民政府人力资源社会保障行政部门应当采取日常检查、年度报告、信息共享、举报投诉等方式加强对经营性人力资源服务机构的事中事后监督管理。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_45 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "采取日常检查、年度报告、信息共享、举报投诉等方式加强对经营性人力资源服务机构的事中事后监督管理", .duty⟩
theorem rule_9384ca51bc0b_45 (e : Evidence) :
    review check_9384ca51bc0b_45 e = finding check_9384ca51bc0b_45.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_45.office check_9384ca51bc0b_45.remit = .yes :=
  seen_iff check_9384ca51bc0b_45 e
example : tests check_9384ca51bc0b_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十七条（节选）　县级以上人民政府人力资源社会保障行政部门应当建立人力资源服务机构守法诚信档案，实现诚信档案全覆盖，推进诚信档案动态管理，建立健全守信激励和失信惩戒机制，对不同信用等级的监管对象采取差异化分类监管措施，合理确定、动态调整监督检查比例、频次。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_47 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "建立人力资源服务机构守法诚信档案，实现诚信档案全覆盖，推进诚信档案动态管理，建立健全守信激励和失信惩戒机制，对不同信用等级的监管对象采取差异化分类监管措施，合理确定、动态调整监督检查比例、频次", .duty⟩
theorem rule_9384ca51bc0b_47 (e : Evidence) :
    review check_9384ca51bc0b_47 e = finding check_9384ca51bc0b_47.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_47.office check_9384ca51bc0b_47.remit = .yes :=
  seen_iff check_9384ca51bc0b_47 e
example : tests check_9384ca51bc0b_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十八条（节选）　县级以上人民政府人力资源社会保障行政部门应当畅通对用人单位和人力资源服务机构的举报投诉渠道，设立举报投诉电话，建立举报投诉网络平台，依法及时处理有关举报投诉，并将处理结果予以反馈。
机构身份与应办事项记录
-/
def check_9384ca51bc0b_48 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "畅通对用人单位和人力资源服务机构的举报投诉渠道，设立举报投诉电话，建立举报投诉网络平台，依法及时处理有关举报投诉，并将处理结果予以反馈", .duty⟩
theorem rule_9384ca51bc0b_48 (e : Evidence) :
    review check_9384ca51bc0b_48 e = finding check_9384ca51bc0b_48.role true ↔ e.sameCase = true ∧
    e.identity check_9384ca51bc0b_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9384ca51bc0b_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9384ca51bc0b_48.office check_9384ca51bc0b_48.remit = .yes :=
  seen_iff check_9384ca51bc0b_48 e
example : tests check_9384ca51bc0b_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十五条（节选）　代表或者代表团可以书面要求撤回提出的建议、批评和意见，撤回后，其办理工作即行终止。
机构身份与可选事项记录
-/
def check_0dc394c97bb9_15 : Rule :=
  ⟨"代表或者代表团", "书面要求撤回提出的建议、批评和意见，撤回后，其办理工作即行终止", .permission⟩
theorem rule_0dc394c97bb9_15 (e : Evidence) :
    review check_0dc394c97bb9_15 e = finding check_0dc394c97bb9_15.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_15.office check_0dc394c97bb9_15.remit = .yes :=
  seen_iff check_0dc394c97bb9_15 e
example : tests check_0dc394c97bb9_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十六条（节选）　设区的市人民代表大会常务委员会应当会同有关方面组织代表深入了解当地经济社会发展情况和社情民意，在代表建议、批评和意见选题、酝酿、提出过程中，协助代表把好政治关、法律关和质量关。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_16 : Rule :=
  ⟨"设区的市人民代表大会常务委员会", "会同有关方面组织代表深入了解当地经济社会发展情况和社情民意，在代表建议、批评和意见选题、酝酿、提出过程中，协助代表把好政治关、法律关和质量关", .duty⟩
theorem rule_0dc394c97bb9_16 (e : Evidence) :
    review check_0dc394c97bb9_16 e = finding check_0dc394c97bb9_16.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_16.office check_0dc394c97bb9_16.remit = .yes :=
  seen_iff check_0dc394c97bb9_16 e
example : tests check_0dc394c97bb9_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十三条（节选）　承办单位应当将办理代表建议、批评和意见与转变工作作风和推动改进工作有效结合起来，加强同代表的联系，加强同人民群众的联系，了解民情，汇集民意，集中民智，认真研究，积极采纳代表合理意见，充分发挥代表建议、批评和意见在推动科学决策、民主决策、依法决策方面的重要作用。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_23 : Rule :=
  ⟨"承办单位", "将办理代表建议、批评和意见与转变工作作风和推动改进工作有效结合起来，加强同代表的联系，加强同人民群众的联系，了解民情，汇集民意，集中民智，认真研究，积极采纳代表合理意见，充分发挥代表建议、批评和意见在推动科学决策、民主决策、依法决策方面的重要作用", .duty⟩
theorem rule_0dc394c97bb9_23 (e : Evidence) :
    review check_0dc394c97bb9_23 e = finding check_0dc394c97bb9_23.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_23.office check_0dc394c97bb9_23.remit = .yes :=
  seen_iff check_0dc394c97bb9_23 e
example : tests check_0dc394c97bb9_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十四条（节选）　承办单位应当建立和健全代表建议、批评和意见办理工作制度，实行单位主要负责人、分管负责人、处室负责人和具体承办人员分级负责制，规范办理程序，加强对办理工作的考核，提高办理工作的质量和效率。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_24 : Rule :=
  ⟨"承办单位", "建立和健全代表建议、批评和意见办理工作制度，实行单位主要负责人、分管负责人、处室负责人和具体承办人员分级负责制，规范办理程序，加强对办理工作的考核，提高办理工作的质量和效率", .duty⟩
theorem rule_0dc394c97bb9_24 (e : Evidence) :
    review check_0dc394c97bb9_24 e = finding check_0dc394c97bb9_24.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_24.office check_0dc394c97bb9_24.remit = .yes :=
  seen_iff check_0dc394c97bb9_24 e
example : tests check_0dc394c97bb9_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十五条（节选）　承办单位应当对代表建议、批评和意见办理工作进行综合分析，对代表建议、批评和意见办理工作中的主要问题、同类问题等通过会议形式集体研究。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_25 : Rule :=
  ⟨"承办单位", "对代表建议、批评和意见办理工作进行综合分析，对代表建议、批评和意见办理工作中的主要问题、同类问题等通过会议形式集体研究", .duty⟩
theorem rule_0dc394c97bb9_25 (e : Evidence) :
    review check_0dc394c97bb9_25 e = finding check_0dc394c97bb9_25.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_25.office check_0dc394c97bb9_25.remit = .yes :=
  seen_iff check_0dc394c97bb9_25 e
example : tests check_0dc394c97bb9_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十一条（节选）　承办单位应当及时将承办人、办理进展情况、答复意见等信息录入代表履职网络平台。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_31 : Rule :=
  ⟨"承办单位", "及时将承办人、办理进展情况、答复意见等信息录入代表履职网络平台", .duty⟩
theorem rule_0dc394c97bb9_31 (e : Evidence) :
    review check_0dc394c97bb9_31 e = finding check_0dc394c97bb9_31.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_31.office check_0dc394c97bb9_31.remit = .yes :=
  seen_iff check_0dc394c97bb9_31 e
example : tests check_0dc394c97bb9_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十四条（节选）　承办单位应当在每年九月底前向自治区人民代表大会常务委员会代表工作机构报送代表建议、批评和意见办理情况报告。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_34 : Rule :=
  ⟨"承办单位", "在每年九月底前向自治区人民代表大会常务委员会代表工作机构报送代表建议、批评和意见办理情况报告", .duty⟩
theorem rule_0dc394c97bb9_34 (e : Evidence) :
    review check_0dc394c97bb9_34 e = finding check_0dc394c97bb9_34.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_34.office check_0dc394c97bb9_34.remit = .yes :=
  seen_iff check_0dc394c97bb9_34 e
example : tests check_0dc394c97bb9_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十五条（节选）　承办单位应当加强代表建议、批评和意见办理答复的综合分析，建立答复承诺解决事项台账，做好跟踪落实工作，兑现答复承诺。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_35 : Rule :=
  ⟨"承办单位", "加强代表建议、批评和意见办理答复的综合分析，建立答复承诺解决事项台账，做好跟踪落实工作，兑现答复承诺", .duty⟩
theorem rule_0dc394c97bb9_35 (e : Evidence) :
    review check_0dc394c97bb9_35 e = finding check_0dc394c97bb9_35.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_35.office check_0dc394c97bb9_35.remit = .yes :=
  seen_iff check_0dc394c97bb9_35 e
example : tests check_0dc394c97bb9_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十六条（节选）　被视察单位应当如实向代表汇报情况，回答代表的询问，听取代表的建议、批评和意见。
机构身份与应办事项记录
-/
def check_0dc394c97bb9_46 : Rule :=
  ⟨"被视察单位", "如实向代表汇报情况，回答代表的询问，听取代表的建议、批评和意见", .duty⟩
theorem rule_0dc394c97bb9_46 (e : Evidence) :
    review check_0dc394c97bb9_46 e = finding check_0dc394c97bb9_46.role true ↔ e.sameCase = true ∧
    e.identity check_0dc394c97bb9_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0dc394c97bb9_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0dc394c97bb9_46.office check_0dc394c97bb9_46.remit = .yes :=
  seen_iff check_0dc394c97bb9_46 e
example : tests check_0dc394c97bb9_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第二条（节选）　常委会代表工作机构负责常委会联系代表的日常工作。
机构身份与职责记录
-/
def check_254c8ffc1a27_2 : Rule :=
  ⟨"常委会代表工作机构", "常委会联系代表的日常工作", .responsible⟩
theorem rule_254c8ffc1a27_2 (e : Evidence) :
    review check_254c8ffc1a27_2 e = finding check_254c8ffc1a27_2.role true ↔ e.sameCase = true ∧
    e.identity check_254c8ffc1a27_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_254c8ffc1a27_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_254c8ffc1a27_2.office check_254c8ffc1a27_2.remit = .yes :=
  seen_iff check_254c8ffc1a27_2 e
example : tests check_254c8ffc1a27_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第八条（节选）　常委会会议应当有常委会全体组成人员的过半数出席，始得举行。
机构身份与应办事项记录
-/
def check_20a0ab9dc7a3_8 : Rule :=
  ⟨"常委会会议", "有常委会全体组成人员的过半数出席，始得举行", .duty⟩
theorem rule_20a0ab9dc7a3_8 (e : Evidence) :
    review check_20a0ab9dc7a3_8 e = finding check_20a0ab9dc7a3_8.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_8.office check_20a0ab9dc7a3_8.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_8 e
example : tests check_20a0ab9dc7a3_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十六条（节选）　常委会办事机构应当向常委会主任或者主持日常工作的副主任报告常委会组成人员出席会议的情况和缺席的原因。
机构身份与应办事项记录
-/
def check_20a0ab9dc7a3_16 : Rule :=
  ⟨"常委会办事机构", "向常委会主任或者主持日常工作的副主任报告常委会组成人员出席会议的情况和缺席的原因", .duty⟩
theorem rule_20a0ab9dc7a3_16 (e : Evidence) :
    review check_20a0ab9dc7a3_16 e = finding check_20a0ab9dc7a3_16.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_16.office check_20a0ab9dc7a3_16.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_16 e
example : tests check_20a0ab9dc7a3_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十条（节选）　常委会举行会议可以邀请公民旁听。
机构身份与可选事项记录
-/
def check_20a0ab9dc7a3_20 : Rule :=
  ⟨"常委会举行会议", "邀请公民旁听", .permission⟩
theorem rule_20a0ab9dc7a3_20 (e : Evidence) :
    review check_20a0ab9dc7a3_20 e = finding check_20a0ab9dc7a3_20.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_20.office check_20a0ab9dc7a3_20.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_20 e
example : tests check_20a0ab9dc7a3_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十一条（节选）　常委会及其办事机构应当加强信息化建设,运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常委会组成人员和列席人员履职提供便利和服务。
机构身份与应办事项记录
-/
def check_20a0ab9dc7a3_21 : Rule :=
  ⟨"常委会及其办事机构", "加强信息化建设,运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常委会组成人员和列席人员履职提供便利和服务", .duty⟩
theorem rule_20a0ab9dc7a3_21 (e : Evidence) :
    review check_20a0ab9dc7a3_21 e = finding check_20a0ab9dc7a3_21.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_21.office check_20a0ab9dc7a3_21.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_21 e
example : tests check_20a0ab9dc7a3_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十六条（节选）　常委会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论。
机构身份与可选事项记录
-/
def check_20a0ab9dc7a3_26 : Rule :=
  ⟨"常委会联组会议", "听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论", .permission⟩
theorem rule_20a0ab9dc7a3_26 (e : Evidence) :
    review check_20a0ab9dc7a3_26 e = finding check_20a0ab9dc7a3_26.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_26.office check_20a0ab9dc7a3_26.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_26 e
example : tests check_20a0ab9dc7a3_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十七条（节选）　主任会议可以根据报告中的建议、常委会组成人员的审议意见，提出有关法律问题或者重大问题的决定的议案，提请常委会审议，必要时由常委会提请自治区人民代表大会审议。
机构身份与可选事项记录
-/
def check_20a0ab9dc7a3_37 : Rule :=
  ⟨"主任会议", "根据报告中的建议、常委会组成人员的审议意见，提出有关法律问题或者重大问题的决定的议案，提请常委会审议，必要时由常委会提请自治区人民代表大会审议", .permission⟩
theorem rule_20a0ab9dc7a3_37 (e : Evidence) :
    review check_20a0ab9dc7a3_37 e = finding check_20a0ab9dc7a3_37.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_37.office check_20a0ab9dc7a3_37.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_37 e
example : tests check_20a0ab9dc7a3_37 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十二条（节选）　有关专门委员会和常委会办事机构、工作机构应当做好专题询问的前期准备工作。
机构身份与应办事项记录
-/
def check_20a0ab9dc7a3_42 : Rule :=
  ⟨"有关专门委员会和常委会办事机构、工作机构", "做好专题询问的前期准备工作", .duty⟩
theorem rule_20a0ab9dc7a3_42 (e : Evidence) :
    review check_20a0ab9dc7a3_42 e = finding check_20a0ab9dc7a3_42.role true ↔ e.sameCase = true ∧
    e.identity check_20a0ab9dc7a3_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a0ab9dc7a3_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a0ab9dc7a3_42.office check_20a0ab9dc7a3_42.remit = .yes :=
  seen_iff check_20a0ab9dc7a3_42 e
example : tests check_20a0ab9dc7a3_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第六条（节选）　县级以上人民政府应当加强对工资集体协商的组织、指导，采取措施推进工资集体协商。
机构身份与应办事项记录
-/
def check_666f3d3ea3ae_6 : Rule :=
  ⟨"县级以上人民政府", "加强对工资集体协商的组织、指导，采取措施推进工资集体协商", .duty⟩
theorem rule_666f3d3ea3ae_6 (e : Evidence) :
    review check_666f3d3ea3ae_6 e = finding check_666f3d3ea3ae_6.role true ↔ e.sameCase = true ∧
    e.identity check_666f3d3ea3ae_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_666f3d3ea3ae_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_666f3d3ea3ae_6.office check_666f3d3ea3ae_6.remit = .yes :=
  seen_iff check_666f3d3ea3ae_6 e
example : tests check_666f3d3ea3ae_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十八条（节选）　工资集体协商会议应当由协商双方共同确定一名非协商代表担任记录员。
机构身份与应办事项记录
-/
def check_666f3d3ea3ae_28 : Rule :=
  ⟨"工资集体协商会议", "由协商双方共同确定一名非协商代表担任记录员", .duty⟩
theorem rule_666f3d3ea3ae_28 (e : Evidence) :
    review check_666f3d3ea3ae_28 e = finding check_666f3d3ea3ae_28.role true ↔ e.sameCase = true ∧
    e.identity check_666f3d3ea3ae_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_666f3d3ea3ae_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_666f3d3ea3ae_28.office check_666f3d3ea3ae_28.remit = .yes :=
  seen_iff check_666f3d3ea3ae_28 e
example : tests check_666f3d3ea3ae_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十条（节选）　人力资源和社会保障部门应当自接到申请之日起五日内，对工资集体协商争议进行协调，或者组织工会、企业代表组织等有关单位共同协调。
机构身份与应办事项记录
-/
def check_666f3d3ea3ae_30 : Rule :=
  ⟨"人力资源和社会保障部门", "自接到申请之日起五日内，对工资集体协商争议进行协调，或者组织工会、企业代表组织等有关单位共同协调", .duty⟩
theorem rule_666f3d3ea3ae_30 (e : Evidence) :
    review check_666f3d3ea3ae_30 e = finding check_666f3d3ea3ae_30.role true ↔ e.sameCase = true ∧
    e.identity check_666f3d3ea3ae_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_666f3d3ea3ae_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_666f3d3ea3ae_30.office check_666f3d3ea3ae_30.remit = .yes :=
  seen_iff check_666f3d3ea3ae_30 e
example : tests check_666f3d3ea3ae_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第八条（节选）　政府有关部门应当向社会公开实行企业投资项目承诺制的企业及其承诺的内容。
机构身份与应办事项记录
-/
def check_971ee6c30b3c_8 : Rule :=
  ⟨"政府有关部门", "向社会公开实行企业投资项目承诺制的企业及其承诺的内容", .duty⟩
theorem rule_971ee6c30b3c_8 (e : Evidence) :
    review check_971ee6c30b3c_8 e = finding check_971ee6c30b3c_8.role true ↔ e.sameCase = true ∧
    e.identity check_971ee6c30b3c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_971ee6c30b3c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_971ee6c30b3c_8.office check_971ee6c30b3c_8.remit = .yes :=
  seen_iff check_971ee6c30b3c_8 e
example : tests check_971ee6c30b3c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十三条（节选）　县级以上人民政府政务服务监督管理部门应当在政务服务大厅设立企业投资项目承诺制办事窗口，负责企业投资项目承诺制事项的受理、送达等工作。
机构身份与应办事项记录
-/
def check_971ee6c30b3c_13 : Rule :=
  ⟨"县级以上人民政府政务服务监督管理部门", "在政务服务大厅设立企业投资项目承诺制办事窗口，负责企业投资项目承诺制事项的受理、送达等工作", .duty⟩
theorem rule_971ee6c30b3c_13 (e : Evidence) :
    review check_971ee6c30b3c_13 e = finding check_971ee6c30b3c_13.role true ↔ e.sameCase = true ∧
    e.identity check_971ee6c30b3c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_971ee6c30b3c_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_971ee6c30b3c_13.office check_971ee6c30b3c_13.remit = .yes :=
  seen_iff check_971ee6c30b3c_13 e
example : tests check_971ee6c30b3c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第六条（节选）　上级工会应当支持、指导和帮助企业职工依法参与民主管理，对企业开展民主管理的情况进行监督。
机构身份与应办事项记录
-/
def check_b25e711425e5_6 : Rule :=
  ⟨"上级工会", "支持、指导和帮助企业职工依法参与民主管理，对企业开展民主管理的情况进行监督", .duty⟩
theorem rule_b25e711425e5_6 (e : Evidence) :
    review check_b25e711425e5_6 e = finding check_b25e711425e5_6.role true ↔ e.sameCase = true ∧
    e.identity check_b25e711425e5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b25e711425e5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b25e711425e5_6.office check_b25e711425e5_6.remit = .yes :=
  seen_iff check_b25e711425e5_6 e
example : tests check_b25e711425e5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十条（节选）　企业工会应当在开会前七个工作日将职工（代表）大会的议题和议案等主要文件以书面形式送达或者以其他合理方式告知职工（代表）。
机构身份与应办事项记录
-/
def check_b25e711425e5_30 : Rule :=
  ⟨"企业工会", "在开会前七个工作日将职工（代表）大会的议题和议案等主要文件以书面形式送达或者以其他合理方式告知职工（代表）", .duty⟩
theorem rule_b25e711425e5_30 (e : Evidence) :
    review check_b25e711425e5_30 e = finding check_b25e711425e5_30.role true ↔ e.sameCase = true ∧
    e.identity check_b25e711425e5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b25e711425e5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b25e711425e5_30.office check_b25e711425e5_30.remit = .yes :=
  seen_iff check_b25e711425e5_30 e
example : tests check_b25e711425e5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十一条（节选）　企业监督机构、工会应当组织职工对本企业事务公开进行监督，并将意见和建议及时向企业的法定代表人或者主要负责人进行反馈，督促企业予以改进。
机构身份与应办事项记录
-/
def check_b25e711425e5_41 : Rule :=
  ⟨"企业监督机构、工会", "组织职工对本企业事务公开进行监督，并将意见和建议及时向企业的法定代表人或者主要负责人进行反馈，督促企业予以改进", .duty⟩
theorem rule_b25e711425e5_41 (e : Evidence) :
    review check_b25e711425e5_41 e = finding check_b25e711425e5_41.role true ↔ e.sameCase = true ∧
    e.identity check_b25e711425e5_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b25e711425e5_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b25e711425e5_41.office check_b25e711425e5_41.remit = .yes :=
  seen_iff check_b25e711425e5_41 e
example : tests check_b25e711425e5_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四条（节选）　各级人民政府应当加强对本行政区域内优化营商环境工作的组织领导，统筹推进、指导协调、督促落实优化营商环境工作，加强对优化营商环境优惠政策落实情况的督查。
机构身份与应办事项记录
-/
def check_07de1756cc35_4 : Rule :=
  ⟨"各级人民政府", "加强对本行政区域内优化营商环境工作的组织领导，统筹推进、指导协调、督促落实优化营商环境工作，加强对优化营商环境优惠政策落实情况的督查", .duty⟩
theorem rule_07de1756cc35_4 (e : Evidence) :
    review check_07de1756cc35_4 e = finding check_07de1756cc35_4.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_4.office check_07de1756cc35_4.remit = .yes :=
  seen_iff check_07de1756cc35_4 e
example : tests check_07de1756cc35_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五条（节选）　设区的市、县级人民政府应当落实营商环境评价制度，推动本地区持续深化营商环境改革。
机构身份与应办事项记录
-/
def check_07de1756cc35_5 : Rule :=
  ⟨"设区的市、县级人民政府", "落实营商环境评价制度，推动本地区持续深化营商环境改革", .duty⟩
theorem rule_07de1756cc35_5 (e : Evidence) :
    review check_07de1756cc35_5 e = finding check_07de1756cc35_5.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_5.office check_07de1756cc35_5.remit = .yes :=
  seen_iff check_07de1756cc35_5 e
example : tests check_07de1756cc35_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六条（节选）　县级以上人民政府应当定期对有关部门和下一级人民政府的优化营商环境工作进行考核，将考核结果作为对有关部门和下一级人民政府负责人综合考核评价的重要依据。
机构身份与应办事项记录
-/
def check_07de1756cc35_6 : Rule :=
  ⟨"县级以上人民政府", "定期对有关部门和下一级人民政府的优化营商环境工作进行考核，将考核结果作为对有关部门和下一级人民政府负责人综合考核评价的重要依据", .duty⟩
theorem rule_07de1756cc35_6 (e : Evidence) :
    review check_07de1756cc35_6 e = finding check_07de1756cc35_6.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_6.office check_07de1756cc35_6.remit = .yes :=
  seen_iff check_07de1756cc35_6 e
example : tests check_07de1756cc35_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十条（节选）　政府及其有关部门应当接受社会监督员的监督，及时整改查实的问题。
机构身份与应办事项记录
-/
def check_07de1756cc35_10 : Rule :=
  ⟨"政府及其有关部门", "接受社会监督员的监督，及时整改查实的问题", .duty⟩
theorem rule_07de1756cc35_10 (e : Evidence) :
    review check_07de1756cc35_10 e = finding check_07de1756cc35_10.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_10.office check_07de1756cc35_10.remit = .yes :=
  seen_iff check_07de1756cc35_10 e
example : tests check_07de1756cc35_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十三条（节选）　各级人民政府和有关部门不得另行制定市场准入性质的负面清单。
机构身份与禁止事项记录
-/
def check_07de1756cc35_13 : Rule :=
  ⟨"各级人民政府和有关部门", "另行制定市场准入性质的负面清单", .prohibition⟩
theorem rule_07de1756cc35_13 (e : Evidence) :
    review check_07de1756cc35_13 e = finding check_07de1756cc35_13.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_13.office check_07de1756cc35_13.remit = .yes :=
  seen_iff check_07de1756cc35_13 e
example : tests check_07de1756cc35_13 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十七条（节选）　县级以上人民政府和有关部门应当加强知识产权保护，理顺知识产权综合管理和执法体制，健全知识产权跨区域执法协作机制。
机构身份与应办事项记录
-/
def check_07de1756cc35_17 : Rule :=
  ⟨"县级以上人民政府和有关部门", "加强知识产权保护，理顺知识产权综合管理和执法体制，健全知识产权跨区域执法协作机制", .duty⟩
theorem rule_07de1756cc35_17 (e : Evidence) :
    review check_07de1756cc35_17 e = finding check_07de1756cc35_17.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_17.office check_07de1756cc35_17.remit = .yes :=
  seen_iff check_07de1756cc35_17 e
example : tests check_07de1756cc35_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当将政府投资的工程建设项目招标投标、土地使用权和矿业权出让、国有产权交易、政府采购等纳入公共资源交易平台体系，促进平台互联互通和信息充分共享。
机构身份与应办事项记录
-/
def check_07de1756cc35_18 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "将政府投资的工程建设项目招标投标、土地使用权和矿业权出让、国有产权交易、政府采购等纳入公共资源交易平台体系，促进平台互联互通和信息充分共享", .duty⟩
theorem rule_07de1756cc35_18 (e : Evidence) :
    review check_07de1756cc35_18 e = finding check_07de1756cc35_18.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_18.office check_07de1756cc35_18.remit = .yes :=
  seen_iff check_07de1756cc35_18 e
example : tests check_07de1756cc35_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十九条（节选）　县级以上人民政府人力资源和社会保障部门应当畅通劳动者维权渠道，完善调解机制，加大监督执法力度，依法保护劳动者合法权益。
机构身份与应办事项记录
-/
def check_07de1756cc35_19 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "畅通劳动者维权渠道，完善调解机制，加大监督执法力度，依法保护劳动者合法权益", .duty⟩
theorem rule_07de1756cc35_19 (e : Evidence) :
    review check_07de1756cc35_19 e = finding check_07de1756cc35_19.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_19.office check_07de1756cc35_19.remit = .yes :=
  seen_iff check_07de1756cc35_19 e
example : tests check_07de1756cc35_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十三条（节选）　县级以上人民政府应当建立健全融资担保风险分担补偿机制，推进政府性融资担保机构增加注册资本，扩大业务规模。
机构身份与应办事项记录
-/
def check_07de1756cc35_23 : Rule :=
  ⟨"县级以上人民政府", "建立健全融资担保风险分担补偿机制，推进政府性融资担保机构增加注册资本，扩大业务规模", .duty⟩
theorem rule_07de1756cc35_23 (e : Evidence) :
    review check_07de1756cc35_23 e = finding check_07de1756cc35_23.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_23.office check_07de1756cc35_23.remit = .yes :=
  seen_iff check_07de1756cc35_23 e
example : tests check_07de1756cc35_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当尊重、保护、支持市场主体开展创新创业活动，持续推进产品、技术、商业模式、管理等创新，多渠道增加创新投入，鼓励发展创业孵化，推动科技成果转化应用，降低创新创业成本。
机构身份与应办事项记录
-/
def check_07de1756cc35_25 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "尊重、保护、支持市场主体开展创新创业活动，持续推进产品、技术、商业模式、管理等创新，多渠道增加创新投入，鼓励发展创业孵化，推动科技成果转化应用，降低创新创业成本", .duty⟩
theorem rule_07de1756cc35_25 (e : Evidence) :
    review check_07de1756cc35_25 e = finding check_07de1756cc35_25.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_25.office check_07de1756cc35_25.remit = .yes :=
  seen_iff check_07de1756cc35_25 e
example : tests check_07de1756cc35_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十六条（节选）　供电企业应当保障供电设施的正常、稳定运行，确保供电质量符合国家规定。
机构身份与应办事项记录
-/
def check_07de1756cc35_26 : Rule :=
  ⟨"供电企业", "保障供电设施的正常、稳定运行，确保供电质量符合国家规定", .duty⟩
theorem rule_07de1756cc35_26 (e : Evidence) :
    review check_07de1756cc35_26 e = finding check_07de1756cc35_26.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_26.office check_07de1756cc35_26.remit = .yes :=
  seen_iff check_07de1756cc35_26 e
example : tests check_07de1756cc35_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当引导行业协会商会制定符合高质量发展要求的行业发展标准、技术服务标准。
机构身份与应办事项记录
-/
def check_07de1756cc35_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "引导行业协会商会制定符合高质量发展要求的行业发展标准、技术服务标准", .duty⟩
theorem rule_07de1756cc35_28 (e : Evidence) :
    review check_07de1756cc35_28 e = finding check_07de1756cc35_28.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_28.office check_07de1756cc35_28.remit = .yes :=
  seen_iff check_07de1756cc35_28 e
example : tests check_07de1756cc35_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域应用，不断提高政务服务质量，为市场主体提供规范、便利、高效的政务服务。
机构身份与应办事项记录
-/
def check_07de1756cc35_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域应用，不断提高政务服务质量，为市场主体提供规范、便利、高效的政务服务", .duty⟩
theorem rule_07de1756cc35_29 (e : Evidence) :
    review check_07de1756cc35_29 e = finding check_07de1756cc35_29.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_29.office check_07de1756cc35_29.remit = .yes :=
  seen_iff check_07de1756cc35_29 e
example : tests check_07de1756cc35_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十条（节选）　县级以上人民政府有关部门应当在政务服务监督管理部门的指导下，按照法律法规和相关标准规范，编制并公布本级统一标准化办事事项和办事指南，规范政务服务事项办理流程。
机构身份与应办事项记录
-/
def check_07de1756cc35_30 : Rule :=
  ⟨"县级以上人民政府有关部门", "在政务服务监督管理部门的指导下，按照法律法规和相关标准规范，编制并公布本级统一标准化办事事项和办事指南，规范政务服务事项办理流程", .duty⟩
theorem rule_07de1756cc35_30 (e : Evidence) :
    review check_07de1756cc35_30 e = finding check_07de1756cc35_30.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_30.office check_07de1756cc35_30.remit = .yes :=
  seen_iff check_07de1756cc35_30 e
example : tests check_07de1756cc35_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十六条（节选）　各级人民政府应当按照便民高效的原则，推动政务服务大厅与政务服务网络平台业务融合，推行政务服务事项网上受理、办理、反馈、查询，为市场主体提供渠道多样、简便易用的政务服务。
机构身份与应办事项记录
-/
def check_07de1756cc35_36 : Rule :=
  ⟨"各级人民政府", "按照便民高效的原则，推动政务服务大厅与政务服务网络平台业务融合，推行政务服务事项网上受理、办理、反馈、查询，为市场主体提供渠道多样、简便易用的政务服务", .duty⟩
theorem rule_07de1756cc35_36 (e : Evidence) :
    review check_07de1756cc35_36 e = finding check_07de1756cc35_36.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_36.office check_07de1756cc35_36.remit = .yes :=
  seen_iff check_07de1756cc35_36 e
example : tests check_07de1756cc35_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十二条（节选）　县级以上人民政府应当按照国家统一规定，规范政府投资项目审批、企业投资项目核准的前置条件，公开与投资相关的规划、产业政策以及项目审批、核准的办理流程，并为项目单位提供相关咨询服务。
机构身份与应办事项记录
-/
def check_07de1756cc35_42 : Rule :=
  ⟨"县级以上人民政府", "按照国家统一规定，规范政府投资项目审批、企业投资项目核准的前置条件，公开与投资相关的规划、产业政策以及项目审批、核准的办理流程，并为项目单位提供相关咨询服务", .duty⟩
theorem rule_07de1756cc35_42 (e : Evidence) :
    review check_07de1756cc35_42 e = finding check_07de1756cc35_42.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_42.office check_07de1756cc35_42.remit = .yes :=
  seen_iff check_07de1756cc35_42 e
example : tests check_07de1756cc35_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十条（节选）　县级以上人民政府应当依法规范行政审批中介服务行为，编制、公布行政审批中介服务事项清单，并实施动态管理。
机构身份与应办事项记录
-/
def check_07de1756cc35_50 : Rule :=
  ⟨"县级以上人民政府", "依法规范行政审批中介服务行为，编制、公布行政审批中介服务事项清单，并实施动态管理", .duty⟩
theorem rule_07de1756cc35_50 (e : Evidence) :
    review check_07de1756cc35_50 e = finding check_07de1756cc35_50.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_50.office check_07de1756cc35_50.remit = .yes :=
  seen_iff check_07de1756cc35_50 e
example : tests check_07de1756cc35_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十二条（节选）　县级以上人民政府及其有关部门应当在本级政务服务大厅和本单位门户网站、微信公众号、微博平台显著位置设置监督窗口或者监督平台，主动听取意见建议并及时反馈，接受监督。
机构身份与应办事项记录
-/
def check_07de1756cc35_52 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "在本级政务服务大厅和本单位门户网站、微信公众号、微博平台显著位置设置监督窗口或者监督平台，主动听取意见建议并及时反馈，接受监督", .duty⟩
theorem rule_07de1756cc35_52 (e : Evidence) :
    review check_07de1756cc35_52 e = finding check_07de1756cc35_52.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_52.office check_07de1756cc35_52.remit = .yes :=
  seen_iff check_07de1756cc35_52 e
example : tests check_07de1756cc35_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十三条（节选）　各级人民政府及其有关部门应当依法履行监管职责，创新监管方式，坚持公平公正监管、信用监管、综合监管，做到严格规范公正文明执法。
机构身份与应办事项记录
-/
def check_07de1756cc35_53 : Rule :=
  ⟨"各级人民政府及其有关部门", "依法履行监管职责，创新监管方式，坚持公平公正监管、信用监管、综合监管，做到严格规范公正文明执法", .duty⟩
theorem rule_07de1756cc35_53 (e : Evidence) :
    review check_07de1756cc35_53 e = finding check_07de1756cc35_53.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_53.office check_07de1756cc35_53.remit = .yes :=
  seen_iff check_07de1756cc35_53 e
example : tests check_07de1756cc35_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门应当推进社会信用体系建设，完善各类市场主体信用档案，建立公共信用信息共享平台，加强信用信息征集、披露、使用和管理，实行跨地域、跨部门、跨行业的守信联合激励和失信联合惩戒制度，推进信用信息和信用产品应用，依法向市场主体提供免费的信用信息查询服务。
机构身份与应办事项记录
-/
def check_07de1756cc35_55 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推进社会信用体系建设，完善各类市场主体信用档案，建立公共信用信息共享平台，加强信用信息征集、披露、使用和管理，实行跨地域、跨部门、跨行业的守信联合激励和失信联合惩戒制度，推进信用信息和信用产品应用，依法向市场主体提供免费的信用信息查询服务", .duty⟩
theorem rule_07de1756cc35_55 (e : Evidence) :
    review check_07de1756cc35_55 e = finding check_07de1756cc35_55.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_55.office check_07de1756cc35_55.remit = .yes :=
  seen_iff check_07de1756cc35_55 e
example : tests check_07de1756cc35_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十九条（节选）　行政执法机关应当根据监管需求，加强执法协作，提高跨部门、跨领域联合执法效能。
机构身份与应办事项记录
-/
def check_07de1756cc35_59 : Rule :=
  ⟨"行政执法机关", "根据监管需求，加强执法协作，提高跨部门、跨领域联合执法效能", .duty⟩
theorem rule_07de1756cc35_59 (e : Evidence) :
    review check_07de1756cc35_59 e = finding check_07de1756cc35_59.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_59.office check_07de1756cc35_59.remit = .yes :=
  seen_iff check_07de1756cc35_59 e
example : tests check_07de1756cc35_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十七条（节选）　各级人民政府及其有关部门应当加强政务诚信建设，建立政府违约失信责任追溯和承担机制。
机构身份与应办事项记录
-/
def check_07de1756cc35_67 : Rule :=
  ⟨"各级人民政府及其有关部门", "加强政务诚信建设，建立政府违约失信责任追溯和承担机制", .duty⟩
theorem rule_07de1756cc35_67 (e : Evidence) :
    review check_07de1756cc35_67 e = finding check_07de1756cc35_67.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_67.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_67.office check_07de1756cc35_67.remit = .yes :=
  seen_iff check_07de1756cc35_67 e
example : tests check_07de1756cc35_67 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十八条（节选）　各级人民政府及其有关部门应当整合法律服务资源，为优化营商环境提供全方位法律服务。
机构身份与应办事项记录
-/
def check_07de1756cc35_68 : Rule :=
  ⟨"各级人民政府及其有关部门", "整合法律服务资源，为优化营商环境提供全方位法律服务", .duty⟩
theorem rule_07de1756cc35_68 (e : Evidence) :
    review check_07de1756cc35_68 e = finding check_07de1756cc35_68.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_68.office check_07de1756cc35_68.remit = .yes :=
  seen_iff check_07de1756cc35_68 e
example : tests check_07de1756cc35_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十九条（节选）　人民法院应当依法公正审理涉及市场主体的各类案件，加强和改进执行工作，提高审判和执行效率，平等保护各类市场主体合法权益。
机构身份与应办事项记录
-/
def check_07de1756cc35_69 : Rule :=
  ⟨"人民法院", "依法公正审理涉及市场主体的各类案件，加强和改进执行工作，提高审判和执行效率，平等保护各类市场主体合法权益", .duty⟩
theorem rule_07de1756cc35_69 (e : Evidence) :
    review check_07de1756cc35_69 e = finding check_07de1756cc35_69.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_69.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_69.office check_07de1756cc35_69.remit = .yes :=
  seen_iff check_07de1756cc35_69 e
example : tests check_07de1756cc35_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十二条（节选）　县级以上人民代表大会常务委员会应当充分发挥代表作用，组织代表围绕优化营商环境开展专题调研和视察等活动，汇集、反映各类市场主体的意见建议，督促有关方面落实优化营商环境的各项工作。
机构身份与应办事项记录
-/
def check_07de1756cc35_72 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "充分发挥代表作用，组织代表围绕优化营商环境开展专题调研和视察等活动，汇集、反映各类市场主体的意见建议，督促有关方面落实优化营商环境的各项工作", .duty⟩
theorem rule_07de1756cc35_72 (e : Evidence) :
    review check_07de1756cc35_72 e = finding check_07de1756cc35_72.role true ↔ e.sameCase = true ∧
    e.identity check_07de1756cc35_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07de1756cc35_72.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07de1756cc35_72.office check_07de1756cc35_72.remit = .yes :=
  seen_iff check_07de1756cc35_72 e
example : tests check_07de1756cc35_72 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第五条（节选）　各级人民政府应当把公共体育场地建设列入国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_ad8573023733_5 : Rule :=
  ⟨"各级人民政府", "把公共体育场地建设列入国民经济和社会发展规划", .duty⟩
theorem rule_ad8573023733_5 (e : Evidence) :
    review check_ad8573023733_5 e = finding check_ad8573023733_5.role true ↔ e.sameCase = true ∧
    e.identity check_ad8573023733_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad8573023733_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad8573023733_5.office check_ad8573023733_5.remit = .yes :=
  seen_iff check_ad8573023733_5 e
example : tests check_ad8573023733_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第八条（节选）　机关、团体和企业、事业单位应当因地制宜落实开展体育活动的场地。
机构身份与应办事项记录
-/
def check_ad8573023733_8 : Rule :=
  ⟨"机关、团体和企业、事业单位", "因地制宜落实开展体育活动的场地", .duty⟩
theorem rule_ad8573023733_8 (e : Evidence) :
    review check_ad8573023733_8 e = finding check_ad8573023733_8.role true ↔ e.sameCase = true ∧
    e.identity check_ad8573023733_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad8573023733_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad8573023733_8.office check_ad8573023733_8.remit = .yes :=
  seen_iff check_ad8573023733_8 e
example : tests check_ad8573023733_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十条（节选）　机关、团体、学校和企业、事业单位应当将所设置的专用体育场地报当地体育行政主管部门备案。
机构身份与应办事项记录
-/
def check_ad8573023733_10 : Rule :=
  ⟨"机关、团体、学校和企业、事业单位", "将所设置的专用体育场地报当地体育行政主管部门备案", .duty⟩
theorem rule_ad8573023733_10 (e : Evidence) :
    review check_ad8573023733_10 e = finding check_ad8573023733_10.role true ↔ e.sameCase = true ∧
    e.identity check_ad8573023733_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad8573023733_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad8573023733_10.office check_ad8573023733_10.remit = .yes :=
  seen_iff check_ad8573023733_10 e
example : tests check_ad8573023733_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十一条（节选）　各级体育行政主管部门应当加强对公共体育场地的管理，提高体育场地的使用率。
机构身份与应办事项记录
-/
def check_ad8573023733_11 : Rule :=
  ⟨"各级体育行政主管部门", "加强对公共体育场地的管理，提高体育场地的使用率", .duty⟩
theorem rule_ad8573023733_11 (e : Evidence) :
    review check_ad8573023733_11 e = finding check_ad8573023733_11.role true ↔ e.sameCase = true ∧
    e.identity check_ad8573023733_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad8573023733_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad8573023733_11.office check_ad8573023733_11.remit = .yes :=
  seen_iff check_ad8573023733_11 e
example : tests check_ad8573023733_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十五条（节选）　建设单位必须根据先建后迁的原则，按原场地面积和标准，在新址建造偿还。
机构身份与应办事项记录
-/
def check_ad8573023733_15 : Rule :=
  ⟨"建设单位", "根据先建后迁的原则，按原场地面积和标准，在新址建造偿还", .duty⟩
theorem rule_ad8573023733_15 (e : Evidence) :
    review check_ad8573023733_15 e = finding check_ad8573023733_15.role true ↔ e.sameCase = true ∧
    e.identity check_ad8573023733_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad8573023733_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad8573023733_15.office check_ad8573023733_15.remit = .yes :=
  seen_iff check_ad8573023733_15 e
example : tests check_ad8573023733_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第四条（节选）　各级人民政府应当鼓励和扶持健康有益的体育经营活动，加强对体育社会团体的扶持和指导，发挥其在体育市场发展中的作用，促进体育市场的繁荣发展。
机构身份与应办事项记录
-/
def check_97341722720b_4 : Rule :=
  ⟨"各级人民政府", "鼓励和扶持健康有益的体育经营活动，加强对体育社会团体的扶持和指导，发挥其在体育市场发展中的作用，促进体育市场的繁荣发展", .duty⟩
theorem rule_97341722720b_4 (e : Evidence) :
    review check_97341722720b_4 e = finding check_97341722720b_4.role true ↔ e.sameCase = true ∧
    e.identity check_97341722720b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97341722720b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97341722720b_4.office check_97341722720b_4.remit = .yes :=
  seen_iff check_97341722720b_4 e
example : tests check_97341722720b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第四条（节选）　县级以上人民政府应当加强对散装水泥发展的领导，做好散装水泥、预拌混凝土、预拌砂浆发展和应用工作，将其纳入国民经济和社会发展规划，制定促进散装水泥发展和应用的目标和扶持措施，协调解决散装水泥发展和应用中的重大问题。
机构身份与应办事项记录
-/
def check_bb61ac1fccbc_4 : Rule :=
  ⟨"县级以上人民政府", "加强对散装水泥发展的领导，做好散装水泥、预拌混凝土、预拌砂浆发展和应用工作，将其纳入国民经济和社会发展规划，制定促进散装水泥发展和应用的目标和扶持措施，协调解决散装水泥发展和应用中的重大问题", .duty⟩
theorem rule_bb61ac1fccbc_4 (e : Evidence) :
    review check_bb61ac1fccbc_4 e = finding check_bb61ac1fccbc_4.role true ↔ e.sameCase = true ∧
    e.identity check_bb61ac1fccbc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb61ac1fccbc_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb61ac1fccbc_4.office check_bb61ac1fccbc_4.remit = .yes :=
  seen_iff check_bb61ac1fccbc_4 e
example : tests check_bb61ac1fccbc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当鼓励、支持散装水泥、预拌混凝土和预拌砂浆的推广应用，推进散装水泥、预拌混凝土和预拌砂浆现代物流体系建设，对散装水泥、预拌混凝土和预拌砂浆投资项目在立项、用地等方面给予支持。
机构身份与应办事项记录
-/
def check_bb61ac1fccbc_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "鼓励、支持散装水泥、预拌混凝土和预拌砂浆的推广应用，推进散装水泥、预拌混凝土和预拌砂浆现代物流体系建设，对散装水泥、预拌混凝土和预拌砂浆投资项目在立项、用地等方面给予支持", .duty⟩
theorem rule_bb61ac1fccbc_6 (e : Evidence) :
    review check_bb61ac1fccbc_6 e = finding check_bb61ac1fccbc_6.role true ↔ e.sameCase = true ∧
    e.identity check_bb61ac1fccbc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb61ac1fccbc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb61ac1fccbc_6.office check_bb61ac1fccbc_6.remit = .yes :=
  seen_iff check_bb61ac1fccbc_6 e
example : tests check_bb61ac1fccbc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第七条（节选）　县级以上人民政府散装水泥主管部门应当会同住房城乡建设、自然资源、生态环境等有关主管部门，依据国家产业政策，按照统一规划、合理布局，有利于促进市场竞争、环境保护的要求，编制本行政区域内散装水泥、预拌混凝土和预拌砂浆产业发展规划，报本级人民政府批准并向社会公布实施。
机构身份与应办事项记录
-/
def check_bb61ac1fccbc_7 : Rule :=
  ⟨"县级以上人民政府散装水泥主管部门", "会同住房城乡建设、自然资源、生态环境等有关主管部门，依据国家产业政策，按照统一规划、合理布局，有利于促进市场竞争、环境保护的要求，编制本行政区域内散装水泥、预拌混凝土和预拌砂浆产业发展规划，报本级人民政府批准并向社会公布实施", .duty⟩
theorem rule_bb61ac1fccbc_7 (e : Evidence) :
    review check_bb61ac1fccbc_7 e = finding check_bb61ac1fccbc_7.role true ↔ e.sameCase = true ∧
    e.identity check_bb61ac1fccbc_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb61ac1fccbc_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb61ac1fccbc_7.office check_bb61ac1fccbc_7.remit = .yes :=
  seen_iff check_bb61ac1fccbc_7 e
example : tests check_bb61ac1fccbc_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十八条（节选）　各级人民政府应当引导和促进散装水泥在农村的推广应用，支持散装水泥中转配送网点建设，鼓励农村居民使用预拌混凝土和预拌砂浆，改善农村生态环境。
机构身份与应办事项记录
-/
def check_bb61ac1fccbc_18 : Rule :=
  ⟨"各级人民政府", "引导和促进散装水泥在农村的推广应用，支持散装水泥中转配送网点建设，鼓励农村居民使用预拌混凝土和预拌砂浆，改善农村生态环境", .duty⟩
theorem rule_bb61ac1fccbc_18 (e : Evidence) :
    review check_bb61ac1fccbc_18 e = finding check_bb61ac1fccbc_18.role true ↔ e.sameCase = true ∧
    e.identity check_bb61ac1fccbc_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb61ac1fccbc_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb61ac1fccbc_18.office check_bb61ac1fccbc_18.remit = .yes :=
  seen_iff check_bb61ac1fccbc_18 e
example : tests check_bb61ac1fccbc_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十九条（节选）　任何行政主管部门不得违反法律、行政法规的规定，采取资质管理等措施对散装水泥、预拌混凝土和预拌砂浆的生产、销售、使用进行干预和限制。
机构身份与禁止事项记录
-/
def check_bb61ac1fccbc_19 : Rule :=
  ⟨"任何行政主管部门", "违反法律、行政法规的规定，采取资质管理等措施对散装水泥、预拌混凝土和预拌砂浆的生产、销售、使用进行干预和限制", .prohibition⟩
theorem rule_bb61ac1fccbc_19 (e : Evidence) :
    review check_bb61ac1fccbc_19 e = finding check_bb61ac1fccbc_19.role true ↔ e.sameCase = true ∧
    e.identity check_bb61ac1fccbc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb61ac1fccbc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb61ac1fccbc_19.office check_bb61ac1fccbc_19.remit = .yes :=
  seen_iff check_bb61ac1fccbc_19 e
example : tests check_bb61ac1fccbc_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十一条（节选）　县级以上人民政府散装水泥主管部门应当加强对散装水泥发展和应用工作的组织协调和指导，提供散装水泥生产、运输、储存、使用等方面的信息咨询服务。
机构身份与应办事项记录
-/
def check_bb61ac1fccbc_21 : Rule :=
  ⟨"县级以上人民政府散装水泥主管部门", "加强对散装水泥发展和应用工作的组织协调和指导，提供散装水泥生产、运输、储存、使用等方面的信息咨询服务", .duty⟩
theorem rule_bb61ac1fccbc_21 (e : Evidence) :
    review check_bb61ac1fccbc_21 e = finding check_bb61ac1fccbc_21.role true ↔ e.sameCase = true ∧
    e.identity check_bb61ac1fccbc_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb61ac1fccbc_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb61ac1fccbc_21.office check_bb61ac1fccbc_21.remit = .yes :=
  seen_iff check_bb61ac1fccbc_21 e
example : tests check_bb61ac1fccbc_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第四条（节选）　六堡茶产区人民政府茶产业发展主管部门负责本行政区域内六堡茶发展的统筹协调、支持引导和监督管理等相关工作。
机构身份与职责记录
-/
def check_8100787380ef_4 : Rule :=
  ⟨"六堡茶产区人民政府茶产业发展主管部门", "本行政区域内六堡茶发展的统筹协调、支持引导和监督管理等相关工作", .responsible⟩
theorem rule_8100787380ef_4 (e : Evidence) :
    review check_8100787380ef_4 e = finding check_8100787380ef_4.role true ↔ e.sameCase = true ∧
    e.identity check_8100787380ef_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8100787380ef_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8100787380ef_4.office check_8100787380ef_4.remit = .yes :=
  seen_iff check_8100787380ef_4 e
example : tests check_8100787380ef_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第五条（节选）　六堡茶行业组织应当建立健全行业规范，加强行业自律和诚信建设，参与行业标准制定、知识产权保护、品牌推介、职业培训与技能竞赛等活动，开展六堡茶质量评价，推动六堡茶产业发展。
机构身份与应办事项记录
-/
def check_8100787380ef_5 : Rule :=
  ⟨"六堡茶行业组织", "建立健全行业规范，加强行业自律和诚信建设，参与行业标准制定、知识产权保护、品牌推介、职业培训与技能竞赛等活动，开展六堡茶质量评价，推动六堡茶产业发展", .duty⟩
theorem rule_8100787380ef_5 (e : Evidence) :
    review check_8100787380ef_5 e = finding check_8100787380ef_5.role true ↔ e.sameCase = true ∧
    e.identity check_8100787380ef_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8100787380ef_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8100787380ef_5.office check_8100787380ef_5.remit = .yes :=
  seen_iff check_8100787380ef_5 e
example : tests check_8100787380ef_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十七条（节选）　六堡茶生产经营主体应当加强六堡茶质量安全管理，依法建立健全六堡茶质量安全追溯体系，实现信息可追溯。
机构身份与应办事项记录
-/
def check_8100787380ef_17 : Rule :=
  ⟨"六堡茶生产经营主体", "加强六堡茶质量安全管理，依法建立健全六堡茶质量安全追溯体系，实现信息可追溯", .duty⟩
theorem rule_8100787380ef_17 (e : Evidence) :
    review check_8100787380ef_17 e = finding check_8100787380ef_17.role true ↔ e.sameCase = true ∧
    e.identity check_8100787380ef_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8100787380ef_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8100787380ef_17.office check_8100787380ef_17.remit = .yes :=
  seen_iff check_8100787380ef_17 e
example : tests check_8100787380ef_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十二条（节选）　六堡茶产区人民政府应当建立健全联农带农激励机制，支持六堡茶龙头企业与中小企业、农民专业合作社、家庭农场、农户等联合发展，提升联农带农富农水平。
机构身份与应办事项记录
-/
def check_8100787380ef_22 : Rule :=
  ⟨"六堡茶产区人民政府", "建立健全联农带农激励机制，支持六堡茶龙头企业与中小企业、农民专业合作社、家庭农场、农户等联合发展，提升联农带农富农水平", .duty⟩
theorem rule_8100787380ef_22 (e : Evidence) :
    review check_8100787380ef_22 e = finding check_8100787380ef_22.role true ↔ e.sameCase = true ∧
    e.identity check_8100787380ef_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8100787380ef_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8100787380ef_22.office check_8100787380ef_22.remit = .yes :=
  seen_iff check_8100787380ef_22 e
example : tests check_8100787380ef_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十六条（节选）　六堡茶产区人民政府及其有关部门应当依法保障六堡茶产业发展农业用地和一二三产业融合发展用地需求。
机构身份与应办事项记录
-/
def check_8100787380ef_26 : Rule :=
  ⟨"六堡茶产区人民政府及其有关部门", "依法保障六堡茶产业发展农业用地和一二三产业融合发展用地需求", .duty⟩
theorem rule_8100787380ef_26 (e : Evidence) :
    review check_8100787380ef_26 e = finding check_8100787380ef_26.role true ↔ e.sameCase = true ∧
    e.identity check_8100787380ef_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8100787380ef_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8100787380ef_26.office check_8100787380ef_26.remit = .yes :=
  seen_iff check_8100787380ef_26 e
example : tests check_8100787380ef_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十八条（节选）　六堡茶产区人民政府文化和旅游等有关部门应当深入挖掘、整理、传播六堡茶文化，保护茶船古道和六堡茶制作技艺非物质文化遗产等茶文化资源，支持整理、研究、交流六堡茶制作技艺，传承六堡茶文化。
机构身份与应办事项记录
-/
def check_8100787380ef_28 : Rule :=
  ⟨"六堡茶产区人民政府文化和旅游等有关部门", "深入挖掘、整理、传播六堡茶文化，保护茶船古道和六堡茶制作技艺非物质文化遗产等茶文化资源，支持整理、研究、交流六堡茶制作技艺，传承六堡茶文化", .duty⟩
theorem rule_8100787380ef_28 (e : Evidence) :
    review check_8100787380ef_28 e = finding check_8100787380ef_28.role true ↔ e.sameCase = true ∧
    e.identity check_8100787380ef_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8100787380ef_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8100787380ef_28.office check_8100787380ef_28.remit = .yes :=
  seen_iff check_8100787380ef_28 e
example : tests check_8100787380ef_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四条（节选）　县级以上人民政府应当将养老服务纳入国民经济和社会发展规划，制定养老服务发展规划，建立健全养老服务协调机制，将养老服务事业发展所需经费列入本级预算，建立健全与本行政区域老年人口增长情况、经济社会发展水平相适应的经费保障机制，并将养老服务工作纳入绩效考核体系。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_4 : Rule :=
  ⟨"县级以上人民政府", "将养老服务纳入国民经济和社会发展规划，制定养老服务发展规划，建立健全养老服务协调机制，将养老服务事业发展所需经费列入本级预算，建立健全与本行政区域老年人口增长情况、经济社会发展水平相适应的经费保障机制，并将养老服务工作纳入绩效考核体系", .duty⟩
theorem rule_9d2660b36a4d_4 (e : Evidence) :
    review check_9d2660b36a4d_4 e = finding check_9d2660b36a4d_4.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_4.office check_9d2660b36a4d_4.remit = .yes :=
  seen_iff check_9d2660b36a4d_4 e
example : tests check_9d2660b36a4d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
