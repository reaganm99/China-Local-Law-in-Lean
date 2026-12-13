import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十一条（节选）　自治州、县（市）、乡（镇）人民政府应当建立政府投入、村（组）集体经济组织支持、村民自筹、受益主体付费、社会资金参与的乡村清洁经费多元投入机制。
适用语境与履行义务
-/
def check_9c91266d1792_11 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "建立政府投入、村（组）集体经济组织支持、村民自筹、受益主体付费、社会资金参与的乡村清洁经费多元投入机制", .duty⟩
theorem rule_9c91266d1792_11 (e : Evidence) :
    review check_9c91266d1792_11 e = outcome check_9c91266d1792_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c91266d1792_11.context = .yes ∧ e.party check_9c91266d1792_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c91266d1792_11.action = .yes ∧ qualification check_9c91266d1792_11 e = .yes :=
  review_iff check_9c91266d1792_11 e
example : tests check_9c91266d1792_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二十三条（节选）　任何单位和个人有维护乡村清洁的义务，有权对破坏乡村清洁的行为进行投诉和举报。
适用语境与行使权利
-/
def check_9c91266d1792_23 : Rule :=
  ⟨"任何单位和个人有维护乡村清洁的义务", "任何单位和个人有维护乡村清洁的义务", "", "对破坏乡村清洁的行为进行投诉和举报", .right⟩
theorem rule_9c91266d1792_23 (e : Evidence) :
    review check_9c91266d1792_23 e = outcome check_9c91266d1792_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c91266d1792_23.context = .yes ∧ e.party check_9c91266d1792_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c91266d1792_23.action = .yes ∧ qualification check_9c91266d1792_23 e = .yes :=
  review_iff check_9c91266d1792_23 e
example : tests check_9c91266d1792_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第四条（节选）　古树名木的保护管理应当坚持全面保护、科学管护，政府主导、社会参与，属地管理、原地保护的原则。
适用语境与履行义务
-/
def check_20a2868f4a04_4 : Rule :=
  ⟨"古树名木的保护管理", "古树名木的保护管理", "", "坚持全面保护、科学管护，政府主导、社会参与，属地管理、原地保护的原则", .duty⟩
theorem rule_20a2868f4a04_4 (e : Evidence) :
    review check_20a2868f4a04_4 e = outcome check_20a2868f4a04_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a2868f4a04_4.context = .yes ∧ e.party check_20a2868f4a04_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a2868f4a04_4.action = .yes ∧ qualification check_20a2868f4a04_4 e = .yes :=
  review_iff check_20a2868f4a04_4 e
example : tests check_20a2868f4a04_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十五条（节选）　对影响和危害古树名木生长的生产生活设施，古树名木行政主管部门应当根据实际情况与相关单位或者个人协商，采取措施消除影响和危害。
适用语境与履行义务
-/
def check_20a2868f4a04_15 : Rule :=
  ⟨"对影响和危害古树名木生长的生产生活设施", "古树名木行政主管部门", "", "根据实际情况与相关单位或者个人协商，采取措施消除影响和危害", .duty⟩
theorem rule_20a2868f4a04_15 (e : Evidence) :
    review check_20a2868f4a04_15 e = outcome check_20a2868f4a04_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a2868f4a04_15.context = .yes ∧ e.party check_20a2868f4a04_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a2868f4a04_15.action = .yes ∧ qualification check_20a2868f4a04_15 e = .yes :=
  review_iff check_20a2868f4a04_15 e
example : tests check_20a2868f4a04_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十八条（节选）　移植后，古树名木行政主管部门应当及时更新图文档案，办理移植登记，变更养护责任人，并报上级主管部门备案。
适用语境与履行义务
-/
def check_20a2868f4a04_18 : Rule :=
  ⟨"移植后", "古树名木行政主管部门", "", "及时更新图文档案，办理移植登记，变更养护责任人，并报上级主管部门备案", .duty⟩
