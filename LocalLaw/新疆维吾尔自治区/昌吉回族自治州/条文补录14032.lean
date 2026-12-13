import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十七条（节选）　自治州、县（市）农业农村、林业和草原主管部门和乡（镇）人民政府应当主动收集优质农产品生产信息。
限定方式与履行义务
-/
def check_bc943311556c_17 : Rule :=
  ⟨"自治州、县（市）农业农村、林业和草原主管部门和乡（镇）人民政府", "自治州、县（市）农业农村、林业和草原主管部门和乡（镇）人民政府", "主动", "收集优质农产品生产信息", .duty⟩
theorem rule_bc943311556c_17 (e : Evidence) :
    review check_bc943311556c_17 e = outcome check_bc943311556c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc943311556c_17.context = .yes ∧ e.party check_bc943311556c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc943311556c_17.action = .yes ∧ qualification check_bc943311556c_17 e = .yes :=
  review_iff check_bc943311556c_17 e
example : tests check_bc943311556c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十九条（节选）　自治州、县（市）农业农村、林业和草原主管部门应当制定优质农产品质量安全监测计划。
适用语境与履行义务
-/
def check_bc943311556c_19 : Rule :=
  ⟨"自治州、县（市）农业农村、林业和草原主管部门", "自治州、县（市）农业农村、林业和草原主管部门", "", "制定优质农产品质量安全监测计划", .duty⟩
theorem rule_bc943311556c_19 (e : Evidence) :
    review check_bc943311556c_19 e = outcome check_bc943311556c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc943311556c_19.context = .yes ∧ e.party check_bc943311556c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc943311556c_19.action = .yes ∧ qualification check_bc943311556c_19 e = .yes :=
  review_iff check_bc943311556c_19 e
example : tests check_bc943311556c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十一条（节选）　编制全域旅游发展规划，应当遵循严格保护、整体布局、优化利用的原则，体现自治州自然资源和历史人文特征，以景区（点）为核心，优化旅游观光区、休闲度假区、旅游产业集聚区以及旅游综合体空间布局，促进各个景区（点）和旅游特色小镇、乡村旅游以及相关旅游产品差异化发展。
适用语境与履行义务
-/
def check_a4761baa7bf7_11 : Rule :=
  ⟨"编制全域旅游发展规划", "编制全域旅游发展规划", "", "遵循严格保护、整体布局、优化利用的原则，体现自治州自然资源和历史人文特征，以景区（点）为核心，优化旅游观光区、休闲度假区、旅游产业集聚区以及旅游综合体空间布局，促进各个景区（点）和旅游特色小镇、乡村旅游以及相关旅游产品差异化发展", .duty⟩
theorem rule_a4761baa7bf7_11 (e : Evidence) :
    review check_a4761baa7bf7_11 e = outcome check_a4761baa7bf7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_11.context = .yes ∧ e.party check_a4761baa7bf7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_11.action = .yes ∧ qualification check_a4761baa7bf7_11 e = .yes :=
  review_iff check_a4761baa7bf7_11 e
example : tests check_a4761baa7bf7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十条（节选）　自治州、县（市）人民政府、园区管理机构应当建立夜间旅游发展促进机制，培育多样化夜间旅游发展载体。
适用语境与履行义务
-/
def check_a4761baa7bf7_20 : Rule :=
  ⟨"自治州、县（市）人民政府、园区管理机构", "自治州、县（市）人民政府、园区管理机构", "", "建立夜间旅游发展促进机制，培育多样化夜间旅游发展载体", .duty⟩
theorem rule_a4761baa7bf7_20 (e : Evidence) :
    review check_a4761baa7bf7_20 e = outcome check_a4761baa7bf7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_20.context = .yes ∧ e.party check_a4761baa7bf7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_20.action = .yes ∧ qualification check_a4761baa7bf7_20 e = .yes :=
  review_iff check_a4761baa7bf7_20 e
example : tests check_a4761baa7bf7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当支持、依托自然和文化遗产、古村落、传统村落、博物馆、科技馆、读书场馆、大中专院校、工矿企业、科研机构等，建设研学旅游示范基地，鼓励和支持学校组织学生开展研学旅游。
适用语境与履行义务
-/
def check_a4761baa7bf7_21 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "支持、依托自然和文化遗产、古村落、传统村落、博物馆、科技馆、读书场馆、大中专院校、工矿企业、科研机构等，建设研学旅游示范基地，鼓励和支持学校组织学生开展研学旅游", .duty⟩
theorem rule_a4761baa7bf7_21 (e : Evidence) :
    review check_a4761baa7bf7_21 e = outcome check_a4761baa7bf7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_21.context = .yes ∧ e.party check_a4761baa7bf7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_21.action = .yes ∧ qualification check_a4761baa7bf7_21 e = .yes :=
  review_iff check_a4761baa7bf7_21 e
