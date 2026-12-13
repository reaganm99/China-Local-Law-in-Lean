import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三条（节选）　传统村落的保护应当坚持规划先行、整体保护、活态传承、合理利用、政府引导、社会参与、共建共享的原则。
适用语境与履行义务
-/
def check_2523b0ec3d4b_3 : Rule :=
  ⟨"传统村落的保护", "传统村落的保护", "", "坚持规划先行、整体保护、活态传承、合理利用、政府引导、社会参与、共建共享的原则", .duty⟩
theorem rule_2523b0ec3d4b_3 (e : Evidence) :
    review check_2523b0ec3d4b_3 e = outcome check_2523b0ec3d4b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_3.context = .yes ∧ e.party check_2523b0ec3d4b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_3.action = .yes ∧ qualification check_2523b0ec3d4b_3 e = .yes :=
  review_iff check_2523b0ec3d4b_3 e
example : tests check_2523b0ec3d4b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十九条（节选）　经批准的州级、县级传统村落保护发展规划，不得擅自修改。
限定方式与禁止行为
-/
def check_2523b0ec3d4b_19 : Rule :=
  ⟨"经批准的州级、县级传统村落保护发展规划", "经批准的州级、县级传统村落保护发展规划", "擅自", "修改", .ban⟩
theorem rule_2523b0ec3d4b_19 (e : Evidence) :
    review check_2523b0ec3d4b_19 e = outcome check_2523b0ec3d4b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_19.context = .yes ∧ e.party check_2523b0ec3d4b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_19.action = .yes ∧ qualification check_2523b0ec3d4b_19 e = .yes :=
  review_iff check_2523b0ec3d4b_19 e
example : tests check_2523b0ec3d4b_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十三条（节选）　对传统村落核心保护范围内的建筑物、构筑物，应当区分不同情况，采取相应措施，实行分类保护。
适用语境与履行义务
-/
def check_2523b0ec3d4b_23 : Rule :=
  ⟨"对传统村落核心保护范围内的建筑物、构筑物", "对传统村落核心保护范围内的建筑物、构筑物", "", "区分不同情况，采取相应措施，实行分类保护", .duty⟩
theorem rule_2523b0ec3d4b_23 (e : Evidence) :
    review check_2523b0ec3d4b_23 e = outcome check_2523b0ec3d4b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_23.context = .yes ∧ e.party check_2523b0ec3d4b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_23.action = .yes ∧ qualification check_2523b0ec3d4b_23 e = .yes :=
  review_iff check_2523b0ec3d4b_23 e
example : tests check_2523b0ec3d4b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十七条（节选）　传统村落保护范围内传统建筑的维护、修缮应当由具有相应资质的单位或者传统工匠施工，采用传统工艺、传统技术、传统材料，保持原有的平面布局、空间特征和建筑特色。
适用语境与履行义务
-/
def check_2523b0ec3d4b_27 : Rule :=
  ⟨"传统村落保护范围内传统建筑的维护、修缮", "传统村落保护范围内传统建筑的维护、修缮", "", "由具有相应资质的单位或者传统工匠施工，采用传统工艺、传统技术、传统材料，保持原有的平面布局、空间特征和建筑特色", .duty⟩
theorem rule_2523b0ec3d4b_27 (e : Evidence) :
    review check_2523b0ec3d4b_27 e = outcome check_2523b0ec3d4b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_27.context = .yes ∧ e.party check_2523b0ec3d4b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_27.action = .yes ∧ qualification check_2523b0ec3d4b_27 e = .yes :=
  review_iff check_2523b0ec3d4b_27 e
