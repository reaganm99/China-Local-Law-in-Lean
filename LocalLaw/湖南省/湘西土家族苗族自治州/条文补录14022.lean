import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第四条（节选）　州、相关县（市）人民政府应当将世界地质公园保护和发展纳入同级国民经济和社会发展规划，对世界地质公园的保护、建设、管理给予资金、政策和技术等方面的支持。
机构身份与应办事项记录
-/
def check_da424802ed23_4 : Rule :=
  ⟨"州、相关县（市）人民政府", "将世界地质公园保护和发展纳入同级国民经济和社会发展规划，对世界地质公园的保护、建设、管理给予资金、政策和技术等方面的支持", .duty⟩
theorem rule_da424802ed23_4 (e : Evidence) :
    review check_da424802ed23_4 e = finding check_da424802ed23_4.role true ↔ e.sameCase = true ∧
    e.identity check_da424802ed23_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da424802ed23_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da424802ed23_4.office check_da424802ed23_4.remit = .yes :=
  seen_iff check_da424802ed23_4 e
example : tests check_da424802ed23_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第五条（节选）　州人民政府负责世界地质公园的统一领导、组织协调和综合管理。
机构身份与职责记录
-/
def check_da424802ed23_5 : Rule :=
  ⟨"州人民政府", "世界地质公园的统一领导、组织协调和综合管理", .responsible⟩
theorem rule_da424802ed23_5 (e : Evidence) :
    review check_da424802ed23_5 e = finding check_da424802ed23_5.role true ↔ e.sameCase = true ∧
    e.identity check_da424802ed23_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da424802ed23_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da424802ed23_5.office check_da424802ed23_5.remit = .yes :=
  seen_iff check_da424802ed23_5 e
example : tests check_da424802ed23_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十条（节选）　州及相关县（市）地质公园管理机构应当按照公园行动计划开展工作，重点做好资源保护工作。
机构身份与应办事项记录
-/
def check_da424802ed23_10 : Rule :=
  ⟨"州及相关县（市）地质公园管理机构", "按照公园行动计划开展工作，重点做好资源保护工作", .duty⟩
theorem rule_da424802ed23_10 (e : Evidence) :
    review check_da424802ed23_10 e = finding check_da424802ed23_10.role true ↔ e.sameCase = true ∧
    e.identity check_da424802ed23_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da424802ed23_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da424802ed23_10.office check_da424802ed23_10.remit = .yes :=
  seen_iff check_da424802ed23_10 e
example : tests check_da424802ed23_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十一条（节选）　州及相关县（市）地质公园管理机构应当根据规划，合理利用森林、山地、河流、湖泊、湿地、古迹等自然生态和地质遗迹，提供科研科普、环境教育、生态体验等服务，处理好世界地质公园保护与利用的关系。
机构身份与应办事项记录
-/
def check_da424802ed23_11 : Rule :=
  ⟨"州及相关县（市）地质公园管理机构", "根据规划，合理利用森林、山地、河流、湖泊、湿地、古迹等自然生态和地质遗迹，提供科研科普、环境教育、生态体验等服务，处理好世界地质公园保护与利用的关系", .duty⟩
theorem rule_da424802ed23_11 (e : Evidence) :
    review check_da424802ed23_11 e = finding check_da424802ed23_11.role true ↔ e.sameCase = true ∧
    e.identity check_da424802ed23_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da424802ed23_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da424802ed23_11.office check_da424802ed23_11.remit = .yes :=
  seen_iff check_da424802ed23_11 e
example : tests check_da424802ed23_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十三条（节选）　县（市）人民政府应当建立自然遗迹长效保护机制，采取有效措施加强自然遗迹环境污染防治。
机构身份与应办事项记录
-/
def check_da424802ed23_13 : Rule :=
  ⟨"县（市）人民政府", "建立自然遗迹长效保护机制，采取有效措施加强自然遗迹环境污染防治", .duty⟩
theorem rule_da424802ed23_13 (e : Evidence) :
    review check_da424802ed23_13 e = finding check_da424802ed23_13.role true ↔ e.sameCase = true ∧
    e.identity check_da424802ed23_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da424802ed23_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da424802ed23_13.office check_da424802ed23_13.remit = .yes :=
  seen_iff check_da424802ed23_13 e