example : tests check_a4761baa7bf7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十二条（节选）　自治州、县（市）人民政府、园区管理机构应当依托人文历史、自然景观、传统文化、体育赛事、特色美食、田园风光等资源，举办各具特色的主题文化旅游节庆活动。
适用语境与履行义务
-/
def check_a4761baa7bf7_22 : Rule :=
  ⟨"自治州、县（市）人民政府、园区管理机构", "自治州、县（市）人民政府、园区管理机构", "", "依托人文历史、自然景观、传统文化、体育赛事、特色美食、田园风光等资源，举办各具特色的主题文化旅游节庆活动", .duty⟩
theorem rule_a4761baa7bf7_22 (e : Evidence) :
    review check_a4761baa7bf7_22 e = outcome check_a4761baa7bf7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_22.context = .yes ∧ e.party check_a4761baa7bf7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_22.action = .yes ∧ qualification check_a4761baa7bf7_22 e = .yes :=
  review_iff check_a4761baa7bf7_22 e
example : tests check_a4761baa7bf7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十三条（节选）　自治州、县（市）人民政府应当依托自然资源和体育资源优势，规划建设户外休闲、探险体验、品牌赛事、健身养生等体育旅游示范基地。
适用语境与履行义务
-/
def check_a4761baa7bf7_23 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "依托自然资源和体育资源优势，规划建设户外休闲、探险体验、品牌赛事、健身养生等体育旅游示范基地", .duty⟩
theorem rule_a4761baa7bf7_23 (e : Evidence) :
    review check_a4761baa7bf7_23 e = outcome check_a4761baa7bf7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_23.context = .yes ∧ e.party check_a4761baa7bf7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_23.action = .yes ∧ qualification check_a4761baa7bf7_23 e = .yes :=
  review_iff check_a4761baa7bf7_23 e
example : tests check_a4761baa7bf7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当制定扶持政策，培育特色旅游商品研发、生产和销售基地，开发具有昌吉特色和文化内涵的旅游商品。
适用语境与履行义务
-/
def check_a4761baa7bf7_29 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "制定扶持政策，培育特色旅游商品研发、生产和销售基地，开发具有昌吉特色和文化内涵的旅游商品", .duty⟩
theorem rule_a4761baa7bf7_29 (e : Evidence) :
    review check_a4761baa7bf7_29 e = outcome check_a4761baa7bf7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_29.context = .yes ∧ e.party check_a4761baa7bf7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_29.action = .yes ∧ qualification check_a4761baa7bf7_29 e = .yes :=
  review_iff check_a4761baa7bf7_29 e
example : tests check_a4761baa7bf7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十一条（节选）　编制景区规划应当符合全域旅游发展规划，遵循保护优先、科学利用的原则，突出景区（点）的自然特性、文化内涵和地方特色。
适用语境与履行义务
-/
def check_a4761baa7bf7_31 : Rule :=
  ⟨"编制景区规划", "编制景区规划", "", "符合全域旅游发展规划，遵循保护优先、科学利用的原则，突出景区（点）的自然特性、文化内涵和地方特色", .duty⟩
theorem rule_a4761baa7bf7_31 (e : Evidence) :
    review check_a4761baa7bf7_31 e = outcome check_a4761baa7bf7_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_31.context = .yes ∧ e.party check_a4761baa7bf7_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_31.action = .yes ∧ qualification check_a4761baa7bf7_31 e = .yes :=
  review_iff check_a4761baa7bf7_31 e
example : tests check_a4761baa7bf7_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十七条（节选）　自治州、县（市）人民政府应当建立以旅游者评价为主的微笑昌吉评价体系和长效机制，组织制定服务标准，提高旅游服务质量及旅游者的舒适度和满意度。
适用语境与履行义务
-/
def check_a4761baa7bf7_47 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立以旅游者评价为主的微笑昌吉评价体系和长效机制，组织制定服务标准，提高旅游服务质量及旅游者的舒适度和满意度", .duty⟩
theorem rule_a4761baa7bf7_47 (e : Evidence) :
    review check_a4761baa7bf7_47 e = outcome check_a4761baa7bf7_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_47.context = .yes ∧ e.party check_a4761baa7bf7_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_47.action = .yes ∧ qualification check_a4761baa7bf7_47 e = .yes :=
  review_iff check_a4761baa7bf7_47 e
example : tests check_a4761baa7bf7_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十三条（节选）　旅游统计数据应当准确、客观、全面。
适用语境与履行义务
-/
def check_a4761baa7bf7_53 : Rule :=
  ⟨"旅游统计数据", "旅游统计数据", "", "准确、客观、全面", .duty⟩
theorem rule_a4761baa7bf7_53 (e : Evidence) :
    review check_a4761baa7bf7_53 e = outcome check_a4761baa7bf7_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_53.context = .yes ∧ e.party check_a4761baa7bf7_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_53.action = .yes ∧ qualification check_a4761baa7bf7_53 e = .yes :=
  review_iff check_a4761baa7bf7_53 e
