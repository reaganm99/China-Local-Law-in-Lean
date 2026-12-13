import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第七条（节选）　各节能监督管理部门负责编制各自职责范围内的节能规划和年度节能计划，并按照规定报批后组织实施，节能规划和年度节能计划应当及时报送同级发展和改革部门。
适用语境与履行义务
-/
def check_42a2ead5104d_7 : Rule :=
  ⟨"各节能监督管理部门负责编制各自职责范围内的节能规划和年度节能计划，并按照规定报批后组织实施", "节能规划和年度节能计划", "", "及时报送同级发展和改革部门", .duty⟩
theorem rule_42a2ead5104d_7 (e : Evidence) :
    review check_42a2ead5104d_7 e = outcome check_42a2ead5104d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_42a2ead5104d_7.context = .yes ∧ e.party check_42a2ead5104d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42a2ead5104d_7.action = .yes ∧ qualification check_42a2ead5104d_7 e = .yes :=
  review_iff check_42a2ead5104d_7 e
example : tests check_42a2ead5104d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二条（节选）　在巴马盘阳河流域生态环境保护范围内，从事生态环境保护、生产经营、养生、旅游以及开发建设等活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_43f787d9297f_2 : Rule :=
  ⟨"在巴马盘阳河流域生态环境保护范围内，从事生态环境保护、生产经营、养生、旅游以及开发建设等活动的单位和个人", "在巴马盘阳河流域生态环境保护范围内，从事生态环境保护、生产经营、养生、旅游以及开发建设等活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_43f787d9297f_2 (e : Evidence) :
    review check_43f787d9297f_2 e = outcome check_43f787d9297f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_2.context = .yes ∧ e.party check_43f787d9297f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_2.action = .yes ∧ qualification check_43f787d9297f_2 e = .yes :=
  review_iff check_43f787d9297f_2 e
example : tests check_43f787d9297f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五条（节选）　巴马盘阳河流域生态环境保护应当坚持统筹规划、保护为主、科学利用、严格管理、公众参与的原则。
适用语境与履行义务
-/
def check_43f787d9297f_5 : Rule :=
  ⟨"巴马盘阳河流域生态环境保护", "巴马盘阳河流域生态环境保护", "", "坚持统筹规划、保护为主、科学利用、严格管理、公众参与的原则", .duty⟩
theorem rule_43f787d9297f_5 (e : Evidence) :
    review check_43f787d9297f_5 e = outcome check_43f787d9297f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_5.context = .yes ∧ e.party check_43f787d9297f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_5.action = .yes ∧ qualification check_43f787d9297f_5 e = .yes :=
  review_iff check_43f787d9297f_5 e
example : tests check_43f787d9297f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十四条（节选）　巴马盘阳河流域养生者协会等社会组织，应当配合当地人民政府及其有关主管部门开展生态环境保护工作。
适用语境与履行义务
-/
def check_43f787d9297f_14 : Rule :=
  ⟨"巴马盘阳河流域养生者协会等社会组织", "巴马盘阳河流域养生者协会等社会组织", "", "配合当地人民政府及其有关主管部门开展生态环境保护工作", .duty⟩
theorem rule_43f787d9297f_14 (e : Evidence) :
    review check_43f787d9297f_14 e = outcome check_43f787d9297f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_14.context = .yes ∧ e.party check_43f787d9297f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_14.action = .yes ∧ qualification check_43f787d9297f_14 e = .yes :=
  review_iff check_43f787d9297f_14 e
example : tests check_43f787d9297f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十六条（节选）　巴马盘阳河流域生态环境保护总体规划应当根据流域保护范围的生态功能、水资源状况、空气质量、地方经济和社会发展状况等科学合理编制，明确重点保护区域和一般保护区域的保护目标、任务、保障措施、污染防治措施等，并与城乡规划、土地利用总体规划、旅游发展规划等相衔接。
适用语境与履行义务
-/
def check_43f787d9297f_16 : Rule :=
  ⟨"巴马盘阳河流域生态环境保护总体规划", "巴马盘阳河流域生态环境保护总体规划", "", "根据流域保护范围的生态功能、水资源状况、空气质量、地方经济和社会发展状况等科学合理编制，明确重点保护区域和一般保护区域的保护目标、任务、保障措施、污染防治措施等，并与城乡规划、土地利用总体规划、旅游发展规划等相衔接", .duty⟩
theorem rule_43f787d9297f_16 (e : Evidence) :
    review check_43f787d9297f_16 e = outcome check_43f787d9297f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_16.context = .yes ∧ e.party check_43f787d9297f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_16.action = .yes ∧ qualification check_43f787d9297f_16 e = .yes :=
  review_iff check_43f787d9297f_16 e
example : tests check_43f787d9297f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十九条（节选）　巴马盘阳河流域河流实行跨界交接断面水质责任制，巴马盘阳河流域县级人民政府应当对出界断面水质负责。
适用语境与履行义务
-/
def check_43f787d9297f_19 : Rule :=
  ⟨"巴马盘阳河流域河流实行跨界交接断面水质责任制", "巴马盘阳河流域县级人民政府", "", "对出界断面水质负责", .duty⟩
theorem rule_43f787d9297f_19 (e : Evidence) :
    review check_43f787d9297f_19 e = outcome check_43f787d9297f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_19.context = .yes ∧ e.party check_43f787d9297f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_19.action = .yes ∧ qualification check_43f787d9297f_19 e = .yes :=
  review_iff check_43f787d9297f_19 e
example : tests check_43f787d9297f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十七条（节选）　巴马盘阳河流域县级人民政府应当加强固体废弃物排放管理，扶持和指导巴马盘阳河干流、主要支流沿岸的乡镇、村庄、居民集中区按照相关标准，建设生活垃圾分类收集、集中转运、无害化处置设施。
适用语境与履行义务
-/
def check_43f787d9297f_27 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府", "巴马盘阳河流域县级人民政府", "", "加强固体废弃物排放管理，扶持和指导巴马盘阳河干流、主要支流沿岸的乡镇、村庄、居民集中区按照相关标准，建设生活垃圾分类收集、集中转运、无害化处置设施", .duty⟩
theorem rule_43f787d9297f_27 (e : Evidence) :
    review check_43f787d9297f_27 e = outcome check_43f787d9297f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_27.context = .yes ∧ e.party check_43f787d9297f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_27.action = .yes ∧ qualification check_43f787d9297f_27 e = .yes :=
  review_iff check_43f787d9297f_27 e
example : tests check_43f787d9297f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十三条（节选）　巴马盘阳河流域县级人民政府及其有关主管部门应当加强对地下河水体的保护和监督检查。
适用语境与履行义务
-/
def check_43f787d9297f_33 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府及其有关主管部门", "巴马盘阳河流域县级人民政府及其有关主管部门", "", "加强对地下河水体的保护和监督检查", .duty⟩
theorem rule_43f787d9297f_33 (e : Evidence) :
    review check_43f787d9297f_33 e = outcome check_43f787d9297f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_33.context = .yes ∧ e.party check_43f787d9297f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_33.action = .yes ∧ qualification check_43f787d9297f_33 e = .yes :=
  review_iff check_43f787d9297f_33 e
example : tests check_43f787d9297f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十六条（节选）　经批准在巴马盘阳河流域生态环境保护范围内从事道路、水利和电力等工程作业的，建设单位应当采取有效措施，将对水体、山体和依附山体植被的破坏控制到最低限度，边施工边恢复，严格履行治理义务。
适用语境与履行义务
-/
def check_43f787d9297f_46 : Rule :=
  ⟨"经批准在巴马盘阳河流域生态环境保护范围内从事道路、水利和电力等工程作业的", "建设单位", "", "采取有效措施，将对水体、山体和依附山体植被的破坏控制到最低限度，边施工边恢复，严格履行治理义务", .duty⟩
theorem rule_43f787d9297f_46 (e : Evidence) :
    review check_43f787d9297f_46 e = outcome check_43f787d9297f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_46.context = .yes ∧ e.party check_43f787d9297f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_46.action = .yes ∧ qualification check_43f787d9297f_46 e = .yes :=
  review_iff check_43f787d9297f_46 e
example : tests check_43f787d9297f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十二条（节选）　在巴马盘阳河流域生态环境保护范围内，禁止种植不利于涵养水源的树种。
适用语境与禁止行为
-/
def check_43f787d9297f_52 : Rule :=
  ⟨"在巴马盘阳河流域生态环境保护范围内", "在巴马盘阳河流域生态环境保护范围内", "", "种植不利于涵养水源的树种", .ban⟩
theorem rule_43f787d9297f_52 (e : Evidence) :
    review check_43f787d9297f_52 e = outcome check_43f787d9297f_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_52.context = .yes ∧ e.party check_43f787d9297f_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_52.action = .yes ∧ qualification check_43f787d9297f_52 e = .yes :=
  review_iff check_43f787d9297f_52 e
example : tests check_43f787d9297f_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第九条（节选）　广播电台、电视台应当建立健全防范虚假新闻的审查制度。
适用语境与履行义务
-/
def check_8980488282e3_9 : Rule :=
  ⟨"广播电台、电视台", "广播电台、电视台", "", "建立健全防范虚假新闻的审查制度", .duty⟩
theorem rule_8980488282e3_9 (e : Evidence) :
    review check_8980488282e3_9 e = outcome check_8980488282e3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8980488282e3_9.context = .yes ∧ e.party check_8980488282e3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8980488282e3_9.action = .yes ∧ qualification check_8980488282e3_9 e = .yes :=
  review_iff check_8980488282e3_9 e
example : tests check_8980488282e3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十条（节选）　广播电台、电视台应当遵守商业广告审查和播放管理制度。
适用语境与履行义务
-/
def check_8980488282e3_10 : Rule :=
  ⟨"广播电台、电视台", "广播电台、电视台", "", "遵守商业广告审查和播放管理制度", .duty⟩
theorem rule_8980488282e3_10 (e : Evidence) :
    review check_8980488282e3_10 e = outcome check_8980488282e3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8980488282e3_10.context = .yes ∧ e.party check_8980488282e3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8980488282e3_10.action = .yes ∧ qualification check_8980488282e3_10 e = .yes :=
  review_iff check_8980488282e3_10 e
example : tests check_8980488282e3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十二条（节选）　广播电视传输运营服务提供者应当向社会公布其业务种类、服务范围、服务时限、资费标准，并在用户知情、自愿的前提下与其以书面或者其他形式签订协议，明确双方的权利和义务。
适用语境与履行义务
-/
def check_8980488282e3_22 : Rule :=
  ⟨"广播电视传输运营服务提供者", "广播电视传输运营服务提供者", "", "向社会公布其业务种类、服务范围、服务时限、资费标准，并在用户知情、自愿的前提下与其以书面或者其他形式签订协议，明确双方的权利和义务", .duty⟩
