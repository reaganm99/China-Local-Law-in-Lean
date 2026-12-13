import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第十五条（节选）　市、区人民政府应当建立健全防治学生欺凌工作协调机制。
适用语境与履行义务
-/
def check_bdab1d75184a_15 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "建立健全防治学生欺凌工作协调机制", .duty⟩
theorem rule_bdab1d75184a_15 (e : Evidence) :
    review check_bdab1d75184a_15 e = outcome check_bdab1d75184a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdab1d75184a_15.context = .yes ∧ e.party check_bdab1d75184a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdab1d75184a_15.action = .yes ∧ qualification check_bdab1d75184a_15 e = .yes :=
  review_iff check_bdab1d75184a_15 e
example : tests check_bdab1d75184a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第六十七条（节选）　行政执法机关应当在广泛收集市场主体意见的基础上编制监管事项清单，明确监管主体、对象、内容、方式和处置责任等事项，实行清单动态调整并向社会公布，实现监管全覆盖。
适用语境与履行义务
-/
def check_0b518ae15e59_67 : Rule :=
  ⟨"行政执法机关", "行政执法机关", "", "在广泛收集市场主体意见的基础上编制监管事项清单，明确监管主体、对象、内容、方式和处置责任等事项，实行清单动态调整并向社会公布，实现监管全覆盖", .duty⟩
theorem rule_0b518ae15e59_67 (e : Evidence) :
    review check_0b518ae15e59_67 e = outcome check_0b518ae15e59_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b518ae15e59_67.context = .yes ∧ e.party check_0b518ae15e59_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b518ae15e59_67.action = .yes ∧ qualification check_0b518ae15e59_67 e = .yes :=
  review_iff check_0b518ae15e59_67 e
example : tests check_0b518ae15e59_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十九条（节选）　个人用餐应当按需合理点餐、适量取餐、文明节约用餐，践行“光盘行动”。
适用语境与履行义务
-/
def check_dda2d2695802_19 : Rule :=
  ⟨"个人用餐", "个人用餐", "", "按需合理点餐、适量取餐、文明节约用餐，践行“光盘行动”", .duty⟩
theorem rule_dda2d2695802_19 (e : Evidence) :
    review check_dda2d2695802_19 e = outcome check_dda2d2695802_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_dda2d2695802_19.context = .yes ∧ e.party check_dda2d2695802_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dda2d2695802_19.action = .yes ∧ qualification check_dda2d2695802_19 e = .yes :=
  review_iff check_dda2d2695802_19 e
example : tests check_dda2d2695802_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第九条（节选）　国土空间规划编制应当以国土调查成果为基础，整合地籍调查、确权登记、海洋调查、海岸线勘测、交通调查等各类空间关联数据，形成完整、准确、统一的底图。
适用语境与履行义务
-/
def check_394abda6a156_9 : Rule :=
  ⟨"国土空间规划编制", "国土空间规划编制", "", "以国土调查成果为基础，整合地籍调查、确权登记、海洋调查、海岸线勘测、交通调查等各类空间关联数据，形成完整、准确、统一的底图", .duty⟩
theorem rule_394abda6a156_9 (e : Evidence) :
    review check_394abda6a156_9 e = outcome check_394abda6a156_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_394abda6a156_9.context = .yes ∧ e.party check_394abda6a156_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_394abda6a156_9.action = .yes ∧ qualification check_394abda6a156_9 e = .yes :=
  review_iff check_394abda6a156_9 e
example : tests check_394abda6a156_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第六条（节选）　超限运输单位必须承担为安全通行所采取的技术保护措施和修复损坏部分所需的费用。
适用语境与履行义务
-/
def check_2697bb2360ec_6 : Rule :=
  ⟨"超限运输单位", "超限运输单位", "", "承担为安全通行所采取的技术保护措施和修复损坏部分所需的费用", .duty⟩
