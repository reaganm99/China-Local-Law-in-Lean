import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十二条（节选）　基础设施建设项目应当符合国家、省有关标准和技术规范。
适用语境与履行义务
-/
def check_03f029b654ac_12 : Rule :=
  ⟨"基础设施建设项目", "基础设施建设项目", "", "符合国家、省有关标准和技术规范", .duty⟩
theorem rule_03f029b654ac_12 (e : Evidence) :
    review check_03f029b654ac_12 e = outcome check_03f029b654ac_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f029b654ac_12.context = .yes ∧ e.party check_03f029b654ac_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f029b654ac_12.action = .yes ∧ qualification check_03f029b654ac_12 e = .yes :=
  review_iff check_03f029b654ac_12 e
example : tests check_03f029b654ac_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十七条（节选）　自治州县级以上人民政府应当统筹布局建设农牧区生活垃圾分类、收集、转运、处置的处理体系，完善与垃圾分类相衔接的终端处置设施，建立健全政府管理、市场化运作的运行机制，推行源头减量和就地分类，实行无害化处理和资源化利用。
适用语境与履行义务
-/
def check_03f029b654ac_17 : Rule :=
  ⟨"自治州县级以上人民政府", "自治州县级以上人民政府", "", "统筹布局建设农牧区生活垃圾分类、收集、转运、处置的处理体系，完善与垃圾分类相衔接的终端处置设施，建立健全政府管理、市场化运作的运行机制，推行源头减量和就地分类，实行无害化处理和资源化利用", .duty⟩
theorem rule_03f029b654ac_17 (e : Evidence) :
    review check_03f029b654ac_17 e = outcome check_03f029b654ac_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f029b654ac_17.context = .yes ∧ e.party check_03f029b654ac_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f029b654ac_17.action = .yes ∧ qualification check_03f029b654ac_17 e = .yes :=
  review_iff check_03f029b654ac_17 e
example : tests check_03f029b654ac_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十一条（节选）　自治州县级以上人民政府有关部门应当设置废旧物资或者再生资源集中回收点，引导建立与再生资源相协调的回收利用体系。
适用语境与履行义务
-/
def check_03f029b654ac_21 : Rule :=
  ⟨"自治州县级以上人民政府有关部门", "自治州县级以上人民政府有关部门", "", "设置废旧物资或者再生资源集中回收点，引导建立与再生资源相协调的回收利用体系", .duty⟩
theorem rule_03f029b654ac_21 (e : Evidence) :
    review check_03f029b654ac_21 e = outcome check_03f029b654ac_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f029b654ac_21.context = .yes ∧ e.party check_03f029b654ac_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f029b654ac_21.action = .yes ∧ qualification check_03f029b654ac_21 e = .yes :=
  review_iff check_03f029b654ac_21 e
example : tests check_03f029b654ac_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第六条（节选）　自治州人民政府及冷湖天文观测环境区域所在地县级人民政府应当将天文观测环境区域发展与建设规划纳入国民经济与社会发展规划。
适用语境与履行义务
-/
def check_96408371ba92_6 : Rule :=
  ⟨"自治州人民政府及冷湖天文观测环境区域所在地县级人民政府", "自治州人民政府及冷湖天文观测环境区域所在地县级人民政府", "", "将天文观测环境区域发展与建设规划纳入国民经济与社会发展规划", .duty⟩
theorem rule_96408371ba92_6 (e : Evidence) :
    review check_96408371ba92_6 e = outcome check_96408371ba92_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_96408371ba92_6.context = .yes ∧ e.party check_96408371ba92_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96408371ba92_6.action = .yes ∧ qualification check_96408371ba92_6 e = .yes :=
  review_iff check_96408371ba92_6 e
example : tests check_96408371ba92_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十四条（节选）　科创园管委会应当根据冷湖天文观测环境保护需要，组织冷湖天文观测基地内的天文观测机构开展天文观测设施与观测环境质量监测，并将监测结果作为天文观测环境保护评价依据。
适用语境与履行义务
-/
def check_96408371ba92_14 : Rule :=
  ⟨"科创园管委会", "科创园管委会", "", "根据冷湖天文观测环境保护需要，组织冷湖天文观测基地内的天文观测机构开展天文观测设施与观测环境质量监测，并将监测结果作为天文观测环境保护评价依据", .duty⟩
theorem rule_96408371ba92_14 (e : Evidence) :
    review check_96408371ba92_14 e = outcome check_96408371ba92_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_96408371ba92_14.context = .yes ∧ e.party check_96408371ba92_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96408371ba92_14.action = .yes ∧ qualification check_96408371ba92_14 e = .yes :=
  review_iff check_96408371ba92_14 e