theorem rule_8980488282e3_22 (e : Evidence) :
    review check_8980488282e3_22 e = outcome check_8980488282e3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8980488282e3_22.context = .yes ∧ e.party check_8980488282e3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8980488282e3_22.action = .yes ∧ qualification check_8980488282e3_22 e = .yes :=
  review_iff check_8980488282e3_22 e
example : tests check_8980488282e3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第六条（节选）　从事建设工程经营活动，必须遵循公平、等价有偿、诚实信用的原则。
适用语境与履行义务
-/
def check_6dcfe50c32d3_6 : Rule :=
  ⟨"从事建设工程经营活动", "从事建设工程经营活动", "", "遵循公平、等价有偿、诚实信用的原则", .duty⟩
theorem rule_6dcfe50c32d3_6 (e : Evidence) :
    review check_6dcfe50c32d3_6 e = outcome check_6dcfe50c32d3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_6.context = .yes ∧ e.party check_6dcfe50c32d3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_6.action = .yes ∧ qualification check_6dcfe50c32d3_6 e = .yes :=
  review_iff check_6dcfe50c32d3_6 e
example : tests check_6dcfe50c32d3_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十一条（节选）　发包方不得以承包方垫资施工作为发包条件。
适用语境与禁止行为
-/
def check_6dcfe50c32d3_11 : Rule :=
  ⟨"发包方", "发包方", "", "以承包方垫资施工作为发包条件", .ban⟩
theorem rule_6dcfe50c32d3_11 (e : Evidence) :
    review check_6dcfe50c32d3_11 e = outcome check_6dcfe50c32d3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_11.context = .yes ∧ e.party check_6dcfe50c32d3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_11.action = .yes ∧ qualification check_6dcfe50c32d3_11 e = .yes :=
  review_iff check_6dcfe50c32d3_11 e
example : tests check_6dcfe50c32d3_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十六条（节选）　发包方及其工作人员不得在建设工程发包中收受贿赂或者以其他非法手段谋取不正当的利益。
适用语境与禁止行为
-/
def check_6dcfe50c32d3_16 : Rule :=
  ⟨"发包方及其工作人员", "发包方及其工作人员", "", "在建设工程发包中收受贿赂或者以其他非法手段谋取不正当的利益", .ban⟩
theorem rule_6dcfe50c32d3_16 (e : Evidence) :
    review check_6dcfe50c32d3_16 e = outcome check_6dcfe50c32d3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_16.context = .yes ∧ e.party check_6dcfe50c32d3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_16.action = .yes ∧ qualification check_6dcfe50c32d3_16 e = .yes :=
  review_iff check_6dcfe50c32d3_16 e
example : tests check_6dcfe50c32d3_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十七条（节选）　承包方应当按照其资质等级和经营范围承包建设工程。
适用语境与履行义务
-/
def check_6dcfe50c32d3_17 : Rule :=
  ⟨"承包方", "承包方", "", "按照其资质等级和经营范围承包建设工程", .duty⟩
theorem rule_6dcfe50c32d3_17 (e : Evidence) :
    review check_6dcfe50c32d3_17 e = outcome check_6dcfe50c32d3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_17.context = .yes ∧ e.party check_6dcfe50c32d3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_17.action = .yes ∧ qualification check_6dcfe50c32d3_17 e = .yes :=
  review_iff check_6dcfe50c32d3_17 e
example : tests check_6dcfe50c32d3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十条（节选）　承包方及其工作人员不得利用贿赂或者其他非法手段承包建设工程。
适用语境与禁止行为
-/
def check_6dcfe50c32d3_20 : Rule :=
  ⟨"承包方及其工作人员", "承包方及其工作人员", "", "利用贿赂或者其他非法手段承包建设工程", .ban⟩
theorem rule_6dcfe50c32d3_20 (e : Evidence) :
    review check_6dcfe50c32d3_20 e = outcome check_6dcfe50c32d3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_20.context = .yes ∧ e.party check_6dcfe50c32d3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_20.action = .yes ∧ qualification check_6dcfe50c32d3_20 e = .yes :=
  review_iff check_6dcfe50c32d3_20 e
example : tests check_6dcfe50c32d3_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十三条（节选）　从事建设工程咨询的机构不得同时接受招标方和投标方对同一建设工程的咨询委托。
适用语境与禁止行为
-/
def check_6dcfe50c32d3_23 : Rule :=
  ⟨"从事建设工程咨询的机构", "从事建设工程咨询的机构", "", "同时接受招标方和投标方对同一建设工程的咨询委托", .ban⟩
theorem rule_6dcfe50c32d3_23 (e : Evidence) :
    review check_6dcfe50c32d3_23 e = outcome check_6dcfe50c32d3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_23.context = .yes ∧ e.party check_6dcfe50c32d3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_23.action = .yes ∧ qualification check_6dcfe50c32d3_23 e = .yes :=
  review_iff check_6dcfe50c32d3_23 e
example : tests check_6dcfe50c32d3_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十四条（节选）　从事建设工程招标投标代理的机构，应当严格执行国家和自治区有关建设工程招标投标管理的规定。
适用语境与履行义务
-/
def check_6dcfe50c32d3_24 : Rule :=
  ⟨"从事建设工程招标投标代理的机构", "从事建设工程招标投标代理的机构", "", "严格执行国家和自治区有关建设工程招标投标管理的规定", .duty⟩
theorem rule_6dcfe50c32d3_24 (e : Evidence) :
    review check_6dcfe50c32d3_24 e = outcome check_6dcfe50c32d3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_24.context = .yes ∧ e.party check_6dcfe50c32d3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_24.action = .yes ∧ qualification check_6dcfe50c32d3_24 e = .yes :=
  review_iff check_6dcfe50c32d3_24 e
example : tests check_6dcfe50c32d3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十五条（节选）　因中介服务机构的过错造成委托方损失的，中介服务机构应当承担赔偿责任。
适用语境与履行义务
-/
def check_6dcfe50c32d3_25 : Rule :=
  ⟨"因中介服务机构的过错造成委托方损失的", "中介服务机构", "", "承担赔偿责任", .duty⟩
theorem rule_6dcfe50c32d3_25 (e : Evidence) :
    review check_6dcfe50c32d3_25 e = outcome check_6dcfe50c32d3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_25.context = .yes ∧ e.party check_6dcfe50c32d3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_25.action = .yes ∧ qualification check_6dcfe50c32d3_25 e = .yes :=
  review_iff check_6dcfe50c32d3_25 e
example : tests check_6dcfe50c32d3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十六条（节选）　从事建设工程经营活动的双方当事人之间应当依法签订书面合同。
限定方式与履行义务
-/
def check_6dcfe50c32d3_26 : Rule :=
  ⟨"从事建设工程经营活动的双方当事人之间", "从事建设工程经营活动的双方当事人之间", "依法", "签订书面合同", .duty⟩
theorem rule_6dcfe50c32d3_26 (e : Evidence) :
    review check_6dcfe50c32d3_26 e = outcome check_6dcfe50c32d3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_26.context = .yes ∧ e.party check_6dcfe50c32d3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_26.action = .yes ∧ qualification check_6dcfe50c32d3_26 e = .yes :=
  review_iff check_6dcfe50c32d3_26 e
example : tests check_6dcfe50c32d3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十九条（节选）　建设工程的标底价、投标报价、承包合同价、工程结算价必须符合国家和自治区有关规定。
适用语境与履行义务
-/
def check_6dcfe50c32d3_29 : Rule :=
  ⟨"建设工程的标底价、投标报价、承包合同价、工程结算价", "建设工程的标底价、投标报价、承包合同价、工程结算价", "", "符合国家和自治区有关规定", .duty⟩
theorem rule_6dcfe50c32d3_29 (e : Evidence) :
    review check_6dcfe50c32d3_29 e = outcome check_6dcfe50c32d3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_29.context = .yes ∧ e.party check_6dcfe50c32d3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_29.action = .yes ∧ qualification check_6dcfe50c32d3_29 e = .yes :=
  review_iff check_6dcfe50c32d3_29 e
example : tests check_6dcfe50c32d3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十七条（节选）　工程勘察设计单位编制的工程勘察设计文件、计算机软件及其所持有的专利、专有技术等知识产权受法律保护，其他任何单位和个人不得剽窃、抄袭。
适用语境与禁止行为
-/
def check_992dd5d68951_27 : Rule :=
  ⟨"工程勘察设计单位编制的工程勘察设计文件、计算机软件及其所持有的专利、专有技术等知识产权受法律保护", "其他任何单位和个人", "", "剽窃、抄袭", .ban⟩
theorem rule_992dd5d68951_27 (e : Evidence) :
    review check_992dd5d68951_27 e = outcome check_992dd5d68951_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_992dd5d68951_27.context = .yes ∧ e.party check_992dd5d68951_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_992dd5d68951_27.action = .yes ∧ qualification check_992dd5d68951_27 e = .yes :=
  review_iff check_992dd5d68951_27 e
example : tests check_992dd5d68951_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十三条（节选）　业主不得要求施工单位在工程中使用不符合有关工程技术标准、设计文件和合同要求的建筑材料、构配件、设备。
适用语境与禁止行为
-/
def check_e8d6f1c2289c_13 : Rule :=
  ⟨"业主", "业主", "", "要求施工单位在工程中使用不符合有关工程技术标准、设计文件和合同要求的建筑材料、构配件、设备", .ban⟩
theorem rule_e8d6f1c2289c_13 (e : Evidence) :
    review check_e8d6f1c2289c_13 e = outcome check_e8d6f1c2289c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d6f1c2289c_13.context = .yes ∧ e.party check_e8d6f1c2289c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d6f1c2289c_13.action = .yes ∧ qualification check_e8d6f1c2289c_13 e = .yes :=
  review_iff check_e8d6f1c2289c_13 e
example : tests check_e8d6f1c2289c_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三十一条（节选）　在工程保修期满后14日内，应当将保修金及其银行存款利息退还施工单位。
适用语境与履行义务
-/
def check_e8d6f1c2289c_31 : Rule :=
  ⟨"在工程保修期满后14日内", "在工程保修期满后14日内", "", "将保修金及其银行存款利息退还施工单位", .duty⟩