theorem rule_2697bb2360ec_6 (e : Evidence) :
    review check_2697bb2360ec_6 e = outcome check_2697bb2360ec_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2697bb2360ec_6.context = .yes ∧ e.party check_2697bb2360ec_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2697bb2360ec_6.action = .yes ∧ qualification check_2697bb2360ec_6 e = .yes :=
  review_iff check_2697bb2360ec_6 e
example : tests check_2697bb2360ec_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第三条（节选）　城市轨道交通沿线各区人民政府及其有关职能部门应当配合城市轨道交通的建设和保护工作。
适用语境与履行义务
-/
def check_bd6d64d17615_3 : Rule :=
  ⟨"城市轨道交通沿线各区人民政府及其有关职能部门", "城市轨道交通沿线各区人民政府及其有关职能部门", "", "配合城市轨道交通的建设和保护工作", .duty⟩
theorem rule_bd6d64d17615_3 (e : Evidence) :
    review check_bd6d64d17615_3 e = outcome check_bd6d64d17615_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6d64d17615_3.context = .yes ∧ e.party check_bd6d64d17615_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6d64d17615_3.action = .yes ∧ qualification check_bd6d64d17615_3 e = .yes :=
  review_iff check_bd6d64d17615_3 e
example : tests check_bd6d64d17615_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十条（节选）　乘客应当持有效车票或者有效乘车凭证乘车，配合工作人员查验。
适用语境与履行义务
-/
def check_bd6d64d17615_20 : Rule :=
  ⟨"乘客", "乘客", "", "持有效车票或者有效乘车凭证乘车，配合工作人员查验", .duty⟩
theorem rule_bd6d64d17615_20 (e : Evidence) :
    review check_bd6d64d17615_20 e = outcome check_bd6d64d17615_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6d64d17615_20.context = .yes ∧ e.party check_bd6d64d17615_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6d64d17615_20.action = .yes ∧ qualification check_bd6d64d17615_20 e = .yes :=
  review_iff check_bd6d64d17615_20 e
example : tests check_bd6d64d17615_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第五条（节选）　房地产登记簿应当记载房地产的坐落，房地产权利人的姓名或者名称，房屋和土地的面积，土地使用权取得的方式、期限和用途，房屋的来源、结构和用途，房地产他项权，房地产权利的限制，房地产登记时间等内容。
适用语境与履行义务
-/
def check_05334fdfe300_5 : Rule :=
  ⟨"房地产登记簿", "房地产登记簿", "", "记载房地产的坐落，房地产权利人的姓名或者名称，房屋和土地的面积，土地使用权取得的方式、期限和用途，房屋的来源、结构和用途，房地产他项权，房地产权利的限制，房地产登记时间等内容", .duty⟩
theorem rule_05334fdfe300_5 (e : Evidence) :
    review check_05334fdfe300_5 e = outcome check_05334fdfe300_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_05334fdfe300_5.context = .yes ∧ e.party check_05334fdfe300_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05334fdfe300_5.action = .yes ∧ qualification check_05334fdfe300_5 e = .yes :=
  review_iff check_05334fdfe300_5 e
example : tests check_05334fdfe300_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第四十六条（节选）　申请房地产转移登记时，预购商品房已设定抵押权预告登记并且抵押关系尚未终止的，预购商品房抵押权预告登记转为房地产抵押权登记，自然资源行政主管部门应当将有关事项记载于房地产登记簿，发给房地产他项权证，原预告登记证明书失效。
适用语境与履行义务
-/
def check_05334fdfe300_46 : Rule :=
  ⟨"申请房地产转移登记时，预购商品房已设定抵押权预告登记并且抵押关系尚未终止的，预购商品房抵押权预告登记转为房地产抵押权登记", "自然资源行政主管部门", "", "将有关事项记载于房地产登记簿，发给房地产他项权证，原预告登记证明书失效", .duty⟩