theorem rule_20a2868f4a04_18 (e : Evidence) :
    review check_20a2868f4a04_18 e = outcome check_20a2868f4a04_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a2868f4a04_18.context = .yes ∧ e.party check_20a2868f4a04_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a2868f4a04_18.action = .yes ∧ qualification check_20a2868f4a04_18 e = .yes :=
  review_iff check_20a2868f4a04_18 e
example : tests check_20a2868f4a04_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第五条（节选）　自治州、县（市）人民政府应当加强对非物质文化遗产保护工作的领导，将非物质文化遗产保护为核心的国家级民族文化生态保护区总体规划纳入国民经济和社会发展规划，与相关的专门性规划和专项规划相衔接。
适用语境与履行义务
-/
def check_5ec0b2def8e8_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强对非物质文化遗产保护工作的领导，将非物质文化遗产保护为核心的国家级民族文化生态保护区总体规划纳入国民经济和社会发展规划，与相关的专门性规划和专项规划相衔接", .duty⟩
theorem rule_5ec0b2def8e8_5 (e : Evidence) :
    review check_5ec0b2def8e8_5 e = outcome check_5ec0b2def8e8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ec0b2def8e8_5.context = .yes ∧ e.party check_5ec0b2def8e8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ec0b2def8e8_5.action = .yes ∧ qualification check_5ec0b2def8e8_5 e = .yes :=
  review_iff check_5ec0b2def8e8_5 e
example : tests check_5ec0b2def8e8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十九条（节选）　对影响原住居民文化生态的水电、矿产、移民搬迁等重大项目，建设单位应当在施工前进行非物质文化遗产整体性调查，并在自治州、县（市）文化主管部门的指导下制定保护方案并组织实施。
适用语境与履行义务
-/
def check_5ec0b2def8e8_29 : Rule :=
  ⟨"对影响原住居民文化生态的水电、矿产、移民搬迁等重大项目", "建设单位", "", "在施工前进行非物质文化遗产整体性调查，并在自治州、县（市）文化主管部门的指导下制定保护方案并组织实施", .duty⟩
theorem rule_5ec0b2def8e8_29 (e : Evidence) :
    review check_5ec0b2def8e8_29 e = outcome check_5ec0b2def8e8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ec0b2def8e8_29.context = .yes ∧ e.party check_5ec0b2def8e8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ec0b2def8e8_29.action = .yes ∧ qualification check_5ec0b2def8e8_29 e = .yes :=
  review_iff check_5ec0b2def8e8_29 e
example : tests check_5ec0b2def8e8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十二条（节选）　自治州、县（市）人民政府应当设立非物质文化遗产专项资金，用于支持非物质文化遗产保护和传承工作，补助非物质文化遗产代表性项目、代表性传承人、文化生态保护区等开展保护传承活动发生的支出。
适用语境与履行义务
-/
def check_5ec0b2def8e8_32 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "设立非物质文化遗产专项资金，用于支持非物质文化遗产保护和传承工作，补助非物质文化遗产代表性项目、代表性传承人、文化生态保护区等开展保护传承活动发生的支出", .duty⟩
theorem rule_5ec0b2def8e8_32 (e : Evidence) :
    review check_5ec0b2def8e8_32 e = outcome check_5ec0b2def8e8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ec0b2def8e8_32.context = .yes ∧ e.party check_5ec0b2def8e8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ec0b2def8e8_32.action = .yes ∧ qualification check_5ec0b2def8e8_32 e = .yes :=
  review_iff check_5ec0b2def8e8_32 e
example : tests check_5ec0b2def8e8_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三条（节选）　城市管理应当遵循以人为本、统一治理、分级负责、公众参与、服务优先、社会监督的原则。
适用语境与履行义务
-/
def check_1d9ccb0f1607_3 : Rule :=
  ⟨"城市管理", "城市管理", "", "遵循以人为本、统一治理、分级负责、公众参与、服务优先、社会监督的原则", .duty⟩