theorem rule_e8d6f1c2289c_31 (e : Evidence) :
    review check_e8d6f1c2289c_31 e = outcome check_e8d6f1c2289c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d6f1c2289c_31.context = .yes ∧ e.party check_e8d6f1c2289c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d6f1c2289c_31.action = .yes ∧ qualification check_e8d6f1c2289c_31 e = .yes :=
  review_iff check_e8d6f1c2289c_31 e
example : tests check_e8d6f1c2289c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三条（节选）　开发区应当坚持新发展理念，遵循改革创新、规划引领、集聚集约、科技支撑、差异化和高质量发展原则，加强新兴产业培育发展和传统产业改造升级，建设成为新型工业化发展的引领区、高水平营商环境的示范区、大众创业万众创新的集聚区、深化改革开放和体制机制创新的先行区，带动地区经济社会发展。
适用语境与履行义务
-/
def check_be749c895b3d_3 : Rule :=
  ⟨"开发区", "开发区", "", "坚持新发展理念，遵循改革创新、规划引领、集聚集约、科技支撑、差异化和高质量发展原则，加强新兴产业培育发展和传统产业改造升级，建设成为新型工业化发展的引领区、高水平营商环境的示范区、大众创业万众创新的集聚区、深化改革开放和体制机制创新的先行区，带动地区经济社会发展", .duty⟩
theorem rule_be749c895b3d_3 (e : Evidence) :
    review check_be749c895b3d_3 e = outcome check_be749c895b3d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_3.context = .yes ∧ e.party check_be749c895b3d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_3.action = .yes ∧ qualification check_be749c895b3d_3 e = .yes :=
  review_iff check_be749c895b3d_3 e
example : tests check_be749c895b3d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五条（节选）　自治区人民政府应当建立开发区统一协调机制，推动开发区协调发展，形成有特色、差异化的发展格局，避免同质化、低水平竞争。
适用语境与履行义务
-/
def check_be749c895b3d_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立开发区统一协调机制，推动开发区协调发展，形成有特色、差异化的发展格局，避免同质化、低水平竞争", .duty⟩
theorem rule_be749c895b3d_5 (e : Evidence) :
    review check_be749c895b3d_5 e = outcome check_be749c895b3d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_5.context = .yes ∧ e.party check_be749c895b3d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_5.action = .yes ∧ qualification check_be749c895b3d_5 e = .yes :=
  review_iff check_be749c895b3d_5 e
example : tests check_be749c895b3d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十三条（节选）　开发区可以探索实行本条例第二十条、第二十一条、第二十二条规定的多种管理模式混合运行的管理体制机制。
适用语境与选择办理
-/
def check_be749c895b3d_23 : Rule :=
  ⟨"开发区", "开发区", "", "探索实行本条例第二十条、第二十一条、第二十二条规定的多种管理模式混合运行的管理体制机制", .choice⟩
theorem rule_be749c895b3d_23 (e : Evidence) :
    review check_be749c895b3d_23 e = outcome check_be749c895b3d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_23.context = .yes ∧ e.party check_be749c895b3d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_23.action = .yes ∧ qualification check_be749c895b3d_23 e = .yes :=
  review_iff check_be749c895b3d_23 e
example : tests check_be749c895b3d_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十三条（节选）　开发区应当坚持绿色发展理念，构建绿色产业体系和空间格局，完善生态环境保护设施和措施，推进产业和城市一体化生态新城建设。
适用语境与履行义务
-/
def check_be749c895b3d_33 : Rule :=
  ⟨"开发区", "开发区", "", "坚持绿色发展理念，构建绿色产业体系和空间格局，完善生态环境保护设施和措施，推进产业和城市一体化生态新城建设", .duty⟩
theorem rule_be749c895b3d_33 (e : Evidence) :
    review check_be749c895b3d_33 e = outcome check_be749c895b3d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_33.context = .yes ∧ e.party check_be749c895b3d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_33.action = .yes ∧ qualification check_be749c895b3d_33 e = .yes :=
  review_iff check_be749c895b3d_33 e
example : tests check_be749c895b3d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十五条（节选）　自治区人民政府有关行政主管部门应当就开发区有关审批事项制定容缺受理政务服务事项清单。
适用语境与履行义务
-/
def check_be749c895b3d_45 : Rule :=
  ⟨"自治区人民政府有关行政主管部门", "自治区人民政府有关行政主管部门", "", "就开发区有关审批事项制定容缺受理政务服务事项清单", .duty⟩
theorem rule_be749c895b3d_45 (e : Evidence) :
    review check_be749c895b3d_45 e = outcome check_be749c895b3d_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_45.context = .yes ∧ e.party check_be749c895b3d_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_45.action = .yes ∧ qualification check_be749c895b3d_45 e = .yes :=
  review_iff check_be749c895b3d_45 e
example : tests check_be749c895b3d_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十二条（节选）　任何国家机关及其工作人员不得滥用职权干扰开发区管理机构正常行使管理职权。
适用语境与禁止行为
-/
def check_be749c895b3d_52 : Rule :=
  ⟨"任何国家机关及其工作人员", "任何国家机关及其工作人员", "", "滥用职权干扰开发区管理机构正常行使管理职权", .ban⟩
theorem rule_be749c895b3d_52 (e : Evidence) :
    review check_be749c895b3d_52 e = outcome check_be749c895b3d_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_52.context = .yes ∧ e.party check_be749c895b3d_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_52.action = .yes ∧ qualification check_be749c895b3d_52 e = .yes :=
  review_iff check_be749c895b3d_52 e
example : tests check_be749c895b3d_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十三条（节选）　开发区应当建立健全投诉举报协调机制，受理并及时处理企业和投资者反映的诉求以及对各类违法、违规行为的投诉和举报。
适用语境与履行义务
-/
def check_be749c895b3d_53 : Rule :=
  ⟨"开发区", "开发区", "", "建立健全投诉举报协调机制，受理并及时处理企业和投资者反映的诉求以及对各类违法、违规行为的投诉和举报", .duty⟩
theorem rule_be749c895b3d_53 (e : Evidence) :
    review check_be749c895b3d_53 e = outcome check_be749c895b3d_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_53.context = .yes ∧ e.party check_be749c895b3d_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_53.action = .yes ∧ qualification check_be749c895b3d_53 e = .yes :=
  review_iff check_be749c895b3d_53 e
example : tests check_be749c895b3d_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第六条（节选）　机关、团体、企业事业组织和乡镇人民政府、街道办事处应当按照规定，配合做好本单位和本行政区域的征兵工作。
适用语境与履行义务
-/
def check_e77a4d17dba5_6 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府、街道办事处", "机关、团体、企业事业组织和乡镇人民政府、街道办事处", "", "按照规定，配合做好本单位和本行政区域的征兵工作", .duty⟩
theorem rule_e77a4d17dba5_6 (e : Evidence) :
    review check_e77a4d17dba5_6 e = outcome check_e77a4d17dba5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_6.context = .yes ∧ e.party check_e77a4d17dba5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_6.action = .yes ∧ qualification check_e77a4d17dba5_6 e = .yes :=
  review_iff check_e77a4d17dba5_6 e
example : tests check_e77a4d17dba5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十条（节选）　新闻媒体应当配合开展公益性征兵宣传。
适用语境与履行义务
-/
def check_e77a4d17dba5_10 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "配合开展公益性征兵宣传", .duty⟩
theorem rule_e77a4d17dba5_10 (e : Evidence) :
    review check_e77a4d17dba5_10 e = outcome check_e77a4d17dba5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_10.context = .yes ∧ e.party check_e77a4d17dba5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_10.action = .yes ∧ qualification check_e77a4d17dba5_10 e = .yes :=
  review_iff check_e77a4d17dba5_10 e
example : tests check_e77a4d17dba5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第七条（节选）　县级以上精神文明建设工作机构、县级以上人民政府民政部门、各级共产主义青年团应当组织做好志愿服务公益宣传工作。
适用语境与履行义务
-/
def check_36cb7aec25a5_7 : Rule :=
  ⟨"县级以上精神文明建设工作机构、县级以上人民政府民政部门、各级共产主义青年团", "县级以上精神文明建设工作机构、县级以上人民政府民政部门、各级共产主义青年团", "", "组织做好志愿服务公益宣传工作", .duty⟩
theorem rule_36cb7aec25a5_7 (e : Evidence) :
    review check_36cb7aec25a5_7 e = outcome check_36cb7aec25a5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_7.context = .yes ∧ e.party check_36cb7aec25a5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_7.action = .yes ∧ qualification check_36cb7aec25a5_7 e = .yes :=
  review_iff check_36cb7aec25a5_7 e
example : tests check_36cb7aec25a5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十一条（节选）　参加有执业资格要求的志愿服务活动，志愿者应当具有相应的执业资格证书。
适用语境与履行义务
-/
def check_36cb7aec25a5_11 : Rule :=
  ⟨"参加有执业资格要求的志愿服务活动", "志愿者", "", "具有相应的执业资格证书", .duty⟩
theorem rule_36cb7aec25a5_11 (e : Evidence) :
    review check_36cb7aec25a5_11 e = outcome check_36cb7aec25a5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_11.context = .yes ∧ e.party check_36cb7aec25a5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_11.action = .yes ∧ qualification check_36cb7aec25a5_11 e = .yes :=
  review_iff check_36cb7aec25a5_11 e
example : tests check_36cb7aec25a5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十一条（节选）　自治区、设区的市、县（市、区）志愿服务联合会、青年志愿者协会等区域性志愿服务组织、志愿服务行业组织，应当发挥桥梁纽带作用，培育、发展各类志愿服务组织，面向各行业、各领域吸纳团体会员、拓展分支机构，并做好相应的指导和服务。
适用语境与履行义务
-/
def check_36cb7aec25a5_21 : Rule :=
  ⟨"自治区、设区的市、县（市、区）志愿服务联合会、青年志愿者协会等区域性志愿服务组织、志愿服务行业组织", "自治区、设区的市、县（市、区）志愿服务联合会、青年志愿者协会等区域性志愿服务组织、志愿服务行业组织", "", "发挥桥梁纽带作用，培育、发展各类志愿服务组织，面向各行业、各领域吸纳团体会员、拓展分支机构，并做好相应的指导和服务", .duty⟩
theorem rule_36cb7aec25a5_21 (e : Evidence) :
    review check_36cb7aec25a5_21 e = outcome check_36cb7aec25a5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_21.context = .yes ∧ e.party check_36cb7aec25a5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_21.action = .yes ∧ qualification check_36cb7aec25a5_21 e = .yes :=
  review_iff check_36cb7aec25a5_21 e
