import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十一条（节选）　市人民代表大会主席团或者十分之一以上的市人民代表大会代表联名，可以书面提出对本市选出的省人民代表大会代表的罢免案，
首项明确行为的选择办理
-/
def check_04048ecbfdd0_51 : Rule :=
  ⟨"市人民代表大会主席团或者十分之一以上的市人民代表大会代表联名，", "本分句依上下文确定的适用主体", "书面", "提出对本市选出的省人民代表大会代表的罢免案", .choice⟩
theorem rule_04048ecbfdd0_51 (e : Evidence) :
    review check_04048ecbfdd0_51 e = outcome check_04048ecbfdd0_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_51.context = .yes ∧ e.party check_04048ecbfdd0_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_51.action = .yes ∧ qualification check_04048ecbfdd0_51 e = .yes :=
  review_iff check_04048ecbfdd0_51 e
example : tests check_04048ecbfdd0_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第十一条（节选）　政务信息应当通过政府网站公开，
首项明确行为的履行义务
-/
def check_f9422a839238_11 : Rule :=
  ⟨"本条适用范围与共同条件", "政务信息", "", "通过政府网站公开", .duty⟩
theorem rule_f9422a839238_11 (e : Evidence) :
    review check_f9422a839238_11 e = outcome check_f9422a839238_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_11.context = .yes ∧ e.party check_f9422a839238_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_11.action = .yes ∧ qualification check_f9422a839238_11 e = .yes :=
  review_iff check_f9422a839238_11 e
example : tests check_f9422a839238_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十四条（节选）　起草单位或者组织起草的单位在起草地方性法规草案时，应当深入调查研究，
首项明确行为的履行义务
-/
def check_3147a4f1ca12_14 : Rule :=
  ⟨"起草单位或者组织起草的单位在起草地方性法规草案时，", "本分句依上下文确定的适用主体", "", "深入调查研究", .duty⟩
theorem rule_3147a4f1ca12_14 (e : Evidence) :
    review check_3147a4f1ca12_14 e = outcome check_3147a4f1ca12_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_14.context = .yes ∧ e.party check_3147a4f1ca12_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_14.action = .yes ∧ qualification check_3147a4f1ca12_14 e = .yes :=
  review_iff check_3147a4f1ca12_14 e
example : tests check_3147a4f1ca12_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十二条（节选）　乘客应当按照规定的标准支付车费，
首项明确行为的履行义务
-/
def check_0f9b0e745a36_22 : Rule :=
  ⟨"乘客", "本分句依上下文确定的适用主体", "", "按照规定的标准支付车费", .duty⟩
theorem rule_0f9b0e745a36_22 (e : Evidence) :
    review check_0f9b0e745a36_22 e = outcome check_0f9b0e745a36_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_22.context = .yes ∧ e.party check_0f9b0e745a36_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_22.action = .yes ∧ qualification check_0f9b0e745a36_22 e = .yes :=
  review_iff check_0f9b0e745a36_22 e
example : tests check_0f9b0e745a36_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十六条（节选）　经营者应当建立、健全车辆租赁服务管理制度，
首项明确行为的履行义务
-/
def check_0f9b0e745a36_26 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "建立、健全车辆租赁服务管理制度", .duty⟩
theorem rule_0f9b0e745a36_26 (e : Evidence) :
    review check_0f9b0e745a36_26 e = outcome check_0f9b0e745a36_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_26.context = .yes ∧ e.party check_0f9b0e745a36_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_26.action = .yes ∧ qualification check_0f9b0e745a36_26 e = .yes :=
  review_iff check_0f9b0e745a36_26 e
example : tests check_0f9b0e745a36_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十一条（节选）　浴室、旅店、美容美发店等公共场所的经营者应当依法向卫生主管部门申请办理卫生许可手续，
首项明确行为的履行义务
-/
def check_9618c25b6bd6_41 : Rule :=
  ⟨"本条适用范围与共同条件", "浴室、旅店、美容美发店等公共场所的经营者", "依法", "向卫生主管部门申请办理卫生许可手续", .duty⟩
theorem rule_9618c25b6bd6_41 (e : Evidence) :
    review check_9618c25b6bd6_41 e = outcome check_9618c25b6bd6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_9618c25b6bd6_41.context = .yes ∧ e.party check_9618c25b6bd6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9618c25b6bd6_41.action = .yes ∧ qualification check_9618c25b6bd6_41 e = .yes :=
  review_iff check_9618c25b6bd6_41 e