example : tests check_da424802ed23_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第七条（节选）　每届乡镇人民代表大会应当听取和审议乡镇人民政府关于农村村民住房建设和耕地保护工作报告。
机构身份与应办事项记录
-/
def check_26d9d4c6c0ea_7 : Rule :=
  ⟨"每届乡镇人民代表大会", "听取和审议乡镇人民政府关于农村村民住房建设和耕地保护工作报告", .duty⟩
theorem rule_26d9d4c6c0ea_7 (e : Evidence) :
    review check_26d9d4c6c0ea_7 e = finding check_26d9d4c6c0ea_7.role true ↔ e.sameCase = true ∧
    e.identity check_26d9d4c6c0ea_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26d9d4c6c0ea_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26d9d4c6c0ea_7.office check_26d9d4c6c0ea_7.remit = .yes :=
  seen_iff check_26d9d4c6c0ea_7 e
example : tests check_26d9d4c6c0ea_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在各自职责范围内，做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_41ac4967feaa_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "在各自职责范围内，做好文明行为促进工作", .duty⟩
theorem rule_41ac4967feaa_5 (e : Evidence) :
    review check_41ac4967feaa_5 e = finding check_41ac4967feaa_5.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_5.office check_41ac4967feaa_5.remit = .yes :=
  seen_iff check_41ac4967feaa_5 e
example : tests check_41ac4967feaa_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十九条（节选）　州、县（市）精神文明建设指导委员会应当采取多种方式和途径，开展社会主义核心价值观教育，提升公民文明素养，做好道德模范、最美人物、优秀志愿者等道德先进人物评选表彰、帮扶礼遇等工作。
机构身份与应办事项记录
-/
def check_41ac4967feaa_19 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会", "采取多种方式和途径，开展社会主义核心价值观教育，提升公民文明素养，做好道德模范、最美人物、优秀志愿者等道德先进人物评选表彰、帮扶礼遇等工作", .duty⟩
theorem rule_41ac4967feaa_19 (e : Evidence) :
    review check_41ac4967feaa_19 e = finding check_41ac4967feaa_19.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_19.office check_41ac4967feaa_19.remit = .yes :=
  seen_iff check_41ac4967feaa_19 e
example : tests check_41ac4967feaa_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十条（节选）　州、县（市）人民政府应当建立见义勇为奖励机制，建立健全道德模范、身边好人、优秀志愿者等先进人物的评选、表彰、帮扶机制。
机构身份与应办事项记录
-/
def check_41ac4967feaa_20 : Rule :=
  ⟨"州、县（市）人民政府", "建立见义勇为奖励机制，建立健全道德模范、身边好人、优秀志愿者等先进人物的评选、表彰、帮扶机制", .duty⟩
theorem rule_41ac4967feaa_20 (e : Evidence) :
    review check_41ac4967feaa_20 e = finding check_41ac4967feaa_20.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_20.office check_41ac4967feaa_20.remit = .yes :=
  seen_iff check_41ac4967feaa_20 e
example : tests check_41ac4967feaa_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十七条（节选）　州、县（市）精神文明建设指导委员会办事机构应当将文明行为促进工作纳入有关创建活动考核办法，建立健全文明行为促进工作目标责任制和考核评价制度，对有关责任单位的文明行为促进工作进行检查、考核。
机构身份与应办事项记录
-/
def check_41ac4967feaa_27 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会办事机构", "将文明行为促进工作纳入有关创建活动考核办法，建立健全文明行为促进工作目标责任制和考核评价制度，对有关责任单位的文明行为促进工作进行检查、考核", .duty⟩
theorem rule_41ac4967feaa_27 (e : Evidence) :
    review check_41ac4967feaa_27 e = finding check_41ac4967feaa_27.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_27.office check_41ac4967feaa_27.remit = .yes :=
  seen_iff check_41ac4967feaa_27 e
example : tests check_41ac4967feaa_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十八条（节选）　州、县（市）人民政府及相关部门应当建立文明行为促进工作联动机制，开展不文明行为联合检查、联合执法、重点治理等工作，建立执法信息共享机制。
机构身份与应办事项记录
-/
def check_41ac4967feaa_28 : Rule :=
  ⟨"州、县（市）人民政府及相关部门", "建立文明行为促进工作联动机制，开展不文明行为联合检查、联合执法、重点治理等工作，建立执法信息共享机制", .duty⟩
