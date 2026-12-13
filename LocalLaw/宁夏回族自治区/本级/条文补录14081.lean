import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五条（节选）　乡（镇）人民政府应当结合当地实际开展乡村振兴促进工作。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_5 : Rule :=
  ⟨"乡（镇）人民政府", "结合当地实际开展乡村振兴促进工作", .duty⟩
theorem rule_c19e42ea53c4_5 (e : Evidence) :
    review check_c19e42ea53c4_5 e = finding check_c19e42ea53c4_5.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_5.office check_c19e42ea53c4_5.remit = .yes :=
  seen_iff check_c19e42ea53c4_5 e
example : tests check_c19e42ea53c4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六条（节选）　县级以上人民政府农业农村部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
机构身份与职责记录
-/
def check_c19e42ea53c4_6 : Rule :=
  ⟨"县级以上人民政府农业农村部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查", .responsible⟩
theorem rule_c19e42ea53c4_6 (e : Evidence) :
    review check_c19e42ea53c4_6 e = finding check_c19e42ea53c4_6.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_6.office check_c19e42ea53c4_6.remit = .yes :=
  seen_iff check_c19e42ea53c4_6 e
example : tests check_c19e42ea53c4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第八条（节选）　各级人民政府及有关部门应当采取措施激发农民在乡村振兴中的内生动力，尊重农民意愿，保障农民权益，增强农民参与意识，完善农民参与机制，充分发挥农民主体作用。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_8 : Rule :=
  ⟨"各级人民政府及有关部门", "采取措施激发农民在乡村振兴中的内生动力，尊重农民意愿，保障农民权益，增强农民参与意识，完善农民参与机制，充分发挥农民主体作用", .duty⟩
theorem rule_c19e42ea53c4_8 (e : Evidence) :
    review check_c19e42ea53c4_8 e = finding check_c19e42ea53c4_8.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_8.office check_c19e42ea53c4_8.remit = .yes :=
  seen_iff check_c19e42ea53c4_8 e
example : tests check_c19e42ea53c4_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第九条（节选）　各级人民政府及有关部门应当采取多种形式广泛宣传乡村振兴促进相关法律、法规和政策，鼓励、支持人民团体、社会组织、企业事业单位等社会各方参与乡村振兴促进活动。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_9 : Rule :=
  ⟨"各级人民政府及有关部门", "采取多种形式广泛宣传乡村振兴促进相关法律、法规和政策，鼓励、支持人民团体、社会组织、企业事业单位等社会各方参与乡村振兴促进活动", .duty⟩
theorem rule_c19e42ea53c4_9 (e : Evidence) :
    review check_c19e42ea53c4_9 e = finding check_c19e42ea53c4_9.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_9.office check_c19e42ea53c4_9.remit = .yes :=
  seen_iff check_c19e42ea53c4_9 e
example : tests check_c19e42ea53c4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_10 : Rule :=
  ⟨"各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划", .duty⟩
theorem rule_c19e42ea53c4_10 (e : Evidence) :
    review check_c19e42ea53c4_10 e = finding check_c19e42ea53c4_10.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_10.office check_c19e42ea53c4_10.remit = .yes :=
  seen_iff check_c19e42ea53c4_10 e
example : tests check_c19e42ea53c4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十二条（节选）　县级以上人民政府应当建立乡村振兴规划实施监督检查评估制度，推进乡村振兴规划的执行。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_12 : Rule :=
  ⟨"县级以上人民政府", "建立乡村振兴规划实施监督检查评估制度，推进乡村振兴规划的执行", .duty⟩
theorem rule_c19e42ea53c4_12 (e : Evidence) :
    review check_c19e42ea53c4_12 e = finding check_c19e42ea53c4_12.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_12.office check_c19e42ea53c4_12.remit = .yes :=
  seen_iff check_c19e42ea53c4_12 e
example : tests check_c19e42ea53c4_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十四条（节选）　县级人民政府应当根据乡村振兴规划、结合村庄规划制定年度乡村振兴实施方案。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_14 : Rule :=
  ⟨"县级人民政府", "根据乡村振兴规划、结合村庄规划制定年度乡村振兴实施方案", .duty⟩
theorem rule_c19e42ea53c4_14 (e : Evidence) :
    review check_c19e42ea53c4_14 e = finding check_c19e42ea53c4_14.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_14.office check_c19e42ea53c4_14.remit = .yes :=
  seen_iff check_c19e42ea53c4_14 e
example : tests check_c19e42ea53c4_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十五条（节选）　各级人民政府应当优化农业生产力布局，推进农业结构调整，加大农业科技创新投入力度，支持、促进农村一二三产业融合发展，构建现代农业产业体系、生产体系和经营体系，培育新产业、新业态、新模式和新型农业经营主体，推动乡村产业高质量发展。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_15 : Rule :=
  ⟨"各级人民政府", "优化农业生产力布局，推进农业结构调整，加大农业科技创新投入力度，支持、促进农村一二三产业融合发展，构建现代农业产业体系、生产体系和经营体系，培育新产业、新业态、新模式和新型农业经营主体，推动乡村产业高质量发展", .duty⟩
theorem rule_c19e42ea53c4_15 (e : Evidence) :
    review check_c19e42ea53c4_15 e = finding check_c19e42ea53c4_15.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_15.office check_c19e42ea53c4_15.remit = .yes :=
  seen_iff check_c19e42ea53c4_15 e
example : tests check_c19e42ea53c4_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十六条（节选）　各级人民政府应当立足资源禀赋和地方特色，拓展农业多种功能，发掘乡村多元价值，发展现代种植业、现代养殖业、农产品加工流通业，以及休闲农业、乡村旅游、研学科普、健康养老等产业，重点支持葡萄酒、枸杞、牛奶、肉牛、滩羊、冷凉蔬菜等特色优势产业发展，加快推进品种培优、品质提升、品牌打造和标准化生产，形成集研发、种养、加工、营销、文化、生态于一体的现代农业全产业链。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_16 : Rule :=
  ⟨"各级人民政府", "立足资源禀赋和地方特色，拓展农业多种功能，发掘乡村多元价值，发展现代种植业、现代养殖业、农产品加工流通业，以及休闲农业、乡村旅游、研学科普、健康养老等产业，重点支持葡萄酒、枸杞、牛奶、肉牛、滩羊、冷凉蔬菜等特色优势产业发展，加快推进品种培优、品质提升、品牌打造和标准化生产，形成集研发、种养、加工、营销、文化、生态于一体的现代农业全产业链", .duty⟩
theorem rule_c19e42ea53c4_16 (e : Evidence) :
    review check_c19e42ea53c4_16 e = finding check_c19e42ea53c4_16.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_16.office check_c19e42ea53c4_16.remit = .yes :=
  seen_iff check_c19e42ea53c4_16 e
example : tests check_c19e42ea53c4_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十八条（节选）　各级人民政府应当建立健全农民种粮收益保障机制，落实种粮补贴、最低收购价等政策，保障农民种粮收益，提高和保护农民种粮积极性。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_18 : Rule :=
  ⟨"各级人民政府", "建立健全农民种粮收益保障机制，落实种粮补贴、最低收购价等政策，保障农民种粮收益，提高和保护农民种粮积极性", .duty⟩
theorem rule_c19e42ea53c4_18 (e : Evidence) :
    review check_c19e42ea53c4_18 e = finding check_c19e42ea53c4_18.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_18.office check_c19e42ea53c4_18.remit = .yes :=
  seen_iff check_c19e42ea53c4_18 e
example : tests check_c19e42ea53c4_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十九条（节选）　各级人民政府及农业农村、市场监督管理等部门应当完善农产品生产、加工、流通和质量安全标准，加强农产品质量安全全过程监管，支持开展农产品地理标志申请和绿色食品、有机农产品等认证，加强对农产品区域公用品牌和其他农产品、企业知名品牌的培育、保护和推广。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_19 : Rule :=
  ⟨"各级人民政府及农业农村、市场监督管理等部门", "完善农产品生产、加工、流通和质量安全标准，加强农产品质量安全全过程监管，支持开展农产品地理标志申请和绿色食品、有机农产品等认证，加强对农产品区域公用品牌和其他农产品、企业知名品牌的培育、保护和推广", .duty⟩
theorem rule_c19e42ea53c4_19 (e : Evidence) :
    review check_c19e42ea53c4_19 e = finding check_c19e42ea53c4_19.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_19.office check_c19e42ea53c4_19.remit = .yes :=
  seen_iff check_c19e42ea53c4_19 e
example : tests check_c19e42ea53c4_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十一条（节选）　各级人民政府及科技、农业农村等部门应当构建农业科技创新体系，整合优势科研资源，加强农业新品种、新技术、新工艺、新装备、新产品研发，建立农业科技成果转化推广激励和利益分享机制，支持企业与高等院校、科研机构等组建农业科技创新联合体。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_21 : Rule :=
  ⟨"各级人民政府及科技、农业农村等部门", "构建农业科技创新体系，整合优势科研资源，加强农业新品种、新技术、新工艺、新装备、新产品研发，建立农业科技成果转化推广激励和利益分享机制，支持企业与高等院校、科研机构等组建农业科技创新联合体", .duty⟩
theorem rule_c19e42ea53c4_21 (e : Evidence) :
    review check_c19e42ea53c4_21 e = finding check_c19e42ea53c4_21.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_21.office check_c19e42ea53c4_21.remit = .yes :=
  seen_iff check_c19e42ea53c4_21 e
example : tests check_c19e42ea53c4_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十二条（节选）　各级人民政府及农业农村、工业和信息化等部门应当统筹推进农产品初加工、精深加工和综合利用加工，培育农业产业化龙头企业，建设现代农业产业园、农业产业强镇、优势特色产业集群。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_22 : Rule :=
  ⟨"各级人民政府及农业农村、工业和信息化等部门", "统筹推进农产品初加工、精深加工和综合利用加工，培育农业产业化龙头企业，建设现代农业产业园、农业产业强镇、优势特色产业集群", .duty⟩
