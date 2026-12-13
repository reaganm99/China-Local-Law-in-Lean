import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第六条（节选）　各级工会对涉及职工权益的法律、法规在企业的贯彻落实情况进行监督，有关单位应当予以支持和协助。
适用语境与履行义务
-/
def check_7cbb41a6faf5_6 : Rule :=
  ⟨"各级工会对涉及职工权益的法律、法规在企业的贯彻落实情况进行监督", "有关单位", "", "予以支持和协助", .duty⟩
theorem rule_7cbb41a6faf5_6 (e : Evidence) :
    review check_7cbb41a6faf5_6 e = outcome check_7cbb41a6faf5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cbb41a6faf5_6.context = .yes ∧ e.party check_7cbb41a6faf5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cbb41a6faf5_6.action = .yes ∧ qualification check_7cbb41a6faf5_6 e = .yes :=
  review_iff check_7cbb41a6faf5_6 e
example : tests check_7cbb41a6faf5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十三条（节选）　企业行政领导人不得以职工代表身份进入董事会和监事会。
适用语境与禁止行为
-/
def check_7cbb41a6faf5_13 : Rule :=
  ⟨"企业行政领导人", "企业行政领导人", "", "以职工代表身份进入董事会和监事会", .ban⟩
theorem rule_7cbb41a6faf5_13 (e : Evidence) :
    review check_7cbb41a6faf5_13 e = outcome check_7cbb41a6faf5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cbb41a6faf5_13.context = .yes ∧ e.party check_7cbb41a6faf5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cbb41a6faf5_13.action = .yes ∧ qualification check_7cbb41a6faf5_13 e = .yes :=
  review_iff check_7cbb41a6faf5_13 e
example : tests check_7cbb41a6faf5_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十八条（节选）　市、县（市、区）人民政府应当保障工会和职工代表依法参加劳动争议仲裁委员会、社会保险监督委员会、劳动安全生产委员会等机构，协调企业劳动关系，保障职工劳动安全，维护职工合法权益。
适用语境与履行义务
-/
def check_7cbb41a6faf5_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "保障工会和职工代表依法参加劳动争议仲裁委员会、社会保险监督委员会、劳动安全生产委员会等机构，协调企业劳动关系，保障职工劳动安全，维护职工合法权益", .duty⟩
theorem rule_7cbb41a6faf5_18 (e : Evidence) :
    review check_7cbb41a6faf5_18 e = outcome check_7cbb41a6faf5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cbb41a6faf5_18.context = .yes ∧ e.party check_7cbb41a6faf5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cbb41a6faf5_18.action = .yes ∧ qualification check_7cbb41a6faf5_18 e = .yes :=
  review_iff check_7cbb41a6faf5_18 e
example : tests check_7cbb41a6faf5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第五条（节选）　新闻媒体应当及时对见义勇为事迹进行宣传报道。
限定方式与履行义务
-/
def check_2cb6c1df2582_5 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "及时", "对见义勇为事迹进行宣传报道", .duty⟩
theorem rule_2cb6c1df2582_5 (e : Evidence) :
    review check_2cb6c1df2582_5 e = outcome check_2cb6c1df2582_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cb6c1df2582_5.context = .yes ∧ e.party check_2cb6c1df2582_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cb6c1df2582_5.action = .yes ∧ qualification check_2cb6c1df2582_5 e = .yes :=
  review_iff check_2cb6c1df2582_5 e
example : tests check_2cb6c1df2582_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第八条（节选）　见义勇为人员或者其他公民也可以直接向认定机关申报或者举荐。
适用语境与选择办理
-/
def check_2cb6c1df2582_8 : Rule :=
  ⟨"见义勇为人员或者其他公民也", "见义勇为人员或者其他公民也", "", "直接向认定机关申报或者举荐", .choice⟩
theorem rule_2cb6c1df2582_8 (e : Evidence) :
    review check_2cb6c1df2582_8 e = outcome check_2cb6c1df2582_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cb6c1df2582_8.context = .yes ∧ e.party check_2cb6c1df2582_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cb6c1df2582_8.action = .yes ∧ qualification check_2cb6c1df2582_8 e = .yes :=
  review_iff check_2cb6c1df2582_8 e