theorem rule_41ac4967feaa_28 (e : Evidence) :
    review check_41ac4967feaa_28 e = finding check_41ac4967feaa_28.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_28.office check_41ac4967feaa_28.remit = .yes :=
  seen_iff check_41ac4967feaa_28 e
example : tests check_41ac4967feaa_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十一条（节选）　工会、共青团、妇联等群团组织应当加强对职工、青少年、妇女儿童的文明行为教育引导，组织开展志愿服务和民族团结、双拥模范城创建等活动。
机构身份与应办事项记录
-/
def check_41ac4967feaa_31 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "加强对职工、青少年、妇女儿童的文明行为教育引导，组织开展志愿服务和民族团结、双拥模范城创建等活动", .duty⟩
theorem rule_41ac4967feaa_31 (e : Evidence) :
    review check_41ac4967feaa_31 e = finding check_41ac4967feaa_31.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_31.office check_41ac4967feaa_31.remit = .yes :=
  seen_iff check_41ac4967feaa_31 e
example : tests check_41ac4967feaa_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十二条（节选）　州、县（市）人民政府应当统筹规划，推进图书馆、博物馆、文化馆、爱国主义教育基地、科普教育基地、生态环境教育基地、新时代文明实践场所、无障碍设施、公共厕所、农贸市场、停车场、招呼站、交通信号灯等城乡基础设施的建设。
机构身份与应办事项记录
-/
def check_41ac4967feaa_32 : Rule :=
  ⟨"州、县（市）人民政府", "统筹规划，推进图书馆、博物馆、文化馆、爱国主义教育基地、科普教育基地、生态环境教育基地、新时代文明实践场所、无障碍设施、公共厕所、农贸市场、停车场、招呼站、交通信号灯等城乡基础设施的建设", .duty⟩
theorem rule_41ac4967feaa_32 (e : Evidence) :
    review check_41ac4967feaa_32 e = finding check_41ac4967feaa_32.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_32.office check_41ac4967feaa_32.remit = .yes :=
  seen_iff check_41ac4967feaa_32 e
example : tests check_41ac4967feaa_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十五条（节选）　州、县（市）人民政府应当建立不文明行为投诉、举报工作机制，受理不文明行为的投诉、举报。
机构身份与应办事项记录
-/
def check_41ac4967feaa_35 : Rule :=
  ⟨"州、县（市）人民政府", "建立不文明行为投诉、举报工作机制，受理不文明行为的投诉、举报", .duty⟩
theorem rule_41ac4967feaa_35 (e : Evidence) :
    review check_41ac4967feaa_35 e = finding check_41ac4967feaa_35.role true ↔ e.sameCase = true ∧
    e.identity check_41ac4967feaa_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41ac4967feaa_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41ac4967feaa_35.office check_41ac4967feaa_35.remit = .yes :=
  seen_iff check_41ac4967feaa_35 e
example : tests check_41ac4967feaa_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十五条（节选）　州、县（市）人民政府应当按照人工影响天气相关技术要求建设固定作业站点，配备必要的人工影响天气设备。
机构身份与应办事项记录
-/
def check_3245bf218c37_15 : Rule :=
  ⟨"州、县（市）人民政府", "按照人工影响天气相关技术要求建设固定作业站点，配备必要的人工影响天气设备", .duty⟩
theorem rule_3245bf218c37_15 (e : Evidence) :
    review check_3245bf218c37_15 e = finding check_3245bf218c37_15.role true ↔ e.sameCase = true ∧
    e.identity check_3245bf218c37_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3245bf218c37_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3245bf218c37_15.office check_3245bf218c37_15.remit = .yes :=
  seen_iff check_3245bf218c37_15 e
example : tests check_3245bf218c37_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第五条（节选）　州人民政府、泸溪县人民政府应当将浦市历史文化名镇保护管理纳入国民经济和社会发展规划，并将保护经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_e88c8f675ce4_5 : Rule :=
  ⟨"州人民政府、泸溪县人民政府", "将浦市历史文化名镇保护管理纳入国民经济和社会发展规划，并将保护经费列入本级财政预算", .duty⟩
theorem rule_e88c8f675ce4_5 (e : Evidence) :
    review check_e88c8f675ce4_5 e = finding check_e88c8f675ce4_5.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_5.office check_e88c8f675ce4_5.remit = .yes :=
  seen_iff check_e88c8f675ce4_5 e