theorem rule_c19e42ea53c4_22 (e : Evidence) :
    review check_c19e42ea53c4_22 e = finding check_c19e42ea53c4_22.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_22.office check_c19e42ea53c4_22.remit = .yes :=
  seen_iff check_c19e42ea53c4_22 e
example : tests check_c19e42ea53c4_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十三条（节选）　各级人民政府应当建立健全有利于农民收入稳定增长的机制，鼓励、支持农民拓宽增收渠道，促进农民增加收入。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_23 : Rule :=
  ⟨"各级人民政府", "建立健全有利于农民收入稳定增长的机制，鼓励、支持农民拓宽增收渠道，促进农民增加收入", .duty⟩
theorem rule_c19e42ea53c4_23 (e : Evidence) :
    review check_c19e42ea53c4_23 e = finding check_c19e42ea53c4_23.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_23.office check_c19e42ea53c4_23.remit = .yes :=
  seen_iff check_c19e42ea53c4_23 e
example : tests check_c19e42ea53c4_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十四条（节选）　各级人民政府及财政、农业农村等部门应当采取措施培育、壮大农村集体经济，引导农村集体经济组织健全完善民主决策、规范运行、风险防范、监督考核等机制，支持探索资源发包、房屋租赁、物业出租、中介服务、资产参股等方式发展新型农村集体经济。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_24 : Rule :=
  ⟨"各级人民政府及财政、农业农村等部门", "采取措施培育、壮大农村集体经济，引导农村集体经济组织健全完善民主决策、规范运行、风险防范、监督考核等机制，支持探索资源发包、房屋租赁、物业出租、中介服务、资产参股等方式发展新型农村集体经济", .duty⟩
theorem rule_c19e42ea53c4_24 (e : Evidence) :
    review check_c19e42ea53c4_24 e = finding check_c19e42ea53c4_24.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_24.office check_c19e42ea53c4_24.remit = .yes :=
  seen_iff check_c19e42ea53c4_24 e
example : tests check_c19e42ea53c4_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十六条（节选）　各级人民政府应当加强国有农（林）场规划建设，推进国有农（林）场现代农业发展，鼓励国有农（林）场在乡村振兴促进工作中发挥示范引领作用。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_26 : Rule :=
  ⟨"各级人民政府", "加强国有农（林）场规划建设，推进国有农（林）场现代农业发展，鼓励国有农（林）场在乡村振兴促进工作中发挥示范引领作用", .duty⟩
theorem rule_c19e42ea53c4_26 (e : Evidence) :
    review check_c19e42ea53c4_26 e = finding check_c19e42ea53c4_26.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_26.office check_c19e42ea53c4_26.remit = .yes :=
  seen_iff check_c19e42ea53c4_26 e
example : tests check_c19e42ea53c4_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十八条（节选）　各级人民政府及教育、财政、人力资源社会保障等部门应当采取公费师范教育等方式吸引高等院校毕业生到乡村任教，对到乡村学校任教达到规定年限的教师给予职称评定等优待，保障和改善乡村教师待遇。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_28 : Rule :=
  ⟨"各级人民政府及教育、财政、人力资源社会保障等部门", "采取公费师范教育等方式吸引高等院校毕业生到乡村任教，对到乡村学校任教达到规定年限的教师给予职称评定等优待，保障和改善乡村教师待遇", .duty⟩
theorem rule_c19e42ea53c4_28 (e : Evidence) :
    review check_c19e42ea53c4_28 e = finding check_c19e42ea53c4_28.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_28.office check_c19e42ea53c4_28.remit = .yes :=
  seen_iff check_c19e42ea53c4_28 e
example : tests check_c19e42ea53c4_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十三条（节选）　各级人民政府及民政、人力资源社会保障、农业农村等部门应当搭建农村社会工作和志愿服务平台，培育农村社会组织、乡村振兴志愿服务组织，为农村社会工作和志愿服务提供指导、帮助。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_33 : Rule :=
  ⟨"各级人民政府及民政、人力资源社会保障、农业农村等部门", "搭建农村社会工作和志愿服务平台，培育农村社会组织、乡村振兴志愿服务组织，为农村社会工作和志愿服务提供指导、帮助", .duty⟩
theorem rule_c19e42ea53c4_33 (e : Evidence) :
    review check_c19e42ea53c4_33 e = finding check_c19e42ea53c4_33.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_33.office check_c19e42ea53c4_33.remit = .yes :=
  seen_iff check_c19e42ea53c4_33 e
example : tests check_c19e42ea53c4_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十四条（节选）　各级人民政府应当以社会主义核心价值观为引领，弘扬中华民族优秀传统文化，加强各民族交往交流交融，构筑中华民族共有精神家园，促进宗教和顺、社会和谐、民族和睦，加强农村精神文明建设和农民思想道德建设，提升农民科学文化素养，提高乡村社会文明程度。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_34 : Rule :=
  ⟨"各级人民政府", "以社会主义核心价值观为引领，弘扬中华民族优秀传统文化，加强各民族交往交流交融，构筑中华民族共有精神家园，促进宗教和顺、社会和谐、民族和睦，加强农村精神文明建设和农民思想道德建设，提升农民科学文化素养，提高乡村社会文明程度", .duty⟩
theorem rule_c19e42ea53c4_34 (e : Evidence) :
    review check_c19e42ea53c4_34 e = finding check_c19e42ea53c4_34.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_34.office check_c19e42ea53c4_34.remit = .yes :=
  seen_iff check_c19e42ea53c4_34 e
example : tests check_c19e42ea53c4_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十五条（节选）　各级人民政府及文化和旅游、体育、科技、农业农村等部门应当建立健全乡村公共文化体育服务体系，加大适宜农民的公共文化产品和服务供给保障投入，发挥村党群服务中心、新时代文明实践中心（站、所）、基层综合性文化服务中心、农民健身中心、村史馆和农家书屋等公共文化服务功能，鼓励、支持开展形式多样的群众性文化体育、节日民俗活动。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_35 : Rule :=
  ⟨"各级人民政府及文化和旅游、体育、科技、农业农村等部门", "建立健全乡村公共文化体育服务体系，加大适宜农民的公共文化产品和服务供给保障投入，发挥村党群服务中心、新时代文明实践中心（站、所）、基层综合性文化服务中心、农民健身中心、村史馆和农家书屋等公共文化服务功能，鼓励、支持开展形式多样的群众性文化体育、节日民俗活动", .duty⟩
theorem rule_c19e42ea53c4_35 (e : Evidence) :
    review check_c19e42ea53c4_35 e = finding check_c19e42ea53c4_35.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_35.office check_c19e42ea53c4_35.remit = .yes :=
  seen_iff check_c19e42ea53c4_35 e
example : tests check_c19e42ea53c4_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十六条（节选）　各级人民政府应当推进移风易俗，指导村民委员会完善村规民约，发挥农村红白理事会、村民议事会、道德评议会等群众组织作用，支持推行乡风文明积分制、清单制等创新措施，引导村民抵制大操大办、高额彩礼、重男轻女、厚葬薄养、铺张浪费等陈规陋习，提倡孝老爱亲、邻里和睦、勤俭节约、诚实守信，促进男女平等，培育文明乡风、良好家风、淳朴民风，建设文明乡村。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_36 : Rule :=
  ⟨"各级人民政府", "推进移风易俗，指导村民委员会完善村规民约，发挥农村红白理事会、村民议事会、道德评议会等群众组织作用，支持推行乡风文明积分制、清单制等创新措施，引导村民抵制大操大办、高额彩礼、重男轻女、厚葬薄养、铺张浪费等陈规陋习，提倡孝老爱亲、邻里和睦、勤俭节约、诚实守信，促进男女平等，培育文明乡风、良好家风、淳朴民风，建设文明乡村", .duty⟩
theorem rule_c19e42ea53c4_36 (e : Evidence) :
    review check_c19e42ea53c4_36 e = finding check_c19e42ea53c4_36.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_36.office check_c19e42ea53c4_36.remit = .yes :=
  seen_iff check_c19e42ea53c4_36 e
example : tests check_c19e42ea53c4_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十七条（节选）　各级人民政府及文化和旅游、水利、住房城乡建设等部门应当采取措施挖掘、研究、保护和传承乡村优秀历史文化，加强对农业文化遗产、非物质文化遗产以及红色文化遗址、历史文化名镇名村、传统村落和乡村风貌的保护。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_37 : Rule :=
  ⟨"各级人民政府及文化和旅游、水利、住房城乡建设等部门", "采取措施挖掘、研究、保护和传承乡村优秀历史文化，加强对农业文化遗产、非物质文化遗产以及红色文化遗址、历史文化名镇名村、传统村落和乡村风貌的保护", .duty⟩
theorem rule_c19e42ea53c4_37 (e : Evidence) :
    review check_c19e42ea53c4_37 e = finding check_c19e42ea53c4_37.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_37.office check_c19e42ea53c4_37.remit = .yes :=
  seen_iff check_c19e42ea53c4_37 e
example : tests check_c19e42ea53c4_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十八条（节选）　各级人民政府及农业农村、文化和旅游、自然资源等部门应当采取措施扶持乡村小微文化企业、工作室和个体创作者等，鼓励发展乡村民宿、民俗体验、文化创意等新业态，建设文化产业特色乡镇、村落。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_38 : Rule :=
  ⟨"各级人民政府及农业农村、文化和旅游、自然资源等部门", "采取措施扶持乡村小微文化企业、工作室和个体创作者等，鼓励发展乡村民宿、民俗体验、文化创意等新业态，建设文化产业特色乡镇、村落", .duty⟩
theorem rule_c19e42ea53c4_38 (e : Evidence) :
    review check_c19e42ea53c4_38 e = finding check_c19e42ea53c4_38.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_38.office check_c19e42ea53c4_38.remit = .yes :=
  seen_iff check_c19e42ea53c4_38 e