example : tests check_2523b0ec3d4b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十九条（节选）　在传统村落核心保护范围内，因生态移民安置、易地扶贫搬迁等政策原因而迁移的，村民委员会报经原批准用地人民政府批准，可以依法收回土地使用权，并对该土地上具有保护价值的建筑物、构筑物等进行保护。
适用语境与选择办理
-/
def check_2523b0ec3d4b_29 : Rule :=
  ⟨"在传统村落核心保护范围内，因生态移民安置、易地扶贫搬迁等政策原因而迁移的，村民委员会报经原批准用地人民政府批准", "在传统村落核心保护范围内，因生态移民安置、易地扶贫搬迁等政策原因而迁移的，村民委员会报经原批准用地人民政府批准", "", "依法收回土地使用权，并对该土地上具有保护价值的建筑物、构筑物等进行保护", .choice⟩
theorem rule_2523b0ec3d4b_29 (e : Evidence) :
    review check_2523b0ec3d4b_29 e = outcome check_2523b0ec3d4b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_29.context = .yes ∧ e.party check_2523b0ec3d4b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_29.action = .yes ∧ qualification check_2523b0ec3d4b_29 e = .yes :=
  review_iff check_2523b0ec3d4b_29 e
example : tests check_2523b0ec3d4b_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十四条（节选）　州、县（市）人民政府文化和旅游主管部门，应当按照传统村落保护发展规划要求，指导和支持传统村落利用自身的历史文化积淀和自然山水风光，发展高原生态文化体验游、乡村体验游、农（牧）业生态游和具有地域特色的农（牧）家乐等，形成传统村落保护与利用的良性循环。
适用语境与履行义务
-/
def check_2523b0ec3d4b_34 : Rule :=
  ⟨"州、县（市）人民政府文化和旅游主管部门", "州、县（市）人民政府文化和旅游主管部门", "", "按照传统村落保护发展规划要求，指导和支持传统村落利用自身的历史文化积淀和自然山水风光，发展高原生态文化体验游、乡村体验游、农（牧）业生态游和具有地域特色的农（牧）家乐等，形成传统村落保护与利用的良性循环", .duty⟩
theorem rule_2523b0ec3d4b_34 (e : Evidence) :
    review check_2523b0ec3d4b_34 e = outcome check_2523b0ec3d4b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_34.context = .yes ∧ e.party check_2523b0ec3d4b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_34.action = .yes ∧ qualification check_2523b0ec3d4b_34 e = .yes :=
  review_iff check_2523b0ec3d4b_34 e
example : tests check_2523b0ec3d4b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十五条（节选）　对传统村落进行旅游和商业项目开发，应当从传统村落的经济、交通、资源等条件出发，科学评估环境承载能力，论证开发类项目的可行性。
适用语境与履行义务
-/
def check_2523b0ec3d4b_35 : Rule :=
  ⟨"对传统村落进行旅游和商业项目开发", "对传统村落进行旅游和商业项目开发", "", "从传统村落的经济、交通、资源等条件出发，科学评估环境承载能力，论证开发类项目的可行性", .duty⟩
theorem rule_2523b0ec3d4b_35 (e : Evidence) :
    review check_2523b0ec3d4b_35 e = outcome check_2523b0ec3d4b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_35.context = .yes ∧ e.party check_2523b0ec3d4b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_35.action = .yes ∧ qualification check_2523b0ec3d4b_35 e = .yes :=
  review_iff check_2523b0ec3d4b_35 e
example : tests check_2523b0ec3d4b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十一条（节选）　餐饮、住宿行业应当建设绿色餐饮、生态住宿。
适用语境与履行义务
-/
def check_767f05af29a5_11 : Rule :=
  ⟨"餐饮、住宿行业", "餐饮、住宿行业", "", "建设绿色餐饮、生态住宿", .duty⟩
theorem rule_767f05af29a5_11 (e : Evidence) :
    review check_767f05af29a5_11 e = outcome check_767f05af29a5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_767f05af29a5_11.context = .yes ∧ e.party check_767f05af29a5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_767f05af29a5_11.action = .yes ∧ qualification check_767f05af29a5_11 e = .yes :=
  review_iff check_767f05af29a5_11 e