example : tests check_e88c8f675ce4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第六条（节选）　州人民政府负责对浦市历史文化名镇保护管理工作的指导和监督。
机构身份与职责记录
-/
def check_e88c8f675ce4_6 : Rule :=
  ⟨"州人民政府", "对浦市历史文化名镇保护管理工作的指导和监督", .responsible⟩
theorem rule_e88c8f675ce4_6 (e : Evidence) :
    review check_e88c8f675ce4_6 e = finding check_e88c8f675ce4_6.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_6.office check_e88c8f675ce4_6.remit = .yes :=
  seen_iff check_e88c8f675ce4_6 e
example : tests check_e88c8f675ce4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第九条（节选）　泸溪县人民政府应当定期向本级人民代表大会常务委员会和上一级人民政府报告本条例实施情况。
机构身份与应办事项记录
-/
def check_e88c8f675ce4_9 : Rule :=
  ⟨"泸溪县人民政府", "定期向本级人民代表大会常务委员会和上一级人民政府报告本条例实施情况", .duty⟩
theorem rule_e88c8f675ce4_9 (e : Evidence) :
    review check_e88c8f675ce4_9 e = finding check_e88c8f675ce4_9.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_9.office check_e88c8f675ce4_9.remit = .yes :=
  seen_iff check_e88c8f675ce4_9 e
example : tests check_e88c8f675ce4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十二条（节选）　泸溪县人民政府负责组织编制浦市历史文化名镇保护规划，报省人民政府审批。
机构身份与职责记录
-/
def check_e88c8f675ce4_12 : Rule :=
  ⟨"泸溪县人民政府", "组织编制浦市历史文化名镇保护规划，报省人民政府审批", .responsible⟩
theorem rule_e88c8f675ce4_12 (e : Evidence) :
    review check_e88c8f675ce4_12 e = finding check_e88c8f675ce4_12.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_12.office check_e88c8f675ce4_12.remit = .yes :=
  seen_iff check_e88c8f675ce4_12 e
example : tests check_e88c8f675ce4_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十一条（节选）　州、泸溪县文物主管部门应当加强对文物保护单位和其他不可移动文物的普查、登记、建档及管理，编制文物保护单位的保护规划。
机构身份与应办事项记录
-/
def check_e88c8f675ce4_21 : Rule :=
  ⟨"州、泸溪县文物主管部门", "加强对文物保护单位和其他不可移动文物的普查、登记、建档及管理，编制文物保护单位的保护规划", .duty⟩
theorem rule_e88c8f675ce4_21 (e : Evidence) :
    review check_e88c8f675ce4_21 e = finding check_e88c8f675ce4_21.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_21.office check_e88c8f675ce4_21.remit = .yes :=
  seen_iff check_e88c8f675ce4_21 e
example : tests check_e88c8f675ce4_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十三条（节选）　泸溪县人民政府应当加强对与浦市历史文化名镇密切相关的自然地貌、水系的保护，并开展公共绿化。
机构身份与应办事项记录
-/
def check_e88c8f675ce4_23 : Rule :=
  ⟨"泸溪县人民政府", "加强对与浦市历史文化名镇密切相关的自然地貌、水系的保护，并开展公共绿化", .duty⟩
theorem rule_e88c8f675ce4_23 (e : Evidence) :
    review check_e88c8f675ce4_23 e = finding check_e88c8f675ce4_23.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_23.office check_e88c8f675ce4_23.remit = .yes :=
  seen_iff check_e88c8f675ce4_23 e
example : tests check_e88c8f675ce4_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十四条（节选）　泸溪县人民政府应当对浦市历史文化名镇的民间工艺、民间小吃、传统习俗、传统节庆进行发掘、整理和利用。
机构身份与应办事项记录
-/
def check_e88c8f675ce4_24 : Rule :=
  ⟨"泸溪县人民政府", "对浦市历史文化名镇的民间工艺、民间小吃、传统习俗、传统节庆进行发掘、整理和利用", .duty⟩
theorem rule_e88c8f675ce4_24 (e : Evidence) :
    review check_e88c8f675ce4_24 e = finding check_e88c8f675ce4_24.role true ↔ e.sameCase = true ∧
    e.identity check_e88c8f675ce4_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e88c8f675ce4_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e88c8f675ce4_24.office check_e88c8f675ce4_24.remit = .yes :=
  seen_iff check_e88c8f675ce4_24 e