theorem rule_1d9ccb0f1607_3 (e : Evidence) :
    review check_1d9ccb0f1607_3 e = outcome check_1d9ccb0f1607_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_3.context = .yes ∧ e.party check_1d9ccb0f1607_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_3.action = .yes ∧ qualification check_1d9ccb0f1607_3 e = .yes :=
  review_iff check_1d9ccb0f1607_3 e
example : tests check_1d9ccb0f1607_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十二条（节选）　市政公用配套设施应当与城市建设主体工程同时设计、同时施工、同时交付使用，工程完工后及时移交档案资料。
适用语境与履行义务
-/
def check_1d9ccb0f1607_12 : Rule :=
  ⟨"市政公用配套设施", "市政公用配套设施", "", "与城市建设主体工程同时设计、同时施工、同时交付使用，工程完工后及时移交档案资料", .duty⟩
theorem rule_1d9ccb0f1607_12 (e : Evidence) :
    review check_1d9ccb0f1607_12 e = outcome check_1d9ccb0f1607_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_12.context = .yes ∧ e.party check_1d9ccb0f1607_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_12.action = .yes ∧ qualification check_1d9ccb0f1607_12 e = .yes :=
  review_iff check_1d9ccb0f1607_12 e
example : tests check_1d9ccb0f1607_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十六条（节选）　城市排水设施建设应当实行雨水、污水分流。
适用语境与履行义务
-/
def check_1d9ccb0f1607_16 : Rule :=
  ⟨"城市排水设施建设", "城市排水设施建设", "", "实行雨水、污水分流", .duty⟩
theorem rule_1d9ccb0f1607_16 (e : Evidence) :
    review check_1d9ccb0f1607_16 e = outcome check_1d9ccb0f1607_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_16.context = .yes ∧ e.party check_1d9ccb0f1607_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_16.action = .yes ∧ qualification check_1d9ccb0f1607_16 e = .yes :=
  review_iff check_1d9ccb0f1607_16 e
example : tests check_1d9ccb0f1607_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十九条（节选）　城市建（构）筑物外立面、沿街道两侧建（构）筑物及其夜间亮化等设施应当保持整洁、完好。
适用语境与履行义务
-/
def check_1d9ccb0f1607_19 : Rule :=
  ⟨"城市建（构）筑物外立面、沿街道两侧建（构）筑物及其夜间亮化等设施", "城市建（构）筑物外立面、沿街道两侧建（构）筑物及其夜间亮化等设施", "", "保持整洁、完好", .duty⟩
theorem rule_1d9ccb0f1607_19 (e : Evidence) :
    review check_1d9ccb0f1607_19 e = outcome check_1d9ccb0f1607_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_19.context = .yes ∧ e.party check_1d9ccb0f1607_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_19.action = .yes ∧ qualification check_1d9ccb0f1607_19 e = .yes :=
  review_iff check_1d9ccb0f1607_19 e
example : tests check_1d9ccb0f1607_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十四条（节选）　集贸市场应当提供满足农牧民初级农产品交易需要的区域。
适用语境与履行义务
-/
def check_1d9ccb0f1607_24 : Rule :=
  ⟨"集贸市场", "集贸市场", "", "提供满足农牧民初级农产品交易需要的区域", .duty⟩
theorem rule_1d9ccb0f1607_24 (e : Evidence) :
    review check_1d9ccb0f1607_24 e = outcome check_1d9ccb0f1607_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_24.context = .yes ∧ e.party check_1d9ccb0f1607_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_24.action = .yes ∧ qualification check_1d9ccb0f1607_24 e = .yes :=
  review_iff check_1d9ccb0f1607_24 e
example : tests check_1d9ccb0f1607_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十九条（节选）　市人民政府在高考、中考等期间，可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前3日向社会公告。
适用语境与选择办理
-/
def check_1d9ccb0f1607_29 : Rule :=
  ⟨"市人民政府在高考、中考等期间", "市人民政府在高考、中考等期间", "", "对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前3日向社会公告", .choice⟩