theorem rule_05334fdfe300_46 (e : Evidence) :
    review check_05334fdfe300_46 e = outcome check_05334fdfe300_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_05334fdfe300_46.context = .yes ∧ e.party check_05334fdfe300_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05334fdfe300_46.action = .yes ∧ qualification check_05334fdfe300_46 e = .yes :=
  review_iff check_05334fdfe300_46 e
example : tests check_05334fdfe300_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十八条（节选）　接到报案、求助的单位应当依法及时处理。
限定方式与履行义务
-/
def check_9b8b8c0ce158_28 : Rule :=
  ⟨"接到报案、求助的单位", "接到报案、求助的单位", "依法及时", "处理", .duty⟩
theorem rule_9b8b8c0ce158_28 (e : Evidence) :
    review check_9b8b8c0ce158_28 e = outcome check_9b8b8c0ce158_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b8b8c0ce158_28.context = .yes ∧ e.party check_9b8b8c0ce158_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b8b8c0ce158_28.action = .yes ∧ qualification check_9b8b8c0ce158_28 e = .yes :=
  review_iff check_9b8b8c0ce158_28 e
example : tests check_9b8b8c0ce158_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十三条（节选）　未经学校同意，机动车、电动自行车不得进入校园。
适用语境与禁止行为
-/
def check_ae4730b3c2da_13 : Rule :=
  ⟨"未经学校同意", "机动车、电动自行车", "", "进入校园", .ban⟩
theorem rule_ae4730b3c2da_13 (e : Evidence) :
    review check_ae4730b3c2da_13 e = outcome check_ae4730b3c2da_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae4730b3c2da_13.context = .yes ∧ e.party check_ae4730b3c2da_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae4730b3c2da_13.action = .yes ∧ qualification check_ae4730b3c2da_13 e = .yes :=
  review_iff check_ae4730b3c2da_13 e
example : tests check_ae4730b3c2da_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二十二条（节选）　未经安全生产教育和培训合格的从业人员，不得上岗作业。
适用语境与禁止行为
-/
def check_bf01e52da037_22 : Rule :=
  ⟨"未经安全生产教育和培训合格的从业人员", "未经安全生产教育和培训合格的从业人员", "", "上岗作业", .ban⟩
theorem rule_bf01e52da037_22 (e : Evidence) :
    review check_bf01e52da037_22 e = outcome check_bf01e52da037_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_22.context = .yes ∧ e.party check_bf01e52da037_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_22.action = .yes ∧ qualification check_bf01e52da037_22 e = .yes :=
  review_iff check_bf01e52da037_22 e
example : tests check_bf01e52da037_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二十五条（节选）　安全预评价报告应当报负有安全生产监督管理职责的部门备案。
适用语境与履行义务
-/
def check_bf01e52da037_25 : Rule :=
  ⟨"安全预评价报告", "安全预评价报告", "", "报负有安全生产监督管理职责的部门备案", .duty⟩
theorem rule_bf01e52da037_25 (e : Evidence) :
    review check_bf01e52da037_25 e = outcome check_bf01e52da037_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_25.context = .yes ∧ e.party check_bf01e52da037_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_25.action = .yes ∧ qualification check_bf01e52da037_25 e = .yes :=
  review_iff check_bf01e52da037_25 e
example : tests check_bf01e52da037_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第五条（节选）　市交通行政主管部门应当利用互联网等技术，统筹建设全市统一的巡游出租汽车运营、监管和服务平台，创新运营和监管方式，降低管理成本，提高服务水平。
适用语境与履行义务
-/
def check_78c65d315673_5 : Rule :=
  ⟨"市交通行政主管部门", "市交通行政主管部门", "", "利用互联网等技术，统筹建设全市统一的巡游出租汽车运营、监管和服务平台，创新运营和监管方式，降低管理成本，提高服务水平", .duty⟩