example : tests check_36cb7aec25a5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十二条（节选）　高等学校、中等职业学校可以将学生参与志愿服务活动纳入实践学分管理。
适用语境与选择办理
-/
def check_36cb7aec25a5_32 : Rule :=
  ⟨"高等学校、中等职业学校", "高等学校、中等职业学校", "", "将学生参与志愿服务活动纳入实践学分管理", .choice⟩
theorem rule_36cb7aec25a5_32 (e : Evidence) :
    review check_36cb7aec25a5_32 e = outcome check_36cb7aec25a5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_32.context = .yes ∧ e.party check_36cb7aec25a5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_32.action = .yes ∧ qualification check_36cb7aec25a5_32 e = .yes :=
  review_iff check_36cb7aec25a5_32 e
example : tests check_36cb7aec25a5_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十三条（节选）　任何组织和个人发现志愿服务组织、志愿者在志愿服务活动中有违法行为，可以向民政部门、其他有关部门或者志愿服务行业组织投诉、举报。
适用语境与选择办理
-/
def check_36cb7aec25a5_33 : Rule :=
  ⟨"任何组织和个人发现志愿服务组织、志愿者在志愿服务活动中有违法行为", "任何组织和个人发现志愿服务组织、志愿者在志愿服务活动中有违法行为", "", "向民政部门、其他有关部门或者志愿服务行业组织投诉、举报", .choice⟩
theorem rule_36cb7aec25a5_33 (e : Evidence) :
    review check_36cb7aec25a5_33 e = outcome check_36cb7aec25a5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_33.context = .yes ∧ e.party check_36cb7aec25a5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_33.action = .yes ∧ qualification check_36cb7aec25a5_33 e = .yes :=
  review_iff check_36cb7aec25a5_33 e
example : tests check_36cb7aec25a5_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十五条（节选）　志愿服务活动组织方可以根据志愿服务需要，对志愿者本人所支出的必要的交通、餐饮、住宿、通讯等费用给予适当补贴。
适用语境与选择办理
-/
def check_36cb7aec25a5_45 : Rule :=
  ⟨"志愿服务活动组织方", "志愿服务活动组织方", "", "根据志愿服务需要，对志愿者本人所支出的必要的交通、餐饮、住宿、通讯等费用给予适当补贴", .choice⟩
theorem rule_36cb7aec25a5_45 (e : Evidence) :
    review check_36cb7aec25a5_45 e = outcome check_36cb7aec25a5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cb7aec25a5_45.context = .yes ∧ e.party check_36cb7aec25a5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cb7aec25a5_45.action = .yes ∧ qualification check_36cb7aec25a5_45 e = .yes :=
  review_iff check_36cb7aec25a5_45 e
example : tests check_36cb7aec25a5_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四条（节选）　扶贫开发应当坚持开发式扶贫方针，遵循实事求是、因地制宜、协调发展、分类指导、精准扶贫的原则，构建政府主导、社会参与和扶贫对象自力更生相结合的机制，坚持与实施乡村振兴战略、农业农村现代化建设、生态文明建设、城乡融合发展和美丽广西乡村建设相结合。
适用语境与履行义务
-/
def check_cc06983fe49c_4 : Rule :=
  ⟨"扶贫开发", "扶贫开发", "", "坚持开发式扶贫方针，遵循实事求是、因地制宜、协调发展、分类指导、精准扶贫的原则，构建政府主导、社会参与和扶贫对象自力更生相结合的机制，坚持与实施乡村振兴战略、农业农村现代化建设、生态文明建设、城乡融合发展和美丽广西乡村建设相结合", .duty⟩
theorem rule_cc06983fe49c_4 (e : Evidence) :
    review check_cc06983fe49c_4 e = outcome check_cc06983fe49c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_4.context = .yes ∧ e.party check_cc06983fe49c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_4.action = .yes ∧ qualification check_cc06983fe49c_4 e = .yes :=
  review_iff check_cc06983fe49c_4 e
example : tests check_cc06983fe49c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十五条（节选）　贫困村、贫困县应当按照国家和自治区规定的有关标准和程序识别认定。
适用语境与履行义务
-/
def check_cc06983fe49c_15 : Rule :=
  ⟨"贫困村、贫困县", "贫困村、贫困县", "", "按照国家和自治区规定的有关标准和程序识别认定", .duty⟩
theorem rule_cc06983fe49c_15 (e : Evidence) :
    review check_cc06983fe49c_15 e = outcome check_cc06983fe49c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_15.context = .yes ∧ e.party check_cc06983fe49c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_15.action = .yes ∧ qualification check_cc06983fe49c_15 e = .yes :=
  review_iff check_cc06983fe49c_15 e
example : tests check_cc06983fe49c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十九条（节选）　各级人民政府及有关部门应当支持配合建立健全标准统一、数据集中、服务下延、互联互通、信息共享、动态管理的扶贫信息管理系统。
适用语境与履行义务
-/
def check_cc06983fe49c_19 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "支持配合建立健全标准统一、数据集中、服务下延、互联互通、信息共享、动态管理的扶贫信息管理系统", .duty⟩
theorem rule_cc06983fe49c_19 (e : Evidence) :
    review check_cc06983fe49c_19 e = outcome check_cc06983fe49c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_19.context = .yes ∧ e.party check_cc06983fe49c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_19.action = .yes ∧ qualification check_cc06983fe49c_19 e = .yes :=
  review_iff check_cc06983fe49c_19 e
example : tests check_cc06983fe49c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十条（节选）　县级以上人民政府及其有关部门在推进扶贫开发过程中，应当加强生态环境保护，体现农村特点，彰显民族特色，保留乡村风貌，实现清洁环境、美化乡村、培育新风、造福群众的目标。
适用语境与履行义务
-/
def check_cc06983fe49c_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门在推进扶贫开发过程中", "县级以上人民政府及其有关部门在推进扶贫开发过程中", "", "加强生态环境保护，体现农村特点，彰显民族特色，保留乡村风貌，实现清洁环境、美化乡村、培育新风、造福群众的目标", .duty⟩
theorem rule_cc06983fe49c_40 (e : Evidence) :
    review check_cc06983fe49c_40 e = outcome check_cc06983fe49c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_40.context = .yes ∧ e.party check_cc06983fe49c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_40.action = .yes ∧ qualification check_cc06983fe49c_40 e = .yes :=
  review_iff check_cc06983fe49c_40 e
example : tests check_cc06983fe49c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十五条（节选）　定点扶贫和对口帮扶资金的使用应当尊重帮扶方的意愿，结合扶贫对象的实际需要，扶持扶贫对象脱贫。
适用语境与履行义务
-/
def check_cc06983fe49c_45 : Rule :=
  ⟨"定点扶贫和对口帮扶资金的使用", "定点扶贫和对口帮扶资金的使用", "", "尊重帮扶方的意愿，结合扶贫对象的实际需要，扶持扶贫对象脱贫", .duty⟩
theorem rule_cc06983fe49c_45 (e : Evidence) :
    review check_cc06983fe49c_45 e = outcome check_cc06983fe49c_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_45.context = .yes ∧ e.party check_cc06983fe49c_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_45.action = .yes ∧ qualification check_cc06983fe49c_45 e = .yes :=
  review_iff check_cc06983fe49c_45 e
example : tests check_cc06983fe49c_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十六条（节选）　社会捐赠扶贫开发资金和物资应当按照捐赠者的意愿安排使用，并及时向捐赠者反馈使用情况。
适用语境与履行义务
-/
def check_cc06983fe49c_46 : Rule :=
  ⟨"社会捐赠扶贫开发资金和物资", "社会捐赠扶贫开发资金和物资", "", "按照捐赠者的意愿安排使用，并及时向捐赠者反馈使用情况", .duty⟩
theorem rule_cc06983fe49c_46 (e : Evidence) :
    review check_cc06983fe49c_46 e = outcome check_cc06983fe49c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc06983fe49c_46.context = .yes ∧ e.party check_cc06983fe49c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc06983fe49c_46.action = .yes ∧ qualification check_cc06983fe49c_46 e = .yes :=
  review_iff check_cc06983fe49c_46 e
example : tests check_cc06983fe49c_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二条（节选）　在本自治区行政区域内从事技术开发、技术转让、技术咨询、技术服务、技术入股、技术承包等技术贸易活动和技术中介服务的公民、法人和其他组织，必须遵守本条例。
适用语境与履行义务
-/
def check_c787f8783220_2 : Rule :=
  ⟨"在本自治区行政区域内从事技术开发、技术转让、技术咨询、技术服务、技术入股、技术承包等技术贸易活动和技术中介服务的公民、法人和其他组织", "在本自治区行政区域内从事技术开发、技术转让、技术咨询、技术服务、技术入股、技术承包等技术贸易活动和技术中介服务的公民、法人和其他组织", "", "遵守本条例", .duty⟩
theorem rule_c787f8783220_2 (e : Evidence) :
    review check_c787f8783220_2 e = outcome check_c787f8783220_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_2.context = .yes ∧ e.party check_c787f8783220_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_2.action = .yes ∧ qualification check_c787f8783220_2 e = .yes :=
  review_iff check_c787f8783220_2 e
example : tests check_c787f8783220_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四条（节选）　从事技术贸易活动，应当遵循自愿平等、互利有偿、诚实信用、协调一致的原则，维护国家利益、社会公共利益和当事人的合法权益。
适用语境与履行义务
-/
def check_c787f8783220_4 : Rule :=
  ⟨"从事技术贸易活动", "从事技术贸易活动", "", "遵循自愿平等、互利有偿、诚实信用、协调一致的原则，维护国家利益、社会公共利益和当事人的合法权益", .duty⟩
theorem rule_c787f8783220_4 (e : Evidence) :
    review check_c787f8783220_4 e = outcome check_c787f8783220_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_4.context = .yes ∧ e.party check_c787f8783220_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_4.action = .yes ∧ qualification check_c787f8783220_4 e = .yes :=
  review_iff check_c787f8783220_4 e
example : tests check_c787f8783220_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十六条（节选）　技术贸易当事人不得利用广告或者其他方法，对技术商品作虚假和夸大宣传。
适用语境与禁止行为
-/
def check_c787f8783220_16 : Rule :=
  ⟨"技术贸易当事人", "技术贸易当事人", "", "利用广告或者其他方法，对技术商品作虚假和夸大宣传", .ban⟩
theorem rule_c787f8783220_16 (e : Evidence) :
    review check_c787f8783220_16 e = outcome check_c787f8783220_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_16.context = .yes ∧ e.party check_c787f8783220_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_16.action = .yes ∧ qualification check_c787f8783220_16 e = .yes :=
  review_iff check_c787f8783220_16 e