example : tests check_2cb6c1df2582_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十五条（节选）　市、县（市、区）应当依法设立见义勇为专项资金，用于对见义勇为人员及其亲属的奖励和救济。
适用语境与履行义务
-/
def check_2cb6c1df2582_15 : Rule :=
  ⟨"市、县（市、区）", "市、县（市、区）", "", "依法设立见义勇为专项资金，用于对见义勇为人员及其亲属的奖励和救济", .duty⟩
theorem rule_2cb6c1df2582_15 (e : Evidence) :
    review check_2cb6c1df2582_15 e = outcome check_2cb6c1df2582_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cb6c1df2582_15.context = .yes ∧ e.party check_2cb6c1df2582_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cb6c1df2582_15.action = .yes ∧ qualification check_2cb6c1df2582_15 e = .yes :=
  review_iff check_2cb6c1df2582_15 e
example : tests check_2cb6c1df2582_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十一条（节选）　历史建筑的所有权人应当承担历史建筑的维护修缮费用。
适用语境与履行义务
-/
def check_1729a8f7a203_31 : Rule :=
  ⟨"历史建筑的所有权人", "历史建筑的所有权人", "", "承担历史建筑的维护修缮费用", .duty⟩
theorem rule_1729a8f7a203_31 (e : Evidence) :
    review check_1729a8f7a203_31 e = outcome check_1729a8f7a203_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1729a8f7a203_31.context = .yes ∧ e.party check_1729a8f7a203_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1729a8f7a203_31.action = .yes ∧ qualification check_1729a8f7a203_31 e = .yes :=
  review_iff check_1729a8f7a203_31 e
example : tests check_1729a8f7a203_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十一条（节选）　市、县（市）、吉利区人民政府在编制或审批新区开发、旧区改建方案时，应当按照中小学校、幼儿园布局专项规划预留建设用地。
适用语境与履行义务
-/
def check_9ad8c88dbd6b_11 : Rule :=
  ⟨"市、县（市）、吉利区人民政府在编制或审批新区开发、旧区改建方案时", "市、县（市）、吉利区人民政府在编制或审批新区开发、旧区改建方案时", "", "按照中小学校、幼儿园布局专项规划预留建设用地", .duty⟩
theorem rule_9ad8c88dbd6b_11 (e : Evidence) :
    review check_9ad8c88dbd6b_11 e = outcome check_9ad8c88dbd6b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ad8c88dbd6b_11.context = .yes ∧ e.party check_9ad8c88dbd6b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ad8c88dbd6b_11.action = .yes ∧ qualification check_9ad8c88dbd6b_11 e = .yes :=
  review_iff check_9ad8c88dbd6b_11 e
example : tests check_9ad8c88dbd6b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十四条（节选）　新建、改（扩）建城市道路交付使用后五年内、大修城市道路竣工后三年内不得挖掘。
适用语境与禁止行为
-/
def check_9ed1898c7425_24 : Rule :=
  ⟨"新建、改（扩）建城市道路交付使用后五年内、大修城市道路竣工后三年内", "新建、改（扩）建城市道路交付使用后五年内、大修城市道路竣工后三年内", "", "挖掘", .ban⟩
theorem rule_9ed1898c7425_24 (e : Evidence) :
    review check_9ed1898c7425_24 e = outcome check_9ed1898c7425_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ed1898c7425_24.context = .yes ∧ e.party check_9ed1898c7425_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ed1898c7425_24.action = .yes ∧ qualification check_9ed1898c7425_24 e = .yes :=
  review_iff check_9ed1898c7425_24 e
example : tests check_9ed1898c7425_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二条（节选）　在本市行政区域内勘查、开采矿产资源及经营矿产品的单位和个人，必须遵守本办法。
适用语境与履行义务
-/
def check_5a6081d19124_2 : Rule :=
  ⟨"在本市行政区域内勘查、开采矿产资源及经营矿产品的单位和个人", "在本市行政区域内勘查、开采矿产资源及经营矿产品的单位和个人", "", "遵守本办法", .duty⟩