example : tests check_e88c8f675ce4_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第二条（节选）　州、县（市）人民政府应当加强对本行政区域内爱国卫生工作的领导，将其纳入国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_c8554389a40b_2 : Rule :=
  ⟨"州、县（市）人民政府", "加强对本行政区域内爱国卫生工作的领导，将其纳入国民经济和社会发展规划", .duty⟩
theorem rule_c8554389a40b_2 (e : Evidence) :
    review check_c8554389a40b_2 e = finding check_c8554389a40b_2.role true ↔ e.sameCase = true ∧
    e.identity check_c8554389a40b_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8554389a40b_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8554389a40b_2.office check_c8554389a40b_2.remit = .yes :=
  seen_iff check_c8554389a40b_2 e
example : tests check_c8554389a40b_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第六条（节选）　州、县（市）人民政府及其有关部门应当加强生活垃圾处理基础设施建设，推行生活垃圾分类投放、收集、运输和处理，提高生活垃圾减量化、资源化和无害化水平。
机构身份与应办事项记录
-/
def check_c8554389a40b_6 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "加强生活垃圾处理基础设施建设，推行生活垃圾分类投放、收集、运输和处理，提高生活垃圾减量化、资源化和无害化水平", .duty⟩
theorem rule_c8554389a40b_6 (e : Evidence) :
    review check_c8554389a40b_6 e = finding check_c8554389a40b_6.role true ↔ e.sameCase = true ∧
    e.identity check_c8554389a40b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8554389a40b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8554389a40b_6.office check_c8554389a40b_6.remit = .yes :=
  seen_iff check_c8554389a40b_6 e
example : tests check_c8554389a40b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第二条（节选）　州、县（市）人民政府应当将物业管理纳入社区建设治理体系，建立健全物业管理工作领导机制、矛盾纠纷化解机制以及联席会议等制度，通过完善物业管理具体措施，协调解决辖区内物业管理的重大问题，集中整治物业管理区域内的违法违规行为。
机构身份与应办事项记录
-/
def check_e38925bb941b_2 : Rule :=
  ⟨"州、县（市）人民政府", "将物业管理纳入社区建设治理体系，建立健全物业管理工作领导机制、矛盾纠纷化解机制以及联席会议等制度，通过完善物业管理具体措施，协调解决辖区内物业管理的重大问题，集中整治物业管理区域内的违法违规行为", .duty⟩
theorem rule_e38925bb941b_2 (e : Evidence) :
    review check_e38925bb941b_2 e = finding check_e38925bb941b_2.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_2.office check_e38925bb941b_2.remit = .yes :=
  seen_iff check_e38925bb941b_2 e
example : tests check_e38925bb941b_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第三条（节选）　物业服务企业应当依照法律、法规和物业服务合同约定诚信履约，积极配合社区治理工作，共同维护物业管理区域的安全、秩序与环境。
机构身份与应办事项记录
-/
def check_e38925bb941b_3 : Rule :=
  ⟨"物业服务企业", "依照法律、法规和物业服务合同约定诚信履约，积极配合社区治理工作，共同维护物业管理区域的安全、秩序与环境", .duty⟩
theorem rule_e38925bb941b_3 (e : Evidence) :
    review check_e38925bb941b_3 e = finding check_e38925bb941b_3.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_3.office check_e38925bb941b_3.remit = .yes :=
  seen_iff check_e38925bb941b_3 e
example : tests check_e38925bb941b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第五条（节选）　街道办事处或者乡镇人民政府应当自接到申请之日起三十日内组织成立业主大会会议筹备组，筹备召开首次业主大会会议。
机构身份与应办事项记录
-/
def check_e38925bb941b_5 : Rule :=
  ⟨"街道办事处或者乡镇人民政府", "自接到申请之日起三十日内组织成立业主大会会议筹备组，筹备召开首次业主大会会议", .duty⟩
theorem rule_e38925bb941b_5 (e : Evidence) :
    review check_e38925bb941b_5 e = finding check_e38925bb941b_5.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_5.office check_e38925bb941b_5.remit = .yes :=
  seen_iff check_e38925bb941b_5 e