example : tests check_c787f8783220_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十条（节选）　技术合同的订立、变更和解除应当遵守《中华人民共和国民法典》的有关规定。
适用语境与履行义务
-/
def check_c787f8783220_20 : Rule :=
  ⟨"技术合同的订立、变更和解除", "技术合同的订立、变更和解除", "", "遵守《中华人民共和国民法典》的有关规定", .duty⟩
theorem rule_c787f8783220_20 (e : Evidence) :
    review check_c787f8783220_20 e = outcome check_c787f8783220_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_20.context = .yes ∧ e.party check_c787f8783220_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_20.action = .yes ∧ qualification check_c787f8783220_20 e = .yes :=
  review_iff check_c787f8783220_20 e
example : tests check_c787f8783220_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十二条（节选）　申请认定登记的技术合同，应当采用自治区技术市场主管机关制定的技术合同文本。
适用语境与履行义务
-/
def check_c787f8783220_22 : Rule :=
  ⟨"申请认定登记的技术合同", "申请认定登记的技术合同", "", "采用自治区技术市场主管机关制定的技术合同文本", .duty⟩
theorem rule_c787f8783220_22 (e : Evidence) :
    review check_c787f8783220_22 e = outcome check_c787f8783220_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_22.context = .yes ∧ e.party check_c787f8783220_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_22.action = .yes ∧ qualification check_c787f8783220_22 e = .yes :=
  review_iff check_c787f8783220_22 e
example : tests check_c787f8783220_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十三条（节选）　经登记的技术合同变更、解除或者被撤销、宣布无效时，应当向原登记机构办理变更登记或者注销登记手续。
适用语境与履行义务
-/
def check_c787f8783220_23 : Rule :=
  ⟨"经登记的技术合同变更、解除或者被撤销、宣布无效时", "经登记的技术合同变更、解除或者被撤销、宣布无效时", "", "向原登记机构办理变更登记或者注销登记手续", .duty⟩
theorem rule_c787f8783220_23 (e : Evidence) :
    review check_c787f8783220_23 e = outcome check_c787f8783220_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_23.context = .yes ∧ e.party check_c787f8783220_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_23.action = .yes ∧ qualification check_c787f8783220_23 e = .yes :=
  review_iff check_c787f8783220_23 e
example : tests check_c787f8783220_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十条（节选）　从事技术贸易活动的企业、事业单位、社会团体的技术贸易收入，必须统一使用经地方税务机关监制的普通发票，纳入本单位的财务管理。
适用语境与履行义务
-/
def check_c787f8783220_30 : Rule :=
  ⟨"从事技术贸易活动的企业、事业单位、社会团体的技术贸易收入", "从事技术贸易活动的企业、事业单位、社会团体的技术贸易收入", "", "统一使用经地方税务机关监制的普通发票，纳入本单位的财务管理", .duty⟩
theorem rule_c787f8783220_30 (e : Evidence) :
    review check_c787f8783220_30 e = outcome check_c787f8783220_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_30.context = .yes ∧ e.party check_c787f8783220_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_30.action = .yes ∧ qualification check_c787f8783220_30 e = .yes :=
  review_iff check_c787f8783220_30 e
example : tests check_c787f8783220_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十五条（节选）　各级技术市场主管机关，应当协助同级财政、审计、税务等部门加强对技术贸易机构的财务、纳税的管理和监督。
适用语境与履行义务
-/
def check_c787f8783220_35 : Rule :=
  ⟨"各级技术市场主管机关", "各级技术市场主管机关", "", "协助同级财政、审计、税务等部门加强对技术贸易机构的财务、纳税的管理和监督", .duty⟩
theorem rule_c787f8783220_35 (e : Evidence) :
    review check_c787f8783220_35 e = outcome check_c787f8783220_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c787f8783220_35.context = .yes ∧ e.party check_c787f8783220_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c787f8783220_35.action = .yes ∧ qualification check_c787f8783220_35 e = .yes :=
  review_iff check_c787f8783220_35 e
example : tests check_c787f8783220_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三条（节选）　投资促进工作应当坚持政府引导和市场主导相结合、做大总量和效益优先相结合、引进增量和升级存量相结合、招商引资和招才引智相结合、有序竞争和合作共赢相结合的原则。
适用语境与履行义务
-/
def check_589507efeda6_3 : Rule :=
  ⟨"投资促进工作", "投资促进工作", "", "坚持政府引导和市场主导相结合、做大总量和效益优先相结合、引进增量和升级存量相结合、招商引资和招才引智相结合、有序竞争和合作共赢相结合的原则", .duty⟩
theorem rule_589507efeda6_3 (e : Evidence) :
    review check_589507efeda6_3 e = outcome check_589507efeda6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_589507efeda6_3.context = .yes ∧ e.party check_589507efeda6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_589507efeda6_3.action = .yes ∧ qualification check_589507efeda6_3 e = .yes :=
  review_iff check_589507efeda6_3 e
example : tests check_589507efeda6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四条（节选）　县级以上人民政府应当加强对投资促进工作的领导，将投资促进工作列入重要议事日程，根据本行政区域产业发展规划和经济社会发展目标，明确投资促进工作的目标任务和重点方向，统筹推进、协调指导本行政区域投资促进工作。
适用语境与履行义务
-/
def check_589507efeda6_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对投资促进工作的领导，将投资促进工作列入重要议事日程，根据本行政区域产业发展规划和经济社会发展目标，明确投资促进工作的目标任务和重点方向，统筹推进、协调指导本行政区域投资促进工作", .duty⟩
theorem rule_589507efeda6_4 (e : Evidence) :
    review check_589507efeda6_4 e = outcome check_589507efeda6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_589507efeda6_4.context = .yes ∧ e.party check_589507efeda6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_589507efeda6_4.action = .yes ∧ qualification check_589507efeda6_4 e = .yes :=
  review_iff check_589507efeda6_4 e
example : tests check_589507efeda6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十条（节选）　县级以上人民政府负责投资促进工作的机构应当组织相关部门，根据国家产业发展趋势和本自治区经济社会发展需要，编制、发布重点投资产业（领域）指导目录，并向社会公布。
适用语境与履行义务
-/
def check_589507efeda6_10 : Rule :=
  ⟨"县级以上人民政府负责投资促进工作的机构", "县级以上人民政府负责投资促进工作的机构", "", "组织相关部门，根据国家产业发展趋势和本自治区经济社会发展需要，编制、发布重点投资产业（领域）指导目录，并向社会公布", .duty⟩
theorem rule_589507efeda6_10 (e : Evidence) :
    review check_589507efeda6_10 e = outcome check_589507efeda6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_589507efeda6_10.context = .yes ∧ e.party check_589507efeda6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_589507efeda6_10.action = .yes ∧ qualification check_589507efeda6_10 e = .yes :=
  review_iff check_589507efeda6_10 e
example : tests check_589507efeda6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十五条（节选）　各级人民政府以及有关部门树立正确的政绩观，在投资促进过程中承诺的投资条件，应当以书面形式予以明确。
适用语境与履行义务
-/
def check_589507efeda6_35 : Rule :=
  ⟨"各级人民政府以及有关部门树立正确的政绩观，在投资促进过程中承诺的投资条件", "各级人民政府以及有关部门树立正确的政绩观，在投资促进过程中承诺的投资条件", "", "以书面形式予以明确", .duty⟩
theorem rule_589507efeda6_35 (e : Evidence) :
    review check_589507efeda6_35 e = outcome check_589507efeda6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_589507efeda6_35.context = .yes ∧ e.party check_589507efeda6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_589507efeda6_35.action = .yes ∧ qualification check_589507efeda6_35 e = .yes :=
  review_iff check_589507efeda6_35 e
example : tests check_589507efeda6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十八条（节选）　县级以上人民政府应当规范重点投资项目考察论证程序，以产业发展前景、投资规模、经济效益、社会效益、带动能力、环境影响和安全生产等为关键指标，开展项目事前评价，精准对接需求，高效助推投资项目落地。
适用语境与履行义务
-/
def check_589507efeda6_38 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "规范重点投资项目考察论证程序，以产业发展前景、投资规模、经济效益、社会效益、带动能力、环境影响和安全生产等为关键指标，开展项目事前评价，精准对接需求，高效助推投资项目落地", .duty⟩
theorem rule_589507efeda6_38 (e : Evidence) :
    review check_589507efeda6_38 e = outcome check_589507efeda6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_589507efeda6_38.context = .yes ∧ e.party check_589507efeda6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_589507efeda6_38.action = .yes ∧ qualification check_589507efeda6_38 e = .yes :=
  review_iff check_589507efeda6_38 e
example : tests check_589507efeda6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二条（节选）　在本自治区行政区域内从事预防和减轻干旱灾害的活动，应当遵守本条例。
适用语境与履行义务
-/
def check_3c0ff846b905_2 : Rule :=
  ⟨"在本自治区行政区域内从事预防和减轻干旱灾害的活动", "在本自治区行政区域内从事预防和减轻干旱灾害的活动", "", "遵守本条例", .duty⟩
theorem rule_3c0ff846b905_2 (e : Evidence) :
    review check_3c0ff846b905_2 e = outcome check_3c0ff846b905_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_2.context = .yes ∧ e.party check_3c0ff846b905_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_2.action = .yes ∧ qualification check_3c0ff846b905_2 e = .yes :=
  review_iff check_3c0ff846b905_2 e
example : tests check_3c0ff846b905_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第八条（节选）　各级人民政府以及有关部门应当通过报刊、广播、电视、互联网等媒体和墙报、板报等方式开展干旱预防、抗旱节水、抗旱减灾知识的宣传和教育活动，推广抗旱新技术，普及干旱灾害防御知识，增强全社会抗旱减灾意识。
适用语境与履行义务
-/
def check_3c0ff846b905_8 : Rule :=
  ⟨"各级人民政府以及有关部门", "各级人民政府以及有关部门", "", "通过报刊、广播、电视、互联网等媒体和墙报、板报等方式开展干旱预防、抗旱节水、抗旱减灾知识的宣传和教育活动，推广抗旱新技术，普及干旱灾害防御知识，增强全社会抗旱减灾意识", .duty⟩
theorem rule_3c0ff846b905_8 (e : Evidence) :
    review check_3c0ff846b905_8 e = outcome check_3c0ff846b905_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_8.context = .yes ∧ e.party check_3c0ff846b905_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_8.action = .yes ∧ qualification check_3c0ff846b905_8 e = .yes :=
  review_iff check_3c0ff846b905_8 e