example : tests check_a4761baa7bf7_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第六条（节选）　州、县（市）人民政府应当组织水行政、自然资源、生态环境等部门每年开展地下水动态监测，及时有效采集、传输、接收和处理监测数据。
适用语境与履行义务
-/
def check_775e4a0c3ed5_6 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "组织水行政、自然资源、生态环境等部门每年开展地下水动态监测，及时有效采集、传输、接收和处理监测数据", .duty⟩
theorem rule_775e4a0c3ed5_6 (e : Evidence) :
    review check_775e4a0c3ed5_6 e = outcome check_775e4a0c3ed5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_775e4a0c3ed5_6.context = .yes ∧ e.party check_775e4a0c3ed5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_775e4a0c3ed5_6.action = .yes ∧ qualification check_775e4a0c3ed5_6 e = .yes :=
  review_iff check_775e4a0c3ed5_6 e
example : tests check_775e4a0c3ed5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第八条（节选）　新增人工林的灌溉应当优先使用再生水，探索推广无灌溉造林技术和节水灌溉。
适用语境与履行义务
-/
def check_775e4a0c3ed5_8 : Rule :=
  ⟨"新增人工林的灌溉", "新增人工林的灌溉", "", "优先使用再生水，探索推广无灌溉造林技术和节水灌溉", .duty⟩
theorem rule_775e4a0c3ed5_8 (e : Evidence) :
    review check_775e4a0c3ed5_8 e = outcome check_775e4a0c3ed5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_775e4a0c3ed5_8.context = .yes ∧ e.party check_775e4a0c3ed5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_775e4a0c3ed5_8.action = .yes ∧ qualification check_775e4a0c3ed5_8 e = .yes :=
  review_iff check_775e4a0c3ed5_8 e
example : tests check_775e4a0c3ed5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十五条（节选）　机电井所有权人或者管理单位应当在更新机电井成井验收后十个工作日内对原井进行填埋，并将填埋情况反馈县（市）水行政主管部门。
适用语境与履行义务
-/
def check_775e4a0c3ed5_15 : Rule :=
  ⟨"机电井所有权人或者管理单位", "机电井所有权人或者管理单位", "", "在更新机电井成井验收后十个工作日内对原井进行填埋，并将填埋情况反馈县（市）水行政主管部门", .duty⟩
theorem rule_775e4a0c3ed5_15 (e : Evidence) :
    review check_775e4a0c3ed5_15 e = outcome check_775e4a0c3ed5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_775e4a0c3ed5_15.context = .yes ∧ e.party check_775e4a0c3ed5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_775e4a0c3ed5_15.action = .yes ∧ qualification check_775e4a0c3ed5_15 e = .yes :=
  review_iff check_775e4a0c3ed5_15 e
example : tests check_775e4a0c3ed5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第九条（节选）　州、县（市）人民政府及园区管委会应当根据城乡人居环境绿化事业发展需要，组织编制绿化规划。
适用语境与履行义务
-/
def check_858cca8d8c7f_9 : Rule :=
  ⟨"州、县（市）人民政府及园区管委会", "州、县（市）人民政府及园区管委会", "", "根据城乡人居环境绿化事业发展需要，组织编制绿化规划", .duty⟩
theorem rule_858cca8d8c7f_9 (e : Evidence) :
    review check_858cca8d8c7f_9 e = outcome check_858cca8d8c7f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_9.context = .yes ∧ e.party check_858cca8d8c7f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_9.action = .yes ∧ qualification check_858cca8d8c7f_9 e = .yes :=
  review_iff check_858cca8d8c7f_9 e
example : tests check_858cca8d8c7f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十二条（节选）　城市绿化应当符合国家园林城市创建标准。
适用语境与履行义务
-/
def check_858cca8d8c7f_12 : Rule :=
  ⟨"城市绿化", "城市绿化", "", "符合国家园林城市创建标准", .duty⟩
theorem rule_858cca8d8c7f_12 (e : Evidence) :
    review check_858cca8d8c7f_12 e = outcome check_858cca8d8c7f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_12.context = .yes ∧ e.party check_858cca8d8c7f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_12.action = .yes ∧ qualification check_858cca8d8c7f_12 e = .yes :=
  review_iff check_858cca8d8c7f_12 e
example : tests check_858cca8d8c7f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十四条（节选）　农田林网化应当达到百分之八十五以上。
适用语境与履行义务
-/
def check_858cca8d8c7f_14 : Rule :=
  ⟨"农田林网化", "农田林网化", "", "达到百分之八十五以上", .duty⟩
theorem rule_858cca8d8c7f_14 (e : Evidence) :
    review check_858cca8d8c7f_14 e = outcome check_858cca8d8c7f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_14.context = .yes ∧ e.party check_858cca8d8c7f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_14.action = .yes ∧ qualification check_858cca8d8c7f_14 e = .yes :=
  review_iff check_858cca8d8c7f_14 e
example : tests check_858cca8d8c7f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十条（节选）　城市、乡镇绿地绿化应当以种植乔木为主，合理配置乔灌花草。
适用语境与履行义务
-/
def check_858cca8d8c7f_20 : Rule :=
  ⟨"城市、乡镇绿地绿化", "城市、乡镇绿地绿化", "", "以种植乔木为主，合理配置乔灌花草", .duty⟩