example : tests check_96408371ba92_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四条（节选）　城镇管理应当遵循以人为本、服务优先，政府主导、公众参与，依法治理、协调创新的原则。
适用语境与履行义务
-/
def check_0a398d4df8c8_4 : Rule :=
  ⟨"城镇管理", "城镇管理", "", "遵循以人为本、服务优先，政府主导、公众参与，依法治理、协调创新的原则", .duty⟩
theorem rule_0a398d4df8c8_4 (e : Evidence) :
    review check_0a398d4df8c8_4 e = outcome check_0a398d4df8c8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_4.context = .yes ∧ e.party check_0a398d4df8c8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_4.action = .yes ∧ qualification check_0a398d4df8c8_4 e = .yes :=
  review_iff check_0a398d4df8c8_4 e
example : tests check_0a398d4df8c8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十四条（节选）　对于城镇管理中职责不明确、涉及多个主管部门的事项，应当报请同级人民政府决定。
适用语境与履行义务
-/
def check_0a398d4df8c8_14 : Rule :=
  ⟨"对于城镇管理中职责不明确、涉及多个主管部门的事项", "对于城镇管理中职责不明确、涉及多个主管部门的事项", "", "报请同级人民政府决定", .duty⟩
theorem rule_0a398d4df8c8_14 (e : Evidence) :
    review check_0a398d4df8c8_14 e = outcome check_0a398d4df8c8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_14.context = .yes ∧ e.party check_0a398d4df8c8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_14.action = .yes ∧ qualification check_0a398d4df8c8_14 e = .yes :=
  review_iff check_0a398d4df8c8_14 e
example : tests check_0a398d4df8c8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十六条（节选）　市、县人民政府、行委应当根据城镇总体规划编制市政工程管线、城镇公共空间环境设施、环境治理等专项规划。
适用语境与履行义务
-/
def check_0a398d4df8c8_16 : Rule :=
  ⟨"市、县人民政府、行委", "市、县人民政府、行委", "", "根据城镇总体规划编制市政工程管线、城镇公共空间环境设施、环境治理等专项规划", .duty⟩
theorem rule_0a398d4df8c8_16 (e : Evidence) :
    review check_0a398d4df8c8_16 e = outcome check_0a398d4df8c8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_16.context = .yes ∧ e.party check_0a398d4df8c8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_16.action = .yes ∧ qualification check_0a398d4df8c8_16 e = .yes :=
  review_iff check_0a398d4df8c8_16 e
example : tests check_0a398d4df8c8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十九条（节选）　门店招牌、户外广告应当符合城镇容貌标准和有关技术规范。
适用语境与履行义务
-/
def check_0a398d4df8c8_19 : Rule :=
  ⟨"门店招牌、户外广告", "门店招牌、户外广告", "", "符合城镇容貌标准和有关技术规范", .duty⟩
theorem rule_0a398d4df8c8_19 (e : Evidence) :
    review check_0a398d4df8c8_19 e = outcome check_0a398d4df8c8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_19.context = .yes ∧ e.party check_0a398d4df8c8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_19.action = .yes ∧ qualification check_0a398d4df8c8_19 e = .yes :=
  review_iff check_0a398d4df8c8_19 e
example : tests check_0a398d4df8c8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三十五条（节选）　从事喷漆、车辆修理和清洗等可能污染环境的作业区，应当采取防治措施，防止环境污染。
适用语境与履行义务
-/
def check_0a398d4df8c8_35 : Rule :=
  ⟨"从事喷漆、车辆修理和清洗等可能污染环境的作业区", "从事喷漆、车辆修理和清洗等可能污染环境的作业区", "", "采取防治措施，防止环境污染", .duty⟩
theorem rule_0a398d4df8c8_35 (e : Evidence) :
    review check_0a398d4df8c8_35 e = outcome check_0a398d4df8c8_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_35.context = .yes ∧ e.party check_0a398d4df8c8_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_35.action = .yes ∧ qualification check_0a398d4df8c8_35 e = .yes :=
  review_iff check_0a398d4df8c8_35 e
example : tests check_0a398d4df8c8_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三十七条（节选）　任何单位和个人不得利用楼道、阳台、屋顶等搭建建筑物、构筑物或者其他设施。
适用语境与禁止行为
-/
def check_0a398d4df8c8_37 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "利用楼道、阳台、屋顶等搭建建筑物、构筑物或者其他设施", .ban⟩
theorem rule_0a398d4df8c8_37 (e : Evidence) :
    review check_0a398d4df8c8_37 e = outcome check_0a398d4df8c8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_37.context = .yes ∧ e.party check_0a398d4df8c8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_37.action = .yes ∧ qualification check_0a398d4df8c8_37 e = .yes :=
  review_iff check_0a398d4df8c8_37 e