example : tests check_c19e42ea53c4_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十九条（节选）　各级人民政府及有关部门应当践行绿水青山就是金山银山的理念，统筹山水林田湖草沙一体化保护和系统治理，推进生态优先、节约集约、绿色低碳发展，加强乡村生态保护和环境治理，绿化美化乡村环境，建设美丽乡村。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_39 : Rule :=
  ⟨"各级人民政府及有关部门", "践行绿水青山就是金山银山的理念，统筹山水林田湖草沙一体化保护和系统治理，推进生态优先、节约集约、绿色低碳发展，加强乡村生态保护和环境治理，绿化美化乡村环境，建设美丽乡村", .duty⟩
theorem rule_c19e42ea53c4_39 (e : Evidence) :
    review check_c19e42ea53c4_39 e = finding check_c19e42ea53c4_39.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_39.office check_c19e42ea53c4_39.remit = .yes :=
  seen_iff check_c19e42ea53c4_39 e
example : tests check_c19e42ea53c4_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十二条（节选）　各级人民政府及农业农村、生态环境、住房城乡建设等部门应当加强农村人居环境整治，因地制宜推进农村厕所改造、生活污水和生活垃圾治理，建立健全农村人居环境长效管护机制，保障农村公共设施管护和运行经费的投入，推动村容村貌整体提升。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_42 : Rule :=
  ⟨"各级人民政府及农业农村、生态环境、住房城乡建设等部门", "加强农村人居环境整治，因地制宜推进农村厕所改造、生活污水和生活垃圾治理，建立健全农村人居环境长效管护机制，保障农村公共设施管护和运行经费的投入，推动村容村貌整体提升", .duty⟩
theorem rule_c19e42ea53c4_42 (e : Evidence) :
    review check_c19e42ea53c4_42 e = finding check_c19e42ea53c4_42.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_42.office check_c19e42ea53c4_42.remit = .yes :=
  seen_iff check_c19e42ea53c4_42 e
example : tests check_c19e42ea53c4_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十七条（节选）　乡（镇）人民政府应当指导村民委员会完善村民代表会议制度，规范议案提出、民主议定、公布告知、组织实施和监督落实工作程序，制定村民代表会议议事清单，依法保障村民知情权、参与权、表达权和监督权。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_47 : Rule :=
  ⟨"乡（镇）人民政府", "指导村民委员会完善村民代表会议制度，规范议案提出、民主议定、公布告知、组织实施和监督落实工作程序，制定村民代表会议议事清单，依法保障村民知情权、参与权、表达权和监督权", .duty⟩
theorem rule_c19e42ea53c4_47 (e : Evidence) :
    review check_c19e42ea53c4_47 e = finding check_c19e42ea53c4_47.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_47.office check_c19e42ea53c4_47.remit = .yes :=
  seen_iff check_c19e42ea53c4_47 e
example : tests check_c19e42ea53c4_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十八条（节选）　各级人民政府及有关部门应当完善创新农村集体经济组织运行机制，建立农村集体经济组织管理人员报酬与集体经济效益挂钩的激励制度，引导、支持农村集体经济组织依法管理集体资产、开发集体资源、服务集体成员。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_48 : Rule :=
  ⟨"各级人民政府及有关部门", "完善创新农村集体经济组织运行机制，建立农村集体经济组织管理人员报酬与集体经济效益挂钩的激励制度，引导、支持农村集体经济组织依法管理集体资产、开发集体资源、服务集体成员", .duty⟩
theorem rule_c19e42ea53c4_48 (e : Evidence) :
    review check_c19e42ea53c4_48 e = finding check_c19e42ea53c4_48.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_48.office check_c19e42ea53c4_48.remit = .yes :=
  seen_iff check_c19e42ea53c4_48 e
example : tests check_c19e42ea53c4_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十九条（节选）　各级人民政府及司法行政等部门应当推进法治乡村建设，完善农村公共法律服务体系，健全乡村矛盾纠纷多元预防调处化解机制，落实农村法律顾问等制度，培育乡村法律明白人、农村学法用法示范户等，组织开展法治宣传教育，增强农民群众的法治观念和法治素养，提高乡村治理和法治建设水平。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_49 : Rule :=
  ⟨"各级人民政府及司法行政等部门", "推进法治乡村建设，完善农村公共法律服务体系，健全乡村矛盾纠纷多元预防调处化解机制，落实农村法律顾问等制度，培育乡村法律明白人、农村学法用法示范户等，组织开展法治宣传教育，增强农民群众的法治观念和法治素养，提高乡村治理和法治建设水平", .duty⟩
theorem rule_c19e42ea53c4_49 (e : Evidence) :
    review check_c19e42ea53c4_49 e = finding check_c19e42ea53c4_49.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_49.office check_c19e42ea53c4_49.remit = .yes :=
  seen_iff check_c19e42ea53c4_49 e
example : tests check_c19e42ea53c4_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十一条（节选）　各级人民政府应当协同推进乡村振兴战略和新型城镇化战略实施，科学有序统筹安排生态、农业、城镇等功能空间，推动城乡要素自由流动、平等交换和公共资源合理配置，逐步健全全民覆盖、普惠共享、城乡一体的基本公共服务体系，实现城乡融合发展。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_51 : Rule :=
  ⟨"各级人民政府", "协同推进乡村振兴战略和新型城镇化战略实施，科学有序统筹安排生态、农业、城镇等功能空间，推动城乡要素自由流动、平等交换和公共资源合理配置，逐步健全全民覆盖、普惠共享、城乡一体的基本公共服务体系，实现城乡融合发展", .duty⟩
theorem rule_c19e42ea53c4_51 (e : Evidence) :
    review check_c19e42ea53c4_51 e = finding check_c19e42ea53c4_51.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_51.office check_c19e42ea53c4_51.remit = .yes :=
  seen_iff check_c19e42ea53c4_51 e
example : tests check_c19e42ea53c4_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十三条（节选）　各级人民政府及有关部门应当推动数字经济、数字政府、数字社会向乡村延伸，推进农村光纤网络、移动网络、数字电视网、农业物联网等新型数字基础设施建设，加快农村交通、供水供电等传统基础设施的数字化改造，拓展乡村产业、乡村治理与服务数字化应用场景，提升乡村数字化治理水平。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_53 : Rule :=
  ⟨"各级人民政府及有关部门", "推动数字经济、数字政府、数字社会向乡村延伸，推进农村光纤网络、移动网络、数字电视网、农业物联网等新型数字基础设施建设，加快农村交通、供水供电等传统基础设施的数字化改造，拓展乡村产业、乡村治理与服务数字化应用场景，提升乡村数字化治理水平", .duty⟩
theorem rule_c19e42ea53c4_53 (e : Evidence) :
    review check_c19e42ea53c4_53 e = finding check_c19e42ea53c4_53.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_53.office check_c19e42ea53c4_53.remit = .yes :=
  seen_iff check_c19e42ea53c4_53 e
example : tests check_c19e42ea53c4_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十四条（节选）　各级人民政府及有关部门应当支持农村寄递物流体系建设，加快农村末端配送运力资源共享，鼓励企业设立村级寄递物流点。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_54 : Rule :=
  ⟨"各级人民政府及有关部门", "支持农村寄递物流体系建设，加快农村末端配送运力资源共享，鼓励企业设立村级寄递物流点", .duty⟩
theorem rule_c19e42ea53c4_54 (e : Evidence) :
    review check_c19e42ea53c4_54 e = finding check_c19e42ea53c4_54.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_54.office check_c19e42ea53c4_54.remit = .yes :=
  seen_iff check_c19e42ea53c4_54 e
example : tests check_c19e42ea53c4_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十七条（节选）　各级人民政府及教育部门应当健全控辍保学工作机制，确保义务教育阶段学生不因家庭经济困难失学辍学，落实覆盖全学段的帮扶资助政策。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_57 : Rule :=
  ⟨"各级人民政府及教育部门", "健全控辍保学工作机制，确保义务教育阶段学生不因家庭经济困难失学辍学，落实覆盖全学段的帮扶资助政策", .duty⟩
theorem rule_c19e42ea53c4_57 (e : Evidence) :
    review check_c19e42ea53c4_57 e = finding check_c19e42ea53c4_57.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_57.office check_c19e42ea53c4_57.remit = .yes :=
  seen_iff check_c19e42ea53c4_57 e
example : tests check_c19e42ea53c4_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十八条（节选）　各级人民政府及发展改革、农业农村等部门应当建立健全易地搬迁后续扶持机制，完善易地搬迁集中安置区配套设施和公共服务，加大易地搬迁安置区产业培育和扶持力度，通过产业带动、就业创业帮扶、以工代赈、公益岗位安置等方式帮助易地搬迁群众就业，促进易地搬迁群众融入社会。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_58 : Rule :=
  ⟨"各级人民政府及发展改革、农业农村等部门", "建立健全易地搬迁后续扶持机制，完善易地搬迁集中安置区配套设施和公共服务，加大易地搬迁安置区产业培育和扶持力度，通过产业带动、就业创业帮扶、以工代赈、公益岗位安置等方式帮助易地搬迁群众就业，促进易地搬迁群众融入社会", .duty⟩
theorem rule_c19e42ea53c4_58 (e : Evidence) :
    review check_c19e42ea53c4_58 e = finding check_c19e42ea53c4_58.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_58.office check_c19e42ea53c4_58.remit = .yes :=
  seen_iff check_c19e42ea53c4_58 e
example : tests check_c19e42ea53c4_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十九条（节选）　各级人民政府及人力资源社会保障等部门应当完善和落实就业扶持政策，健全劳务输出工作机制，支持打造具有地域特色、行业特征和技能特点的劳务品牌，培育劳务中介组织和劳务经纪人，搭建劳动就业服务平台，优先支持易返贫致贫人口、农村低收入人口等就业。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_59 : Rule :=
  ⟨"各级人民政府及人力资源社会保障等部门", "完善和落实就业扶持政策，健全劳务输出工作机制，支持打造具有地域特色、行业特征和技能特点的劳务品牌，培育劳务中介组织和劳务经纪人，搭建劳动就业服务平台，优先支持易返贫致贫人口、农村低收入人口等就业", .duty⟩