example : tests check_e38925bb941b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十一条（节选）　住房和城乡建设行政主管部门应当建立物业服务信用评价机制，并定期公示物业服务信用评价信息。
机构身份与应办事项记录
-/
def check_e38925bb941b_11 : Rule :=
  ⟨"住房和城乡建设行政主管部门", "建立物业服务信用评价机制，并定期公示物业服务信用评价信息", .duty⟩
theorem rule_e38925bb941b_11 (e : Evidence) :
    review check_e38925bb941b_11 e = finding check_e38925bb941b_11.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_11.office check_e38925bb941b_11.remit = .yes :=
  seen_iff check_e38925bb941b_11 e
example : tests check_e38925bb941b_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十二条（节选）　物业服务企业应当按照有关法律、法规规定和物业服务合同约定提供质价相符的服务，并畅通小区服务电话，及时响应和处置业主诉求。
机构身份与应办事项记录
-/
def check_e38925bb941b_12 : Rule :=
  ⟨"物业服务企业", "按照有关法律、法规规定和物业服务合同约定提供质价相符的服务，并畅通小区服务电话，及时响应和处置业主诉求", .duty⟩
theorem rule_e38925bb941b_12 (e : Evidence) :
    review check_e38925bb941b_12 e = finding check_e38925bb941b_12.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_12.office check_e38925bb941b_12.remit = .yes :=
  seen_iff check_e38925bb941b_12 e
example : tests check_e38925bb941b_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十六条（节选）　州人民政府应当建立全州统一的智慧物业管理服务平台，为实现信息公开、投票表决、备案管理、信用查询、投诉受理、安全管理和物业服务等活动提供服务。
机构身份与应办事项记录
-/
def check_e38925bb941b_16 : Rule :=
  ⟨"州人民政府", "建立全州统一的智慧物业管理服务平台，为实现信息公开、投票表决、备案管理、信用查询、投诉受理、安全管理和物业服务等活动提供服务", .duty⟩
theorem rule_e38925bb941b_16 (e : Evidence) :
    review check_e38925bb941b_16 e = finding check_e38925bb941b_16.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_16.office check_e38925bb941b_16.remit = .yes :=
  seen_iff check_e38925bb941b_16 e
example : tests check_e38925bb941b_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十七条（节选）　州、县（市）人民政府应当推进物业管理法律法规纳入基层法治宣传教育，提升居民、村民法治意识和自治能力。
机构身份与应办事项记录
-/
def check_e38925bb941b_17 : Rule :=
  ⟨"州、县（市）人民政府", "推进物业管理法律法规纳入基层法治宣传教育，提升居民、村民法治意识和自治能力", .duty⟩
theorem rule_e38925bb941b_17 (e : Evidence) :
    review check_e38925bb941b_17 e = finding check_e38925bb941b_17.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_17.office check_e38925bb941b_17.remit = .yes :=
  seen_iff check_e38925bb941b_17 e
example : tests check_e38925bb941b_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第二十条（节选）　州人民政府应当根据本规定制定具体的实施细则。
机构身份与应办事项记录
-/
def check_e38925bb941b_20 : Rule :=
  ⟨"州人民政府", "根据本规定制定具体的实施细则", .duty⟩
theorem rule_e38925bb941b_20 (e : Evidence) :
    review check_e38925bb941b_20 e = finding check_e38925bb941b_20.role true ↔ e.sameCase = true ∧
    e.identity check_e38925bb941b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e38925bb941b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e38925bb941b_20.office check_e38925bb941b_20.remit = .yes :=
  seen_iff check_e38925bb941b_20 e
example : tests check_e38925bb941b_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第十二条（节选）　白云山保护区管理机构应当对国家一级、二级保护野生植物采取修建保护圈、填补肥土、增加支撑等就地保护措施实施保护。
机构身份与应办事项记录
-/
def check_2b25ea31b048_12 : Rule :=
  ⟨"白云山保护区管理机构", "对国家一级、二级保护野生植物采取修建保护圈、填补肥土、增加支撑等就地保护措施实施保护", .duty⟩
theorem rule_2b25ea31b048_12 (e : Evidence) :
    review check_2b25ea31b048_12 e = finding check_2b25ea31b048_12.role true ↔ e.sameCase = true ∧
    e.identity check_2b25ea31b048_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b25ea31b048_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b25ea31b048_12.office check_2b25ea31b048_12.remit = .yes :=
  seen_iff check_2b25ea31b048_12 e