theorem rule_858cca8d8c7f_20 (e : Evidence) :
    review check_858cca8d8c7f_20 e = outcome check_858cca8d8c7f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_20.context = .yes ∧ e.party check_858cca8d8c7f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_20.action = .yes ∧ qualification check_858cca8d8c7f_20 e = .yes :=
  review_iff check_858cca8d8c7f_20 e
example : tests check_858cca8d8c7f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十一条（节选）　城乡人居环境绿化应当以种植乡土树种为主。
适用语境与履行义务
-/
def check_858cca8d8c7f_21 : Rule :=
  ⟨"城乡人居环境绿化", "城乡人居环境绿化", "", "以种植乡土树种为主", .duty⟩
theorem rule_858cca8d8c7f_21 (e : Evidence) :
    review check_858cca8d8c7f_21 e = outcome check_858cca8d8c7f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_21.context = .yes ∧ e.party check_858cca8d8c7f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_21.action = .yes ∧ qualification check_858cca8d8c7f_21 e = .yes :=
  review_iff check_858cca8d8c7f_21 e
example : tests check_858cca8d8c7f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十三条（节选）　城市中水百分之二十以上应当用于生态造林、园林绿化和水景观。
适用语境与履行义务
-/
def check_858cca8d8c7f_23 : Rule :=
  ⟨"城市中水百分之二十以上", "城市中水百分之二十以上", "", "用于生态造林、园林绿化和水景观", .duty⟩
theorem rule_858cca8d8c7f_23 (e : Evidence) :
    review check_858cca8d8c7f_23 e = outcome check_858cca8d8c7f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_23.context = .yes ∧ e.party check_858cca8d8c7f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_23.action = .yes ∧ qualification check_858cca8d8c7f_23 e = .yes :=
  review_iff check_858cca8d8c7f_23 e
example : tests check_858cca8d8c7f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十四条（节选）　园区绿地率不得低于百分之二十，园区道路参照城市道路绿地率要求进行规划布局。
适用语境与禁止行为
-/
def check_858cca8d8c7f_24 : Rule :=
  ⟨"园区绿地率", "园区绿地率", "", "低于百分之二十，园区道路参照城市道路绿地率要求进行规划布局", .ban⟩
theorem rule_858cca8d8c7f_24 (e : Evidence) :
    review check_858cca8d8c7f_24 e = outcome check_858cca8d8c7f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_24.context = .yes ∧ e.party check_858cca8d8c7f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_24.action = .yes ∧ qualification check_858cca8d8c7f_24 e = .yes :=
  review_iff check_858cca8d8c7f_24 e
example : tests check_858cca8d8c7f_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第三十五条（节选）　因紧急抢险救灾确需临时占用绿化用地或者砍伐树木的，可以先行占用或者砍伐。
适用语境与选择办理
-/
def check_858cca8d8c7f_35 : Rule :=
  ⟨"因紧急抢险救灾确需临时占用绿化用地或者砍伐树木的", "因紧急抢险救灾确需临时占用绿化用地或者砍伐树木的", "", "先行占用或者砍伐", .choice⟩
theorem rule_858cca8d8c7f_35 (e : Evidence) :
    review check_858cca8d8c7f_35 e = outcome check_858cca8d8c7f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_35.context = .yes ∧ e.party check_858cca8d8c7f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_35.action = .yes ∧ qualification check_858cca8d8c7f_35 e = .yes :=
  review_iff check_858cca8d8c7f_35 e
example : tests check_858cca8d8c7f_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第三十八条（节选）　城市绿化、林业和草原主管部门应当每五年开展一次绿化资源清查，建立绿化资源档案，开展资源监测和效益评估。
适用语境与履行义务
-/
def check_858cca8d8c7f_38 : Rule :=
  ⟨"城市绿化、林业和草原主管部门", "城市绿化、林业和草原主管部门", "", "每五年开展一次绿化资源清查，建立绿化资源档案，开展资源监测和效益评估", .duty⟩
theorem rule_858cca8d8c7f_38 (e : Evidence) :
    review check_858cca8d8c7f_38 e = outcome check_858cca8d8c7f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_38.context = .yes ∧ e.party check_858cca8d8c7f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_38.action = .yes ∧ qualification check_858cca8d8c7f_38 e = .yes :=
  review_iff check_858cca8d8c7f_38 e
example : tests check_858cca8d8c7f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第六条（节选）　广播、电视、报刊、互联网等大众传播媒介应当开展城乡容貌和环境卫生公益性宣传，对违反城乡容貌和环境卫生管理法律、法规的行为进行舆论引导和监督。
适用语境与履行义务
-/
def check_9c2b5acbd204_6 : Rule :=
  ⟨"广播、电视、报刊、互联网等大众传播媒介", "广播、电视、报刊、互联网等大众传播媒介", "", "开展城乡容貌和环境卫生公益性宣传，对违反城乡容貌和环境卫生管理法律、法规的行为进行舆论引导和监督", .duty⟩