theorem rule_c19e42ea53c4_59 (e : Evidence) :
    review check_c19e42ea53c4_59 e = finding check_c19e42ea53c4_59.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_59.office check_c19e42ea53c4_59.remit = .yes :=
  seen_iff check_c19e42ea53c4_59 e
example : tests check_c19e42ea53c4_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十条（节选）　各级人民政府及有关部门应当完善定点帮扶制度，选派驻村第一书记和工作队，优化驻村人员工作保障机制和激励措施。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_60 : Rule :=
  ⟨"各级人民政府及有关部门", "完善定点帮扶制度，选派驻村第一书记和工作队，优化驻村人员工作保障机制和激励措施", .duty⟩
theorem rule_c19e42ea53c4_60 (e : Evidence) :
    review check_c19e42ea53c4_60 e = finding check_c19e42ea53c4_60.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_60.office check_c19e42ea53c4_60.remit = .yes :=
  seen_iff check_c19e42ea53c4_60 e
example : tests check_c19e42ea53c4_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十一条（节选）　县级以上人民政府应当优先保障用于乡村振兴的财政投入，按照规定提高土地出让收入用于农业农村比例，确保投入力度不断增强、总量持续增加、与乡村振兴目标任务相适应。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_61 : Rule :=
  ⟨"县级以上人民政府", "优先保障用于乡村振兴的财政投入，按照规定提高土地出让收入用于农业农村比例，确保投入力度不断增强、总量持续增加、与乡村振兴目标任务相适应", .duty⟩
theorem rule_c19e42ea53c4_61 (e : Evidence) :
    review check_c19e42ea53c4_61 e = finding check_c19e42ea53c4_61.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_61.office check_c19e42ea53c4_61.remit = .yes :=
  seen_iff check_c19e42ea53c4_61 e
example : tests check_c19e42ea53c4_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十二条（节选）　县级以上人民政府及其有关部门应当优化乡村营商环境，在政府资金安排、土地供应、税费减免、项目申报等方面依法平等对待各类市场主体，鼓励创新投融资方式，引导社会资本投向乡村。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_62 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "优化乡村营商环境，在政府资金安排、土地供应、税费减免、项目申报等方面依法平等对待各类市场主体，鼓励创新投融资方式，引导社会资本投向乡村", .duty⟩
theorem rule_c19e42ea53c4_62 (e : Evidence) :
    review check_c19e42ea53c4_62 e = finding check_c19e42ea53c4_62.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_62.office check_c19e42ea53c4_62.remit = .yes :=
  seen_iff check_c19e42ea53c4_62 e
example : tests check_c19e42ea53c4_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十五条（节选）　县级以上人民政府及其自然资源、农业农村等部门应当推进节约集约用地，提高土地使用效率，依法采取措施盘活农村存量建设用地，激活农村土地资源，完善农村新增建设用地保障机制，满足乡村产业发展、公共服务设施建设和农民住宅用地合理需求。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_65 : Rule :=
  ⟨"县级以上人民政府及其自然资源、农业农村等部门", "推进节约集约用地，提高土地使用效率，依法采取措施盘活农村存量建设用地，激活农村土地资源，完善农村新增建设用地保障机制，满足乡村产业发展、公共服务设施建设和农民住宅用地合理需求", .duty⟩
theorem rule_c19e42ea53c4_65 (e : Evidence) :
    review check_c19e42ea53c4_65 e = finding check_c19e42ea53c4_65.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_65.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_65.office check_c19e42ea53c4_65.remit = .yes :=
  seen_iff check_c19e42ea53c4_65 e
example : tests check_c19e42ea53c4_65 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十七条（节选）　上级人民政府应当对下级人民政府乡村振兴促进工作情况开展监督检查，并对乡村振兴目标完成情况等进行考核。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_67 : Rule :=
  ⟨"上级人民政府", "对下级人民政府乡村振兴促进工作情况开展监督检查，并对乡村振兴目标完成情况等进行考核", .duty⟩
theorem rule_c19e42ea53c4_67 (e : Evidence) :
    review check_c19e42ea53c4_67 e = finding check_c19e42ea53c4_67.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_67.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_67.office check_c19e42ea53c4_67.remit = .yes :=
  seen_iff check_c19e42ea53c4_67 e
example : tests check_c19e42ea53c4_67 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十八条（节选）　县级以上人民政府应当每年向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_68 : Rule :=
  ⟨"县级以上人民政府", "每年向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况", .duty⟩
theorem rule_c19e42ea53c4_68 (e : Evidence) :
    review check_c19e42ea53c4_68 e = finding check_c19e42ea53c4_68.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_68.office check_c19e42ea53c4_68.remit = .yes :=
  seen_iff check_c19e42ea53c4_68 e
example : tests check_c19e42ea53c4_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十九条（节选）　各级人民政府及发展改革、财政、农业农村、审计等部门应当按照各自职责，对农业农村投入优先保障机制落实情况、乡村振兴资金管理、使用和绩效等实施监督，对发现的问题依法处理。
机构身份与应办事项记录
-/
def check_c19e42ea53c4_69 : Rule :=
  ⟨"各级人民政府及发展改革、财政、农业农村、审计等部门", "按照各自职责，对农业农村投入优先保障机制落实情况、乡村振兴资金管理、使用和绩效等实施监督，对发现的问题依法处理", .duty⟩
theorem rule_c19e42ea53c4_69 (e : Evidence) :
    review check_c19e42ea53c4_69 e = finding check_c19e42ea53c4_69.role true ↔ e.sameCase = true ∧
    e.identity check_c19e42ea53c4_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19e42ea53c4_69.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19e42ea53c4_69.office check_c19e42ea53c4_69.remit = .yes :=
  seen_iff check_c19e42ea53c4_69 e
example : tests check_c19e42ea53c4_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第九条（节选）　交通运输主管部门及其综合行政执法机构应当通过广播、电视、报刊和网络媒体等多种形式，加强交通运输领域法治宣传，营造遵守和维护交通运输秩序的法治环境。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_9 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "通过广播、电视、报刊和网络媒体等多种形式，加强交通运输领域法治宣传，营造遵守和维护交通运输秩序的法治环境", .duty⟩
theorem rule_8c9d85b768dd_9 (e : Evidence) :
    review check_8c9d85b768dd_9 e = finding check_8c9d85b768dd_9.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_9.office check_8c9d85b768dd_9.remit = .yes :=
  seen_iff check_8c9d85b768dd_9 e
example : tests check_8c9d85b768dd_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十二条（节选）　交通运输综合行政执法机构应当建立健全日常执法检查制度，在交通运输市场监管领域随机抽取检查对象、随机选派检查人员开展行政检查，抽查情况及查处结果及时向社会公开。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_12 : Rule :=
  ⟨"交通运输综合行政执法机构", "建立健全日常执法检查制度，在交通运输市场监管领域随机抽取检查对象、随机选派检查人员开展行政检查，抽查情况及查处结果及时向社会公开", .duty⟩
theorem rule_8c9d85b768dd_12 (e : Evidence) :
    review check_8c9d85b768dd_12 e = finding check_8c9d85b768dd_12.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_12.office check_8c9d85b768dd_12.remit = .yes :=
  seen_iff check_8c9d85b768dd_12 e
example : tests check_8c9d85b768dd_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十九条（节选）　交通运输综合行政执法人员应当通过文字或者音像等形式，对行政执法的启动、调查取证、审核、决定、送达、执行等进行全过程记录，并归档保存。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_19 : Rule :=
  ⟨"交通运输综合行政执法人员", "通过文字或者音像等形式，对行政执法的启动、调查取证、审核、决定、送达、执行等进行全过程记录，并归档保存", .duty⟩
theorem rule_8c9d85b768dd_19 (e : Evidence) :
    review check_8c9d85b768dd_19 e = finding check_8c9d85b768dd_19.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_19.office check_8c9d85b768dd_19.remit = .yes :=
  seen_iff check_8c9d85b768dd_19 e
example : tests check_8c9d85b768dd_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十条（节选）　交通运输主管部门应当按照国家和自治区有关规定配置法制审核人员。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_20 : Rule :=
  ⟨"交通运输主管部门", "按照国家和自治区有关规定配置法制审核人员", .duty⟩
theorem rule_8c9d85b768dd_20 (e : Evidence) :
    review check_8c9d85b768dd_20 e = finding check_8c9d85b768dd_20.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_20.office check_8c9d85b768dd_20.remit = .yes :=
  seen_iff check_8c9d85b768dd_20 e
example : tests check_8c9d85b768dd_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十一条（节选）　交通运输综合行政执法机构应当在期限届满前对当事人是否行使陈述权、申辩权进行核实。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_21 : Rule :=
  ⟨"交通运输综合行政执法机构", "在期限届满前对当事人是否行使陈述权、申辩权进行核实", .duty⟩
theorem rule_8c9d85b768dd_21 (e : Evidence) :
    review check_8c9d85b768dd_21 e = finding check_8c9d85b768dd_21.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_21.office check_8c9d85b768dd_21.remit = .yes :=
  seen_iff check_8c9d85b768dd_21 e
example : tests check_8c9d85b768dd_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十四条（节选）　交通运输主管部门及其综合行政执法机构应当建立交通运输综合行政执法协作机制，加强跨区域、跨层级联合执法，开展违法案件线索移送、信息共享、证据互通、结果互认等执法协作。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_24 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "建立交通运输综合行政执法协作机制，加强跨区域、跨层级联合执法，开展违法案件线索移送、信息共享、证据互通、结果互认等执法协作", .duty⟩
theorem rule_8c9d85b768dd_24 (e : Evidence) :
    review check_8c9d85b768dd_24 e = finding check_8c9d85b768dd_24.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_24.office check_8c9d85b768dd_24.remit = .yes :=
  seen_iff check_8c9d85b768dd_24 e
