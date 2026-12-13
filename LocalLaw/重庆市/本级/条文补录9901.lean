import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十四条（节选）　专利管理部门裁决专利侵权纠纷、调解其他专利纠纷时，根据需要或者当事人的申请，可以向有关机构进行技术咨询，委托其进行检测、鉴定或者选聘相关领域专家担任技术调查官，提供专业支持。
可选行为记录
-/
def check_c490ba76abd3_24 : Rule :=
  ⟨"专利管理部门裁决专利侵权纠纷、调解其他专利纠纷时，根据需要或者当事人的申请，", "向有关机构进行技术咨询，委托其进行检测、鉴定或者选聘相关领域专家担任技术调查官，提供专业支持", .ordinary⟩
theorem rule_c490ba76abd3_24 (e : Evidence) :
    (review check_c490ba76abd3_24 e = success check_c490ba76abd3_24.mode ↔
      e.scope check_c490ba76abd3_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c490ba76abd3_24 e = .yes ∧ e.actionRecord check_c490ba76abd3_24.action = .yes) ∧
    (review check_c490ba76abd3_24 e = .unused ↔
      e.scope check_c490ba76abd3_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c490ba76abd3_24 e, unused_iff check_c490ba76abd3_24 e⟩
example : tests check_c490ba76abd3_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十六条（节选）　高等学校、中等职业学校以及科研机构等事业单位专业技术人员按照规定离岗创办科技型中小企业的，或者到小型微型企业任职提供技术支持的，经批准可以在国家规定的期限内保留人事关系。
可选行为记录
-/
def check_01a011b1d5d0_26 : Rule :=
  ⟨"高等学校、中等职业学校以及科研机构等事业单位专业技术人员按照规定离岗创办科技型中小企业的，或者到小型微型企业任职提供技术支持的，经批准", "在国家规定的期限内保留人事关系", .ordinary⟩
theorem rule_01a011b1d5d0_26 (e : Evidence) :
    (review check_01a011b1d5d0_26 e = success check_01a011b1d5d0_26.mode ↔
      e.scope check_01a011b1d5d0_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_01a011b1d5d0_26 e = .yes ∧ e.actionRecord check_01a011b1d5d0_26.action = .yes) ∧
    (review check_01a011b1d5d0_26 e = .unused ↔
      e.scope check_01a011b1d5d0_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_01a011b1d5d0_26 e, unused_iff check_01a011b1d5d0_26 e⟩
example : tests check_01a011b1d5d0_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十五条（节选）　市人民代表大会常务委员会作出重大事项决定，听取和审议市人民政府、市高级人民法院、市人民检察院的专项工作报告，组织对有关法律法规实施情况进行执法检查，可以根据代表建议、批评和意见中集中反映的问题确定议题。
可选行为记录
-/
def check_4dde4c1cf394_35 : Rule :=
  ⟨"市人民代表大会常务委员会作出重大事项决定，听取和审议市人民政府、市高级人民法院、市人民检察院的专项工作报告，组织对有关法律法规实施情况进行执法检查，", "根据代表建议、批评和意见中集中反映的问题确定议题", .ordinary⟩
theorem rule_4dde4c1cf394_35 (e : Evidence) :
    (review check_4dde4c1cf394_35 e = success check_4dde4c1cf394_35.mode ↔
      e.scope check_4dde4c1cf394_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4dde4c1cf394_35 e = .yes ∧ e.actionRecord check_4dde4c1cf394_35.action = .yes) ∧
    (review check_4dde4c1cf394_35 e = .unused ↔
      e.scope check_4dde4c1cf394_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4dde4c1cf394_35 e, unused_iff check_4dde4c1cf394_35 e⟩
example : tests check_4dde4c1cf394_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第九条（节选）　市人大常委会在市人民代表大会会议举行前，可以组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_d51fe30272d4_9 : Rule :=
  ⟨"市人大常委会在市人民代表大会会议举行前，", "组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_d51fe30272d4_9 (e : Evidence) :
    (review check_d51fe30272d4_9 e = success check_d51fe30272d4_9.mode ↔
      e.scope check_d51fe30272d4_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d51fe30272d4_9 e = .yes ∧ e.actionRecord check_d51fe30272d4_9.action = .yes) ∧
    (review check_d51fe30272d4_9 e = .unused ↔
      e.scope check_d51fe30272d4_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d51fe30272d4_9 e, unused_iff check_d51fe30272d4_9 e⟩
example : tests check_d51fe30272d4_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十三条（节选）　市人大常委会主任会议根据各代表团提出的意见，可以对主席团成员和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议和表决。
可选行为记录
-/
def check_d51fe30272d4_13 : Rule :=
  ⟨"市人大常委会主任会议根据各代表团提出的意见，", "对主席团成员和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议和表决", .ordinary⟩
theorem rule_d51fe30272d4_13 (e : Evidence) :
    (review check_d51fe30272d4_13 e = success check_d51fe30272d4_13.mode ↔
      e.scope check_d51fe30272d4_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d51fe30272d4_13 e = .yes ∧ e.actionRecord check_d51fe30272d4_13.action = .yes) ∧
    (review check_d51fe30272d4_13 e = .unused ↔
      e.scope check_d51fe30272d4_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d51fe30272d4_13 e, unused_iff check_d51fe30272d4_13 e⟩
example : tests check_d51fe30272d4_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十二条（节选）　人民调解委员会委员任期三年，可以连选连任。
可选行为记录
-/
def check_d7c2c61d3d90_12 : Rule :=
  ⟨"人民调解委员会委员任期三年，", "连选连任", .ordinary⟩
theorem rule_d7c2c61d3d90_12 (e : Evidence) :
    (review check_d7c2c61d3d90_12 e = success check_d7c2c61d3d90_12.mode ↔
      e.scope check_d7c2c61d3d90_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d7c2c61d3d90_12 e = .yes ∧ e.actionRecord check_d7c2c61d3d90_12.action = .yes) ∧
    (review check_d7c2c61d3d90_12 e = .unused ↔
      e.scope check_d7c2c61d3d90_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d7c2c61d3d90_12 e, unused_iff check_d7c2c61d3d90_12 e⟩
example : tests check_d7c2c61d3d90_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第二十七条（节选）　委托人对司法鉴定人有特殊要求的，经双方协商一致，也可以从本机构中选择符合条件的司法鉴定人进行鉴定。
可选行为记录
-/
def check_7ec003e486ca_27 : Rule :=
  ⟨"委托人对司法鉴定人有特殊要求的，经双方协商一致，也", "从本机构中选择符合条件的司法鉴定人进行鉴定", .ordinary⟩
theorem rule_7ec003e486ca_27 (e : Evidence) :
    (review check_7ec003e486ca_27 e = success check_7ec003e486ca_27.mode ↔
      e.scope check_7ec003e486ca_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7ec003e486ca_27 e = .yes ∧ e.actionRecord check_7ec003e486ca_27.action = .yes) ∧
    (review check_7ec003e486ca_27 e = .unused ↔
      e.scope check_7ec003e486ca_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7ec003e486ca_27 e, unused_iff check_7ec003e486ca_27 e⟩
example : tests check_7ec003e486ca_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十六条（节选）　以国土空间规划为依据，农村建设用地复垦为合格的耕地等农用地后，减少建设用地形成的建设用地增减挂钩节余指标或者地票，可以作为农用地转用指标的来源。
可选行为记录
-/
def check_22e4e7aa1373_56 : Rule :=
  ⟨"以国土空间规划为依据，农村建设用地复垦为合格的耕地等农用地后，减少建设用地形成的建设用地增减挂钩节余指标或者地票，", "作为农用地转用指标的来源", .ordinary⟩
theorem rule_22e4e7aa1373_56 (e : Evidence) :
    (review check_22e4e7aa1373_56 e = success check_22e4e7aa1373_56.mode ↔
      e.scope check_22e4e7aa1373_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_22e4e7aa1373_56 e = .yes ∧ e.actionRecord check_22e4e7aa1373_56.action = .yes) ∧
    (review check_22e4e7aa1373_56 e = .unused ↔
      e.scope check_22e4e7aa1373_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_22e4e7aa1373_56 e, unused_iff check_22e4e7aa1373_56 e⟩
example : tests check_22e4e7aa1373_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二十五条（节选）　企业转让、出租特许经营权或者将特许经营权交与其他单位或者个人经营的，天然气管理部门根据情况，可以缩短特许经营期限，或者终止特许经营协议。
可选行为记录
-/
def check_bb459f0b56b4_25 : Rule :=
  ⟨"企业转让、出租特许经营权或者将特许经营权交与其他单位或者个人经营的，天然气管理部门根据情况，", "缩短特许经营期限，或者终止特许经营协议", .ordinary⟩
theorem rule_bb459f0b56b4_25 (e : Evidence) :
    (review check_bb459f0b56b4_25 e = success check_bb459f0b56b4_25.mode ↔
      e.scope check_bb459f0b56b4_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bb459f0b56b4_25 e = .yes ∧ e.actionRecord check_bb459f0b56b4_25.action = .yes) ∧
    (review check_bb459f0b56b4_25 e = .unused ↔
      e.scope check_bb459f0b56b4_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bb459f0b56b4_25 e, unused_iff check_bb459f0b56b4_25 e⟩
example : tests check_bb459f0b56b4_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十五条（节选）　根据安排，市人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_a75e051f3c19_35 : Rule :=
  ⟨"根据安排，市人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_a75e051f3c19_35 (e : Evidence) :
    (review check_a75e051f3c19_35 e = success check_a75e051f3c19_35.mode ↔
      e.scope check_a75e051f3c19_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a75e051f3c19_35 e = .yes ∧ e.actionRecord check_a75e051f3c19_35.action = .yes) ∧
    (review check_a75e051f3c19_35 e = .unused ↔
      e.scope check_a75e051f3c19_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a75e051f3c19_35 e, unused_iff check_a75e051f3c19_35 e⟩
example : tests check_a75e051f3c19_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第十五条（节选）　具体补偿标准由双方协商确定，协商不成的，经双方同意，可以委托第三方评估。
可选委托记录
-/
def check_209bd84f4ce5_15 : Rule :=
  ⟨"具体补偿标准由双方协商确定，协商不成的，经双方同意，", "委托第三方评估", .delegate⟩
theorem rule_209bd84f4ce5_15 (e : Evidence) :
    (review check_209bd84f4ce5_15 e = success check_209bd84f4ce5_15.mode ↔
      e.scope check_209bd84f4ce5_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_209bd84f4ce5_15 e = .yes ∧ e.actionRecord check_209bd84f4ce5_15.action = .yes) ∧
    (review check_209bd84f4ce5_15 e = .unused ↔
      e.scope check_209bd84f4ce5_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_209bd84f4ce5_15 e, unused_iff check_209bd84f4ce5_15 e⟩
example : tests check_209bd84f4ce5_15 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十条（节选）　农民专业合作社成员以非货币财产出资的，由成员大会或者成员代表大会评估作价，也可以经成员大会或者成员代表大会同意，委托中介机构评估作价。
可选行为记录
-/
def check_e7d876fb22de_10 : Rule :=
  ⟨"农民专业合作社成员以非货币财产出资的，由成员大会或者成员代表大会评估作价，也", "经成员大会或者成员代表大会同意，委托中介机构评估作价", .ordinary⟩
theorem rule_e7d876fb22de_10 (e : Evidence) :
    (review check_e7d876fb22de_10 e = success check_e7d876fb22de_10.mode ↔
      e.scope check_e7d876fb22de_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e7d876fb22de_10 e = .yes ∧ e.actionRecord check_e7d876fb22de_10.action = .yes) ∧
    (review check_e7d876fb22de_10 e = .unused ↔
      e.scope check_e7d876fb22de_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e7d876fb22de_10 e, unused_iff check_e7d876fb22de_10 e⟩
example : tests check_e7d876fb22de_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十四条（节选）　执法检查可以采取座谈会、实地检查、第三方评估、问卷调查或者抽查等形式，深入了解情况，广泛听取意见。
可选行为记录
-/
def check_5da8a2c44507_34 : Rule :=
  ⟨"执法检查", "采取座谈会、实地检查、第三方评估、问卷调查或者抽查等形式，深入了解情况，广泛听取意见", .ordinary⟩
theorem rule_5da8a2c44507_34 (e : Evidence) :
    (review check_5da8a2c44507_34 e = success check_5da8a2c44507_34.mode ↔
      e.scope check_5da8a2c44507_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5da8a2c44507_34 e = .yes ∧ e.actionRecord check_5da8a2c44507_34.action = .yes) ∧
    (review check_5da8a2c44507_34 e = .unused ↔
      e.scope check_5da8a2c44507_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5da8a2c44507_34 e, unused_iff check_5da8a2c44507_34 e⟩
example : tests check_5da8a2c44507_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十六条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_5da8a2c44507_46 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_5da8a2c44507_46 (e : Evidence) :
    (review check_5da8a2c44507_46 e = success check_5da8a2c44507_46.mode ↔
      e.scope check_5da8a2c44507_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5da8a2c44507_46 e = .yes ∧ e.actionRecord check_5da8a2c44507_46.action = .yes) ∧
    (review check_5da8a2c44507_46 e = .unused ↔
      e.scope check_5da8a2c44507_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5da8a2c44507_46 e, unused_iff check_5da8a2c44507_46 e⟩
example : tests check_5da8a2c44507_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第三十一条（节选）　教育督导机构根据督导结果，可以约谈被督导单位主要负责人，督促其改进工作。
可选行为记录
-/
def check_c2f43f6bf354_31 : Rule :=
  ⟨"教育督导机构根据督导结果，", "约谈被督导单位主要负责人，督促其改进工作", .ordinary⟩
theorem rule_c2f43f6bf354_31 (e : Evidence) :
    (review check_c2f43f6bf354_31 e = success check_c2f43f6bf354_31.mode ↔
      e.scope check_c2f43f6bf354_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c2f43f6bf354_31 e = .yes ∧ e.actionRecord check_c2f43f6bf354_31.action = .yes) ∧
    (review check_c2f43f6bf354_31 e = .unused ↔
      e.scope check_c2f43f6bf354_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c2f43f6bf354_31 e, unused_iff check_c2f43f6bf354_31 e⟩
example : tests check_c2f43f6bf354_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第二十四条（节选）　根据自然条件和管理需要，可以划分恢复重建区、合理利用区。
可选行为记录
-/
def check_9640681e89ec_24 : Rule :=
  ⟨"根据自然条件和管理需要，", "划分恢复重建区、合理利用区", .ordinary⟩
theorem rule_9640681e89ec_24 (e : Evidence) :
    (review check_9640681e89ec_24 e = success check_9640681e89ec_24.mode ↔
      e.scope check_9640681e89ec_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9640681e89ec_24 e = .yes ∧ e.actionRecord check_9640681e89ec_24.action = .yes) ∧
    (review check_9640681e89ec_24 e = .unused ↔
      e.scope check_9640681e89ec_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9640681e89ec_24 e, unused_iff check_9640681e89ec_24 e⟩
example : tests check_9640681e89ec_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十条（节选）　市公共信用服务机构依法可以对信用主体开展公共信用综合评价。
可选行为记录
-/
def check_380fb232551f_30 : Rule :=
  ⟨"市公共信用服务机构依法", "对信用主体开展公共信用综合评价", .ordinary⟩
theorem rule_380fb232551f_30 (e : Evidence) :
    (review check_380fb232551f_30 e = success check_380fb232551f_30.mode ↔
      e.scope check_380fb232551f_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_380fb232551f_30 e = .yes ∧ e.actionRecord check_380fb232551f_30.action = .yes) ∧
    (review check_380fb232551f_30 e = .unused ↔
      e.scope check_380fb232551f_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_380fb232551f_30 e, unused_iff check_380fb232551f_30 e⟩
example : tests check_380fb232551f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十二条（节选）　老年人可以与集体经济组织、居民委员会、村民委员会、养老机构等组织或者个人签订遗赠扶养协议。
可选行为记录
-/
def check_829fc067c267_22 : Rule :=
  ⟨"老年人", "与集体经济组织、居民委员会、村民委员会、养老机构等组织或者个人签订遗赠扶养协议", .ordinary⟩
theorem rule_829fc067c267_22 (e : Evidence) :
    (review check_829fc067c267_22 e = success check_829fc067c267_22.mode ↔
      e.scope check_829fc067c267_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_829fc067c267_22 e = .yes ∧ e.actionRecord check_829fc067c267_22.action = .yes) ∧
    (review check_829fc067c267_22 e = .unused ↔
      e.scope check_829fc067c267_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_829fc067c267_22 e, unused_iff check_829fc067c267_22 e⟩
example : tests check_829fc067c267_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第十一条（节选）　职工方外聘协商代表产生的费用，可以由聘请的工会在本级留存的工会经费中列支。
可选行为记录
-/
def check_eb6d09f35f2d_11 : Rule :=
  ⟨"职工方外聘协商代表产生的费用，", "由聘请的工会在本级留存的工会经费中列支", .ordinary⟩
theorem rule_eb6d09f35f2d_11 (e : Evidence) :
    (review check_eb6d09f35f2d_11 e = success check_eb6d09f35f2d_11.mode ↔
      e.scope check_eb6d09f35f2d_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb6d09f35f2d_11 e = .yes ∧ e.actionRecord check_eb6d09f35f2d_11.action = .yes) ∧
    (review check_eb6d09f35f2d_11 e = .unused ↔
      e.scope check_eb6d09f35f2d_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb6d09f35f2d_11 e, unused_iff check_eb6d09f35f2d_11 e⟩
example : tests check_eb6d09f35f2d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