theorem rule_78c65d315673_5 (e : Evidence) :
    review check_78c65d315673_5 e = outcome check_78c65d315673_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_78c65d315673_5.context = .yes ∧ e.party check_78c65d315673_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78c65d315673_5.action = .yes ∧ qualification check_78c65d315673_5 e = .yes :=
  review_iff check_78c65d315673_5 e
example : tests check_78c65d315673_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第二十四条（节选）　市、区人民政府应当合理布局并推动建设固定的巡游出租汽车驾驶员综合服务区，设置明显标识，为驾驶员提供休息、用餐、如厕、车辆清洗和快修、充电等综合服务。
适用语境与履行义务
-/
def check_78c65d315673_24 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "合理布局并推动建设固定的巡游出租汽车驾驶员综合服务区，设置明显标识，为驾驶员提供休息、用餐、如厕、车辆清洗和快修、充电等综合服务", .duty⟩
theorem rule_78c65d315673_24 (e : Evidence) :
    review check_78c65d315673_24 e = outcome check_78c65d315673_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_78c65d315673_24.context = .yes ∧ e.party check_78c65d315673_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78c65d315673_24.action = .yes ∧ qualification check_78c65d315673_24 e = .yes :=
  review_iff check_78c65d315673_24 e
example : tests check_78c65d315673_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第十五条（节选）　市、区平安建设组织协调机构办公室应当建立健全平安建设信息共享机制，推动公共安全视频系统的联网应用，依法将平安建设工作有关的业务信息、数据资料接入城市运行管理中枢，提高平安建设智能化水平。
适用语境与履行义务
-/
def check_139a36455d9b_15 : Rule :=
  ⟨"市、区平安建设组织协调机构办公室", "市、区平安建设组织协调机构办公室", "", "建立健全平安建设信息共享机制，推动公共安全视频系统的联网应用，依法将平安建设工作有关的业务信息、数据资料接入城市运行管理中枢，提高平安建设智能化水平", .duty⟩
theorem rule_139a36455d9b_15 (e : Evidence) :
    review check_139a36455d9b_15 e = outcome check_139a36455d9b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_139a36455d9b_15.context = .yes ∧ e.party check_139a36455d9b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_139a36455d9b_15.action = .yes ∧ qualification check_139a36455d9b_15 e = .yes :=
  review_iff check_139a36455d9b_15 e
example : tests check_139a36455d9b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十五条（节选）　父母或者其他监护人应当关心未成年人的学习和生活，教育其遵守社会公德，指导其养成良好的学习和生活习惯，鼓励、支持其参加家庭劳动、社会公益劳动以及各类积极健康的文体活动、社会交往活动，增强自学、自理和自律能力，促进身心健康发展。
适用语境与履行义务
-/
def check_d166b0c88325_45 : Rule :=
  ⟨"父母或者其他监护人", "父母或者其他监护人", "", "关心未成年人的学习和生活，教育其遵守社会公德，指导其养成良好的学习和生活习惯，鼓励、支持其参加家庭劳动、社会公益劳动以及各类积极健康的文体活动、社会交往活动，增强自学、自理和自律能力，促进身心健康发展", .duty⟩
theorem rule_d166b0c88325_45 (e : Evidence) :
    review check_d166b0c88325_45 e = outcome check_d166b0c88325_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_d166b0c88325_45.context = .yes ∧ e.party check_d166b0c88325_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d166b0c88325_45.action = .yes ∧ qualification check_d166b0c88325_45 e = .yes :=
  review_iff check_d166b0c88325_45 e
example : tests check_d166b0c88325_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第六十八条（节选）　物业服务人应当建立完善档案制度，将共用设施设备管理养护记录、共用部位经营管理、业主清册、各类合同协议等与业主利益相关的资料进行存档。
适用语境与履行义务
-/
def check_0297df22a88d_68 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "建立完善档案制度，将共用设施设备管理养护记录、共用部位经营管理、业主清册、各类合同协议等与业主利益相关的资料进行存档", .duty⟩
theorem rule_0297df22a88d_68 (e : Evidence) :
    review check_0297df22a88d_68 e = outcome check_0297df22a88d_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_0297df22a88d_68.context = .yes ∧ e.party check_0297df22a88d_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0297df22a88d_68.action = .yes ∧ qualification check_0297df22a88d_68 e = .yes :=
  review_iff check_0297df22a88d_68 e