example : tests check_8c9d85b768dd_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十九条（节选）　交通运输主管部门及其综合行政执法机构应当加强执法信息化建设，在联动指挥、证据收集、监督检查、数据分析等方面强化信息技术和人工智能应用，提高交通运输综合行政执法信息化、智能化水平。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_29 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "加强执法信息化建设，在联动指挥、证据收集、监督检查、数据分析等方面强化信息技术和人工智能应用，提高交通运输综合行政执法信息化、智能化水平", .duty⟩
theorem rule_8c9d85b768dd_29 (e : Evidence) :
    review check_8c9d85b768dd_29 e = finding check_8c9d85b768dd_29.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_29.office check_8c9d85b768dd_29.remit = .yes :=
  seen_iff check_8c9d85b768dd_29 e
example : tests check_8c9d85b768dd_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十条（节选）　交通运输主管部门及其综合行政执法机构应当加强行政执法人员职业道德、法律知识和办案技能培训教育，提升行政执法人员业务能力和执法素养。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_30 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "加强行政执法人员职业道德、法律知识和办案技能培训教育，提升行政执法人员业务能力和执法素养", .duty⟩
theorem rule_8c9d85b768dd_30 (e : Evidence) :
    review check_8c9d85b768dd_30 e = finding check_8c9d85b768dd_30.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_30.office check_8c9d85b768dd_30.remit = .yes :=
  seen_iff check_8c9d85b768dd_30 e
example : tests check_8c9d85b768dd_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十一条（节选）　交通运输主管部门及其综合行政执法机构可以根据工作需要，按照规定程序和权限合理配置行政执法辅助人员，建立健全行政执法辅助人员奖惩、考核、使用等管理制度。
机构身份与可选事项记录
-/
def check_8c9d85b768dd_31 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "根据工作需要，按照规定程序和权限合理配置行政执法辅助人员，建立健全行政执法辅助人员奖惩、考核、使用等管理制度", .permission⟩
theorem rule_8c9d85b768dd_31 (e : Evidence) :
    review check_8c9d85b768dd_31 e = finding check_8c9d85b768dd_31.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_31.office check_8c9d85b768dd_31.remit = .yes :=
  seen_iff check_8c9d85b768dd_31 e
example : tests check_8c9d85b768dd_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十二条（节选）　交通运输主管部门及其综合行政执法机构应当建立健全行政执法人员激励保护机制，完善尽职免责和容错纠错制度，加强行政执法人员职业保障。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_32 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "建立健全行政执法人员激励保护机制，完善尽职免责和容错纠错制度，加强行政执法人员职业保障", .duty⟩
theorem rule_8c9d85b768dd_32 (e : Evidence) :
    review check_8c9d85b768dd_32 e = finding check_8c9d85b768dd_32.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_32.office check_8c9d85b768dd_32.remit = .yes :=
  seen_iff check_8c9d85b768dd_32 e
example : tests check_8c9d85b768dd_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十四条（节选）　上级交通运输主管部门应当采取专项督查、挂牌督办、案卷评查等方式，加强对下级交通运输主管部门及其综合行政执法机构的监督指导，及时纠正违法或者不当的执法活动。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_34 : Rule :=
  ⟨"上级交通运输主管部门", "采取专项督查、挂牌督办、案卷评查等方式，加强对下级交通运输主管部门及其综合行政执法机构的监督指导，及时纠正违法或者不当的执法活动", .duty⟩
theorem rule_8c9d85b768dd_34 (e : Evidence) :
    review check_8c9d85b768dd_34 e = finding check_8c9d85b768dd_34.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_34.office check_8c9d85b768dd_34.remit = .yes :=
  seen_iff check_8c9d85b768dd_34 e
example : tests check_8c9d85b768dd_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十五条（节选）　司法行政部门应当加强对本级交通运输综合行政执法工作的指导监督，督促交通运输主管部门及其综合行政执法机构依法履行职责。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_35 : Rule :=
  ⟨"司法行政部门", "加强对本级交通运输综合行政执法工作的指导监督，督促交通运输主管部门及其综合行政执法机构依法履行职责", .duty⟩
theorem rule_8c9d85b768dd_35 (e : Evidence) :
    review check_8c9d85b768dd_35 e = finding check_8c9d85b768dd_35.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_35.office check_8c9d85b768dd_35.remit = .yes :=
  seen_iff check_8c9d85b768dd_35 e
example : tests check_8c9d85b768dd_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十六条（节选）　交通运输主管部门及其综合行政执法机构应当按照有关规定，向社会公开执法主体、职责、权限、依据、程序、结果和监督方式、救济途径等信息，自觉接受社会监督。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_36 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", "按照有关规定，向社会公开执法主体、职责、权限、依据、程序、结果和监督方式、救济途径等信息，自觉接受社会监督", .duty⟩
theorem rule_8c9d85b768dd_36 (e : Evidence) :
    review check_8c9d85b768dd_36 e = finding check_8c9d85b768dd_36.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_36.office check_8c9d85b768dd_36.remit = .yes :=
  seen_iff check_8c9d85b768dd_36 e
example : tests check_8c9d85b768dd_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十七条（节选）　交通运输主管部门应当健全投诉举报制度，向社会公布统一的受理渠道，对收到的投诉举报线索依法及时处理，并按照规定反馈办理结果。
机构身份与应办事项记录
-/
def check_8c9d85b768dd_37 : Rule :=
  ⟨"交通运输主管部门", "健全投诉举报制度，向社会公布统一的受理渠道，对收到的投诉举报线索依法及时处理，并按照规定反馈办理结果", .duty⟩
theorem rule_8c9d85b768dd_37 (e : Evidence) :
    review check_8c9d85b768dd_37 e = finding check_8c9d85b768dd_37.role true ↔ e.sameCase = true ∧
    e.identity check_8c9d85b768dd_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c9d85b768dd_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c9d85b768dd_37.office check_8c9d85b768dd_37.remit = .yes :=
  seen_iff check_8c9d85b768dd_37 e
example : tests check_8c9d85b768dd_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三条（节选）　各级人民政府应当把提高产品质量纳入本行政区域国民经济和社会发展规划，加强对产品质量工作的统筹规划和组织实施，引导、督促生产者、销售者加强产品质量管理，提高产品质量，组织各有关部门依法采取措施，制止产品生产、销售中的违法行为。
机构身份与应办事项记录
-/
def check_1b117e7da3da_3 : Rule :=
  ⟨"各级人民政府", "把提高产品质量纳入本行政区域国民经济和社会发展规划，加强对产品质量工作的统筹规划和组织实施，引导、督促生产者、销售者加强产品质量管理，提高产品质量，组织各有关部门依法采取措施，制止产品生产、销售中的违法行为", .duty⟩
theorem rule_1b117e7da3da_3 (e : Evidence) :
    review check_1b117e7da3da_3 e = finding check_1b117e7da3da_3.role true ↔ e.sameCase = true ∧
    e.identity check_1b117e7da3da_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b117e7da3da_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b117e7da3da_3.office check_1b117e7da3da_3.remit = .yes :=
  seen_iff check_1b117e7da3da_3 e
example : tests check_1b117e7da3da_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第八条（节选）　县级以上人民政府应当根据全国人口发展规划及上一级人民政府人口发展规划，结合本地区实际情况，编制本行政区域的人口发展规划，将其纳入国民经济和社会发展规划并组织实施。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_8 : Rule :=
  ⟨"县级以上人民政府", "根据全国人口发展规划及上一级人民政府人口发展规划，结合本地区实际情况，编制本行政区域的人口发展规划，将其纳入国民经济和社会发展规划并组织实施", .duty⟩
theorem rule_d5e54530b5b8_8 (e : Evidence) :
    review check_d5e54530b5b8_8 e = finding check_d5e54530b5b8_8.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_8.office check_d5e54530b5b8_8.remit = .yes :=
  seen_iff check_d5e54530b5b8_8 e
example : tests check_d5e54530b5b8_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第九条（节选）　县级以上人民政府应当将人口与计划生育工作经费列入本级财政预算，并随着财政收入的增长逐年增加。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_9 : Rule :=
  ⟨"县级以上人民政府", "将人口与计划生育工作经费列入本级财政预算，并随着财政收入的增长逐年增加", .duty⟩
theorem rule_d5e54530b5b8_9 (e : Evidence) :
    review check_d5e54530b5b8_9 e = finding check_d5e54530b5b8_9.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_9.office check_d5e54530b5b8_9.remit = .yes :=
  seen_iff check_d5e54530b5b8_9 e
example : tests check_d5e54530b5b8_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十二条（节选）　县级以上人民政府及其相关部门应当加强人口与计划生育管理服务体系建设，稳定基层工作机构和队伍，落实基层工作人员工资和社会保障待遇。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_12 : Rule :=
  ⟨"县级以上人民政府及其相关部门", "加强人口与计划生育管理服务体系建设，稳定基层工作机构和队伍，落实基层工作人员工资和社会保障待遇", .duty⟩
theorem rule_d5e54530b5b8_12 (e : Evidence) :
    review check_d5e54530b5b8_12 e = finding check_d5e54530b5b8_12.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_12.office check_d5e54530b5b8_12.remit = .yes :=
  seen_iff check_d5e54530b5b8_12 e
example : tests check_d5e54530b5b8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十五条（节选）　县级以上人民政府应当根据实际情况规划建设公办托育机构，并通过减免租金、税费优惠、资金补助等方式支持社会力量兴办普惠性托育机构，提高婴幼儿家庭获得服务的可及性和公平性。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_15 : Rule :=
  ⟨"县级以上人民政府", "根据实际情况规划建设公办托育机构，并通过减免租金、税费优惠、资金补助等方式支持社会力量兴办普惠性托育机构，提高婴幼儿家庭获得服务的可及性和公平性", .duty⟩
theorem rule_d5e54530b5b8_15 (e : Evidence) :
    review check_d5e54530b5b8_15 e = finding check_d5e54530b5b8_15.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_15.office check_d5e54530b5b8_15.remit = .yes :=
  seen_iff check_d5e54530b5b8_15 e