example : tests check_0a398d4df8c8_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十六条（节选）　城镇管理主管部门查处违法行为时，有权依法扣押与违法行为有关的物品。
适用语境与行使权利
-/
def check_0a398d4df8c8_46 : Rule :=
  ⟨"城镇管理主管部门查处违法行为时", "城镇管理主管部门查处违法行为时", "", "依法扣押与违法行为有关的物品", .right⟩
theorem rule_0a398d4df8c8_46 (e : Evidence) :
    review check_0a398d4df8c8_46 e = outcome check_0a398d4df8c8_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_46.context = .yes ∧ e.party check_0a398d4df8c8_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_46.action = .yes ∧ qualification check_0a398d4df8c8_46 e = .yes :=
  review_iff check_0a398d4df8c8_46 e
example : tests check_0a398d4df8c8_46 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第六条（节选）　自治州、天峻县人民政府相关部门应当在各自职责范围内做好木里矿区生态环境保护有关工作。
适用语境与履行义务
-/
def check_7316a843c8e0_6 : Rule :=
  ⟨"自治州、天峻县人民政府相关部门", "自治州、天峻县人民政府相关部门", "", "在各自职责范围内做好木里矿区生态环境保护有关工作", .duty⟩
theorem rule_7316a843c8e0_6 (e : Evidence) :
    review check_7316a843c8e0_6 e = outcome check_7316a843c8e0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7316a843c8e0_6.context = .yes ∧ e.party check_7316a843c8e0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7316a843c8e0_6.action = .yes ∧ qualification check_7316a843c8e0_6 e = .yes :=
  review_iff check_7316a843c8e0_6 e
example : tests check_7316a843c8e0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第八条（节选）　自治州、天峻县人民政府应当鼓励环境保护志愿者以及社会组织开展生态环境保护宣传活动。
适用语境与履行义务
-/
def check_7316a843c8e0_8 : Rule :=
  ⟨"自治州、天峻县人民政府", "自治州、天峻县人民政府", "", "鼓励环境保护志愿者以及社会组织开展生态环境保护宣传活动", .duty⟩
theorem rule_7316a843c8e0_8 (e : Evidence) :
    review check_7316a843c8e0_8 e = outcome check_7316a843c8e0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7316a843c8e0_8.context = .yes ∧ e.party check_7316a843c8e0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7316a843c8e0_8.action = .yes ∧ qualification check_7316a843c8e0_8 e = .yes :=
  review_iff check_7316a843c8e0_8 e
example : tests check_7316a843c8e0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第九条（节选）　自治州、天峻县、木里镇人民政府应当建立健全木里矿区生态保护管理制度。
适用语境与履行义务
-/
def check_7316a843c8e0_9 : Rule :=
  ⟨"自治州、天峻县、木里镇人民政府", "自治州、天峻县、木里镇人民政府", "", "建立健全木里矿区生态保护管理制度", .duty⟩
theorem rule_7316a843c8e0_9 (e : Evidence) :
    review check_7316a843c8e0_9 e = outcome check_7316a843c8e0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7316a843c8e0_9.context = .yes ∧ e.party check_7316a843c8e0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7316a843c8e0_9.action = .yes ∧ qualification check_7316a843c8e0_9 e = .yes :=
  review_iff check_7316a843c8e0_9 e
example : tests check_7316a843c8e0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第四条（节选）　餐厨垃圾的管理应当遵循政府推动、市场运作、全民参与、因地制宜的原则。
适用语境与履行义务
-/
def check_bbb4d94bbf9f_4 : Rule :=
  ⟨"餐厨垃圾的管理", "餐厨垃圾的管理", "", "遵循政府推动、市场运作、全民参与、因地制宜的原则", .duty⟩
theorem rule_bbb4d94bbf9f_4 (e : Evidence) :
    review check_bbb4d94bbf9f_4 e = outcome check_bbb4d94bbf9f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbb4d94bbf9f_4.context = .yes ∧ e.party check_bbb4d94bbf9f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbb4d94bbf9f_4.action = .yes ∧ qualification check_bbb4d94bbf9f_4 e = .yes :=
  review_iff check_bbb4d94bbf9f_4 e
example : tests check_bbb4d94bbf9f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