example : tests check_767f05af29a5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十七条（节选）　任何单位和个人都有保护国际生态旅游目的地生态环境的义务，不得在景区（点）内建设污染环境、损害自然景观的设施。
适用语境与禁止行为
-/
def check_767f05af29a5_17 : Rule :=
  ⟨"任何单位和个人都有保护国际生态旅游目的地生态环境的义务", "任何单位和个人都有保护国际生态旅游目的地生态环境的义务", "", "在景区（点）内建设污染环境、损害自然景观的设施", .ban⟩
theorem rule_767f05af29a5_17 (e : Evidence) :
    review check_767f05af29a5_17 e = outcome check_767f05af29a5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_767f05af29a5_17.context = .yes ∧ e.party check_767f05af29a5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_767f05af29a5_17.action = .yes ∧ qualification check_767f05af29a5_17 e = .yes :=
  review_iff check_767f05af29a5_17 e
example : tests check_767f05af29a5_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六条（节选）　自治州、县（市）人民政府应当将城镇基础设施和公共服务设施建设纳入国民经济和社会发展规划、计划。
适用语境与履行义务
-/
def check_925c3ed63582_6 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将城镇基础设施和公共服务设施建设纳入国民经济和社会发展规划、计划", .duty⟩
theorem rule_925c3ed63582_6 (e : Evidence) :
    review check_925c3ed63582_6 e = outcome check_925c3ed63582_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_6.context = .yes ∧ e.party check_925c3ed63582_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_6.action = .yes ∧ qualification check_925c3ed63582_6 e = .yes :=
  review_iff check_925c3ed63582_6 e
example : tests check_925c3ed63582_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十一条（节选）　从事喷漆、车辆养护和清洗等可能污染环境的单位和个人，应当采取措施防止有害气体扩散、油污外溢、废水外流，防止环境污染。
适用语境与履行义务
-/
def check_925c3ed63582_41 : Rule :=
  ⟨"从事喷漆、车辆养护和清洗等可能污染环境的单位和个人", "从事喷漆、车辆养护和清洗等可能污染环境的单位和个人", "", "采取措施防止有害气体扩散、油污外溢、废水外流，防止环境污染", .duty⟩
theorem rule_925c3ed63582_41 (e : Evidence) :
    review check_925c3ed63582_41 e = outcome check_925c3ed63582_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_41.context = .yes ∧ e.party check_925c3ed63582_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_41.action = .yes ∧ qualification check_925c3ed63582_41 e = .yes :=
  review_iff check_925c3ed63582_41 e
example : tests check_925c3ed63582_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十二条（节选）　城镇道路两侧门店、住宅区、广场、公园、娱乐经营等场所，使用音响或者其他可能产生环境噪声污染的设备、设施时，应当控制音量或者采取其他有效降噪措施，避免对周围居民生活和公共环境造成噪声污染。
适用语境与履行义务
-/
def check_925c3ed63582_42 : Rule :=
  ⟨"城镇道路两侧门店、住宅区、广场、公园、娱乐经营等场所，使用音响或者其他可能产生环境噪声污染的设备、设施时", "城镇道路两侧门店、住宅区、广场、公园、娱乐经营等场所，使用音响或者其他可能产生环境噪声污染的设备、设施时", "", "控制音量或者采取其他有效降噪措施，避免对周围居民生活和公共环境造成噪声污染", .duty⟩
theorem rule_925c3ed63582_42 (e : Evidence) :
    review check_925c3ed63582_42 e = outcome check_925c3ed63582_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_42.context = .yes ∧ e.party check_925c3ed63582_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_42.action = .yes ∧ qualification check_925c3ed63582_42 e = .yes :=
  review_iff check_925c3ed63582_42 e