example : tests check_3c0ff846b905_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十七条（节选）　抗旱预案启动后，各级人民政府防汛抗旱指挥机构及其成员单位应当按照各自职责，组织开展抗旱减灾工作。
适用语境与履行义务
-/
def check_3c0ff846b905_17 : Rule :=
  ⟨"抗旱预案启动后", "各级人民政府防汛抗旱指挥机构及其成员单位", "", "按照各自职责，组织开展抗旱减灾工作", .duty⟩
theorem rule_3c0ff846b905_17 (e : Evidence) :
    review check_3c0ff846b905_17 e = outcome check_3c0ff846b905_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_17.context = .yes ∧ e.party check_3c0ff846b905_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_17.action = .yes ∧ qualification check_3c0ff846b905_17 e = .yes :=
  review_iff check_3c0ff846b905_17 e
example : tests check_3c0ff846b905_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十一条（节选）　发生特大干旱，严重危及城乡居民生活、生产用水安全，可能影响社会稳定的，自治区人民政府防汛抗旱指挥机构经自治区人民政府批准，可以宣布相关行政区域进入紧急抗旱期，采取紧急抗旱措施，并及时报告国家防汛抗旱总指挥部。
适用语境与选择办理
-/
def check_3c0ff846b905_21 : Rule :=
  ⟨"发生特大干旱，严重危及城乡居民生活、生产用水安全，可能影响社会稳定的，自治区人民政府防汛抗旱指挥机构经自治区人民政府批准", "发生特大干旱，严重危及城乡居民生活、生产用水安全，可能影响社会稳定的，自治区人民政府防汛抗旱指挥机构经自治区人民政府批准", "", "宣布相关行政区域进入紧急抗旱期，采取紧急抗旱措施，并及时报告国家防汛抗旱总指挥部", .choice⟩
theorem rule_3c0ff846b905_21 (e : Evidence) :
    review check_3c0ff846b905_21 e = outcome check_3c0ff846b905_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_21.context = .yes ∧ e.party check_3c0ff846b905_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_21.action = .yes ∧ qualification check_3c0ff846b905_21 e = .yes :=
  review_iff check_3c0ff846b905_21 e
example : tests check_3c0ff846b905_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十三条（节选）　干旱灾害频繁发生地的县、乡两级人民政府应当按照一专多能、专兼并存、行动快捷、保障有力的要求建立抗旱服务组织。
适用语境与履行义务
-/
def check_3c0ff846b905_23 : Rule :=
  ⟨"干旱灾害频繁发生地的县、乡两级人民政府", "干旱灾害频繁发生地的县、乡两级人民政府", "", "按照一专多能、专兼并存、行动快捷、保障有力的要求建立抗旱服务组织", .duty⟩
theorem rule_3c0ff846b905_23 (e : Evidence) :
    review check_3c0ff846b905_23 e = outcome check_3c0ff846b905_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0ff846b905_23.context = .yes ∧ e.party check_3c0ff846b905_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0ff846b905_23.action = .yes ∧ qualification check_3c0ff846b905_23 e = .yes :=
  review_iff check_3c0ff846b905_23 e
example : tests check_3c0ff846b905_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第三条（节选）　在本自治区行政区域内印刷、发放、使用、保存、销毁收据的单位和个人，必须遵守本办法。
适用语境与履行义务
-/
def check_a4b86dedb239_3 : Rule :=
  ⟨"在本自治区行政区域内印刷、发放、使用、保存、销毁收据的单位和个人", "在本自治区行政区域内印刷、发放、使用、保存、销毁收据的单位和个人", "", "遵守本办法", .duty⟩
theorem rule_a4b86dedb239_3 (e : Evidence) :
    review check_a4b86dedb239_3 e = outcome check_a4b86dedb239_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4b86dedb239_3.context = .yes ∧ e.party check_a4b86dedb239_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4b86dedb239_3.action = .yes ∧ qualification check_a4b86dedb239_3 e = .yes :=
  review_iff check_a4b86dedb239_3 e
example : tests check_a4b86dedb239_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十八条（节选）　印制、发放收据的部门和使用收据的单位，必须建立健全收据管理制度，做到专人、专库（柜）管理。
适用语境与履行义务
-/
def check_a4b86dedb239_18 : Rule :=
  ⟨"印制、发放收据的部门和使用收据的单位", "印制、发放收据的部门和使用收据的单位", "", "建立健全收据管理制度，做到专人、专库（柜）管理", .duty⟩
theorem rule_a4b86dedb239_18 (e : Evidence) :
    review check_a4b86dedb239_18 e = outcome check_a4b86dedb239_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4b86dedb239_18.context = .yes ∧ e.party check_a4b86dedb239_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4b86dedb239_18.action = .yes ∧ qualification check_a4b86dedb239_18 e = .yes :=
  review_iff check_a4b86dedb239_18 e
example : tests check_a4b86dedb239_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十一条（节选）　缴款义务人应当按照规定向执收单位及时、足额缴纳政府非税收入。
适用语境与履行义务
-/
def check_875437753adb_11 : Rule :=
  ⟨"缴款义务人", "缴款义务人", "", "按照规定向执收单位及时、足额缴纳政府非税收入", .duty⟩
theorem rule_875437753adb_11 (e : Evidence) :
    review check_875437753adb_11 e = outcome check_875437753adb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_875437753adb_11.context = .yes ∧ e.party check_875437753adb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875437753adb_11.action = .yes ∧ qualification check_875437753adb_11 e = .yes :=
  review_iff check_875437753adb_11 e
example : tests check_875437753adb_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十二条（节选）　对因调整政府非税收入征收标准需要退还已收款项的，以及经依法确认属于误缴误征、多缴多征的政府非税收入，财政部门应当及时退还缴款义务人。
限定方式与履行义务
-/
def check_875437753adb_12 : Rule :=
  ⟨"对因调整政府非税收入征收标准需要退还已收款项的，以及经依法确认属于误缴误征、多缴多征的政府非税收入", "财政部门", "及时", "退还缴款义务人", .duty⟩
theorem rule_875437753adb_12 (e : Evidence) :
    review check_875437753adb_12 e = outcome check_875437753adb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_875437753adb_12.context = .yes ∧ e.party check_875437753adb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875437753adb_12.action = .yes ∧ qualification check_875437753adb_12 e = .yes :=
  review_iff check_875437753adb_12 e
example : tests check_875437753adb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十六条（节选）　政府非税收入票据由自治区财政部门统一印（监）制，其他任何单位和个人不得擅自印制政府非税收入票据。
限定方式与禁止行为
-/
def check_875437753adb_16 : Rule :=
  ⟨"政府非税收入票据由自治区财政部门统一印（监）制", "其他任何单位和个人", "擅自", "印制政府非税收入票据", .ban⟩
theorem rule_875437753adb_16 (e : Evidence) :
    review check_875437753adb_16 e = outcome check_875437753adb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_875437753adb_16.context = .yes ∧ e.party check_875437753adb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875437753adb_16.action = .yes ∧ qualification check_875437753adb_16 e = .yes :=
  review_iff check_875437753adb_16 e
example : tests check_875437753adb_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十条（节选）　报刊、广播、电视、网络平台和手机客户端等大众传播媒介应当弘扬社会主义核心价值观，积极宣传文明行为和文明行为促进工作，加强正面引导，传播文明理念，监督不文明行为，营造全社会鼓励和促进文明行为的氛围。
适用语境与履行义务
-/
def check_641e3d33b94c_10 : Rule :=
  ⟨"报刊、广播、电视、网络平台和手机客户端等大众传播媒介", "报刊、广播、电视、网络平台和手机客户端等大众传播媒介", "", "弘扬社会主义核心价值观，积极宣传文明行为和文明行为促进工作，加强正面引导，传播文明理念，监督不文明行为，营造全社会鼓励和促进文明行为的氛围", .duty⟩
theorem rule_641e3d33b94c_10 (e : Evidence) :
    review check_641e3d33b94c_10 e = outcome check_641e3d33b94c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_10.context = .yes ∧ e.party check_641e3d33b94c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_10.action = .yes ∧ qualification check_641e3d33b94c_10 e = .yes :=
  review_iff check_641e3d33b94c_10 e
example : tests check_641e3d33b94c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十五条（节选）　从业人员或者服务人员应当着装规范或者整洁，待人热情有礼、友善谦和，为服务对象尤其是老年人、未成年人、残疾人、孕妇、哺乳期妇女等特殊服务对象提供针对性和便利性服务，营造文明有序的经营环境。
适用语境与履行义务
-/
def check_641e3d33b94c_25 : Rule :=
  ⟨"从业人员或者服务人员", "从业人员或者服务人员", "", "着装规范或者整洁，待人热情有礼、友善谦和，为服务对象尤其是老年人、未成年人、残疾人、孕妇、哺乳期妇女等特殊服务对象提供针对性和便利性服务，营造文明有序的经营环境", .duty⟩
theorem rule_641e3d33b94c_25 (e : Evidence) :
    review check_641e3d33b94c_25 e = outcome check_641e3d33b94c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_25.context = .yes ∧ e.party check_641e3d33b94c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_25.action = .yes ∧ qualification check_641e3d33b94c_25 e = .yes :=
  review_iff check_641e3d33b94c_25 e
example : tests check_641e3d33b94c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十四条（节选）　在查处属于重点治理清单的不文明行为时，行政执法人员有权要求不文明行为人提供姓名、住址、所在单位、联系方式等基本信息。
适用语境与行使权利
-/
def check_641e3d33b94c_54 : Rule :=
  ⟨"在查处属于重点治理清单的不文明行为时", "行政执法人员", "", "要求不文明行为人提供姓名、住址、所在单位、联系方式等基本信息", .right⟩
theorem rule_641e3d33b94c_54 (e : Evidence) :
    review check_641e3d33b94c_54 e = outcome check_641e3d33b94c_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_54.context = .yes ∧ e.party check_641e3d33b94c_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_54.action = .yes ∧ qualification check_641e3d33b94c_54 e = .yes :=
  review_iff check_641e3d33b94c_54 e
example : tests check_641e3d33b94c_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第七条（节选）　自治区人民政府文物行政部门应当从不可移动文物中，选择具有较大价值的报自治区人民政府核定公布为自治区级文物保护单位，选择具有重大价值的推荐申报为全国重点文物保护单位。
适用语境与履行义务
-/
def check_9a7551d8aa07_7 : Rule :=
  ⟨"自治区人民政府文物行政部门", "自治区人民政府文物行政部门", "", "从不可移动文物中，选择具有较大价值的报自治区人民政府核定公布为自治区级文物保护单位，选择具有重大价值的推荐申报为全国重点文物保护单位", .duty⟩