example : tests check_d5e54530b5b8_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十八条（节选）　县级以上人民政府自然资源主管部门应当将托育机构和婴幼儿照护服务设施建设用地纳入国土空间规划和年度用地计划并优先予以保障。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_18 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "将托育机构和婴幼儿照护服务设施建设用地纳入国土空间规划和年度用地计划并优先予以保障", .duty⟩
theorem rule_d5e54530b5b8_18 (e : Evidence) :
    review check_d5e54530b5b8_18 e = finding check_d5e54530b5b8_18.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_18.office check_d5e54530b5b8_18.remit = .yes :=
  seen_iff check_d5e54530b5b8_18 e
example : tests check_d5e54530b5b8_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十九条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭科学育儿能力。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_19 : Rule :=
  ⟨"县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭科学育儿能力", .duty⟩
theorem rule_d5e54530b5b8_19 (e : Evidence) :
    review check_d5e54530b5b8_19 e = finding check_d5e54530b5b8_19.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_19.office check_d5e54530b5b8_19.remit = .yes :=
  seen_iff check_d5e54530b5b8_19 e
example : tests check_d5e54530b5b8_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十一条（节选）　村（居）民委员会应当确定专人协助乡（镇）人民政府、街道办事处依法做好人口与计划生育工作。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_21 : Rule :=
  ⟨"村（居）民委员会", "确定专人协助乡（镇）人民政府、街道办事处依法做好人口与计划生育工作", .duty⟩
theorem rule_d5e54530b5b8_21 (e : Evidence) :
    review check_d5e54530b5b8_21 e = finding check_d5e54530b5b8_21.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_21.office check_d5e54530b5b8_21.remit = .yes :=
  seen_iff check_d5e54530b5b8_21 e
example : tests check_d5e54530b5b8_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十二条（节选）　现居住地人民政府应当将流动人口纳入现居住地人口总数，实行同服务、同管理，实现流动人口计划生育公共服务均等化。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_22 : Rule :=
  ⟨"现居住地人民政府", "将流动人口纳入现居住地人口总数，实行同服务、同管理，实现流动人口计划生育公共服务均等化", .duty⟩
theorem rule_d5e54530b5b8_22 (e : Evidence) :
    review check_d5e54530b5b8_22 e = finding check_d5e54530b5b8_22.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_22.office check_d5e54530b5b8_22.remit = .yes :=
  seen_iff check_d5e54530b5b8_22 e
example : tests check_d5e54530b5b8_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十九条（节选）　用人单位不得因妇女怀孕、生育、哺乳不予录用、予以辞退、解除劳动合同或者降低工资。
机构身份与禁止事项记录
-/
def check_d5e54530b5b8_39 : Rule :=
  ⟨"用人单位", "因妇女怀孕、生育、哺乳不予录用、予以辞退、解除劳动合同或者降低工资", .prohibition⟩
theorem rule_d5e54530b5b8_39 (e : Evidence) :
    review check_d5e54530b5b8_39 e = finding check_d5e54530b5b8_39.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_39.office check_d5e54530b5b8_39.remit = .yes :=
  seen_iff check_d5e54530b5b8_39 e
example : tests check_d5e54530b5b8_39 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十一条（节选）　（六）农业农村、自然资源、水利、科技、人力资源社会保障等部门应当对计划生育家庭优先进行实用技术培训。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_41 : Rule :=
  ⟨"（六）农业农村、自然资源、水利、科技、人力资源社会保障等部门", "对计划生育家庭优先进行实用技术培训", .duty⟩
theorem rule_d5e54530b5b8_41 (e : Evidence) :
    review check_d5e54530b5b8_41 e = finding check_d5e54530b5b8_41.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_41.office check_d5e54530b5b8_41.remit = .yes :=
  seen_iff check_d5e54530b5b8_41 e
example : tests check_d5e54530b5b8_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十七条（节选）　县级以上人民政府应当加强对下级人民政府人口与计划生育工作的监督检查，将人口与计划生育工作情况作为考核所属工作部门、单位和下级人民政府主要负责人和直接责任人员工作的重要内容，严格实行目标管理责任制，并将落实目标管理责任制的情况，作为政务公开的重要内容，及时公布，接受社会监督。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_47 : Rule :=
  ⟨"县级以上人民政府", "加强对下级人民政府人口与计划生育工作的监督检查，将人口与计划生育工作情况作为考核所属工作部门、单位和下级人民政府主要负责人和直接责任人员工作的重要内容，严格实行目标管理责任制，并将落实目标管理责任制的情况，作为政务公开的重要内容，及时公布，接受社会监督", .duty⟩
theorem rule_d5e54530b5b8_47 (e : Evidence) :
    review check_d5e54530b5b8_47 e = finding check_d5e54530b5b8_47.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_47.office check_d5e54530b5b8_47.remit = .yes :=
  seen_iff check_d5e54530b5b8_47 e
example : tests check_d5e54530b5b8_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十条（节选）　财政、审计部门应当加强对人口与计划生育财政投入资金的监管，完善工作流程和运行机制，确保资金的规范管理和安全使用。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_50 : Rule :=
  ⟨"财政、审计部门", "加强对人口与计划生育财政投入资金的监管，完善工作流程和运行机制，确保资金的规范管理和安全使用", .duty⟩
theorem rule_d5e54530b5b8_50 (e : Evidence) :
    review check_d5e54530b5b8_50 e = finding check_d5e54530b5b8_50.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_50.office check_d5e54530b5b8_50.remit = .yes :=
  seen_iff check_d5e54530b5b8_50 e
example : tests check_d5e54530b5b8_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十二条（节选）　接到举报的部门和有关组织应当立即调查，依法处理，并将处理结果反馈举报人。
机构身份与应办事项记录
-/
def check_d5e54530b5b8_52 : Rule :=
  ⟨"接到举报的部门和有关组织", "立即调查，依法处理，并将处理结果反馈举报人", .duty⟩
theorem rule_d5e54530b5b8_52 (e : Evidence) :
    review check_d5e54530b5b8_52 e = finding check_d5e54530b5b8_52.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_52.office check_d5e54530b5b8_52.remit = .yes :=
  seen_iff check_d5e54530b5b8_52 e
example : tests check_d5e54530b5b8_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第四条（节选）　县级以上人民政府应当把人才市场发展纳入国民经济和社会发展总体规划，所需经费纳入财政预算。
机构身份与应办事项记录
-/
def check_16809ba9a83b_4 : Rule :=
  ⟨"县级以上人民政府", "把人才市场发展纳入国民经济和社会发展总体规划，所需经费纳入财政预算", .duty⟩
theorem rule_16809ba9a83b_4 (e : Evidence) :
    review check_16809ba9a83b_4 e = finding check_16809ba9a83b_4.role true ↔ e.sameCase = true ∧
    e.identity check_16809ba9a83b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16809ba9a83b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16809ba9a83b_4.office check_16809ba9a83b_4.remit = .yes :=
  seen_iff check_16809ba9a83b_4 e
example : tests check_16809ba9a83b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障行政部门主管本行政区域内人才市场工作。
机构身份与职责记录
-/
def check_16809ba9a83b_5 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "本行政区域内人才市场工作", .responsible⟩
theorem rule_16809ba9a83b_5 (e : Evidence) :
    review check_16809ba9a83b_5 e = finding check_16809ba9a83b_5.role true ↔ e.sameCase = true ∧
    e.identity check_16809ba9a83b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16809ba9a83b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16809ba9a83b_5.office check_16809ba9a83b_5.remit = .yes :=
  seen_iff check_16809ba9a83b_5 e
example : tests check_16809ba9a83b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十四条（节选）　人才中介服务机构应当将其服务内容、工作程序、收费项目和标准在办公场所公布，接受咨询、监督和检查。
机构身份与应办事项记录
-/
def check_16809ba9a83b_14 : Rule :=
  ⟨"人才中介服务机构", "将其服务内容、工作程序、收费项目和标准在办公场所公布，接受咨询、监督和检查", .duty⟩
theorem rule_16809ba9a83b_14 (e : Evidence) :
    review check_16809ba9a83b_14 e = finding check_16809ba9a83b_14.role true ↔ e.sameCase = true ∧
    e.identity check_16809ba9a83b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16809ba9a83b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16809ba9a83b_14.office check_16809ba9a83b_14.remit = .yes :=
  seen_iff check_16809ba9a83b_14 e
example : tests check_16809ba9a83b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十六条（节选）　人才市场行业协会应当为人才市场中介组织提供咨询、培训、信息等服务，制定行业标准和服务规范，监督、指导成员单位的经营管理行为，维护行业利益，提高人才中介服务水平和质量。
机构身份与应办事项记录
-/
def check_16809ba9a83b_16 : Rule :=
  ⟨"人才市场行业协会", "为人才市场中介组织提供咨询、培训、信息等服务，制定行业标准和服务规范，监督、指导成员单位的经营管理行为，维护行业利益，提高人才中介服务水平和质量", .duty⟩
theorem rule_16809ba9a83b_16 (e : Evidence) :
    review check_16809ba9a83b_16 e = finding check_16809ba9a83b_16.role true ↔ e.sameCase = true ∧
    e.identity check_16809ba9a83b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16809ba9a83b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16809ba9a83b_16.office check_16809ba9a83b_16.remit = .yes :=
  seen_iff check_16809ba9a83b_16 e
example : tests check_16809ba9a83b_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十三条（节选）　人力资源社会保障行政部门应当建立人才流动违法行为举报、投诉制度，及时查处人才市场活动中的违法行为，并将查处情况反馈举报、投诉人。
机构身份与应办事项记录
-/
def check_16809ba9a83b_33 : Rule :=
  ⟨"人力资源社会保障行政部门", "建立人才流动违法行为举报、投诉制度，及时查处人才市场活动中的违法行为，并将查处情况反馈举报、投诉人", .duty⟩
theorem rule_16809ba9a83b_33 (e : Evidence) :
    review check_16809ba9a83b_33 e = finding check_16809ba9a83b_33.role true ↔ e.sameCase = true ∧
    e.identity check_16809ba9a83b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16809ba9a83b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16809ba9a83b_33.office check_16809ba9a83b_33.remit = .yes :=
  seen_iff check_16809ba9a83b_33 e