theorem rule_9c2b5acbd204_6 (e : Evidence) :
    review check_9c2b5acbd204_6 e = outcome check_9c2b5acbd204_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b5acbd204_6.context = .yes ∧ e.party check_9c2b5acbd204_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b5acbd204_6.action = .yes ∧ qualification check_9c2b5acbd204_6 e = .yes :=
  review_iff check_9c2b5acbd204_6 e
example : tests check_9c2b5acbd204_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十条（节选）　架空线缆和杆架由权属单位逐步改造入地埋设或者采取隐蔽措施，新建管线应当入地埋设。
适用语境与履行义务
-/
def check_9c2b5acbd204_10 : Rule :=
  ⟨"架空线缆和杆架由权属单位逐步改造入地埋设或者采取隐蔽措施", "新建管线", "", "入地埋设", .duty⟩
theorem rule_9c2b5acbd204_10 (e : Evidence) :
    review check_9c2b5acbd204_10 e = outcome check_9c2b5acbd204_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b5acbd204_10.context = .yes ∧ e.party check_9c2b5acbd204_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b5acbd204_10.action = .yes ∧ qualification check_9c2b5acbd204_10 e = .yes :=
  review_iff check_9c2b5acbd204_10 e
example : tests check_9c2b5acbd204_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十四条（节选）　实行互联网租赁的自行车、机动车等交通工具，其经营者应当保持车辆整洁完好，并在规定的地点停放。
适用语境与履行义务
-/
def check_9c2b5acbd204_14 : Rule :=
  ⟨"实行互联网租赁的自行车、机动车等交通工具", "其经营者", "", "保持车辆整洁完好，并在规定的地点停放", .duty⟩
theorem rule_9c2b5acbd204_14 (e : Evidence) :
    review check_9c2b5acbd204_14 e = outcome check_9c2b5acbd204_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b5acbd204_14.context = .yes ∧ e.party check_9c2b5acbd204_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b5acbd204_14.action = .yes ∧ qualification check_9c2b5acbd204_14 e = .yes :=
  review_iff check_9c2b5acbd204_14 e
example : tests check_9c2b5acbd204_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十条（节选）　确需放养家禽、家畜的，应当采取必要措施，防止污染村庄道路和其他公共场所。
适用语境与履行义务
-/
def check_9c2b5acbd204_30 : Rule :=
  ⟨"确需放养家禽、家畜的", "确需放养家禽、家畜的", "", "采取必要措施，防止污染村庄道路和其他公共场所", .duty⟩
theorem rule_9c2b5acbd204_30 (e : Evidence) :
    review check_9c2b5acbd204_30 e = outcome check_9c2b5acbd204_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b5acbd204_30.context = .yes ∧ e.party check_9c2b5acbd204_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b5acbd204_30.action = .yes ∧ qualification check_9c2b5acbd204_30 e = .yes :=
  review_iff check_9c2b5acbd204_30 e
example : tests check_9c2b5acbd204_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第四条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持党委领导、政府引导、保障基本、家庭尽责、社会参与、市场运作、适度普惠、自愿选择、就近便利的原则。
适用语境与履行义务
-/
def check_9e806c429d3f_4 : Rule :=
  ⟨"居家养老服务", "居家养老服务", "", "以居家老年人的服务需求为导向，坚持党委领导、政府引导、保障基本、家庭尽责、社会参与、市场运作、适度普惠、自愿选择、就近便利的原则", .duty⟩
theorem rule_9e806c429d3f_4 (e : Evidence) :
    review check_9e806c429d3f_4 e = outcome check_9e806c429d3f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e806c429d3f_4.context = .yes ∧ e.party check_9e806c429d3f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e806c429d3f_4.action = .yes ∧ qualification check_9e806c429d3f_4 e = .yes :=
  review_iff check_9e806c429d3f_4 e
example : tests check_9e806c429d3f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第九条（节选）　赡养人、扶养人应当履行对老年人经济供养、生活照料、健康照护和精神慰藉等义务。
适用语境与履行义务
-/
def check_9e806c429d3f_9 : Rule :=
  ⟨"赡养人、扶养人", "赡养人、扶养人", "", "履行对老年人经济供养、生活照料、健康照护和精神慰藉等义务", .duty⟩
theorem rule_9e806c429d3f_9 (e : Evidence) :
    review check_9e806c429d3f_9 e = outcome check_9e806c429d3f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e806c429d3f_9.context = .yes ∧ e.party check_9e806c429d3f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e806c429d3f_9.action = .yes ∧ qualification check_9e806c429d3f_9 e = .yes :=
  review_iff check_9e806c429d3f_9 e
example : tests check_9e806c429d3f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十四条（节选）　燃气经营企业应当对检查情况、整改通知书进行记录，记录保存时间不少于二年。
适用语境与履行义务
-/
def check_2604c7f7ecb3_14 : Rule :=
  ⟨"燃气经营企业", "燃气经营企业", "", "对检查情况、整改通知书进行记录，记录保存时间不少于二年", .duty⟩