example : tests check_0297df22a88d_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第七十六条（节选）　物业服务合同应当采用书面形式。
适用语境与履行义务
-/
def check_0297df22a88d_76 : Rule :=
  ⟨"物业服务合同", "物业服务合同", "", "采用书面形式", .duty⟩
theorem rule_0297df22a88d_76 (e : Evidence) :
    review check_0297df22a88d_76 e = outcome check_0297df22a88d_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_0297df22a88d_76.context = .yes ∧ e.party check_0297df22a88d_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0297df22a88d_76.action = .yes ∧ qualification check_0297df22a88d_76 e = .yes :=
  review_iff check_0297df22a88d_76 e
example : tests check_0297df22a88d_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第七十九条（节选）　原物业服务人退出物业服务区域后，请求业主支付拖欠的物业服务费的，业主大会选聘的新物业服务人应当给予必要的协助。
适用语境与履行义务
-/
def check_0297df22a88d_79 : Rule :=
  ⟨"原物业服务人退出物业服务区域后，请求业主支付拖欠的物业服务费的", "业主大会选聘的新物业服务人", "", "给予必要的协助", .duty⟩
theorem rule_0297df22a88d_79 (e : Evidence) :
    review check_0297df22a88d_79 e = outcome check_0297df22a88d_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_0297df22a88d_79.context = .yes ∧ e.party check_0297df22a88d_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0297df22a88d_79.action = .yes ∧ qualification check_0297df22a88d_79 e = .yes :=
  review_iff check_0297df22a88d_79 e
example : tests check_0297df22a88d_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第十七条（节选）　生态公益林动态监测结果应当作为生态公益林规划建设、区划界定和政府目标绩效考核的依据。
适用语境与履行义务
-/
def check_94541b94951b_17 : Rule :=
  ⟨"生态公益林动态监测结果", "生态公益林动态监测结果", "", "作为生态公益林规划建设、区划界定和政府目标绩效考核的依据", .duty⟩
theorem rule_94541b94951b_17 (e : Evidence) :
    review check_94541b94951b_17 e = outcome check_94541b94951b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_94541b94951b_17.context = .yes ∧ e.party check_94541b94951b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94541b94951b_17.action = .yes ∧ qualification check_94541b94951b_17 e = .yes :=
  review_iff check_94541b94951b_17 e
example : tests check_94541b94951b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十三条（节选）　市、区人民政府应当依法建立农业和农村生态环境保护协调机制，加强农业和农村环境统一规划和综合治理，安排一定比例的生态环境保护专项资金用于农业农村生态环境保护，鼓励发展生态农业，推广应用清洁能源，防止农业面源污染。
适用语境与履行义务
-/
def check_369481497de3_43 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "依法建立农业和农村生态环境保护协调机制，加强农业和农村环境统一规划和综合治理，安排一定比例的生态环境保护专项资金用于农业农村生态环境保护，鼓励发展生态农业，推广应用清洁能源，防止农业面源污染", .duty⟩
theorem rule_369481497de3_43 (e : Evidence) :
    review check_369481497de3_43 e = outcome check_369481497de3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_369481497de3_43.context = .yes ∧ e.party check_369481497de3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_369481497de3_43.action = .yes ∧ qualification check_369481497de3_43 e = .yes :=
  review_iff check_369481497de3_43 e