example : tests check_9618c25b6bd6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十四条（节选）　因废弃或者交通管理等原因，需要对原有坡道、道口进行调整或者封闭的，城市道路主管部门应当会同公安交通管理部门、城乡规划主管部门编制计划，
首项明确行为的履行义务
-/
def check_40c423ded152_34 : Rule :=
  ⟨"因废弃或者交通管理等原因，需要对原有坡道、道口进行调整或者封闭的", "城市道路主管部门", "", "会同公安交通管理部门、城乡规划主管部门编制计划", .duty⟩
theorem rule_40c423ded152_34 (e : Evidence) :
    review check_40c423ded152_34 e = outcome check_40c423ded152_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_40c423ded152_34.context = .yes ∧ e.party check_40c423ded152_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40c423ded152_34.action = .yes ∧ qualification check_40c423ded152_34 e = .yes :=
  review_iff check_40c423ded152_34 e
example : tests check_40c423ded152_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十七条（节选）　因突发事故或者不可抗力造成城市照明设施损坏，有关单位和个人应当保护现场，
首项明确行为的履行义务
-/
def check_626236e74fa5_37 : Rule :=
  ⟨"因突发事故或者不可抗力造成城市照明设施损坏", "有关单位和个人", "", "保护现场", .duty⟩
theorem rule_626236e74fa5_37 (e : Evidence) :
    review check_626236e74fa5_37 e = outcome check_626236e74fa5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_37.context = .yes ∧ e.party check_626236e74fa5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_37.action = .yes ∧ qualification check_626236e74fa5_37 e = .yes :=
  review_iff check_626236e74fa5_37 e
example : tests check_626236e74fa5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十八条（节选）　市、区（县）人民政府房产主管部门应当定期进行白蚁危害检查，
首项明确行为的履行义务
-/
def check_b95c3b1f5bf4_38 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区（县）人民政府房产主管部门", "定期", "进行白蚁危害检查", .duty⟩
theorem rule_b95c3b1f5bf4_38 (e : Evidence) :
    review check_b95c3b1f5bf4_38 e = outcome check_b95c3b1f5bf4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95c3b1f5bf4_38.context = .yes ∧ e.party check_b95c3b1f5bf4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95c3b1f5bf4_38.action = .yes ∧ qualification check_b95c3b1f5bf4_38 e = .yes :=
  review_iff check_b95c3b1f5bf4_38 e
example : tests check_b95c3b1f5bf4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十条（节选）　市精神文明建设工作机构应当会同新闻媒体及有关部门设立不文明行为曝光平台，
首项明确行为的履行义务
-/
def check_ba6bf778f9ca_40 : Rule :=
  ⟨"本条适用范围与共同条件", "市精神文明建设工作机构", "", "会同新闻媒体及有关部门设立不文明行为曝光平台", .duty⟩
theorem rule_ba6bf778f9ca_40 (e : Evidence) :
    review check_ba6bf778f9ca_40 e = outcome check_ba6bf778f9ca_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba6bf778f9ca_40.context = .yes ∧ e.party check_ba6bf778f9ca_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba6bf778f9ca_40.action = .yes ∧ qualification check_ba6bf778f9ca_40 e = .yes :=
  review_iff check_ba6bf778f9ca_40 e
example : tests check_ba6bf778f9ca_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十五条（节选）　市、县（区）见义勇为基金应当设立专门账户，
首项明确行为的履行义务
-/
def check_9d688e19a9fb_15 : Rule :=
  ⟨"市、县（区）见义勇为基金", "本分句依上下文确定的适用主体", "", "设立专门账户", .duty⟩
theorem rule_9d688e19a9fb_15 (e : Evidence) :
    review check_9d688e19a9fb_15 e = outcome check_9d688e19a9fb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_15.context = .yes ∧ e.party check_9d688e19a9fb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_15.action = .yes ∧ qualification check_9d688e19a9fb_15 e = .yes :=
  review_iff check_9d688e19a9fb_15 e
example : tests check_9d688e19a9fb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三十九条（节选）　市建设、交通运输、公安、安监等部门应当对轨道交通建设、运营安全进行监督检查，
首项明确行为的履行义务
-/
def check_28c96519ed73_39 : Rule :=
  ⟨"本条适用范围与共同条件", "市建设、交通运输、公安、安监等部门", "", "对轨道交通建设、运营安全进行监督检查", .duty⟩
theorem rule_28c96519ed73_39 (e : Evidence) :
    review check_28c96519ed73_39 e = outcome check_28c96519ed73_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c96519ed73_39.context = .yes ∧ e.party check_28c96519ed73_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c96519ed73_39.action = .yes ∧ qualification check_28c96519ed73_39 e = .yes :=
  review_iff check_28c96519ed73_39 e
example : tests check_28c96519ed73_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