example : tests check_2b25ea31b048_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第三条（节选）　州人民政府及其有关部门负责芙蓉镇历史文化名镇保护管理工作的指导和监督。
机构身份与职责记录
-/
def check_b671976286e9_3 : Rule :=
  ⟨"州人民政府及其有关部门", "芙蓉镇历史文化名镇保护管理工作的指导和监督", .responsible⟩
theorem rule_b671976286e9_3 (e : Evidence) :
    review check_b671976286e9_3 e = finding check_b671976286e9_3.role true ↔ e.sameCase = true ∧
    e.identity check_b671976286e9_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b671976286e9_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b671976286e9_3.office check_b671976286e9_3.remit = .yes :=
  seen_iff check_b671976286e9_3 e
example : tests check_b671976286e9_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第五条（节选）　县人民政府应当将分区保护的界限向社会公示并设置固定标志标识。
机构身份与应办事项记录
-/
def check_b671976286e9_5 : Rule :=
  ⟨"县人民政府", "将分区保护的界限向社会公示并设置固定标志标识", .duty⟩
theorem rule_b671976286e9_5 (e : Evidence) :
    review check_b671976286e9_5 e = finding check_b671976286e9_5.role true ↔ e.sameCase = true ∧
    e.identity check_b671976286e9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b671976286e9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b671976286e9_5.office check_b671976286e9_5.remit = .yes :=
  seen_iff check_b671976286e9_5 e
example : tests check_b671976286e9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第八条（节选）　州、县人民政府应当严格按照保护规划确定的保护内容、控制要求和保护措施，整体保护芙蓉镇的传统风貌和历史格局。
机构身份与应办事项记录
-/
def check_b671976286e9_8 : Rule :=
  ⟨"州、县人民政府", "严格按照保护规划确定的保护内容、控制要求和保护措施，整体保护芙蓉镇的传统风貌和历史格局", .duty⟩
theorem rule_b671976286e9_8 (e : Evidence) :
    review check_b671976286e9_8 e = finding check_b671976286e9_8.role true ↔ e.sameCase = true ∧
    e.identity check_b671976286e9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b671976286e9_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b671976286e9_8.office check_b671976286e9_8.remit = .yes :=
  seen_iff check_b671976286e9_8 e
example : tests check_b671976286e9_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第九条（节选）　州、县人民政府应当加强环境协调区生态保护，严格控制建设规模、建筑高度等，保护景观视廊。
机构身份与应办事项记录
-/
def check_b671976286e9_9 : Rule :=
  ⟨"州、县人民政府", "加强环境协调区生态保护，严格控制建设规模、建筑高度等，保护景观视廊", .duty⟩
theorem rule_b671976286e9_9 (e : Evidence) :
    review check_b671976286e9_9 e = finding check_b671976286e9_9.role true ↔ e.sameCase = true ∧
    e.identity check_b671976286e9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b671976286e9_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b671976286e9_9.office check_b671976286e9_9.remit = .yes :=
  seen_iff check_b671976286e9_9 e
example : tests check_b671976286e9_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十五条（节选）　州人民政府应当建立芙蓉镇历史文化名镇保护跨行政区域联动协调机制。
机构身份与应办事项记录
-/
def check_b671976286e9_15 : Rule :=
  ⟨"州人民政府", "建立芙蓉镇历史文化名镇保护跨行政区域联动协调机制", .duty⟩
theorem rule_b671976286e9_15 (e : Evidence) :
    review check_b671976286e9_15 e = finding check_b671976286e9_15.role true ↔ e.sameCase = true ∧
    e.identity check_b671976286e9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b671976286e9_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b671976286e9_15.office check_b671976286e9_15.remit = .yes :=
  seen_iff check_b671976286e9_15 e
example : tests check_b671976286e9_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第五条（节选）　州人民政府应当加强对边城历史文化名镇保护管理工作的指导和监督。
机构身份与应办事项记录
-/
def check_175780ba3bc3_5 : Rule :=
  ⟨"州人民政府", "加强对边城历史文化名镇保护管理工作的指导和监督", .duty⟩
theorem rule_175780ba3bc3_5 (e : Evidence) :
    review check_175780ba3bc3_5 e = finding check_175780ba3bc3_5.role true ↔ e.sameCase = true ∧
    e.identity check_175780ba3bc3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_175780ba3bc3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_175780ba3bc3_5.office check_175780ba3bc3_5.remit = .yes :=
  seen_iff check_175780ba3bc3_5 e