example : tests check_925c3ed63582_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十三条（节选）　城镇的施工场所，施工单位应当采取环境噪声污染防治措施，避免对周围居民生活和公共环境造成噪声污染。
适用语境与履行义务
-/
def check_925c3ed63582_43 : Rule :=
  ⟨"城镇的施工场所", "施工单位", "", "采取环境噪声污染防治措施，避免对周围居民生活和公共环境造成噪声污染", .duty⟩
theorem rule_925c3ed63582_43 (e : Evidence) :
    review check_925c3ed63582_43 e = outcome check_925c3ed63582_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_43.context = .yes ∧ e.party check_925c3ed63582_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_43.action = .yes ∧ qualification check_925c3ed63582_43 e = .yes :=
  review_iff check_925c3ed63582_43 e
example : tests check_925c3ed63582_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十七条（节选）　利用车体设置的广告等，不得有违背公序良俗的内容。
适用语境与禁止行为
-/
def check_925c3ed63582_47 : Rule :=
  ⟨"利用车体设置的广告等", "利用车体设置的广告等", "", "有违背公序良俗的内容", .ban⟩
theorem rule_925c3ed63582_47 (e : Evidence) :
    review check_925c3ed63582_47 e = outcome check_925c3ed63582_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_47.context = .yes ∧ e.party check_925c3ed63582_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_47.action = .yes ∧ qualification check_925c3ed63582_47 e = .yes :=
  review_iff check_925c3ed63582_47 e
example : tests check_925c3ed63582_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十三条（节选）　城镇管理行政执法工作应当实施行政执法公示、执法全过程记录、重大执法决定法制审核三项制度。
适用语境与履行义务
-/
def check_925c3ed63582_53 : Rule :=
  ⟨"城镇管理行政执法工作", "城镇管理行政执法工作", "", "实施行政执法公示、执法全过程记录、重大执法决定法制审核三项制度", .duty⟩
theorem rule_925c3ed63582_53 (e : Evidence) :
    review check_925c3ed63582_53 e = outcome check_925c3ed63582_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_53.context = .yes ∧ e.party check_925c3ed63582_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_53.action = .yes ∧ qualification check_925c3ed63582_53 e = .yes :=
  review_iff check_925c3ed63582_53 e
example : tests check_925c3ed63582_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十五条（节选）　建筑工程应当采用有利于保护生态环境的建筑设计方案、建筑材料和装修材料、建筑构配件及设备，减少建筑垃圾的产生。
适用语境与履行义务
-/
def check_6fea64d53765_15 : Rule :=
  ⟨"建筑工程", "建筑工程", "", "采用有利于保护生态环境的建筑设计方案、建筑材料和装修材料、建筑构配件及设备，减少建筑垃圾的产生", .duty⟩
theorem rule_6fea64d53765_15 (e : Evidence) :
    review check_6fea64d53765_15 e = outcome check_6fea64d53765_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_15.context = .yes ∧ e.party check_6fea64d53765_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_15.action = .yes ∧ qualification check_6fea64d53765_15 e = .yes :=
  review_iff check_6fea64d53765_15 e
example : tests check_6fea64d53765_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十七条（节选）　州人民政府可以依法制定不可降解一次性塑料制品替代品推荐目录或者推广指引并向社会公布，适时调整。
适用语境与选择办理
-/
def check_6fea64d53765_17 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "依法制定不可降解一次性塑料制品替代品推荐目录或者推广指引并向社会公布，适时调整", .choice⟩
theorem rule_6fea64d53765_17 (e : Evidence) :
    review check_6fea64d53765_17 e = outcome check_6fea64d53765_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_17.context = .yes ∧ e.party check_6fea64d53765_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_17.action = .yes ∧ qualification check_6fea64d53765_17 e = .yes :=
  review_iff check_6fea64d53765_17 e