theorem rule_9a7551d8aa07_7 (e : Evidence) :
    review check_9a7551d8aa07_7 e = outcome check_9a7551d8aa07_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7551d8aa07_7.context = .yes ∧ e.party check_9a7551d8aa07_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7551d8aa07_7.action = .yes ∧ qualification check_9a7551d8aa07_7 e = .yes :=
  review_iff check_9a7551d8aa07_7 e
example : tests check_9a7551d8aa07_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第八条（节选）　自治区人民政府和设区的市、县级人民政府分别划定各级文物保护单位必要的保护范围，经自治区人民政府批准，有关部门可以在文物保护单位的周围划出一定的建设控制地带，并予以公布。
适用语境与选择办理
-/
def check_9a7551d8aa07_8 : Rule :=
  ⟨"自治区人民政府和设区的市、县级人民政府分别划定各级文物保护单位必要的保护范围，经自治区人民政府批准", "有关部门", "", "在文物保护单位的周围划出一定的建设控制地带，并予以公布", .choice⟩
theorem rule_9a7551d8aa07_8 (e : Evidence) :
    review check_9a7551d8aa07_8 e = outcome check_9a7551d8aa07_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7551d8aa07_8.context = .yes ∧ e.party check_9a7551d8aa07_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7551d8aa07_8.action = .yes ∧ qualification check_9a7551d8aa07_8 e = .yes :=
  review_iff check_9a7551d8aa07_8 e
example : tests check_9a7551d8aa07_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十四条（节选）　公民、法人和其他组织使用不可移动文物的，应当与不可移动文物所在地设区的市或者县级人民政府文物行政部门签订使用文物安全责任书，约定使用文物及其附属物的安全、保养和修缮责任。
适用语境与履行义务
-/
def check_9a7551d8aa07_14 : Rule :=
  ⟨"公民、法人和其他组织使用不可移动文物的", "公民、法人和其他组织使用不可移动文物的", "", "与不可移动文物所在地设区的市或者县级人民政府文物行政部门签订使用文物安全责任书，约定使用文物及其附属物的安全、保养和修缮责任", .duty⟩
theorem rule_9a7551d8aa07_14 (e : Evidence) :
    review check_9a7551d8aa07_14 e = outcome check_9a7551d8aa07_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7551d8aa07_14.context = .yes ∧ e.party check_9a7551d8aa07_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7551d8aa07_14.action = .yes ∧ qualification check_9a7551d8aa07_14 e = .yes :=
  review_iff check_9a7551d8aa07_14 e
example : tests check_9a7551d8aa07_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二条（节选）　在自治区行政区域内从事墙体材料研究、开发、生产、销售、使用、管理及相关活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_e11178799758_2 : Rule :=
  ⟨"在自治区行政区域内从事墙体材料研究、开发、生产、销售、使用、管理及相关活动的单位和个人", "在自治区行政区域内从事墙体材料研究、开发、生产、销售、使用、管理及相关活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_e11178799758_2 (e : Evidence) :
    review check_e11178799758_2 e = outcome check_e11178799758_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e11178799758_2.context = .yes ∧ e.party check_e11178799758_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e11178799758_2.action = .yes ∧ qualification check_e11178799758_2 e = .yes :=
  review_iff check_e11178799758_2 e
example : tests check_e11178799758_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第八条（节选）　凡使用政府性资金的固定资产投资项目，包括国家机关办公用房、公共建筑、经济适用房、廉租房、示范建筑小区和国家投资的生产性项目，应当采用新型墙体材料。
适用语境与履行义务
-/
def check_e11178799758_8 : Rule :=
  ⟨"凡使用政府性资金的固定资产投资项目，包括国家机关办公用房、公共建筑、经济适用房、廉租房、示范建筑小区和国家投资的生产性项目", "凡使用政府性资金的固定资产投资项目，包括国家机关办公用房、公共建筑、经济适用房、廉租房、示范建筑小区和国家投资的生产性项目", "", "采用新型墙体材料", .duty⟩
theorem rule_e11178799758_8 (e : Evidence) :
    review check_e11178799758_8 e = outcome check_e11178799758_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e11178799758_8.context = .yes ∧ e.party check_e11178799758_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e11178799758_8.action = .yes ∧ qualification check_e11178799758_8 e = .yes :=
  review_iff check_e11178799758_8 e
example : tests check_e11178799758_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十五条（节选）　自治区墙体材料改革管理机构应当依据国家有关法律法规和产业政策，适时公布新型墙体材料产品目录。
适用语境与履行义务
-/
def check_e11178799758_15 : Rule :=
  ⟨"自治区墙体材料改革管理机构", "自治区墙体材料改革管理机构", "", "依据国家有关法律法规和产业政策，适时公布新型墙体材料产品目录", .duty⟩
theorem rule_e11178799758_15 (e : Evidence) :
    review check_e11178799758_15 e = outcome check_e11178799758_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e11178799758_15.context = .yes ∧ e.party check_e11178799758_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e11178799758_15.action = .yes ∧ qualification check_e11178799758_15 e = .yes :=
  review_iff check_e11178799758_15 e
example : tests check_e11178799758_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十九条（节选）　自治区住房城乡建设行政主管部门应当组织编制使用新型墙体材料的建筑设计、施工规范规程、通用图集及验收标准。
适用语境与履行义务
-/
def check_e11178799758_19 : Rule :=
  ⟨"自治区住房城乡建设行政主管部门", "自治区住房城乡建设行政主管部门", "", "组织编制使用新型墙体材料的建筑设计、施工规范规程、通用图集及验收标准", .duty⟩
theorem rule_e11178799758_19 (e : Evidence) :
    review check_e11178799758_19 e = outcome check_e11178799758_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e11178799758_19.context = .yes ∧ e.party check_e11178799758_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e11178799758_19.action = .yes ∧ qualification check_e11178799758_19 e = .yes :=
  review_iff check_e11178799758_19 e
example : tests check_e11178799758_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三条（节选）　发展旅游业应当遵循科学规划、合理开发和可持续发展的原则，坚持政府引导、社会参与、市场运作和行业自律，突出地方特色，坚持社会效益、经济效益与生态效益相统一。
适用语境与履行义务
-/
def check_568236a136d9_3 : Rule :=
  ⟨"发展旅游业", "发展旅游业", "", "遵循科学规划、合理开发和可持续发展的原则，坚持政府引导、社会参与、市场运作和行业自律，突出地方特色，坚持社会效益、经济效益与生态效益相统一", .duty⟩
theorem rule_568236a136d9_3 (e : Evidence) :
    review check_568236a136d9_3 e = outcome check_568236a136d9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_568236a136d9_3.context = .yes ∧ e.party check_568236a136d9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_568236a136d9_3.action = .yes ∧ qualification check_568236a136d9_3 e = .yes :=
  review_iff check_568236a136d9_3 e
example : tests check_568236a136d9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第七条（节选）　依法成立的旅游行业组织应当制定行业规范，完善行业自律管理，引导会员诚信经营，维护旅游市场公平竞争秩序和会员的合法权益，促进旅游业健康发展。
适用语境与履行义务
-/
def check_568236a136d9_7 : Rule :=
  ⟨"依法成立的旅游行业组织", "依法成立的旅游行业组织", "", "制定行业规范，完善行业自律管理，引导会员诚信经营，维护旅游市场公平竞争秩序和会员的合法权益，促进旅游业健康发展", .duty⟩
theorem rule_568236a136d9_7 (e : Evidence) :
    review check_568236a136d9_7 e = outcome check_568236a136d9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_568236a136d9_7.context = .yes ∧ e.party check_568236a136d9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_568236a136d9_7.action = .yes ∧ qualification check_568236a136d9_7 e = .yes :=
  review_iff check_568236a136d9_7 e
example : tests check_568236a136d9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十三条（节选）　发展乡村旅游应当维护和保障农村集体组织及其成员的合法权益。
适用语境与履行义务
-/
def check_568236a136d9_33 : Rule :=
  ⟨"发展乡村旅游", "发展乡村旅游", "", "维护和保障农村集体组织及其成员的合法权益", .duty⟩
theorem rule_568236a136d9_33 (e : Evidence) :
    review check_568236a136d9_33 e = outcome check_568236a136d9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_568236a136d9_33.context = .yes ∧ e.party check_568236a136d9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_568236a136d9_33.action = .yes ∧ qualification check_568236a136d9_33 e = .yes :=
  review_iff check_568236a136d9_33 e
example : tests check_568236a136d9_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十六条（节选）　旅游经营者的合法权益受到法律保护，任何组织和个人不得侵犯。
适用语境与禁止行为
-/
def check_568236a136d9_36 : Rule :=
  ⟨"旅游经营者的合法权益受到法律保护", "任何组织和个人", "", "侵犯", .ban⟩
theorem rule_568236a136d9_36 (e : Evidence) :
    review check_568236a136d9_36 e = outcome check_568236a136d9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_568236a136d9_36.context = .yes ∧ e.party check_568236a136d9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_568236a136d9_36.action = .yes ∧ qualification check_568236a136d9_36 e = .yes :=
  review_iff check_568236a136d9_36 e
example : tests check_568236a136d9_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十二条（节选）　旅游者在与旅行社书面合同约定的场所内购买商品、接受服务，经营者提供的商品或者服务不符合有关法律、法规规定的，经营者依法承担民事责任，旅行社应当协助旅游者维护其合法权益。
适用语境与履行义务
-/
def check_568236a136d9_42 : Rule :=
  ⟨"旅游者在与旅行社书面合同约定的场所内购买商品、接受服务，经营者提供的商品或者服务不符合有关法律、法规规定的，经营者依法承担民事责任", "旅行社", "", "协助旅游者维护其合法权益", .duty⟩
theorem rule_568236a136d9_42 (e : Evidence) :
    review check_568236a136d9_42 e = outcome check_568236a136d9_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_568236a136d9_42.context = .yes ∧ e.party check_568236a136d9_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_568236a136d9_42.action = .yes ∧ qualification check_568236a136d9_42 e = .yes :=
  review_iff check_568236a136d9_42 e
example : tests check_568236a136d9_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三条（节选）　无居民海岛的使用应当遵循科学规划、保护优先、合理开发、永续利用的原则。
适用语境与履行义务
-/
def check_33235bf33820_3 : Rule :=
  ⟨"无居民海岛的使用", "无居民海岛的使用", "", "遵循科学规划、保护优先、合理开发、永续利用的原则", .duty⟩
theorem rule_33235bf33820_3 (e : Evidence) :
    review check_33235bf33820_3 e = outcome check_33235bf33820_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_33235bf33820_3.context = .yes ∧ e.party check_33235bf33820_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33235bf33820_3.action = .yes ∧ qualification check_33235bf33820_3 e = .yes :=
  review_iff check_33235bf33820_3 e