example : tests check_16809ba9a83b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十四条（节选）　人力资源社会保障、市场监督管理等主管部门应当适时对人才市场进行监督检查，对无证经营、违规经营、虚假招聘、乱收费、就业歧视等侵犯人才和用人单位合法权益、扰乱市场秩序的行为依法进行查处。
机构身份与应办事项记录
-/
def check_16809ba9a83b_34 : Rule :=
  ⟨"人力资源社会保障、市场监督管理等主管部门", "适时对人才市场进行监督检查，对无证经营、违规经营、虚假招聘、乱收费、就业歧视等侵犯人才和用人单位合法权益、扰乱市场秩序的行为依法进行查处", .duty⟩
theorem rule_16809ba9a83b_34 (e : Evidence) :
    review check_16809ba9a83b_34 e = finding check_16809ba9a83b_34.role true ↔ e.sameCase = true ∧
    e.identity check_16809ba9a83b_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16809ba9a83b_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16809ba9a83b_34.office check_16809ba9a83b_34.remit = .yes :=
  seen_iff check_16809ba9a83b_34 e
example : tests check_16809ba9a83b_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十一条（节选）　县级以上人民政府应当加强人才培训基地和师资队伍建设。
机构身份与应办事项记录
-/
def check_6375452b8989_11 : Rule :=
  ⟨"县级以上人民政府", "加强人才培训基地和师资队伍建设", .duty⟩
theorem rule_6375452b8989_11 (e : Evidence) :
    review check_6375452b8989_11 e = finding check_6375452b8989_11.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_11.office check_6375452b8989_11.remit = .yes :=
  seen_iff check_6375452b8989_11 e
example : tests check_6375452b8989_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十三条（节选）　人才工作主管部门、政府有关部门和用人单位应当根据效能原则，提高人才引进的办事效率。
机构身份与应办事项记录
-/
def check_6375452b8989_13 : Rule :=
  ⟨"人才工作主管部门、政府有关部门和用人单位", "根据效能原则，提高人才引进的办事效率", .duty⟩
theorem rule_6375452b8989_13 (e : Evidence) :
    review check_6375452b8989_13 e = finding check_6375452b8989_13.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_13.office check_6375452b8989_13.remit = .yes :=
  seen_iff check_6375452b8989_13 e
example : tests check_6375452b8989_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十八条（节选）　县级以上人民政府应当规范人才流动秩序，通过规划和政策指导、信息发布等，引导人才向社会需要并能发挥作用的地方流动。
机构身份与应办事项记录
-/
def check_6375452b8989_18 : Rule :=
  ⟨"县级以上人民政府", "规范人才流动秩序，通过规划和政策指导、信息发布等，引导人才向社会需要并能发挥作用的地方流动", .duty⟩
theorem rule_6375452b8989_18 (e : Evidence) :
    review check_6375452b8989_18 e = finding check_6375452b8989_18.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_18.office check_6375452b8989_18.remit = .yes :=
  seen_iff check_6375452b8989_18 e
example : tests check_6375452b8989_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十条（节选）　县级以上人民政府应当加强人力资源市场建设和管理，建立和完善人才信用制度，发展和规范人才社会化评价、服务中介组织，发挥市场在优化人才配置中的作用。
机构身份与应办事项记录
-/
def check_6375452b8989_20 : Rule :=
  ⟨"县级以上人民政府", "加强人力资源市场建设和管理，建立和完善人才信用制度，发展和规范人才社会化评价、服务中介组织，发挥市场在优化人才配置中的作用", .duty⟩
theorem rule_6375452b8989_20 (e : Evidence) :
    review check_6375452b8989_20 e = finding check_6375452b8989_20.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_20.office check_6375452b8989_20.remit = .yes :=
  seen_iff check_6375452b8989_20 e
example : tests check_6375452b8989_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十二条（节选）　县级以上人民政府应当根据各类人才的实际和特点制定实施人才奖励标准、政策。
机构身份与应办事项记录
-/
def check_6375452b8989_22 : Rule :=
  ⟨"县级以上人民政府", "根据各类人才的实际和特点制定实施人才奖励标准、政策", .duty⟩
theorem rule_6375452b8989_22 (e : Evidence) :
    review check_6375452b8989_22 e = finding check_6375452b8989_22.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_22.office check_6375452b8989_22.remit = .yes :=
  seen_iff check_6375452b8989_22 e
example : tests check_6375452b8989_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十七条（节选）　人才工作主管部门应当建立和完善人才意见、建议的征询和回复制度。
机构身份与应办事项记录
-/
def check_6375452b8989_27 : Rule :=
  ⟨"人才工作主管部门", "建立和完善人才意见、建议的征询和回复制度", .duty⟩
theorem rule_6375452b8989_27 (e : Evidence) :
    review check_6375452b8989_27 e = finding check_6375452b8989_27.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_27.office check_6375452b8989_27.remit = .yes :=
  seen_iff check_6375452b8989_27 e
example : tests check_6375452b8989_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十八条（节选）　人才工作主管部门应当建立健全人才分类信息数据库和人才供求信息发布制度，为用人单位和人才提供信息化服务。
机构身份与应办事项记录
-/
def check_6375452b8989_28 : Rule :=
  ⟨"人才工作主管部门", "建立健全人才分类信息数据库和人才供求信息发布制度，为用人单位和人才提供信息化服务", .duty⟩
theorem rule_6375452b8989_28 (e : Evidence) :
    review check_6375452b8989_28 e = finding check_6375452b8989_28.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_28.office check_6375452b8989_28.remit = .yes :=
  seen_iff check_6375452b8989_28 e
example : tests check_6375452b8989_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四条（节选）　承办单位应当尊重代表的权利，认真研究办理，并负责答复代表。
机构身份与应办事项记录
-/
def check_8ced354526ef_4 : Rule :=
  ⟨"承办单位", "尊重代表的权利，认真研究办理，并负责答复代表", .duty⟩
theorem rule_8ced354526ef_4 (e : Evidence) :
    review check_8ced354526ef_4 e = finding check_8ced354526ef_4.role true ↔ e.sameCase = true ∧
    e.identity check_8ced354526ef_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8ced354526ef_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8ced354526ef_4.office check_8ced354526ef_4.remit = .yes :=
  seen_iff check_8ced354526ef_4 e
example : tests check_8ced354526ef_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十条（节选）　承办单位应当建立健全办理代表建议、批评和意见的工作制度。
机构身份与应办事项记录
-/
def check_8ced354526ef_20 : Rule :=
  ⟨"承办单位", "建立健全办理代表建议、批评和意见的工作制度", .duty⟩
theorem rule_8ced354526ef_20 (e : Evidence) :
    review check_8ced354526ef_20 e = finding check_8ced354526ef_20.role true ↔ e.sameCase = true ∧
    e.identity check_8ced354526ef_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8ced354526ef_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8ced354526ef_20.office check_8ced354526ef_20.remit = .yes :=
  seen_iff check_8ced354526ef_20 e
example : tests check_8ced354526ef_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十一条（节选）　承办单位应当与提出建议、批评和意见的代表加强沟通联系，通过走访、调研、座谈等方式充分听取代表意见，并为代表了解所提建议、批评和意见的办理情况提供便利。
机构身份与应办事项记录
-/
def check_8ced354526ef_21 : Rule :=
  ⟨"承办单位", "与提出建议、批评和意见的代表加强沟通联系，通过走访、调研、座谈等方式充分听取代表意见，并为代表了解所提建议、批评和意见的办理情况提供便利", .duty⟩
theorem rule_8ced354526ef_21 (e : Evidence) :
    review check_8ced354526ef_21 e = finding check_8ced354526ef_21.role true ↔ e.sameCase = true ∧
    e.identity check_8ced354526ef_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8ced354526ef_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8ced354526ef_21.office check_8ced354526ef_21.remit = .yes :=
  seen_iff check_8ced354526ef_21 e
example : tests check_8ced354526ef_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十五条（节选）　承办单位应当将代表建议、批评和意见的办理情况，书面答复提出该建议、批评和意见的每位代表。
机构身份与应办事项记录
-/
def check_8ced354526ef_25 : Rule :=
  ⟨"承办单位", "将代表建议、批评和意见的办理情况，书面答复提出该建议、批评和意见的每位代表", .duty⟩
theorem rule_8ced354526ef_25 (e : Evidence) :
    review check_8ced354526ef_25 e = finding check_8ced354526ef_25.role true ↔ e.sameCase = true ∧
    e.identity check_8ced354526ef_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8ced354526ef_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8ced354526ef_25.office check_8ced354526ef_25.remit = .yes :=
  seen_iff check_8ced354526ef_25 e
example : tests check_8ced354526ef_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十一条（节选）　牵头单位应当会同参加办理单位与提出建议、批评和意见的代表共同开展调查研究或者召开座谈会，听取代表对重点督办建议、批评和意见办理工作的意见。
机构身份与应办事项记录
-/
def check_8ced354526ef_31 : Rule :=
  ⟨"牵头单位", "会同参加办理单位与提出建议、批评和意见的代表共同开展调查研究或者召开座谈会，听取代表对重点督办建议、批评和意见办理工作的意见", .duty⟩
theorem rule_8ced354526ef_31 (e : Evidence) :
    review check_8ced354526ef_31 e = finding check_8ced354526ef_31.role true ↔ e.sameCase = true ∧
    e.identity check_8ced354526ef_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8ced354526ef_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8ced354526ef_31.office check_8ced354526ef_31.remit = .yes :=
  seen_iff check_8ced354526ef_31 e
example : tests check_8ced354526ef_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十九条（节选）　承办单位应当如实向代表汇报情况，回答代表的询问，听取代表的意见。
机构身份与应办事项记录
-/
def check_8ced354526ef_39 : Rule :=
  ⟨"承办单位", "如实向代表汇报情况，回答代表的询问，听取代表的意见", .duty⟩