example : tests check_6fea64d53765_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十八条（节选）　公民应当增强绿色消费意识，养成绿色消费习惯，积极购买和使用绿色低碳产品，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装。
适用语境与履行义务
-/
def check_6fea64d53765_18 : Rule :=
  ⟨"公民", "公民", "", "增强绿色消费意识，养成绿色消费习惯，积极购买和使用绿色低碳产品，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装", .duty⟩
theorem rule_6fea64d53765_18 (e : Evidence) :
    review check_6fea64d53765_18 e = outcome check_6fea64d53765_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_18.context = .yes ∧ e.party check_6fea64d53765_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_18.action = .yes ∧ qualification check_6fea64d53765_18 e = .yes :=
  review_iff check_6fea64d53765_18 e
example : tests check_6fea64d53765_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十条（节选）　承接主体和有关人员应当按照合同约定、岗位职责和技术规范提供服务，落实安全生产和污染防治要求。
适用语境与履行义务
-/
def check_6fea64d53765_40 : Rule :=
  ⟨"承接主体和有关人员", "承接主体和有关人员", "", "按照合同约定、岗位职责和技术规范提供服务，落实安全生产和污染防治要求", .duty⟩
theorem rule_6fea64d53765_40 (e : Evidence) :
    review check_6fea64d53765_40 e = outcome check_6fea64d53765_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_40.context = .yes ∧ e.party check_6fea64d53765_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_40.action = .yes ∧ qualification check_6fea64d53765_40 e = .yes :=
  review_iff check_6fea64d53765_40 e
example : tests check_6fea64d53765_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十二条（节选）　依法编制的水资源综合规划应当与国民经济和社会发展规划以及国土空间规划、生态环境保护规划相协调，兼顾本州各行业的需要。
适用语境与履行义务
-/
def check_5548bee23828_12 : Rule :=
  ⟨"依法编制的水资源综合规划", "依法编制的水资源综合规划", "", "与国民经济和社会发展规划以及国土空间规划、生态环境保护规划相协调，兼顾本州各行业的需要", .duty⟩
theorem rule_5548bee23828_12 (e : Evidence) :
    review check_5548bee23828_12 e = outcome check_5548bee23828_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_12.context = .yes ∧ e.party check_5548bee23828_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_12.action = .yes ∧ qualification check_5548bee23828_12 e = .yes :=
  review_iff check_5548bee23828_12 e
example : tests check_5548bee23828_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十三条（节选）　经批准的水资源规划需要修改时，应当按照原批准程序重新报批。
适用语境与履行义务
-/
def check_5548bee23828_13 : Rule :=
  ⟨"经批准的水资源规划需要修改时", "经批准的水资源规划需要修改时", "", "按照原批准程序重新报批", .duty⟩
theorem rule_5548bee23828_13 (e : Evidence) :
    review check_5548bee23828_13 e = outcome check_5548bee23828_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_13.context = .yes ∧ e.party check_5548bee23828_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_13.action = .yes ∧ qualification check_5548bee23828_13 e = .yes :=
  review_iff check_5548bee23828_13 e
example : tests check_5548bee23828_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十七条（节选）　州、县（市）人民政府水行政主管部门应当会同生态环境主管部门建立水量、水质、水位和生态流量相结合的控制指标监测体系和考核制度体系，实施用水总量控制红线管理。
适用语境与履行义务
-/
def check_5548bee23828_17 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "州、县（市）人民政府水行政主管部门", "", "会同生态环境主管部门建立水量、水质、水位和生态流量相结合的控制指标监测体系和考核制度体系，实施用水总量控制红线管理", .duty⟩
theorem rule_5548bee23828_17 (e : Evidence) :
    review check_5548bee23828_17 e = outcome check_5548bee23828_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_17.context = .yes ∧ e.party check_5548bee23828_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_17.action = .yes ∧ qualification check_5548bee23828_17 e = .yes :=
  review_iff check_5548bee23828_17 e