theorem rule_1d9ccb0f1607_29 (e : Evidence) :
    review check_1d9ccb0f1607_29 e = outcome check_1d9ccb0f1607_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_29.context = .yes ∧ e.party check_1d9ccb0f1607_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_29.action = .yes ∧ qualification check_1d9ccb0f1607_29 e = .yes :=
  review_iff check_1d9ccb0f1607_29 e
example : tests check_1d9ccb0f1607_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十二条（节选）　城市绿化应当符合城市绿地系统规划。
适用语境与履行义务
-/
def check_1d9ccb0f1607_32 : Rule :=
  ⟨"城市绿化", "城市绿化", "", "符合城市绿地系统规划", .duty⟩
theorem rule_1d9ccb0f1607_32 (e : Evidence) :
    review check_1d9ccb0f1607_32 e = outcome check_1d9ccb0f1607_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_32.context = .yes ∧ e.party check_1d9ccb0f1607_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_32.action = .yes ∧ qualification check_1d9ccb0f1607_32 e = .yes :=
  review_iff check_1d9ccb0f1607_32 e
example : tests check_1d9ccb0f1607_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十六条（节选）　城乡规划主管部门审批新建城市道路交通项目或者土地使用性质变更的规划及新建、改建、扩建城市道路时，应当进行交通影响评价。
适用语境与履行义务
-/
def check_1d9ccb0f1607_36 : Rule :=
  ⟨"城乡规划主管部门审批新建城市道路交通项目或者土地使用性质变更的规划及新建、改建、扩建城市道路时", "城乡规划主管部门审批新建城市道路交通项目或者土地使用性质变更的规划及新建、改建、扩建城市道路时", "", "进行交通影响评价", .duty⟩
theorem rule_1d9ccb0f1607_36 (e : Evidence) :
    review check_1d9ccb0f1607_36 e = outcome check_1d9ccb0f1607_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_36.context = .yes ∧ e.party check_1d9ccb0f1607_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_36.action = .yes ∧ qualification check_1d9ccb0f1607_36 e = .yes :=
  review_iff check_1d9ccb0f1607_36 e
example : tests check_1d9ccb0f1607_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十八条（节选）　货车、公路客运车、轮式专用机械车、建筑施工车、专项作业车、拖拉机、载货三轮车、板车等在城市中心城区行驶时，应当按照指定时间、路线、区域行驶。
适用语境与履行义务
-/
def check_1d9ccb0f1607_38 : Rule :=
  ⟨"货车、公路客运车、轮式专用机械车、建筑施工车、专项作业车、拖拉机、载货三轮车、板车等在城市中心城区行驶时", "货车、公路客运车、轮式专用机械车、建筑施工车、专项作业车、拖拉机、载货三轮车、板车等在城市中心城区行驶时", "", "按照指定时间、路线、区域行驶", .duty⟩
theorem rule_1d9ccb0f1607_38 (e : Evidence) :
    review check_1d9ccb0f1607_38 e = outcome check_1d9ccb0f1607_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_38.context = .yes ∧ e.party check_1d9ccb0f1607_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_38.action = .yes ∧ qualification check_1d9ccb0f1607_38 e = .yes :=
  review_iff check_1d9ccb0f1607_38 e
example : tests check_1d9ccb0f1607_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十九条（节选）　机动车、非机动车不得占用公交站点停车。
适用语境与禁止行为
-/
def check_1d9ccb0f1607_39 : Rule :=
  ⟨"机动车、非机动车", "机动车、非机动车", "", "占用公交站点停车", .ban⟩
theorem rule_1d9ccb0f1607_39 (e : Evidence) :
    review check_1d9ccb0f1607_39 e = outcome check_1d9ccb0f1607_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_39.context = .yes ∧ e.party check_1d9ccb0f1607_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_39.action = .yes ∧ qualification check_1d9ccb0f1607_39 e = .yes :=
  review_iff check_1d9ccb0f1607_39 e
example : tests check_1d9ccb0f1607_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