theorem rule_8ced354526ef_39 (e : Evidence) :
    review check_8ced354526ef_39 e = finding check_8ced354526ef_39.role true ↔ e.sameCase = true ∧
    e.identity check_8ced354526ef_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8ced354526ef_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8ced354526ef_39.office check_8ced354526ef_39.remit = .yes :=
  seen_iff check_8ced354526ef_39 e
example : tests check_8ced354526ef_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十六条（节选）　常务委员会应当向任命的国家机关工作人员颁发任命书。
机构身份与应办事项记录
-/
def check_68a99bfa92ab_36 : Rule :=
  ⟨"常务委员会", "向任命的国家机关工作人员颁发任命书", .duty⟩
theorem rule_68a99bfa92ab_36 (e : Evidence) :
    review check_68a99bfa92ab_36 e = finding check_68a99bfa92ab_36.role true ↔ e.sameCase = true ∧
    e.identity check_68a99bfa92ab_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_68a99bfa92ab_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_68a99bfa92ab_36.office check_68a99bfa92ab_36.remit = .yes :=
  seen_iff check_68a99bfa92ab_36 e
example : tests check_68a99bfa92ab_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十四条（节选）　常务委员会办事机构应当向主任报告常务委员会组成人员出席会议的情况和缺席的原因。
机构身份与应办事项记录
-/
def check_aff1184042ef_14 : Rule :=
  ⟨"常务委员会办事机构", "向主任报告常务委员会组成人员出席会议的情况和缺席的原因", .duty⟩
theorem rule_aff1184042ef_14 (e : Evidence) :
    review check_aff1184042ef_14 e = finding check_aff1184042ef_14.role true ↔ e.sameCase = true ∧
    e.identity check_aff1184042ef_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aff1184042ef_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aff1184042ef_14.office check_aff1184042ef_14.remit = .yes :=
  seen_iff check_aff1184042ef_14 e
example : tests check_aff1184042ef_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十一条（节选）　常务委员会全体会议可以对自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的专项工作报告或者常务委员会组成人员审议意见研究处理情况的报告进行满意度测评。
机构身份与可选事项记录
-/
def check_aff1184042ef_31 : Rule :=
  ⟨"常务委员会全体会议", "对自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的专项工作报告或者常务委员会组成人员审议意见研究处理情况的报告进行满意度测评", .permission⟩
theorem rule_aff1184042ef_31 (e : Evidence) :
    review check_aff1184042ef_31 e = finding check_aff1184042ef_31.role true ↔ e.sameCase = true ∧
    e.identity check_aff1184042ef_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aff1184042ef_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aff1184042ef_31.office check_aff1184042ef_31.remit = .yes :=
  seen_iff check_aff1184042ef_31 e
example : tests check_aff1184042ef_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十二条（节选）　主任会议可以根据工作报告中的建议和常务委员会组成人员的审议意见，提出有关法律问题或者重大问题的决定的议案，提请常务委员会审议，必要时由常务委员会提请自治区人民代表大会审议。
机构身份与可选事项记录
-/
def check_aff1184042ef_32 : Rule :=
  ⟨"主任会议", "根据工作报告中的建议和常务委员会组成人员的审议意见，提出有关法律问题或者重大问题的决定的议案，提请常务委员会审议，必要时由常务委员会提请自治区人民代表大会审议", .permission⟩
theorem rule_aff1184042ef_32 (e : Evidence) :
    review check_aff1184042ef_32 e = finding check_aff1184042ef_32.role true ↔ e.sameCase = true ∧
    e.identity check_aff1184042ef_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aff1184042ef_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aff1184042ef_32.office check_aff1184042ef_32.remit = .yes :=
  seen_iff check_aff1184042ef_32 e
example : tests check_aff1184042ef_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十四条（节选）　常务委员会可以围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，召开联组会议，进行专题询问。
机构身份与可选事项记录
-/
def check_aff1184042ef_34 : Rule :=
  ⟨"常务委员会", "围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，召开联组会议，进行专题询问", .permission⟩
theorem rule_aff1184042ef_34 (e : Evidence) :
    review check_aff1184042ef_34 e = finding check_aff1184042ef_34.role true ↔ e.sameCase = true ∧
    e.identity check_aff1184042ef_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aff1184042ef_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aff1184042ef_34.office check_aff1184042ef_34.remit = .yes :=
  seen_iff check_aff1184042ef_34 e
example : tests check_aff1184042ef_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十七条（节选）　受质询机关应当在提出质询案的常务委员会会议期间对质询案作出答复。
机构身份与应办事项记录
-/
def check_aff1184042ef_37 : Rule :=
  ⟨"受质询机关", "在提出质询案的常务委员会会议期间对质询案作出答复", .duty⟩
theorem rule_aff1184042ef_37 (e : Evidence) :
    review check_aff1184042ef_37 e = finding check_aff1184042ef_37.role true ↔ e.sameCase = true ∧
    e.identity check_aff1184042ef_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aff1184042ef_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aff1184042ef_37.office check_aff1184042ef_37.remit = .yes :=
  seen_iff check_aff1184042ef_37 e
example : tests check_aff1184042ef_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十九条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
机构身份与可选事项记录
-/
def check_aff1184042ef_39 : Rule :=
  ⟨"主任会议", "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议", .permission⟩
theorem rule_aff1184042ef_39 (e : Evidence) :
    review check_aff1184042ef_39 e = finding check_aff1184042ef_39.role true ↔ e.sameCase = true ∧
    e.identity check_aff1184042ef_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aff1184042ef_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aff1184042ef_39.office check_aff1184042ef_39.remit = .yes :=
  seen_iff check_aff1184042ef_39 e
example : tests check_aff1184042ef_39 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第五条（节选）　各级人民政府应当加强人民调解组织建设，将人民调解纳入社会治理体系，建立健全社会力量广泛参与人民调解活动等各项工作机制。
机构身份与应办事项记录
-/
def check_ccf5c4647fde_5 : Rule :=
  ⟨"各级人民政府", "加强人民调解组织建设，将人民调解纳入社会治理体系，建立健全社会力量广泛参与人民调解活动等各项工作机制", .duty⟩
theorem rule_ccf5c4647fde_5 (e : Evidence) :
    review check_ccf5c4647fde_5 e = finding check_ccf5c4647fde_5.role true ↔ e.sameCase = true ∧
    e.identity check_ccf5c4647fde_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccf5c4647fde_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccf5c4647fde_5.office check_ccf5c4647fde_5.remit = .yes :=
  seen_iff check_ccf5c4647fde_5 e
example : tests check_ccf5c4647fde_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十一条（节选）　人民调解委员会可以为调解能力强、公众认可、有专业特长的调解员设立以个人命名的调解工作室，开展调解工作。
机构身份与可选事项记录
-/
def check_ccf5c4647fde_11 : Rule :=
  ⟨"人民调解委员会", "为调解能力强、公众认可、有专业特长的调解员设立以个人命名的调解工作室，开展调解工作", .permission⟩
theorem rule_ccf5c4647fde_11 (e : Evidence) :
    review check_ccf5c4647fde_11 e = finding check_ccf5c4647fde_11.role true ↔ e.sameCase = true ∧
    e.identity check_ccf5c4647fde_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccf5c4647fde_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccf5c4647fde_11.office check_ccf5c4647fde_11.remit = .yes :=
  seen_iff check_ccf5c4647fde_11 e
example : tests check_ccf5c4647fde_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十三条（节选）　县级人民政府司法行政部门应当对本行政区域内人民调解委员会的设立、变更、撤销以及人民调解员变动情况进行统计，及时报告上一级司法行政部门并通报所在地基层人民法院,定期向社会公布相关信息。
机构身份与应办事项记录
-/
def check_ccf5c4647fde_13 : Rule :=
  ⟨"县级人民政府司法行政部门", "对本行政区域内人民调解委员会的设立、变更、撤销以及人民调解员变动情况进行统计，及时报告上一级司法行政部门并通报所在地基层人民法院,定期向社会公布相关信息", .duty⟩
theorem rule_ccf5c4647fde_13 (e : Evidence) :
    review check_ccf5c4647fde_13 e = finding check_ccf5c4647fde_13.role true ↔ e.sameCase = true ∧
    e.identity check_ccf5c4647fde_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccf5c4647fde_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccf5c4647fde_13.office check_ccf5c4647fde_13.remit = .yes :=
  seen_iff check_ccf5c4647fde_13 e
example : tests check_ccf5c4647fde_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十条（节选）　人民调解委员会可以根据纠纷的不同情况和特点，采取灵活多样的方式和程序调解纠纷。
机构身份与可选事项记录
-/
def check_ccf5c4647fde_20 : Rule :=
  ⟨"人民调解委员会", "根据纠纷的不同情况和特点，采取灵活多样的方式和程序调解纠纷", .permission⟩
theorem rule_ccf5c4647fde_20 (e : Evidence) :
    review check_ccf5c4647fde_20 e = finding check_ccf5c4647fde_20.role true ↔ e.sameCase = true ∧
    e.identity check_ccf5c4647fde_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccf5c4647fde_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccf5c4647fde_20.office check_ccf5c4647fde_20.remit = .yes :=
  seen_iff check_ccf5c4647fde_20 e
example : tests check_ccf5c4647fde_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十九条（节选）　人民调解委员会应当做好调解登记、记录、调解协议书的制作、档案管理等工作。
机构身份与应办事项记录
-/
def check_ccf5c4647fde_29 : Rule :=
  ⟨"人民调解委员会", "做好调解登记、记录、调解协议书的制作、档案管理等工作", .duty⟩
theorem rule_ccf5c4647fde_29 (e : Evidence) :
    review check_ccf5c4647fde_29 e = finding check_ccf5c4647fde_29.role true ↔ e.sameCase = true ∧
    e.identity check_ccf5c4647fde_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccf5c4647fde_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccf5c4647fde_29.office check_ccf5c4647fde_29.remit = .yes :=
  seen_iff check_ccf5c4647fde_29 e
example : tests check_ccf5c4647fde_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