theorem rule_2604c7f7ecb3_14 (e : Evidence) :
    review check_2604c7f7ecb3_14 e = outcome check_2604c7f7ecb3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2604c7f7ecb3_14.context = .yes ∧ e.party check_2604c7f7ecb3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2604c7f7ecb3_14.action = .yes ∧ qualification check_2604c7f7ecb3_14 e = .yes :=
  review_iff check_2604c7f7ecb3_14 e
example : tests check_2604c7f7ecb3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十六条（节选）　居民用户应当遵守安全用气规则。
适用语境与履行义务
-/
def check_2604c7f7ecb3_16 : Rule :=
  ⟨"居民用户", "居民用户", "", "遵守安全用气规则", .duty⟩
theorem rule_2604c7f7ecb3_16 (e : Evidence) :
    review check_2604c7f7ecb3_16 e = outcome check_2604c7f7ecb3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2604c7f7ecb3_16.context = .yes ∧ e.party check_2604c7f7ecb3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2604c7f7ecb3_16.action = .yes ∧ qualification check_2604c7f7ecb3_16 e = .yes :=
  review_iff check_2604c7f7ecb3_16 e
example : tests check_2604c7f7ecb3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十八条（节选）　鼓励居民用户购买燃气综合保险服务，燃气经营企业不得强制居民用户购买或指定购买燃气综合保险服务。
适用语境与禁止行为
-/
def check_2604c7f7ecb3_18 : Rule :=
  ⟨"鼓励居民用户购买燃气综合保险服务", "燃气经营企业", "", "强制居民用户购买或指定购买燃气综合保险服务", .ban⟩
theorem rule_2604c7f7ecb3_18 (e : Evidence) :
    review check_2604c7f7ecb3_18 e = outcome check_2604c7f7ecb3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2604c7f7ecb3_18.context = .yes ∧ e.party check_2604c7f7ecb3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2604c7f7ecb3_18.action = .yes ∧ qualification check_2604c7f7ecb3_18 e = .yes :=
  review_iff check_2604c7f7ecb3_18 e
example : tests check_2604c7f7ecb3_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第四条（节选）　国家机关、人民团体、企业事业单位和其他社会组织，应当明确主管领导、专兼职人员，承担本单位平安建设日常工作，接受平安建设工作指导、督促和检查。
适用语境与履行义务
-/
def check_81200a7c2e1b_4 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织", "国家机关、人民团体、企业事业单位和其他社会组织", "", "明确主管领导、专兼职人员，承担本单位平安建设日常工作，接受平安建设工作指导、督促和检查", .duty⟩
theorem rule_81200a7c2e1b_4 (e : Evidence) :
    review check_81200a7c2e1b_4 e = outcome check_81200a7c2e1b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_4.context = .yes ∧ e.party check_81200a7c2e1b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_4.action = .yes ∧ qualification check_81200a7c2e1b_4 e = .yes :=
  review_iff check_81200a7c2e1b_4 e
example : tests check_81200a7c2e1b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第五条（节选）　平安建设工作有关的业务信息、数据资料应当接入社会治理综合服务平台。
适用语境与履行义务
-/
def check_81200a7c2e1b_5 : Rule :=
  ⟨"平安建设工作有关的业务信息、数据资料", "平安建设工作有关的业务信息、数据资料", "", "接入社会治理综合服务平台", .duty⟩
theorem rule_81200a7c2e1b_5 (e : Evidence) :
    review check_81200a7c2e1b_5 e = outcome check_81200a7c2e1b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_5.context = .yes ∧ e.party check_81200a7c2e1b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_5.action = .yes ∧ qualification check_81200a7c2e1b_5 e = .yes :=
  review_iff check_81200a7c2e1b_5 e
example : tests check_81200a7c2e1b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十一条（节选）　州、县（市）人民政府及其有关部门应当建立健全社会心理疏导、危机干预机制的社会心理健康服务体系。
适用语境与履行义务
-/
def check_81200a7c2e1b_11 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "州、县（市）人民政府及其有关部门", "", "建立健全社会心理疏导、危机干预机制的社会心理健康服务体系", .duty⟩
theorem rule_81200a7c2e1b_11 (e : Evidence) :
    review check_81200a7c2e1b_11 e = outcome check_81200a7c2e1b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_11.context = .yes ∧ e.party check_81200a7c2e1b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_11.action = .yes ∧ qualification check_81200a7c2e1b_11 e = .yes :=
  review_iff check_81200a7c2e1b_11 e
example : tests check_81200a7c2e1b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十三条（节选）　网约车、外卖餐饮、物流快递、电子商务等相关平台、企业应当运用政策激励措施和技术监管手段，加强对驾驶员、配送员的安全教育和管理。
适用语境与履行义务
-/
def check_81200a7c2e1b_13 : Rule :=
  ⟨"网约车、外卖餐饮、物流快递、电子商务等相关平台、企业", "网约车、外卖餐饮、物流快递、电子商务等相关平台、企业", "", "运用政策激励措施和技术监管手段，加强对驾驶员、配送员的安全教育和管理", .duty⟩