example : tests check_5548bee23828_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十八条（节选）　年度用水计划应当首先满足城乡居民生活用水，并兼顾农牧业、工业、生态环境、服务业用水等需要。
适用语境与履行义务
-/
def check_5548bee23828_18 : Rule :=
  ⟨"年度用水计划", "年度用水计划", "", "首先满足城乡居民生活用水，并兼顾农牧业、工业、生态环境、服务业用水等需要", .duty⟩
theorem rule_5548bee23828_18 (e : Evidence) :
    review check_5548bee23828_18 e = outcome check_5548bee23828_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_18.context = .yes ∧ e.party check_5548bee23828_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_18.action = .yes ∧ qualification check_5548bee23828_18 e = .yes :=
  review_iff check_5548bee23828_18 e
example : tests check_5548bee23828_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十三条（节选）　新建、改建、扩建建设项目，建设单位应当制定节约用水措施方案，配套建设节水设施。
适用语境与履行义务
-/
def check_5548bee23828_33 : Rule :=
  ⟨"新建、改建、扩建建设项目", "建设单位", "", "制定节约用水措施方案，配套建设节水设施", .duty⟩
theorem rule_5548bee23828_33 (e : Evidence) :
    review check_5548bee23828_33 e = outcome check_5548bee23828_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_33.context = .yes ∧ e.party check_5548bee23828_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_33.action = .yes ∧ qualification check_5548bee23828_33 e = .yes :=
  review_iff check_5548bee23828_33 e
example : tests check_5548bee23828_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十六条（节选）　国家机关、事业单位、社会组织等应当建立节约用水管理制度，更新使用节水产品和设备，配备用水计量设施，加强日常用水管理，建设节水型单位。
适用语境与履行义务
-/
def check_5548bee23828_36 : Rule :=
  ⟨"国家机关、事业单位、社会组织等", "国家机关、事业单位、社会组织等", "", "建立节约用水管理制度，更新使用节水产品和设备，配备用水计量设施，加强日常用水管理，建设节水型单位", .duty⟩
theorem rule_5548bee23828_36 (e : Evidence) :
    review check_5548bee23828_36 e = outcome check_5548bee23828_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_36.context = .yes ∧ e.party check_5548bee23828_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_36.action = .yes ∧ qualification check_5548bee23828_36 e = .yes :=
  review_iff check_5548bee23828_36 e
example : tests check_5548bee23828_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十八条（节选）　城镇园林绿化应当种植耐旱型花草、树木，采用滴灌、喷灌、微灌等节水灌溉方式。
适用语境与履行义务
-/
def check_5548bee23828_38 : Rule :=
  ⟨"城镇园林绿化", "城镇园林绿化", "", "种植耐旱型花草、树木，采用滴灌、喷灌、微灌等节水灌溉方式", .duty⟩
theorem rule_5548bee23828_38 (e : Evidence) :
    review check_5548bee23828_38 e = outcome check_5548bee23828_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_38.context = .yes ∧ e.party check_5548bee23828_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_38.action = .yes ∧ qualification check_5548bee23828_38 e = .yes :=
  review_iff check_5548bee23828_38 e
example : tests check_5548bee23828_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十二条（节选）　公民在采挖用于雕刻嘛呢石、石版画等的石材时，不得破坏生态环境。
适用语境与禁止行为
-/
def check_1d3a9db63382_12 : Rule :=
  ⟨"公民在采挖用于雕刻嘛呢石、石版画等的石材时", "公民在采挖用于雕刻嘛呢石、石版画等的石材时", "", "破坏生态环境", .ban⟩
theorem rule_1d3a9db63382_12 (e : Evidence) :
    review check_1d3a9db63382_12 e = outcome check_1d3a9db63382_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d3a9db63382_12.context = .yes ∧ e.party check_1d3a9db63382_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d3a9db63382_12.action = .yes ∧ qualification check_1d3a9db63382_12 e = .yes :=
  review_iff check_1d3a9db63382_12 e
example : tests check_1d3a9db63382_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