example : tests check_175780ba3bc3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第八条（节选）　州人民政府、花垣县人民政府应当将边城历史文化名镇保护管理纳入国民经济和社会发展规划，并将保护管理经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_175780ba3bc3_8 : Rule :=
  ⟨"州人民政府、花垣县人民政府", "将边城历史文化名镇保护管理纳入国民经济和社会发展规划，并将保护管理经费列入本级财政预算", .duty⟩
theorem rule_175780ba3bc3_8 (e : Evidence) :
    review check_175780ba3bc3_8 e = finding check_175780ba3bc3_8.role true ↔ e.sameCase = true ∧
    e.identity check_175780ba3bc3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_175780ba3bc3_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_175780ba3bc3_8.office check_175780ba3bc3_8.remit = .yes :=
  seen_iff check_175780ba3bc3_8 e
example : tests check_175780ba3bc3_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第九条（节选）　花垣县人民政府应当定期向本级人民代表大会常务委员会和上一级人民政府报告本条例的实施情况。
机构身份与应办事项记录
-/
def check_175780ba3bc3_9 : Rule :=
  ⟨"花垣县人民政府", "定期向本级人民代表大会常务委员会和上一级人民政府报告本条例的实施情况", .duty⟩
theorem rule_175780ba3bc3_9 (e : Evidence) :
    review check_175780ba3bc3_9 e = finding check_175780ba3bc3_9.role true ↔ e.sameCase = true ∧
    e.identity check_175780ba3bc3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_175780ba3bc3_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_175780ba3bc3_9.office check_175780ba3bc3_9.remit = .yes :=
  seen_iff check_175780ba3bc3_9 e
example : tests check_175780ba3bc3_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十三条（节选）　州、花垣县人民政府文物主管部门应当加强对文物保护单位和其他不可移动文物的普查、登记、建档及管理，编制文物保护单位的保护规划。
机构身份与应办事项记录
-/
def check_175780ba3bc3_23 : Rule :=
  ⟨"州、花垣县人民政府文物主管部门", "加强对文物保护单位和其他不可移动文物的普查、登记、建档及管理，编制文物保护单位的保护规划", .duty⟩
theorem rule_175780ba3bc3_23 (e : Evidence) :
    review check_175780ba3bc3_23 e = finding check_175780ba3bc3_23.role true ↔ e.sameCase = true ∧
    e.identity check_175780ba3bc3_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_175780ba3bc3_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_175780ba3bc3_23.office check_175780ba3bc3_23.remit = .yes :=
  seen_iff check_175780ba3bc3_23 e
example : tests check_175780ba3bc3_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十七条（节选）　花垣县人民政府应当加强对与边城历史文化名镇密切相关的自然地貌、水系的保护，并开展公共绿化。
机构身份与应办事项记录
-/
def check_175780ba3bc3_27 : Rule :=
  ⟨"花垣县人民政府", "加强对与边城历史文化名镇密切相关的自然地貌、水系的保护，并开展公共绿化", .duty⟩
theorem rule_175780ba3bc3_27 (e : Evidence) :
    review check_175780ba3bc3_27 e = finding check_175780ba3bc3_27.role true ↔ e.sameCase = true ∧
    e.identity check_175780ba3bc3_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_175780ba3bc3_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_175780ba3bc3_27.office check_175780ba3bc3_27.remit = .yes :=
  seen_iff check_175780ba3bc3_27 e
example : tests check_175780ba3bc3_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十八条（节选）　花垣县交通运输主管部门应当依法加强清水江河段游船和渡船的管理，维护航行秩序。
机构身份与应办事项记录
-/
def check_175780ba3bc3_28 : Rule :=
  ⟨"花垣县交通运输主管部门", "依法加强清水江河段游船和渡船的管理，维护航行秩序", .duty⟩
theorem rule_175780ba3bc3_28 (e : Evidence) :
    review check_175780ba3bc3_28 e = finding check_175780ba3bc3_28.role true ↔ e.sameCase = true ∧
    e.identity check_175780ba3bc3_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_175780ba3bc3_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_175780ba3bc3_28.office check_175780ba3bc3_28.remit = .yes :=
  seen_iff check_175780ba3bc3_28 e
example : tests check_175780ba3bc3_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