theorem rule_81200a7c2e1b_13 (e : Evidence) :
    review check_81200a7c2e1b_13 e = outcome check_81200a7c2e1b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_13.context = .yes ∧ e.party check_81200a7c2e1b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_13.action = .yes ∧ qualification check_81200a7c2e1b_13 e = .yes :=
  review_iff check_81200a7c2e1b_13 e
example : tests check_81200a7c2e1b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十四条（节选）　州、县（市）人民政府应当加强安全生产基础设施建设和安全生产监管能力建设。
适用语境与履行义务
-/
def check_81200a7c2e1b_14 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强安全生产基础设施建设和安全生产监管能力建设", .duty⟩
theorem rule_81200a7c2e1b_14 (e : Evidence) :
    review check_81200a7c2e1b_14 e = outcome check_81200a7c2e1b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_14.context = .yes ∧ e.party check_81200a7c2e1b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_14.action = .yes ∧ qualification check_81200a7c2e1b_14 e = .yes :=
  review_iff check_81200a7c2e1b_14 e
example : tests check_81200a7c2e1b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十五条（节选）　州、县（市）人民政府应当建立健全打击治理电信网络诈骗协调工作机制，统筹治理电信网络诈骗工作，加强反电信网络诈骗队伍建设，推进反电信网络诈骗宣传教育。
适用语境与履行义务
-/
def check_81200a7c2e1b_15 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立健全打击治理电信网络诈骗协调工作机制，统筹治理电信网络诈骗工作，加强反电信网络诈骗队伍建设，推进反电信网络诈骗宣传教育", .duty⟩
theorem rule_81200a7c2e1b_15 (e : Evidence) :
    review check_81200a7c2e1b_15 e = outcome check_81200a7c2e1b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_15.context = .yes ∧ e.party check_81200a7c2e1b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_15.action = .yes ∧ qualification check_81200a7c2e1b_15 e = .yes :=
  review_iff check_81200a7c2e1b_15 e
example : tests check_81200a7c2e1b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二十一条（节选）　任何单位和个人都有维护社会安全的责任，有权对危害社会安全的行为进行举报。
适用语境与行使权利
-/
def check_81200a7c2e1b_21 : Rule :=
  ⟨"任何单位和个人都有维护社会安全的责任", "任何单位和个人都有维护社会安全的责任", "", "对危害社会安全的行为进行举报", .right⟩
theorem rule_81200a7c2e1b_21 (e : Evidence) :
    review check_81200a7c2e1b_21 e = outcome check_81200a7c2e1b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_21.context = .yes ∧ e.party check_81200a7c2e1b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_21.action = .yes ∧ qualification check_81200a7c2e1b_21 e = .yes :=
  review_iff check_81200a7c2e1b_21 e
example : tests check_81200a7c2e1b_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第七条（节选）　国家机关、企业事业单位、人民团体、社会组织应当建立健全文明行为促进工作机制，鼓励公民积极参与文明行为促进工作，自觉抵制不文明行为。
适用语境与履行义务
-/
def check_99fc2cf806ac_7 : Rule :=
  ⟨"国家机关、企业事业单位、人民团体、社会组织", "国家机关、企业事业单位、人民团体、社会组织", "", "建立健全文明行为促进工作机制，鼓励公民积极参与文明行为促进工作，自觉抵制不文明行为", .duty⟩
theorem rule_99fc2cf806ac_7 (e : Evidence) :
    review check_99fc2cf806ac_7 e = outcome check_99fc2cf806ac_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc2cf806ac_7.context = .yes ∧ e.party check_99fc2cf806ac_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc2cf806ac_7.action = .yes ∧ qualification check_99fc2cf806ac_7 e = .yes :=
  review_iff check_99fc2cf806ac_7 e
example : tests check_99fc2cf806ac_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第八条（节选）　自治州、县（市）精神文明建设工作机构应当组织国家机关、企业事业单位、人民团体、社会组织和公民开展文明行为宣传、实践活动。
适用语境与履行义务
-/
def check_99fc2cf806ac_8 : Rule :=
  ⟨"自治州、县（市）精神文明建设工作机构", "自治州、县（市）精神文明建设工作机构", "", "组织国家机关、企业事业单位、人民团体、社会组织和公民开展文明行为宣传、实践活动", .duty⟩
theorem rule_99fc2cf806ac_8 (e : Evidence) :
    review check_99fc2cf806ac_8 e = outcome check_99fc2cf806ac_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc2cf806ac_8.context = .yes ∧ e.party check_99fc2cf806ac_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc2cf806ac_8.action = .yes ∧ qualification check_99fc2cf806ac_8 e = .yes :=
  review_iff check_99fc2cf806ac_8 e