theorem rule_5a6081d19124_2 (e : Evidence) :
    review check_5a6081d19124_2 e = outcome check_5a6081d19124_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a6081d19124_2.context = .yes ∧ e.party check_5a6081d19124_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a6081d19124_2.action = .yes ∧ qualification check_5a6081d19124_2 e = .yes :=
  review_iff check_5a6081d19124_2 e
example : tests check_5a6081d19124_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第十三条（节选）　建设铁路、公路、工厂、水库、输油输气管道、输电线路、通讯设施和大型建筑物或者建筑群及其他重要建设项目，应当避免压覆重要矿床。
适用语境与履行义务
-/
def check_5a6081d19124_13 : Rule :=
  ⟨"建设铁路、公路、工厂、水库、输油输气管道、输电线路、通讯设施和大型建筑物或者建筑群及其他重要建设项目", "建设铁路、公路、工厂、水库、输油输气管道、输电线路、通讯设施和大型建筑物或者建筑群及其他重要建设项目", "", "避免压覆重要矿床", .duty⟩
theorem rule_5a6081d19124_13 (e : Evidence) :
    review check_5a6081d19124_13 e = outcome check_5a6081d19124_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a6081d19124_13.context = .yes ∧ e.party check_5a6081d19124_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a6081d19124_13.action = .yes ∧ qualification check_5a6081d19124_13 e = .yes :=
  review_iff check_5a6081d19124_13 e
example : tests check_5a6081d19124_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十条（节选）　在地质遗迹保护区、风景名胜区、自然保护区和需要特殊保护的河道、林地及一定范围内，禁止损害保护对象的矿产资源开采活动。
适用语境与禁止行为
-/
def check_5a6081d19124_20 : Rule :=
  ⟨"在地质遗迹保护区、风景名胜区、自然保护区和需要特殊保护的河道、林地及一定范围内", "在地质遗迹保护区、风景名胜区、自然保护区和需要特殊保护的河道、林地及一定范围内", "", "损害保护对象的矿产资源开采活动", .ban⟩
theorem rule_5a6081d19124_20 (e : Evidence) :
    review check_5a6081d19124_20 e = outcome check_5a6081d19124_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a6081d19124_20.context = .yes ∧ e.party check_5a6081d19124_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a6081d19124_20.action = .yes ∧ qualification check_5a6081d19124_20 e = .yes :=
  review_iff check_5a6081d19124_20 e
example : tests check_5a6081d19124_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十条（节选）　具备分户用热计量条件的热用户，热经营企业应当按照分户计量的方式收费。
适用语境与履行义务
-/
def check_1a591a385af0_20 : Rule :=
  ⟨"具备分户用热计量条件的热用户", "热经营企业", "", "按照分户计量的方式收费", .duty⟩
theorem rule_1a591a385af0_20 (e : Evidence) :
    review check_1a591a385af0_20 e = outcome check_1a591a385af0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a591a385af0_20.context = .yes ∧ e.party check_1a591a385af0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a591a385af0_20.action = .yes ∧ qualification check_1a591a385af0_20 e = .yes :=
  review_iff check_1a591a385af0_20 e
example : tests check_1a591a385af0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十条（节选）　热经营企业对热用户室内供热设施进行检查、维修时，应当事先告知热用户。
限定方式与履行义务
-/
def check_1a591a385af0_30 : Rule :=
  ⟨"热经营企业对热用户室内供热设施进行检查、维修时", "热经营企业对热用户室内供热设施进行检查、维修时", "事先", "告知热用户", .duty⟩
theorem rule_1a591a385af0_30 (e : Evidence) :
    review check_1a591a385af0_30 e = outcome check_1a591a385af0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a591a385af0_30.context = .yes ∧ e.party check_1a591a385af0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a591a385af0_30.action = .yes ∧ qualification check_1a591a385af0_30 e = .yes :=
  review_iff check_1a591a385af0_30 e
example : tests check_1a591a385af0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