example : tests check_33235bf33820_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十四条（节选）　提名推荐候选人应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人。
适用语境与履行义务
-/
def check_94fa0fd9c1e6_14 : Rule :=
  ⟨"提名推荐候选人", "提名推荐候选人", "", "从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人", .duty⟩
theorem rule_94fa0fd9c1e6_14 (e : Evidence) :
    review check_94fa0fd9c1e6_14 e = outcome check_94fa0fd9c1e6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_94fa0fd9c1e6_14.context = .yes ∧ e.party check_94fa0fd9c1e6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94fa0fd9c1e6_14.action = .yes ∧ qualification check_94fa0fd9c1e6_14 e = .yes :=
  review_iff check_94fa0fd9c1e6_14 e
example : tests check_94fa0fd9c1e6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十六条（节选）　村民委员会实行直接差额选举，村民委员会成员候选人的名额应当多于应选名额。
适用语境与履行义务
-/
def check_94fa0fd9c1e6_16 : Rule :=
  ⟨"村民委员会实行直接差额选举", "村民委员会成员候选人的名额", "", "多于应选名额", .duty⟩
theorem rule_94fa0fd9c1e6_16 (e : Evidence) :
    review check_94fa0fd9c1e6_16 e = outcome check_94fa0fd9c1e6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_94fa0fd9c1e6_16.context = .yes ∧ e.party check_94fa0fd9c1e6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94fa0fd9c1e6_16.action = .yes ∧ qualification check_94fa0fd9c1e6_16 e = .yes :=
  review_iff check_94fa0fd9c1e6_16 e
example : tests check_94fa0fd9c1e6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十七条（节选）　引种者应当对林木品种的真实性、安全性和适应性负责。
适用语境与履行义务
-/
def check_a1748d8fa2ae_17 : Rule :=
  ⟨"引种者", "引种者", "", "对林木品种的真实性、安全性和适应性负责", .duty⟩
theorem rule_a1748d8fa2ae_17 (e : Evidence) :
    review check_a1748d8fa2ae_17 e = outcome check_a1748d8fa2ae_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_17.context = .yes ∧ e.party check_a1748d8fa2ae_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_17.action = .yes ∧ qualification check_a1748d8fa2ae_17 e = .yes :=
  review_iff check_a1748d8fa2ae_17 e
example : tests check_a1748d8fa2ae_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十八条（节选）　从事林木种苗生产经营应当依法取得生产经营许可证。
限定方式与履行义务
-/
def check_a1748d8fa2ae_18 : Rule :=
  ⟨"从事林木种苗生产经营", "从事林木种苗生产经营", "依法", "取得生产经营许可证", .duty⟩
theorem rule_a1748d8fa2ae_18 (e : Evidence) :
    review check_a1748d8fa2ae_18 e = outcome check_a1748d8fa2ae_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_18.context = .yes ∧ e.party check_a1748d8fa2ae_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_18.action = .yes ∧ qualification check_a1748d8fa2ae_18 e = .yes :=
  review_iff check_a1748d8fa2ae_18 e
example : tests check_a1748d8fa2ae_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十一条（节选）　县级以上人民政府林业主管部门应当加强林木种苗执法工作。
适用语境与履行义务
-/
def check_a1748d8fa2ae_31 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "县级以上人民政府林业主管部门", "", "加强林木种苗执法工作", .duty⟩
theorem rule_a1748d8fa2ae_31 (e : Evidence) :
    review check_a1748d8fa2ae_31 e = outcome check_a1748d8fa2ae_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_31.context = .yes ∧ e.party check_a1748d8fa2ae_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_31.action = .yes ∧ qualification check_a1748d8fa2ae_31 e = .yes :=
  review_iff check_a1748d8fa2ae_31 e
example : tests check_a1748d8fa2ae_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第三条（节选）　档案工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，实行统一领导、分级管理的原则，维护档案完整与安全，便于社会各方面的利用。
适用语境与履行义务
-/
def check_067042761f6a_3 : Rule :=
  ⟨"档案工作", "档案工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，实行统一领导、分级管理的原则，维护档案完整与安全，便于社会各方面的利用", .duty⟩
theorem rule_067042761f6a_3 (e : Evidence) :
    review check_067042761f6a_3 e = outcome check_067042761f6a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_067042761f6a_3.context = .yes ∧ e.party check_067042761f6a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_067042761f6a_3.action = .yes ∧ qualification check_067042761f6a_3 e = .yes :=
  review_iff check_067042761f6a_3 e
example : tests check_067042761f6a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十六条（节选）　各类森林防火隔离带应当达到相关技术规范和标准。
适用语境与履行义务
-/
def check_5b45c14116b7_16 : Rule :=
  ⟨"各类森林防火隔离带", "各类森林防火隔离带", "", "达到相关技术规范和标准", .duty⟩
theorem rule_5b45c14116b7_16 (e : Evidence) :
    review check_5b45c14116b7_16 e = outcome check_5b45c14116b7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_16.context = .yes ∧ e.party check_5b45c14116b7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_16.action = .yes ∧ qualification check_5b45c14116b7_16 e = .yes :=
  review_iff check_5b45c14116b7_16 e
example : tests check_5b45c14116b7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十条（节选）　在森林防火区进行生产、建设、勘察等活动的，应当与森林、林木、林地的经营单位和个人签订森林防火责任书，明确各自的防火责任，并接受当地县级人民政府林业主管部门的监督管理。
适用语境与履行义务
-/
def check_5b45c14116b7_20 : Rule :=
  ⟨"在森林防火区进行生产、建设、勘察等活动的", "在森林防火区进行生产、建设、勘察等活动的", "", "与森林、林木、林地的经营单位和个人签订森林防火责任书，明确各自的防火责任，并接受当地县级人民政府林业主管部门的监督管理", .duty⟩
theorem rule_5b45c14116b7_20 (e : Evidence) :
    review check_5b45c14116b7_20 e = outcome check_5b45c14116b7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_20.context = .yes ∧ e.party check_5b45c14116b7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_20.action = .yes ∧ qualification check_5b45c14116b7_20 e = .yes :=
  review_iff check_5b45c14116b7_20 e
example : tests check_5b45c14116b7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十三条（节选）　值班人员的合法权益应当予以保障。
适用语境与履行义务
-/
def check_5b45c14116b7_23 : Rule :=
  ⟨"值班人员的合法权益", "值班人员的合法权益", "", "予以保障", .duty⟩
theorem rule_5b45c14116b7_23 (e : Evidence) :
    review check_5b45c14116b7_23 e = outcome check_5b45c14116b7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_23.context = .yes ∧ e.party check_5b45c14116b7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_23.action = .yes ∧ qualification check_5b45c14116b7_23 e = .yes :=
  review_iff check_5b45c14116b7_23 e
example : tests check_5b45c14116b7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十六条（节选）　执行检查、巡查任务的人员应当佩戴专用标志。
适用语境与履行义务
-/
def check_5b45c14116b7_26 : Rule :=
  ⟨"执行检查、巡查任务的人员", "执行检查、巡查任务的人员", "", "佩戴专用标志", .duty⟩
theorem rule_5b45c14116b7_26 (e : Evidence) :
    review check_5b45c14116b7_26 e = outcome check_5b45c14116b7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_26.context = .yes ∧ e.party check_5b45c14116b7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_26.action = .yes ∧ qualification check_5b45c14116b7_26 e = .yes :=
  review_iff check_5b45c14116b7_26 e
example : tests check_5b45c14116b7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十七条（节选）　重点森林防火期内，重点森林防火区的县级、乡镇人民政府和街道办事处应当组建野外火源管控队伍，负责对野外火源的巡查、报告和临时处置。
适用语境与履行义务
-/
def check_5b45c14116b7_27 : Rule :=
  ⟨"重点森林防火期内", "重点森林防火区的县级、乡镇人民政府和街道办事处", "", "组建野外火源管控队伍，负责对野外火源的巡查、报告和临时处置", .duty⟩
theorem rule_5b45c14116b7_27 (e : Evidence) :
    review check_5b45c14116b7_27 e = outcome check_5b45c14116b7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_27.context = .yes ∧ e.party check_5b45c14116b7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_27.action = .yes ∧ qualification check_5b45c14116b7_27 e = .yes :=
  review_iff check_5b45c14116b7_27 e
example : tests check_5b45c14116b7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十一条（节选）　护林联防地区应当积极支援扑救。
适用语境与履行义务
-/
def check_5b45c14116b7_31 : Rule :=
  ⟨"护林联防地区", "护林联防地区", "", "积极支援扑救", .duty⟩
theorem rule_5b45c14116b7_31 (e : Evidence) :
    review check_5b45c14116b7_31 e = outcome check_5b45c14116b7_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_31.context = .yes ∧ e.party check_5b45c14116b7_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_31.action = .yes ∧ qualification check_5b45c14116b7_31 e = .yes :=
  review_iff check_5b45c14116b7_31 e
example : tests check_5b45c14116b7_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第三条（节选）　殡葬活动及其管理工作应当积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，保护环境，革除丧葬陋习，提倡文明节俭办丧事。
适用语境与履行义务
-/
def check_357a4e09601b_3 : Rule :=
  ⟨"殡葬活动及其管理工作", "殡葬活动及其管理工作", "", "积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，保护环境，革除丧葬陋习，提倡文明节俭办丧事", .duty⟩
theorem rule_357a4e09601b_3 (e : Evidence) :
    review check_357a4e09601b_3 e = outcome check_357a4e09601b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_357a4e09601b_3.context = .yes ∧ e.party check_357a4e09601b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_357a4e09601b_3.action = .yes ∧ qualification check_357a4e09601b_3 e = .yes :=
  review_iff check_357a4e09601b_3 e
example : tests check_357a4e09601b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十一条（节选）　遗体火化后，殡仪馆应当向丧事承办人出具火化证明。
适用语境与履行义务
-/
def check_357a4e09601b_11 : Rule :=
  ⟨"遗体火化后", "殡仪馆", "", "向丧事承办人出具火化证明", .duty⟩
theorem rule_357a4e09601b_11 (e : Evidence) :
    review check_357a4e09601b_11 e = outcome check_357a4e09601b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_357a4e09601b_11.context = .yes ∧ e.party check_357a4e09601b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_357a4e09601b_11.action = .yes ∧ qualification check_357a4e09601b_11 e = .yes :=
  review_iff check_357a4e09601b_11 e
example : tests check_357a4e09601b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