example : tests check_369481497de3_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第十九条（节选）　新建、扩建道路，建设单位应当按照相关规范设置非机动车道。
适用语境与履行义务
-/
def check_4d4de3aad202_19 : Rule :=
  ⟨"新建、扩建道路", "建设单位", "", "按照相关规范设置非机动车道", .duty⟩
theorem rule_4d4de3aad202_19 (e : Evidence) :
    review check_4d4de3aad202_19 e = outcome check_4d4de3aad202_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4de3aad202_19.context = .yes ∧ e.party check_4d4de3aad202_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4de3aad202_19.action = .yes ∧ qualification check_4d4de3aad202_19 e = .yes :=
  review_iff check_4d4de3aad202_19 e
example : tests check_4d4de3aad202_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第四十一条（节选）　驾驶用于即时配送等民生服务行业的电动自行车上道路行驶应当悬挂专用号牌。
适用语境与履行义务
-/
def check_4d4de3aad202_41 : Rule :=
  ⟨"驾驶用于即时配送等民生服务行业的电动自行车上道路行驶", "驾驶用于即时配送等民生服务行业的电动自行车上道路行驶", "", "悬挂专用号牌", .duty⟩
theorem rule_4d4de3aad202_41 (e : Evidence) :
    review check_4d4de3aad202_41 e = outcome check_4d4de3aad202_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4de3aad202_41.context = .yes ∧ e.party check_4d4de3aad202_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4de3aad202_41.action = .yes ∧ qualification check_4d4de3aad202_41 e = .yes :=
  review_iff check_4d4de3aad202_41 e
example : tests check_4d4de3aad202_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十三条（节选）　市社会保险行政主管部门应当逐步扩大异地就医直接结算的地区，方便参保人员异地就医直接结算。
适用语境与履行义务
-/
def check_c44b958f285e_43 : Rule :=
  ⟨"市社会保险行政主管部门", "市社会保险行政主管部门", "", "逐步扩大异地就医直接结算的地区，方便参保人员异地就医直接结算", .duty⟩
theorem rule_c44b958f285e_43 (e : Evidence) :
    review check_c44b958f285e_43 e = outcome check_c44b958f285e_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_43.context = .yes ∧ e.party check_c44b958f285e_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_43.action = .yes ∧ qualification check_c44b958f285e_43 e = .yes :=
  review_iff check_c44b958f285e_43 e
example : tests check_c44b958f285e_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十二条（节选）　市民政部门应当制定全市统一的社会工作服务协议范本。
适用语境与履行义务
-/
def check_6b7cfa451e48_22 : Rule :=
  ⟨"市民政部门", "市民政部门", "", "制定全市统一的社会工作服务协议范本", .duty⟩
theorem rule_6b7cfa451e48_22 (e : Evidence) :
    review check_6b7cfa451e48_22 e = outcome check_6b7cfa451e48_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b7cfa451e48_22.context = .yes ∧ e.party check_6b7cfa451e48_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b7cfa451e48_22.action = .yes ∧ qualification check_6b7cfa451e48_22 e = .yes :=
  review_iff check_6b7cfa451e48_22 e
example : tests check_6b7cfa451e48_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三条（节选）　科学技术普及（以下称科普）应当坚持政府主导、社会支持、全民参与、资源共享和讲求实效的原则。
适用语境与履行义务
-/
def check_4b067e99f7ea_3 : Rule :=
  ⟨"科学技术普及（以下称科普）", "科学技术普及（以下称科普）", "", "坚持政府主导、社会支持、全民参与、资源共享和讲求实效的原则", .duty⟩
theorem rule_4b067e99f7ea_3 (e : Evidence) :
    review check_4b067e99f7ea_3 e = outcome check_4b067e99f7ea_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b067e99f7ea_3.context = .yes ∧ e.party check_4b067e99f7ea_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b067e99f7ea_3.action = .yes ∧ qualification check_4b067e99f7ea_3 e = .yes :=
  review_iff check_4b067e99f7ea_3 e
example : tests check_4b067e99f7ea_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