example : tests check_99fc2cf806ac_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十四条（节选）　自治州、县（市）人民政府及其有关部门应当加强城乡规划建设管理，建设完善交通出行、市容环境、便利生活、文化体育、休闲娱乐、广告宣传等公共服务设施，加强日常检查和维护管理，保障文明行为促进工作的实施。
适用语境与履行义务
-/
def check_99fc2cf806ac_14 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "加强城乡规划建设管理，建设完善交通出行、市容环境、便利生活、文化体育、休闲娱乐、广告宣传等公共服务设施，加强日常检查和维护管理，保障文明行为促进工作的实施", .duty⟩
theorem rule_99fc2cf806ac_14 (e : Evidence) :
    review check_99fc2cf806ac_14 e = outcome check_99fc2cf806ac_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc2cf806ac_14.context = .yes ∧ e.party check_99fc2cf806ac_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc2cf806ac_14.action = .yes ∧ qualification check_99fc2cf806ac_14 e = .yes :=
  review_iff check_99fc2cf806ac_14 e
example : tests check_99fc2cf806ac_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十九条（节选）　广播、电视、报刊、网络平台和手机客户端等大众传播媒介应当积极宣传文明行为规范和先进事迹，宣传褒扬文明行为，加强对不文明行为的舆论监督。
适用语境与履行义务
-/
def check_99fc2cf806ac_19 : Rule :=
  ⟨"广播、电视、报刊、网络平台和手机客户端等大众传播媒介", "广播、电视、报刊、网络平台和手机客户端等大众传播媒介", "", "积极宣传文明行为规范和先进事迹，宣传褒扬文明行为，加强对不文明行为的舆论监督", .duty⟩
theorem rule_99fc2cf806ac_19 (e : Evidence) :
    review check_99fc2cf806ac_19 e = outcome check_99fc2cf806ac_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc2cf806ac_19.context = .yes ∧ e.party check_99fc2cf806ac_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc2cf806ac_19.action = .yes ∧ qualification check_99fc2cf806ac_19 e = .yes :=
  review_iff check_99fc2cf806ac_19 e
example : tests check_99fc2cf806ac_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十一条（节选）　建设项目完工后，应当及时清场、绿化，恢复环境原貌。
适用语境与履行义务
-/
def check_aa508585ef3c_11 : Rule :=
  ⟨"建设项目完工后", "建设项目完工后", "", "及时清场、绿化，恢复环境原貌", .duty⟩
theorem rule_aa508585ef3c_11 (e : Evidence) :
    review check_aa508585ef3c_11 e = outcome check_aa508585ef3c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa508585ef3c_11.context = .yes ∧ e.party check_aa508585ef3c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa508585ef3c_11.action = .yes ∧ qualification check_aa508585ef3c_11 e = .yes :=
  review_iff check_aa508585ef3c_11 e
example : tests check_aa508585ef3c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十八条（节选）　经营者应当在划定的商业网点区域内依法、文明经营。
适用语境与履行义务
-/
def check_aa508585ef3c_18 : Rule :=
  ⟨"经营者", "经营者", "", "在划定的商业网点区域内依法、文明经营", .duty⟩
theorem rule_aa508585ef3c_18 (e : Evidence) :
    review check_aa508585ef3c_18 e = outcome check_aa508585ef3c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa508585ef3c_18.context = .yes ∧ e.party check_aa508585ef3c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa508585ef3c_18.action = .yes ∧ qualification check_aa508585ef3c_18 e = .yes :=
  review_iff check_aa508585ef3c_18 e
example : tests check_aa508585ef3c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十条（节选）　在景区内组织开展徒步、攀岩、登山等活动，应当事先向景区管委会告知活动方案、行走路线、人数等，并遵守景区内的各项管理制度。
适用语境与履行义务
-/
def check_aa508585ef3c_20 : Rule :=
  ⟨"在景区内组织开展徒步、攀岩、登山等活动", "在景区内组织开展徒步、攀岩、登山等活动", "", "事先向景区管委会告知活动方案、行走路线、人数等，并遵守景区内的各项管理制度", .duty⟩
theorem rule_aa508585ef3c_20 (e : Evidence) :
    review check_aa508585ef3c_20 e = outcome check_aa508585ef3c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa508585ef3c_20.context = .yes ∧ e.party check_aa508585ef3c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa508585ef3c_20.action = .yes ∧ qualification check_aa508585ef3c_20 e = .yes :=
  review_iff check_aa508585ef3c_20 e
example : tests check_aa508585ef3c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十一条（节选）　景区管委会应当通过标示牌、宣传单等形式将景区保护管理的注意事项予以公开告知。
适用语境与履行义务
-/
def check_aa508585ef3c_21 : Rule :=
  ⟨"景区管委会", "景区管委会", "", "通过标示牌、宣传单等形式将景区保护管理的注意事项予以公开告知", .duty⟩
theorem rule_aa508585ef3c_21 (e : Evidence) :
    review check_aa508585ef3c_21 e = outcome check_aa508585ef3c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa508585ef3c_21.context = .yes ∧ e.party check_aa508585ef3c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa508585ef3c_21.action = .yes ∧ qualification check_aa508585ef3c_21 e = .yes :=
  review_iff check_aa508585ef3c_21 e
example : tests check_aa508585ef3c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
