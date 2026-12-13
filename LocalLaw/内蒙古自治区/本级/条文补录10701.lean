import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第二十四条（节选）　引进人才应当坚持需求导向，根据经济社会发展需要，推动人才跨领域、跨部门、跨区域一体化配置，采取符合实际的引才措施，打破户籍、地域、身份、学历、人事关系等制约，精准灵活引进人才，优先引进高层次创新创业人才和急需紧缺人才。
主语或事项与履行记录
-/
def check_1ae0a7d47f2d_24 : Rule :=
  ⟨"引进人才", .subject, "应当坚持需求导向，根据经济社会发展需要，推动人才跨领域、跨部门、跨区域一体化配置，采取符合实际的引才措施，打破户籍、地域、身份、学历、人事关系等制约，精准灵活引进人才，优先引进高层次创新创业人才和急需紧缺人才"⟩
theorem rule_1ae0a7d47f2d_24 (e : Evidence) :
    review check_1ae0a7d47f2d_24 e = .supports ↔ e.scope check_1ae0a7d47f2d_24.lead = .yes ∧
      e.subject check_1ae0a7d47f2d_24.lead = .yes ∧ frameMatches check_1ae0a7d47f2d_24 e = .yes ∧ e.excepted = .no ∧
      found check_1ae0a7d47f2d_24 e true = true ∧ found check_1ae0a7d47f2d_24 e false = false :=
  support_iff check_1ae0a7d47f2d_24 e
example : tests check_1ae0a7d47f2d_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第九条（节选）　代表议案应当一事一案，使用统一印制的代表议案专用纸。
主语或事项与履行记录
-/
def check_6e1a6b7767d7_9 : Rule :=
  ⟨"代表议案", .subject, "应当一事一案，使用统一印制的代表议案专用纸"⟩
theorem rule_6e1a6b7767d7_9 (e : Evidence) :
    review check_6e1a6b7767d7_9 e = .supports ↔ e.scope check_6e1a6b7767d7_9.lead = .yes ∧
      e.subject check_6e1a6b7767d7_9.lead = .yes ∧ frameMatches check_6e1a6b7767d7_9 e = .yes ∧ e.excepted = .no ∧
      found check_6e1a6b7767d7_9 e true = true ∧ found check_6e1a6b7767d7_9 e false = false :=
  support_iff check_6e1a6b7767d7_9 e
example : tests check_6e1a6b7767d7_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十九条（节选）　自治区人民代表大会常务委员会举行会议，专门委员会和常务委员会办事机构、工作机构组织有关会议，应当根据会议议程，邀请部分提出相关议案的代表列席或者参加。
主语或事项与履行记录
-/
def check_6e1a6b7767d7_29 : Rule :=
  ⟨"自治区人民代表大会常务委员会举行会议，专门委员会和常务委员会办事机构、工作机构组织有关会议，", .subject, "应当根据会议议程，邀请部分提出相关议案的代表列席或者参加"⟩
theorem rule_6e1a6b7767d7_29 (e : Evidence) :
    review check_6e1a6b7767d7_29 e = .supports ↔ e.scope check_6e1a6b7767d7_29.lead = .yes ∧
      e.subject check_6e1a6b7767d7_29.lead = .yes ∧ frameMatches check_6e1a6b7767d7_29 e = .yes ∧ e.excepted = .no ∧
      found check_6e1a6b7767d7_29 e true = true ∧ found check_6e1a6b7767d7_29 e false = false :=
  support_iff check_6e1a6b7767d7_29 e
example : tests check_6e1a6b7767d7_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十九条（节选）　拟列入常务委员会会议议程的地方性法规案，应当在常务委员会会议举行的一个月前提出。
主语或事项与履行记录
-/
def check_da16ed88b4cb_29 : Rule :=
  ⟨"拟列入常务委员会会议议程的地方性法规案，", .subject, "应当在常务委员会会议举行的一个月前提出"⟩
theorem rule_da16ed88b4cb_29 (e : Evidence) :
    review check_da16ed88b4cb_29 e = .supports ↔ e.scope check_da16ed88b4cb_29.lead = .yes ∧
      e.subject check_da16ed88b4cb_29.lead = .yes ∧ frameMatches check_da16ed88b4cb_29 e = .yes ∧ e.excepted = .no ∧
      found check_da16ed88b4cb_29 e true = true ∧ found check_da16ed88b4cb_29 e false = false :=
  support_iff check_da16ed88b4cb_29 e
example : tests check_da16ed88b4cb_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三条（节选）　自治区人民代表大会常务委员会任免工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持新时代党的组织路线，坚持民主集中制原则，坚持严格依法办事，集体行使职权。
主语或事项与履行记录
-/
def check_297a9f0ac344_3 : Rule :=
  ⟨"自治区人民代表大会常务委员会任免工作", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持新时代党的组织路线，坚持民主集中制原则，坚持严格依法办事，集体行使职权"⟩
theorem rule_297a9f0ac344_3 (e : Evidence) :
    review check_297a9f0ac344_3 e = .supports ↔ e.scope check_297a9f0ac344_3.lead = .yes ∧
      e.subject check_297a9f0ac344_3.lead = .yes ∧ frameMatches check_297a9f0ac344_3 e = .yes ∧ e.excepted = .no ∧
      found check_297a9f0ac344_3 e true = true ∧ found check_297a9f0ac344_3 e false = false :=
  support_iff check_297a9f0ac344_3 e
example : tests check_297a9f0ac344_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十六条（节选）　盟行政公署及其工作部门、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院的重要文件，应当送盟工作委员会。
主语或事项与履行记录
-/
def check_74bbc57e69f8_16 : Rule :=
  ⟨"盟行政公署及其工作部门、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院的重要文件，", .subject, "应当送盟工作委员会"⟩
theorem rule_74bbc57e69f8_16 (e : Evidence) :
    review check_74bbc57e69f8_16 e = .supports ↔ e.scope check_74bbc57e69f8_16.lead = .yes ∧
      e.subject check_74bbc57e69f8_16.lead = .yes ∧ frameMatches check_74bbc57e69f8_16 e = .yes ∧ e.excepted = .no ∧
      found check_74bbc57e69f8_16 e true = true ∧ found check_74bbc57e69f8_16 e false = false :=
  support_iff check_74bbc57e69f8_16 e
example : tests check_74bbc57e69f8_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十七条（节选）　自治区监察委员会、高级人民法院、人民检察院提请任免盟监察委员会副主任、委员，盟中级人民法院法官，自治区人民检察院盟分院检察官，应当在提请任免前听取盟工作委员会的意见。
主语或事项与履行记录
-/
def check_74bbc57e69f8_17 : Rule :=
  ⟨"自治区监察委员会、高级人民法院、人民检察院提请任免盟监察委员会副主任、委员，盟中级人民法院法官，自治区人民检察院盟分院检察官，", .subject, "应当在提请任免前听取盟工作委员会的意见"⟩
theorem rule_74bbc57e69f8_17 (e : Evidence) :
    review check_74bbc57e69f8_17 e = .supports ↔ e.scope check_74bbc57e69f8_17.lead = .yes ∧
      e.subject check_74bbc57e69f8_17.lead = .yes ∧ frameMatches check_74bbc57e69f8_17 e = .yes ∧ e.excepted = .no ∧
      found check_74bbc57e69f8_17 e true = true ∧ found check_74bbc57e69f8_17 e false = false :=
  support_iff check_74bbc57e69f8_17 e
example : tests check_74bbc57e69f8_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第七条（节选）　拟提请自治区人民代表大会常务委员会审议的重大事项议题，应当在每年年底提出。
主语或事项与履行记录
-/
def check_6adf3da2e57b_7 : Rule :=
  ⟨"拟提请自治区人民代表大会常务委员会审议的重大事项议题，", .subject, "应当在每年年底提出"⟩
theorem rule_6adf3da2e57b_7 (e : Evidence) :
    review check_6adf3da2e57b_7 e = .supports ↔ e.scope check_6adf3da2e57b_7.lead = .yes ∧
      e.subject check_6adf3da2e57b_7.lead = .yes ∧ frameMatches check_6adf3da2e57b_7 e = .yes ∧ e.excepted = .no ∧
      found check_6adf3da2e57b_7 e true = true ∧ found check_6adf3da2e57b_7 e false = false :=
  support_iff check_6adf3da2e57b_7 e
example : tests check_6adf3da2e57b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第二十一条（节选）　盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院（包括地区分院）对盟工作委员会提出的意见应当认真研究处理，并及时报告处理结果。
主语或事项与履行记录
-/
def check_6adf3da2e57b_21 : Rule :=
  ⟨"盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院（包括地区分院）对盟工作委员会提出的意见", .subject, "应当认真研究处理，并及时报告处理结果"⟩
theorem rule_6adf3da2e57b_21 (e : Evidence) :
    review check_6adf3da2e57b_21 e = .supports ↔ e.scope check_6adf3da2e57b_21.lead = .yes ∧
      e.subject check_6adf3da2e57b_21.lead = .yes ∧ frameMatches check_6adf3da2e57b_21 e = .yes ∧ e.excepted = .no ∧
      found check_6adf3da2e57b_21 e true = true ∧ found check_6adf3da2e57b_21 e false = false :=
  support_iff check_6adf3da2e57b_21 e
example : tests check_6adf3da2e57b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第五条（节选）　供销合作社应当持续深化综合改革，完善体制机制，成为服务农牧民生产生活和促进现代农牧业发展的综合平台，成为党和政府密切联系农牧民群众的桥梁纽带。
主语或事项与履行记录
-/
def check_a4a016223cd9_5 : Rule :=
  ⟨"供销合作社", .subject, "应当持续深化综合改革，完善体制机制，成为服务农牧民生产生活和促进现代农牧业发展的综合平台，成为党和政府密切联系农牧民群众的桥梁纽带"⟩
theorem rule_a4a016223cd9_5 (e : Evidence) :
    review check_a4a016223cd9_5 e = .supports ↔ e.scope check_a4a016223cd9_5.lead = .yes ∧
      e.subject check_a4a016223cd9_5.lead = .yes ∧ frameMatches check_a4a016223cd9_5 e = .yes ∧ e.excepted = .no ∧
      found check_a4a016223cd9_5 e true = true ∧ found check_a4a016223cd9_5 e false = false :=
  support_iff check_a4a016223cd9_5 e
example : tests check_a4a016223cd9_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十七条（节选）　供销合作社应当加快现代物流体系建设，加强与邮政、快递、物流等部门和企业合作，拓展便民服务功能，发展面向农村牧区的农资和农畜产品购销、日用消费品经营及快递收发、代理代办等生活服务。
主语或事项与履行记录
-/
def check_a4a016223cd9_17 : Rule :=
  ⟨"供销合作社", .subject, "应当加快现代物流体系建设，加强与邮政、快递、物流等部门和企业合作，拓展便民服务功能，发展面向农村牧区的农资和农畜产品购销、日用消费品经营及快递收发、代理代办等生活服务"⟩
theorem rule_a4a016223cd9_17 (e : Evidence) :
    review check_a4a016223cd9_17 e = .supports ↔ e.scope check_a4a016223cd9_17.lead = .yes ∧
      e.subject check_a4a016223cd9_17.lead = .yes ∧ frameMatches check_a4a016223cd9_17 e = .yes ∧ e.excepted = .no ∧
      found check_a4a016223cd9_17 e true = true ∧ found check_a4a016223cd9_17 e false = false :=
  support_iff check_a4a016223cd9_17 e
example : tests check_a4a016223cd9_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十八条（节选）　供销合作社应当加快经营服务网点信息化改造、数字化赋能，推动搭建自治区级综合性数字化为农牧服务平台，拓宽农畜产品销售渠道，积极开展名特优农畜产品跨境电商服务，实现线上线下融合发展。
主语或事项与履行记录
-/
def check_a4a016223cd9_18 : Rule :=
  ⟨"供销合作社", .subject, "应当加快经营服务网点信息化改造、数字化赋能，推动搭建自治区级综合性数字化为农牧服务平台，拓宽农畜产品销售渠道，积极开展名特优农畜产品跨境电商服务，实现线上线下融合发展"⟩
theorem rule_a4a016223cd9_18 (e : Evidence) :
    review check_a4a016223cd9_18 e = .supports ↔ e.scope check_a4a016223cd9_18.lead = .yes ∧
      e.subject check_a4a016223cd9_18.lead = .yes ∧ frameMatches check_a4a016223cd9_18 e = .yes ∧ e.excepted = .no ∧
      found check_a4a016223cd9_18 e true = true ∧ found check_a4a016223cd9_18 e false = false :=
  support_iff check_a4a016223cd9_18 e
example : tests check_a4a016223cd9_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十九条（节选）　供销合作社应当加强与农村牧区集体经济组织、农牧民专业合作社、家庭农牧场等的合作，形成服务农牧民生产生活的合力。
主语或事项与履行记录
-/
def check_a4a016223cd9_19 : Rule :=
  ⟨"供销合作社", .subject, "应当加强与农村牧区集体经济组织、农牧民专业合作社、家庭农牧场等的合作，形成服务农牧民生产生活的合力"⟩
theorem rule_a4a016223cd9_19 (e : Evidence) :
    review check_a4a016223cd9_19 e = .supports ↔ e.scope check_a4a016223cd9_19.lead = .yes ∧
      e.subject check_a4a016223cd9_19.lead = .yes ∧ frameMatches check_a4a016223cd9_19 e = .yes ∧ e.excepted = .no ∧
      found check_a4a016223cd9_19 e true = true ∧ found check_a4a016223cd9_19 e false = false :=
  support_iff check_a4a016223cd9_19 e
example : tests check_a4a016223cd9_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五条（节选）　促进民族团结进步，应当以铸牢中华民族共同体意识为主线，坚持中华民族多元一体格局，增进共性、促进一体，尊重差异、包容多样，引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，加强各民族交往交流交融，促进各民族和睦相处、和衷共济、和谐发展。
主语或事项与履行记录
-/
def check_097263a8fa0a_5 : Rule :=
  ⟨"促进民族团结进步，", .subject, "应当以铸牢中华民族共同体意识为主线，坚持中华民族多元一体格局，增进共性、促进一体，尊重差异、包容多样，引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，加强各民族交往交流交融，促进各民族和睦相处、和衷共济、和谐发展"⟩
theorem rule_097263a8fa0a_5 (e : Evidence) :
    review check_097263a8fa0a_5 e = .supports ↔ e.scope check_097263a8fa0a_5.lead = .yes ∧
      e.subject check_097263a8fa0a_5.lead = .yes ∧ frameMatches check_097263a8fa0a_5 e = .yes ∧ e.excepted = .no ∧
      found check_097263a8fa0a_5 e true = true ∧ found check_097263a8fa0a_5 e false = false :=
  support_iff check_097263a8fa0a_5 e
set_option maxRecDepth 4096 in
example : tests check_097263a8fa0a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十条（节选）　促进民族团结进步，应当弘扬法治精神，依法保障民族团结和各民族公民合法权益，依法治理民族事务，依法妥善处理影响民族团结的矛盾纠纷，确保民族事务治理在法治轨道上运行。
主语或事项与履行记录
-/
def check_097263a8fa0a_10 : Rule :=
  ⟨"促进民族团结进步，", .subject, "应当弘扬法治精神，依法保障民族团结和各民族公民合法权益，依法治理民族事务，依法妥善处理影响民族团结的矛盾纠纷，确保民族事务治理在法治轨道上运行"⟩
theorem rule_097263a8fa0a_10 (e : Evidence) :
    review check_097263a8fa0a_10 e = .supports ↔ e.scope check_097263a8fa0a_10.lead = .yes ∧
      e.subject check_097263a8fa0a_10.lead = .yes ∧ frameMatches check_097263a8fa0a_10 e = .yes ∧ e.excepted = .no ∧
      found check_097263a8fa0a_10 e true = true ∧ found check_097263a8fa0a_10 e false = false :=
  support_iff check_097263a8fa0a_10 e
example : tests check_097263a8fa0a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十一条（节选）　大众传媒、新兴媒体应当创新载体和方式，充分利用新技术，针对不同对象和受众特点，多渠道、全方位开展民族团结进步宣传报道活动。
主语或事项与履行记录
-/
def check_097263a8fa0a_21 : Rule :=
  ⟨"大众传媒、新兴媒体", .subject, "应当创新载体和方式，充分利用新技术，针对不同对象和受众特点，多渠道、全方位开展民族团结进步宣传报道活动"⟩
theorem rule_097263a8fa0a_21 (e : Evidence) :
    review check_097263a8fa0a_21 e = .supports ↔ e.scope check_097263a8fa0a_21.lead = .yes ∧
      e.subject check_097263a8fa0a_21.lead = .yes ∧ frameMatches check_097263a8fa0a_21 e = .yes ∧ e.excepted = .no ∧
      found check_097263a8fa0a_21 e true = true ∧ found check_097263a8fa0a_21 e false = false :=
  support_iff check_097263a8fa0a_21 e
example : tests check_097263a8fa0a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十九条（节选）　各族群众应当相互了解、相互尊重、相互包容、相互交流、相互学习、相互帮助，共建共享和谐美好的社会环境和生活氛围。
主语或事项与履行记录
-/
def check_097263a8fa0a_49 : Rule :=
  ⟨"各族群众", .subject, "应当相互了解、相互尊重、相互包容、相互交流、相互学习、相互帮助，共建共享和谐美好的社会环境和生活氛围"⟩
theorem rule_097263a8fa0a_49 (e : Evidence) :
    review check_097263a8fa0a_49 e = .supports ↔ e.scope check_097263a8fa0a_49.lead = .yes ∧
      e.subject check_097263a8fa0a_49.lead = .yes ∧ frameMatches check_097263a8fa0a_49 e = .yes ∧ e.excepted = .no ∧
      found check_097263a8fa0a_49 e true = true ∧ found check_097263a8fa0a_49 e false = false :=
  support_iff check_097263a8fa0a_49 e
example : tests check_097263a8fa0a_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第四条（节选）　全方位建设模范自治区，应当坚持在感党恩听党话跟党走、铸牢中华民族共同体意识、民族地区推进中国式现代化建设、边疆民族地区走向共同富裕、兴边稳边固边、边疆地区联通国内国际双循环、弘扬新风正气等方面作模范。
主语或事项与履行记录
-/
def check_930d1af38599_4 : Rule :=
  ⟨"全方位建设模范自治区，", .subject, "应当坚持在感党恩听党话跟党走、铸牢中华民族共同体意识、民族地区推进中国式现代化建设、边疆民族地区走向共同富裕、兴边稳边固边、边疆地区联通国内国际双循环、弘扬新风正气等方面作模范"⟩
theorem rule_930d1af38599_4 (e : Evidence) :
    review check_930d1af38599_4 e = .supports ↔ e.scope check_930d1af38599_4.lead = .yes ∧
      e.subject check_930d1af38599_4.lead = .yes ∧ frameMatches check_930d1af38599_4 e = .yes ∧ e.excepted = .no ∧
      found check_930d1af38599_4 e true = true ∧ found check_930d1af38599_4 e false = false :=
  support_iff check_930d1af38599_4 e
example : tests check_930d1af38599_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五条（节选）　全方位建设模范自治区，应当坚持和完善民族区域自治制度，把维护国家统一和民族团结作为各民族最高利益，不断巩固发展平等团结互助和谐的社会主义民族关系。
主语或事项与履行记录
-/
def check_930d1af38599_5 : Rule :=
  ⟨"全方位建设模范自治区，", .subject, "应当坚持和完善民族区域自治制度，把维护国家统一和民族团结作为各民族最高利益，不断巩固发展平等团结互助和谐的社会主义民族关系"⟩
theorem rule_930d1af38599_5 (e : Evidence) :
    review check_930d1af38599_5 e = .supports ↔ e.scope check_930d1af38599_5.lead = .yes ∧
      e.subject check_930d1af38599_5.lead = .yes ∧ frameMatches check_930d1af38599_5 e = .yes ∧ e.excepted = .no ∧
      found check_930d1af38599_5 e true = true ∧ found check_930d1af38599_5 e false = false :=
  support_iff check_930d1af38599_5 e
example : tests check_930d1af38599_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第六条（节选）　旗县级以上人民政府对脱贫地区、边远地区和革命老区的公路建设，应当在资金、物资等方面予以优先安排。
主语或事项与履行记录
-/
def check_4efbf2d4673e_6 : Rule :=
  ⟨"旗县级以上人民政府对脱贫地区、边远地区和革命老区的公路建设，", .subject, "应当在资金、物资等方面予以优先安排"⟩
theorem rule_4efbf2d4673e_6 (e : Evidence) :
    review check_4efbf2d4673e_6 e = .supports ↔ e.scope check_4efbf2d4673e_6.lead = .yes ∧
      e.subject check_4efbf2d4673e_6.lead = .yes ∧ frameMatches check_4efbf2d4673e_6 e = .yes ∧ e.excepted = .no ∧
      found check_4efbf2d4673e_6 e true = true ∧ found check_4efbf2d4673e_6 e false = false :=
  support_iff check_4efbf2d4673e_6 e
example : tests check_4efbf2d4673e_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十九条（节选）　拖拉机及其挂车的车身或者车厢后部应当喷涂放大的反光牌号，字样保持清晰。
主语或事项与履行记录
-/
def check_f030eb92fbd2_39 : Rule :=
  ⟨"拖拉机及其挂车的车身或者车厢后部", .subject, "应当喷涂放大的反光牌号，字样保持清晰"⟩
theorem rule_f030eb92fbd2_39 (e : Evidence) :
    review check_f030eb92fbd2_39 e = .supports ↔ e.scope check_f030eb92fbd2_39.lead = .yes ∧
      e.subject check_f030eb92fbd2_39.lead = .yes ∧ frameMatches check_f030eb92fbd2_39 e = .yes ∧ e.excepted = .no ∧
      found check_f030eb92fbd2_39 e true = true ∧ found check_f030eb92fbd2_39 e false = false :=
  support_iff check_f030eb92fbd2_39 e
example : tests check_f030eb92fbd2_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第四条（节选）　家庭成员之间应当互相关爱，互相帮助，和睦共处，履行家庭义务。
主语或事项与履行记录
-/
def check_ac0b4c0a419e_4 : Rule :=
  ⟨"家庭成员之间", .subject, "应当互相关爱，互相帮助，和睦共处，履行家庭义务"⟩
theorem rule_ac0b4c0a419e_4 (e : Evidence) :
    review check_ac0b4c0a419e_4 e = .supports ↔ e.scope check_ac0b4c0a419e_4.lead = .yes ∧
      e.subject check_ac0b4c0a419e_4.lead = .yes ∧ frameMatches check_ac0b4c0a419e_4 e = .yes ∧ e.excepted = .no ∧
      found check_ac0b4c0a419e_4 e true = true ∧ found check_ac0b4c0a419e_4 e false = false :=
  support_iff check_ac0b4c0a419e_4 e
example : tests check_ac0b4c0a419e_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第三条（节选）　执法检查应当从实际出发，突出重点，注重实效。
主语或事项与履行记录
-/
def check_1c0ce60d7837_3 : Rule :=
  ⟨"执法检查", .subject, "应当从实际出发，突出重点，注重实效"⟩
theorem rule_1c0ce60d7837_3 (e : Evidence) :
    review check_1c0ce60d7837_3 e = .supports ↔ e.scope check_1c0ce60d7837_3.lead = .yes ∧
      e.subject check_1c0ce60d7837_3.lead = .yes ∧ frameMatches check_1c0ce60d7837_3 e = .yes ∧ e.excepted = .no ∧
      found check_1c0ce60d7837_3 e true = true ∧ found check_1c0ce60d7837_3 e false = false :=
  support_iff check_1c0ce60d7837_3 e
example : tests check_1c0ce60d7837_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第九条（节选）　盟行政公署、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院制定的规范性文件，应当同时报送自治区人民代表大会常务委员会、自治区人民代表大会常务委员会盟工作委员会备案。
主语或事项与履行记录
-/
def check_db7642a8880c_9 : Rule :=
  ⟨"盟行政公署、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院制定的规范性文件，", .subject, "应当同时报送自治区人民代表大会常务委员会、自治区人民代表大会常务委员会盟工作委员会备案"⟩
theorem rule_db7642a8880c_9 (e : Evidence) :
    review check_db7642a8880c_9 e = .supports ↔ e.scope check_db7642a8880c_9.lead = .yes ∧
      e.subject check_db7642a8880c_9.lead = .yes ∧ frameMatches check_db7642a8880c_9 e = .yes ∧ e.excepted = .no ∧
      found check_db7642a8880c_9 e true = true ∧ found check_db7642a8880c_9 e false = false :=
  support_iff check_db7642a8880c_9 e
example : tests check_db7642a8880c_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十八条（节选）　在试种、试养期，应当接受保护区管理机构和有关行政管理部门的监督管理。
主语或事项与履行记录
-/
def check_67ce7b90eb86_18 : Rule :=
  ⟨"在试种、试养期，", .subject, "应当接受保护区管理机构和有关行政管理部门的监督管理"⟩
theorem rule_67ce7b90eb86_18 (e : Evidence) :
    review check_67ce7b90eb86_18 e = .supports ↔ e.scope check_67ce7b90eb86_18.lead = .yes ∧
      e.subject check_67ce7b90eb86_18.lead = .yes ∧ frameMatches check_67ce7b90eb86_18 e = .yes ∧ e.excepted = .no ∧
      found check_67ce7b90eb86_18 e true = true ∧ found check_67ce7b90eb86_18 e false = false :=
  support_iff check_67ce7b90eb86_18 e
example : tests check_67ce7b90eb86_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三条（节选）　自治区奶业高质量发展应当完整、准确、全面贯彻新发展理念，坚持因地制宜、分类施策，立足资源优势，优化产业布局和结构，加快构建现代奶业产业体系，提高奶业发展质量效益和竞争力，推进奶业现代化。
主语或事项与履行记录
-/
def check_2c16d4a8301a_3 : Rule :=
  ⟨"自治区奶业高质量发展", .subject, "应当完整、准确、全面贯彻新发展理念，坚持因地制宜、分类施策，立足资源优势，优化产业布局和结构，加快构建现代奶业产业体系，提高奶业发展质量效益和竞争力，推进奶业现代化"⟩
theorem rule_2c16d4a8301a_3 (e : Evidence) :
    review check_2c16d4a8301a_3 e = .supports ↔ e.scope check_2c16d4a8301a_3.lead = .yes ∧
      e.subject check_2c16d4a8301a_3.lead = .yes ∧ frameMatches check_2c16d4a8301a_3 e = .yes ∧ e.excepted = .no ∧
      found check_2c16d4a8301a_3 e true = true ∧ found check_2c16d4a8301a_3 e false = false :=
  support_iff check_2c16d4a8301a_3 e
example : tests check_2c16d4a8301a_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第二十一条（节选）　生产经营场所和员工宿舍，应当设有符合紧急疏散要求、标志明显、保持畅通的安全出口。
主语或事项与履行记录
-/
def check_fafc701849f9_21 : Rule :=
  ⟨"生产经营场所和员工宿舍，", .subject, "应当设有符合紧急疏散要求、标志明显、保持畅通的安全出口"⟩
theorem rule_fafc701849f9_21 (e : Evidence) :
    review check_fafc701849f9_21 e = .supports ↔ e.scope check_fafc701849f9_21.lead = .yes ∧
      e.subject check_fafc701849f9_21.lead = .yes ∧ frameMatches check_fafc701849f9_21 e = .yes ∧ e.excepted = .no ∧
      found check_fafc701849f9_21 e true = true ∧ found check_fafc701849f9_21 e false = false :=
  support_iff check_fafc701849f9_21 e
example : tests check_fafc701849f9_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第三十五条（节选）　嘎查村民委员会、农村牧区集体经济组织应当在苏木乡镇党委和嘎查村党组织的领导下，因地制宜、创造性开展乡村振兴工作，推动各民族交往交流交融，实现农村牧区公共空间共建、公共难题共治、公共服务共享，引导农牧民共建美好家园、共创幸福生活。
主语或事项与履行记录
-/
def check_fdeaff023468_35 : Rule :=
  ⟨"嘎查村民委员会、农村牧区集体经济组织", .subject, "应当在苏木乡镇党委和嘎查村党组织的领导下，因地制宜、创造性开展乡村振兴工作，推动各民族交往交流交融，实现农村牧区公共空间共建、公共难题共治、公共服务共享，引导农牧民共建美好家园、共创幸福生活"⟩
theorem rule_fdeaff023468_35 (e : Evidence) :
    review check_fdeaff023468_35 e = .supports ↔ e.scope check_fdeaff023468_35.lead = .yes ∧
      e.subject check_fdeaff023468_35.lead = .yes ∧ frameMatches check_fdeaff023468_35 e = .yes ∧ e.excepted = .no ∧
      found check_fdeaff023468_35 e true = true ∧ found check_fdeaff023468_35 e false = false :=
  support_iff check_fdeaff023468_35 e
example : tests check_fdeaff023468_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第三十六条（节选）　嘎查村民委员会、农村牧区集体经济组织应当在苏木乡镇党委和嘎查村党组织的领导下，实行村民自治，发展集体所有制经济，带动村民增收致富，维护农牧民合法权益，并接受村民监督。
主语或事项与履行记录
-/
def check_fdeaff023468_36 : Rule :=
  ⟨"嘎查村民委员会、农村牧区集体经济组织", .subject, "应当在苏木乡镇党委和嘎查村党组织的领导下，实行村民自治，发展集体所有制经济，带动村民增收致富，维护农牧民合法权益，并接受村民监督"⟩
theorem rule_fdeaff023468_36 (e : Evidence) :
    review check_fdeaff023468_36 e = .supports ↔ e.scope check_fdeaff023468_36.lead = .yes ∧
      e.subject check_fdeaff023468_36.lead = .yes ∧ frameMatches check_fdeaff023468_36 e = .yes ∧ e.excepted = .no ∧
      found check_fdeaff023468_36 e true = true ∧ found check_fdeaff023468_36 e false = false :=
  support_iff check_fdeaff023468_36 e
example : tests check_fdeaff023468_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四条（节选）　自治区各级人民代表大会代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
主语或事项与履行记录
-/
def check_527de15b9cc5_4 : Rule :=
  ⟨"自治区各级人民代表大会代表", .subject, "应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_527de15b9cc5_4 (e : Evidence) :
    review check_527de15b9cc5_4 e = .supports ↔ e.scope check_527de15b9cc5_4.lead = .yes ∧
      e.subject check_527de15b9cc5_4.lead = .yes ∧ frameMatches check_527de15b9cc5_4 e = .yes ∧ e.excepted = .no ∧
      found check_527de15b9cc5_4 e true = true ∧ found check_527de15b9cc5_4 e false = false :=
  support_iff check_527de15b9cc5_4 e
set_option maxRecDepth 4096 in
example : tests check_527de15b9cc5_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第五十九条（节选）　苏木乡镇国土空间规划应当统筹并合理安排集体经营性建设用地布局和用途，引导乡村重点产业和项目建设优先使用存量集体经营性建设用地，严格控制新增集体建设用地规模，促进集体经营性建设用地的节约集约利用。
主语或事项与履行记录
-/
def check_6e04ed47fe64_59 : Rule :=
  ⟨"苏木乡镇国土空间规划", .subject, "应当统筹并合理安排集体经营性建设用地布局和用途，引导乡村重点产业和项目建设优先使用存量集体经营性建设用地，严格控制新增集体建设用地规模，促进集体经营性建设用地的节约集约利用"⟩
theorem rule_6e04ed47fe64_59 (e : Evidence) :
    review check_6e04ed47fe64_59 e = .supports ↔ e.scope check_6e04ed47fe64_59.lead = .yes ∧
      e.subject check_6e04ed47fe64_59.lead = .yes ∧ frameMatches check_6e04ed47fe64_59 e = .yes ∧ e.excepted = .no ∧
      found check_6e04ed47fe64_59 e true = true ∧ found check_6e04ed47fe64_59 e false = false :=
  support_iff check_6e04ed47fe64_59 e
example : tests check_6e04ed47fe64_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第八条（节选）　企业应当强化和落实培养产业工人的主体责任，加强产业工人技能培训，提升产业工人技能素质，构建产业工人技能形成体系，畅通产业工人发展通道，保障产业工人待遇。
主语或事项与履行记录
-/
def check_f543a1a9dfc6_8 : Rule :=
  ⟨"企业", .subject, "应当强化和落实培养产业工人的主体责任，加强产业工人技能培训，提升产业工人技能素质，构建产业工人技能形成体系，畅通产业工人发展通道，保障产业工人待遇"⟩
theorem rule_f543a1a9dfc6_8 (e : Evidence) :
    review check_f543a1a9dfc6_8 e = .supports ↔ e.scope check_f543a1a9dfc6_8.lead = .yes ∧
      e.subject check_f543a1a9dfc6_8.lead = .yes ∧ frameMatches check_f543a1a9dfc6_8 e = .yes ∧ e.excepted = .no ∧
      found check_f543a1a9dfc6_8 e true = true ∧ found check_f543a1a9dfc6_8 e false = false :=
  support_iff check_f543a1a9dfc6_8 e
example : tests check_f543a1a9dfc6_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第三条（节选）　归侨、侨眷权益保护工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循平等、公正、合法的原则。
主语或事项与履行记录
-/
def check_a6b2de6fe3bb_3 : Rule :=
  ⟨"归侨、侨眷权益保护工作", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循平等、公正、合法的原则"⟩
theorem rule_a6b2de6fe3bb_3 (e : Evidence) :
    review check_a6b2de6fe3bb_3 e = .supports ↔ e.scope check_a6b2de6fe3bb_3.lead = .yes ∧
      e.subject check_a6b2de6fe3bb_3.lead = .yes ∧ frameMatches check_a6b2de6fe3bb_3 e = .yes ∧ e.excepted = .no ∧
      found check_a6b2de6fe3bb_3 e true = true ∧ found check_a6b2de6fe3bb_3 e false = false :=
  support_iff check_a6b2de6fe3bb_3 e
example : tests check_a6b2de6fe3bb_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第十一条（节选）　旗县级以上人民政府在制定水资源保护、利用相关规划时应当保障林业生态建设的合理用水需求。
办理场合与履行记录
-/
def check_b5fc6387a56f_11 : Rule :=
  ⟨"旗县级以上人民政府在制定水资源保护、利用相关规划时", .event, "应当保障林业生态建设的合理用水需求"⟩
theorem rule_b5fc6387a56f_11 (e : Evidence) :
    review check_b5fc6387a56f_11 e = .supports ↔ e.scope check_b5fc6387a56f_11.lead = .yes ∧
      e.subject check_b5fc6387a56f_11.lead = .yes ∧ frameMatches check_b5fc6387a56f_11 e = .yes ∧ e.excepted = .no ∧
      found check_b5fc6387a56f_11 e true = true ∧ found check_b5fc6387a56f_11 e false = false :=
  support_iff check_b5fc6387a56f_11 e
example : tests check_b5fc6387a56f_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二十八条（节选）　对适宜飞播造林的地区，旗县级以上人民政府应当增加投入，有计划地开展飞播造林。
主语或事项与履行记录
-/
def check_b5fc6387a56f_28 : Rule :=
  ⟨"对适宜飞播造林的地区，旗县级以上人民政府", .subject, "应当增加投入，有计划地开展飞播造林"⟩
theorem rule_b5fc6387a56f_28 (e : Evidence) :
    review check_b5fc6387a56f_28 e = .supports ↔ e.scope check_b5fc6387a56f_28.lead = .yes ∧
      e.subject check_b5fc6387a56f_28.lead = .yes ∧ frameMatches check_b5fc6387a56f_28 e = .yes ∧ e.excepted = .no ∧
      found check_b5fc6387a56f_28 e true = true ∧ found check_b5fc6387a56f_28 e false = false :=
  support_iff check_b5fc6387a56f_28 e
example : tests check_b5fc6387a56f_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第三十五条（节选）　国有林业企业事业单位的林地范围和用途应当保持稳定，严格控制林地转为非林地。
主语或事项与履行记录
-/
def check_b5fc6387a56f_35 : Rule :=
  ⟨"国有林业企业事业单位的林地范围和用途", .subject, "应当保持稳定，严格控制林地转为非林地"⟩
theorem rule_b5fc6387a56f_35 (e : Evidence) :
    review check_b5fc6387a56f_35 e = .supports ↔ e.scope check_b5fc6387a56f_35.lead = .yes ∧
      e.subject check_b5fc6387a56f_35.lead = .yes ∧ frameMatches check_b5fc6387a56f_35 e = .yes ∧ e.excepted = .no ∧
      found check_b5fc6387a56f_35 e true = true ∧ found check_b5fc6387a56f_35 e false = false :=
  support_iff check_b5fc6387a56f_35 e
example : tests check_b5fc6387a56f_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十三条（节选）　经营者组装或者分装商品，其标识应当标明组装或者分装单位的名称、地址。
主语或事项与履行记录
-/
def check_ea70e8b522a3_13 : Rule :=
  ⟨"经营者组装或者分装商品，其标识", .subject, "应当标明组装或者分装单位的名称、地址"⟩
theorem rule_ea70e8b522a3_13 (e : Evidence) :
    review check_ea70e8b522a3_13 e = .supports ↔ e.scope check_ea70e8b522a3_13.lead = .yes ∧
      e.subject check_ea70e8b522a3_13.lead = .yes ∧ frameMatches check_ea70e8b522a3_13 e = .yes ∧ e.excepted = .no ∧
      found check_ea70e8b522a3_13 e true = true ∧ found check_ea70e8b522a3_13 e false = false :=
  support_iff check_ea70e8b522a3_13 e
example : tests check_ea70e8b522a3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第十五条（节选）　驾驶人在实习期内驾驶机动车上高速公路行驶，应当由持相应或者更高准驾车型驾驶证3年以上的驾驶人陪同。
主语或事项与履行记录
-/
def check_01492ff1935c_15 : Rule :=
  ⟨"驾驶人在实习期内驾驶机动车上高速公路行驶，", .subject, "应当由持相应或者更高准驾车型驾驶证3年以上的驾驶人陪同"⟩
theorem rule_01492ff1935c_15 (e : Evidence) :
    review check_01492ff1935c_15 e = .supports ↔ e.scope check_01492ff1935c_15.lead = .yes ∧
      e.subject check_01492ff1935c_15.lead = .yes ∧ frameMatches check_01492ff1935c_15 e = .yes ∧ e.excepted = .no ∧
      found check_01492ff1935c_15 e true = true ∧ found check_01492ff1935c_15 e false = false :=
  support_iff check_01492ff1935c_15 e
example : tests check_01492ff1935c_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四条（节选）　家庭教育工作应当坚持中国共产党领导,全面贯彻党的教育方针，实行党委领导、政府主导、部门协作、家庭尽责、社会参与的家庭教育工作联动机制。
主语或事项与履行记录
-/
def check_96cd3e3aa08c_4 : Rule :=
  ⟨"家庭教育工作", .subject, "应当坚持中国共产党领导,全面贯彻党的教育方针，实行党委领导、政府主导、部门协作、家庭尽责、社会参与的家庭教育工作联动机制"⟩
theorem rule_96cd3e3aa08c_4 (e : Evidence) :
    review check_96cd3e3aa08c_4 e = .supports ↔ e.scope check_96cd3e3aa08c_4.lead = .yes ∧
      e.subject check_96cd3e3aa08c_4.lead = .yes ∧ frameMatches check_96cd3e3aa08c_4 e = .yes ∧ e.excepted = .no ∧
      found check_96cd3e3aa08c_4 e true = true ∧ found check_96cd3e3aa08c_4 e false = false :=
  support_iff check_96cd3e3aa08c_4 e
example : tests check_96cd3e3aa08c_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十八条（节选）　自治区人民政府及发展改革、商务、交通运输、铁路、民航等部门和单位应当打造内外联通的开放物流体系，构建区域物流合作机制，建设东中西区域物流通道网络和供应链协同分工体系，推进国家物流枢纽、国家骨干冷链物流基地建设，全面融入国内大循环。
主语或事项与履行记录
-/
def check_2f8fc2b24433_18 : Rule :=
  ⟨"自治区人民政府及发展改革、商务、交通运输、铁路、民航等部门和单位", .subject, "应当打造内外联通的开放物流体系，构建区域物流合作机制，建设东中西区域物流通道网络和供应链协同分工体系，推进国家物流枢纽、国家骨干冷链物流基地建设，全面融入国内大循环"⟩
theorem rule_2f8fc2b24433_18 (e : Evidence) :
    review check_2f8fc2b24433_18 e = .supports ↔ e.scope check_2f8fc2b24433_18.lead = .yes ∧
      e.subject check_2f8fc2b24433_18.lead = .yes ∧ frameMatches check_2f8fc2b24433_18 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_18 e true = true ∧ found check_2f8fc2b24433_18 e false = false :=
  support_iff check_2f8fc2b24433_18 e
example : tests check_2f8fc2b24433_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十条（节选）　自治区人民政府及工业和信息化、交通运输、海关、邮政、铁路等部门和单位应当依托国家物流枢纽、综合货运枢纽布局建设国际寄递枢纽、邮政快递集散分拨中心，完善邮件快件进出境一体化设施，提升跨境寄递能力。
主语或事项与履行记录
-/
def check_2f8fc2b24433_20 : Rule :=
  ⟨"自治区人民政府及工业和信息化、交通运输、海关、邮政、铁路等部门和单位", .subject, "应当依托国家物流枢纽、综合货运枢纽布局建设国际寄递枢纽、邮政快递集散分拨中心，完善邮件快件进出境一体化设施，提升跨境寄递能力"⟩
theorem rule_2f8fc2b24433_20 (e : Evidence) :
    review check_2f8fc2b24433_20 e = .supports ↔ e.scope check_2f8fc2b24433_20.lead = .yes ∧
      e.subject check_2f8fc2b24433_20.lead = .yes ∧ frameMatches check_2f8fc2b24433_20 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_20 e true = true ∧ found check_2f8fc2b24433_20 e false = false :=
  support_iff check_2f8fc2b24433_20 e
example : tests check_2f8fc2b24433_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十七条（节选）　自治区人民政府及发展改革、商务、工业和信息化、海关、铁路等部门和单位应当依托国家物流枢纽，建好国家进口贸易促进创新示范区和国家加工贸易梯度转移重点承接地，探索发展枢纽经济，加快发展现代物流、国际贸易和保税加工。
主语或事项与履行记录
-/
def check_2f8fc2b24433_27 : Rule :=
  ⟨"自治区人民政府及发展改革、商务、工业和信息化、海关、铁路等部门和单位", .subject, "应当依托国家物流枢纽，建好国家进口贸易促进创新示范区和国家加工贸易梯度转移重点承接地，探索发展枢纽经济，加快发展现代物流、国际贸易和保税加工"⟩
theorem rule_2f8fc2b24433_27 (e : Evidence) :
    review check_2f8fc2b24433_27 e = .supports ↔ e.scope check_2f8fc2b24433_27.lead = .yes ∧
      e.subject check_2f8fc2b24433_27.lead = .yes ∧ frameMatches check_2f8fc2b24433_27 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_27 e true = true ∧ found check_2f8fc2b24433_27 e false = false :=
  support_iff check_2f8fc2b24433_27 e
example : tests check_2f8fc2b24433_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十条（节选）　自治区人民政府及商务、发展改革、工业和信息化、农牧等部门应当办好中蒙博览会、内蒙古绿色农畜产品博览会和国家向北开放经贸洽谈会等展会，提升各类开放平台功能。
主语或事项与履行记录
-/
def check_2f8fc2b24433_30 : Rule :=
  ⟨"自治区人民政府及商务、发展改革、工业和信息化、农牧等部门", .subject, "应当办好中蒙博览会、内蒙古绿色农畜产品博览会和国家向北开放经贸洽谈会等展会，提升各类开放平台功能"⟩
theorem rule_2f8fc2b24433_30 (e : Evidence) :
    review check_2f8fc2b24433_30 e = .supports ↔ e.scope check_2f8fc2b24433_30.lead = .yes ∧
      e.subject check_2f8fc2b24433_30.lead = .yes ∧ frameMatches check_2f8fc2b24433_30 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_30 e true = true ∧ found check_2f8fc2b24433_30 e false = false :=
  support_iff check_2f8fc2b24433_30 e
example : tests check_2f8fc2b24433_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十条（节选）　自治区人民政府及发展改革、文化和旅游等部门应当创建全域旅游示范区，跨盟市建设大景区，大力发展跨境旅游，推动旅游业差异化协调发展。
主语或事项与履行记录
-/
def check_2f8fc2b24433_60 : Rule :=
  ⟨"自治区人民政府及发展改革、文化和旅游等部门", .subject, "应当创建全域旅游示范区，跨盟市建设大景区，大力发展跨境旅游，推动旅游业差异化协调发展"⟩
theorem rule_2f8fc2b24433_60 (e : Evidence) :
    review check_2f8fc2b24433_60 e = .supports ↔ e.scope check_2f8fc2b24433_60.lead = .yes ∧
      e.subject check_2f8fc2b24433_60.lead = .yes ∧ frameMatches check_2f8fc2b24433_60 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_60 e true = true ∧ found check_2f8fc2b24433_60 e false = false :=
  support_iff check_2f8fc2b24433_60 e
example : tests check_2f8fc2b24433_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十四条（节选）　深化国际人文交流工作应当以服务国家改革发展和对外战略为根本，以促进中外民心相通和文明互鉴为宗旨，畅通国际人文交流渠道，创新高级别人文交流机制，将人文交流与合作理念融入对外交往各个领域。
主语或事项与履行记录
-/
def check_2f8fc2b24433_64 : Rule :=
  ⟨"深化国际人文交流工作", .subject, "应当以服务国家改革发展和对外战略为根本，以促进中外民心相通和文明互鉴为宗旨，畅通国际人文交流渠道，创新高级别人文交流机制，将人文交流与合作理念融入对外交往各个领域"⟩
theorem rule_2f8fc2b24433_64 (e : Evidence) :
    review check_2f8fc2b24433_64 e = .supports ↔ e.scope check_2f8fc2b24433_64.lead = .yes ∧
      e.subject check_2f8fc2b24433_64.lead = .yes ∧ frameMatches check_2f8fc2b24433_64 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_64 e true = true ∧ found check_2f8fc2b24433_64 e false = false :=
  support_iff check_2f8fc2b24433_64 e
example : tests check_2f8fc2b24433_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第五条（节选）　建设国家重要农畜产品生产基地，应当坚持因地制宜、分类施策，宜种则种、宜养则养，立足本地区农牧业资源优势，优化布局和生产结构。
主语或事项与履行记录
-/
def check_27724aaca072_5 : Rule :=
  ⟨"建设国家重要农畜产品生产基地，", .subject, "应当坚持因地制宜、分类施策，宜种则种、宜养则养，立足本地区农牧业资源优势，优化布局和生产结构"⟩
theorem rule_27724aaca072_5 (e : Evidence) :
    review check_27724aaca072_5 e = .supports ↔ e.scope check_27724aaca072_5.lead = .yes ∧
      e.subject check_27724aaca072_5.lead = .yes ∧ frameMatches check_27724aaca072_5 e = .yes ∧ e.excepted = .no ∧
      found check_27724aaca072_5 e true = true ∧ found check_27724aaca072_5 e false = false :=
  support_iff check_27724aaca072_5 e
example : tests check_27724aaca072_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第六条（节选）　建设国家重要农畜产品生产基地，应当坚持粮食安全党政同责，实行党委领导、政府负责、部门协同、社会参与、市场导向的工作机制。
主语或事项与履行记录
-/
def check_27724aaca072_6 : Rule :=
  ⟨"建设国家重要农畜产品生产基地，", .subject, "应当坚持粮食安全党政同责，实行党委领导、政府负责、部门协同、社会参与、市场导向的工作机制"⟩
theorem rule_27724aaca072_6 (e : Evidence) :
    review check_27724aaca072_6 e = .supports ↔ e.scope check_27724aaca072_6.lead = .yes ∧
      e.subject check_27724aaca072_6.lead = .yes ∧ frameMatches check_27724aaca072_6 e = .yes ∧ e.excepted = .no ∧
      found check_27724aaca072_6 e true = true ∧ found check_27724aaca072_6 e false = false :=
  support_iff check_27724aaca072_6 e
example : tests check_27724aaca072_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第五十九条（节选）　建设国家重要农畜产品生产基地，应当以水资源和环境承载能力为刚性约束，坚持以水定产、量水而行，实行用水总量和强度双控制度，推广水肥一体化、浅埋滴灌、膜下滴灌等高效节水技术和抗旱品种，提高农牧业节水效益。
主语或事项与履行记录
-/
def check_27724aaca072_59 : Rule :=
  ⟨"建设国家重要农畜产品生产基地，", .subject, "应当以水资源和环境承载能力为刚性约束，坚持以水定产、量水而行，实行用水总量和强度双控制度，推广水肥一体化、浅埋滴灌、膜下滴灌等高效节水技术和抗旱品种，提高农牧业节水效益"⟩
theorem rule_27724aaca072_59 (e : Evidence) :
    review check_27724aaca072_59 e = .supports ↔ e.scope check_27724aaca072_59.lead = .yes ∧
      e.subject check_27724aaca072_59.lead = .yes ∧ frameMatches check_27724aaca072_59 e = .yes ∧ e.excepted = .no ∧
      found check_27724aaca072_59 e true = true ∧ found check_27724aaca072_59 e false = false :=
  support_iff check_27724aaca072_59 e
example : tests check_27724aaca072_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十二条（节选）　自治区人民政府教育主管部门等有关部门，应当支持、指导高等院校结合国务院能源主管部门提出的能源相关专业人才培养需求，开展能源领域紧缺人才的培养，鼓励高等院校、科研机构与企业合作培养能源相关专业人才。
主语或事项与履行记录
-/
def check_ef5c8663406c_72 : Rule :=
  ⟨"自治区人民政府教育主管部门等有关部门，", .subject, "应当支持、指导高等院校结合国务院能源主管部门提出的能源相关专业人才培养需求，开展能源领域紧缺人才的培养，鼓励高等院校、科研机构与企业合作培养能源相关专业人才"⟩
theorem rule_ef5c8663406c_72 (e : Evidence) :
    review check_ef5c8663406c_72 e = .supports ↔ e.scope check_ef5c8663406c_72.lead = .yes ∧
      e.subject check_ef5c8663406c_72.lead = .yes ∧ frameMatches check_ef5c8663406c_72 e = .yes ∧ e.excepted = .no ∧
      found check_ef5c8663406c_72 e true = true ∧ found check_ef5c8663406c_72 e false = false :=
  support_iff check_ef5c8663406c_72 e
example : tests check_ef5c8663406c_72 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三条（节选）　建设我国北方重要生态安全屏障，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，把生态文明建设融入经济建设、政治建设、文化建设、社会建设各方面和全过程，坚定不移走好以生态优先、绿色发展为导向的高质量发展新路子。
主语或事项与履行记录
-/
def check_32c322bcd58d_3 : Rule :=
  ⟨"建设我国北方重要生态安全屏障，", .subject, "应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，把生态文明建设融入经济建设、政治建设、文化建设、社会建设各方面和全过程，坚定不移走好以生态优先、绿色发展为导向的高质量发展新路子"⟩
theorem rule_32c322bcd58d_3 (e : Evidence) :
    review check_32c322bcd58d_3 e = .supports ↔ e.scope check_32c322bcd58d_3.lead = .yes ∧
      e.subject check_32c322bcd58d_3.lead = .yes ∧ frameMatches check_32c322bcd58d_3 e = .yes ∧ e.excepted = .no ∧
      found check_32c322bcd58d_3 e true = true ∧ found check_32c322bcd58d_3 e false = false :=
  support_iff check_32c322bcd58d_3 e
set_option maxRecDepth 4096 in
example : tests check_32c322bcd58d_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十四条（节选）　退化、沙化草原生态修复治理应当立足草原原始生态景观和功能，聚焦退化放牧场、退化打草场和严重沙化草原，优先选用适宜的乡土草种，综合采取免耕补播、围栏封育、飞播种草、退耕还草等自然修复和人工干预措施，科学开展生态修复和系统治理。
主语或事项与履行记录
-/
def check_32c322bcd58d_14 : Rule :=
  ⟨"退化、沙化草原生态修复治理", .subject, "应当立足草原原始生态景观和功能，聚焦退化放牧场、退化打草场和严重沙化草原，优先选用适宜的乡土草种，综合采取免耕补播、围栏封育、飞播种草、退耕还草等自然修复和人工干预措施，科学开展生态修复和系统治理"⟩
theorem rule_32c322bcd58d_14 (e : Evidence) :
    review check_32c322bcd58d_14 e = .supports ↔ e.scope check_32c322bcd58d_14.lead = .yes ∧
      e.subject check_32c322bcd58d_14.lead = .yes ∧ frameMatches check_32c322bcd58d_14 e = .yes ∧ e.excepted = .no ∧
      found check_32c322bcd58d_14 e true = true ∧ found check_32c322bcd58d_14 e false = false :=
  support_iff check_32c322bcd58d_14 e
example : tests check_32c322bcd58d_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十七条（节选）　土地沙化荒漠化防治应当坚持系统观念，统筹森林、草原、湿地、荒漠生态系统保护，以沙漠戈壁边缘及绿洲、流域、山系等为防治单元，加强治沙、治水、治山全要素协调和管理。
主语或事项与履行记录
-/
def check_32c322bcd58d_37 : Rule :=
  ⟨"土地沙化荒漠化防治", .subject, "应当坚持系统观念，统筹森林、草原、湿地、荒漠生态系统保护，以沙漠戈壁边缘及绿洲、流域、山系等为防治单元，加强治沙、治水、治山全要素协调和管理"⟩
theorem rule_32c322bcd58d_37 (e : Evidence) :
    review check_32c322bcd58d_37 e = .supports ↔ e.scope check_32c322bcd58d_37.lead = .yes ∧
      e.subject check_32c322bcd58d_37.lead = .yes ∧ frameMatches check_32c322bcd58d_37 e = .yes ∧ e.excepted = .no ∧
      found check_32c322bcd58d_37 e true = true ∧ found check_32c322bcd58d_37 e false = false :=
  support_iff check_32c322bcd58d_37 e
example : tests check_32c322bcd58d_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第六十三条（节选）　实施职业教育应当以服务经济社会发展为宗旨，坚持德技并修、工学结合的育人机制。
主语或事项与履行记录
-/
def check_b3f9693070ff_63 : Rule :=
  ⟨"实施职业教育", .subject, "应当以服务经济社会发展为宗旨，坚持德技并修、工学结合的育人机制"⟩
theorem rule_b3f9693070ff_63 (e : Evidence) :
    review check_b3f9693070ff_63 e = .supports ↔ e.scope check_b3f9693070ff_63.lead = .yes ∧
      e.subject check_b3f9693070ff_63.lead = .yes ∧ frameMatches check_b3f9693070ff_63 e = .yes ∧ e.excepted = .no ∧
      found check_b3f9693070ff_63 e true = true ∧ found check_b3f9693070ff_63 e false = false :=
  support_iff check_b3f9693070ff_63 e
example : tests check_b3f9693070ff_63 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第九十五条（节选）　自治区各级教育行政部门、招生考试机构以及学校应当通过加强考生资格审查、考场管理、新生入学资格审查和录取资格复查、学籍档案管理等措施，防范弄虚作假、考试舞弊、冒名顶替等骗取加分和入学资格行为。
主语或事项与履行记录
-/
def check_b3f9693070ff_95 : Rule :=
  ⟨"自治区各级教育行政部门、招生考试机构以及学校", .subject, "应当通过加强考生资格审查、考场管理、新生入学资格审查和录取资格复查、学籍档案管理等措施，防范弄虚作假、考试舞弊、冒名顶替等骗取加分和入学资格行为"⟩
theorem rule_b3f9693070ff_95 (e : Evidence) :
    review check_b3f9693070ff_95 e = .supports ↔ e.scope check_b3f9693070ff_95.lead = .yes ∧
      e.subject check_b3f9693070ff_95.lead = .yes ∧ frameMatches check_b3f9693070ff_95 e = .yes ∧ e.excepted = .no ∧
      found check_b3f9693070ff_95 e true = true ∧ found check_b3f9693070ff_95 e false = false :=
  support_iff check_b3f9693070ff_95 e
example : tests check_b3f9693070ff_95 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十六条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织应当发挥引领示范作用，率先推进公共服务场所的无障碍环境建设。
主语或事项与履行记录
-/
def check_98fb0441b9e6_16 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织", .subject, "应当发挥引领示范作用，率先推进公共服务场所的无障碍环境建设"⟩
theorem rule_98fb0441b9e6_16 (e : Evidence) :
    review check_98fb0441b9e6_16 e = .supports ↔ e.scope check_98fb0441b9e6_16.lead = .yes ∧
      e.subject check_98fb0441b9e6_16.lead = .yes ∧ frameMatches check_98fb0441b9e6_16 e = .yes ∧ e.excepted = .no ∧
      found check_98fb0441b9e6_16 e true = true ∧ found check_98fb0441b9e6_16 e false = false :=
  support_iff check_98fb0441b9e6_16 e
example : tests check_98fb0441b9e6_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第四十一条（节选）　绿色建筑项目可行性研究报告或者项目申请报告应当包含绿色建筑要求，明确绿色建筑技术措施、等级水平和投资等内容。
主语或事项与履行记录
-/
def check_10b765ff0dd5_41 : Rule :=
  ⟨"绿色建筑项目可行性研究报告或者项目申请报告", .subject, "应当包含绿色建筑要求，明确绿色建筑技术措施、等级水平和投资等内容"⟩
theorem rule_10b765ff0dd5_41 (e : Evidence) :
    review check_10b765ff0dd5_41 e = .supports ↔ e.scope check_10b765ff0dd5_41.lead = .yes ∧
      e.subject check_10b765ff0dd5_41.lead = .yes ∧ frameMatches check_10b765ff0dd5_41 e = .yes ∧ e.excepted = .no ∧
      found check_10b765ff0dd5_41 e true = true ∧ found check_10b765ff0dd5_41 e false = false :=
  support_iff check_10b765ff0dd5_41 e
example : tests check_10b765ff0dd5_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十三条（节选）　金融机构在授信、信贷管理、风控管理、服务收费等方面应当平等对待民营经济组织。
主语或事项与履行记录
-/
def check_0905180b55ea_23 : Rule :=
  ⟨"金融机构在授信、信贷管理、风控管理、服务收费等方面", .subject, "应当平等对待民营经济组织"⟩
theorem rule_0905180b55ea_23 (e : Evidence) :
    review check_0905180b55ea_23 e = .supports ↔ e.scope check_0905180b55ea_23.lead = .yes ∧
      e.subject check_0905180b55ea_23.lead = .yes ∧ frameMatches check_0905180b55ea_23 e = .yes ∧ e.excepted = .no ∧
      found check_0905180b55ea_23 e true = true ∧ found check_0905180b55ea_23 e false = false :=
  support_iff check_0905180b55ea_23 e
example : tests check_0905180b55ea_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二十七条（节选）　各级气象主管机构及其所属气象台站应当为当地人民政府和有关部门指导生产、组织防灾救灾及向社会公众提供公益气象服务。
主语或事项与履行记录
-/
def check_eb56db333575_27 : Rule :=
  ⟨"各级气象主管机构及其所属气象台站", .subject, "应当为当地人民政府和有关部门指导生产、组织防灾救灾及向社会公众提供公益气象服务"⟩
theorem rule_eb56db333575_27 (e : Evidence) :
    review check_eb56db333575_27 e = .supports ↔ e.scope check_eb56db333575_27.lead = .yes ∧
      e.subject check_eb56db333575_27.lead = .yes ∧ frameMatches check_eb56db333575_27 e = .yes ∧ e.excepted = .no ∧
      found check_eb56db333575_27 e true = true ∧ found check_eb56db333575_27 e false = false :=
  support_iff check_eb56db333575_27 e
example : tests check_eb56db333575_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第二十八条（节选）　各级河湖长应当分级分段对本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作实行网格化管理，协调和督促有关部门和单位以及下一级河湖长履行职责。
主语或事项与履行记录
-/
def check_9e9a8bd937d9_28 : Rule :=
  ⟨"各级河湖长", .subject, "应当分级分段对本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作实行网格化管理，协调和督促有关部门和单位以及下一级河湖长履行职责"⟩
theorem rule_9e9a8bd937d9_28 (e : Evidence) :
    review check_9e9a8bd937d9_28 e = .supports ↔ e.scope check_9e9a8bd937d9_28.lead = .yes ∧
      e.subject check_9e9a8bd937d9_28.lead = .yes ∧ frameMatches check_9e9a8bd937d9_28 e = .yes ∧ e.excepted = .no ∧
      found check_9e9a8bd937d9_28 e true = true ∧ found check_9e9a8bd937d9_28 e false = false :=
  support_iff check_9e9a8bd937d9_28 e
example : tests check_9e9a8bd937d9_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十四条（节选）　运输煤炭车辆应当采取密闭或者严密加盖篷布、喷洒表面凝结剂等抑尘措施，防止污染生态环境。
主语或事项与履行记录
-/
def check_907ec407a9dd_34 : Rule :=
  ⟨"运输煤炭车辆", .subject, "应当采取密闭或者严密加盖篷布、喷洒表面凝结剂等抑尘措施，防止污染生态环境"⟩
theorem rule_907ec407a9dd_34 (e : Evidence) :
    review check_907ec407a9dd_34 e = .supports ↔ e.scope check_907ec407a9dd_34.lead = .yes ∧
      e.subject check_907ec407a9dd_34.lead = .yes ∧ frameMatches check_907ec407a9dd_34 e = .yes ∧ e.excepted = .no ∧
      found check_907ec407a9dd_34 e true = true ∧ found check_907ec407a9dd_34 e false = false :=
  support_iff check_907ec407a9dd_34 e
example : tests check_907ec407a9dd_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第三十四条（节选）　业主大会和业主委员会工作经费的使用情况、业主委员会委员的工作补贴以及标准，应当定期由业主委员会以书面形式在物业管理区域内公告，接受业主监督。
主语或事项与履行记录
-/
def check_3a4804a65aff_34 : Rule :=
  ⟨"业主大会和业主委员会工作经费的使用情况、业主委员会委员的工作补贴以及标准，", .subject, "应当定期由业主委员会以书面形式在物业管理区域内公告，接受业主监督"⟩
theorem rule_3a4804a65aff_34 (e : Evidence) :
    review check_3a4804a65aff_34 e = .supports ↔ e.scope check_3a4804a65aff_34.lead = .yes ∧
      e.subject check_3a4804a65aff_34.lead = .yes ∧ frameMatches check_3a4804a65aff_34 e = .yes ∧ e.excepted = .no ∧
      found check_3a4804a65aff_34 e true = true ∧ found check_3a4804a65aff_34 e false = false :=
  support_iff check_3a4804a65aff_34 e
example : tests check_3a4804a65aff_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十九条（节选）　物业管理区域内，用于停放汽车的车位、车库应当首先满足业主的需要。
主语或事项与履行记录
-/
def check_3a4804a65aff_69 : Rule :=
  ⟨"物业管理区域内，用于停放汽车的车位、车库", .subject, "应当首先满足业主的需要"⟩
theorem rule_3a4804a65aff_69 (e : Evidence) :
    review check_3a4804a65aff_69 e = .supports ↔ e.scope check_3a4804a65aff_69.lead = .yes ∧
      e.subject check_3a4804a65aff_69.lead = .yes ∧ frameMatches check_3a4804a65aff_69 e = .yes ∧ e.excepted = .no ∧
      found check_3a4804a65aff_69 e true = true ∧ found check_3a4804a65aff_69 e false = false :=
  support_iff check_3a4804a65aff_69 e
example : tests check_3a4804a65aff_69 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二十九条（节选）　移动式压力容器、气瓶的运营使用单位应当逐步采用条码等先进信息化手段，强化对移动式压力容器、气瓶的安全管理。
主语或事项与履行记录
-/
def check_9e1afc177b30_29 : Rule :=
  ⟨"移动式压力容器、气瓶的运营使用单位", .subject, "应当逐步采用条码等先进信息化手段，强化对移动式压力容器、气瓶的安全管理"⟩
theorem rule_9e1afc177b30_29 (e : Evidence) :
    review check_9e1afc177b30_29 e = .supports ↔ e.scope check_9e1afc177b30_29.lead = .yes ∧
      e.subject check_9e1afc177b30_29.lead = .yes ∧ frameMatches check_9e1afc177b30_29 e = .yes ∧ e.excepted = .no ∧
      found check_9e1afc177b30_29 e true = true ∧ found check_9e1afc177b30_29 e false = false :=
  support_iff check_9e1afc177b30_29 e
example : tests check_9e1afc177b30_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第四十条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织应当建立完善信用修复协同机制，及时同步更新信用修复结果。
主语或事项与履行记录
-/
def check_e5e4a3629762_40 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织", .subject, "应当建立完善信用修复协同机制，及时同步更新信用修复结果"⟩
theorem rule_e5e4a3629762_40 (e : Evidence) :
    review check_e5e4a3629762_40 e = .supports ↔ e.scope check_e5e4a3629762_40.lead = .yes ∧
      e.subject check_e5e4a3629762_40.lead = .yes ∧ frameMatches check_e5e4a3629762_40 e = .yes ∧ e.excepted = .no ∧
      found check_e5e4a3629762_40 e true = true ∧ found check_e5e4a3629762_40 e false = false :=
  support_iff check_e5e4a3629762_40 e
example : tests check_e5e4a3629762_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第七条（节选）　科协代表大会代表、科协委员会的组成人员中,应当有一定比例的基层一线、少数民族和女科学技术工作者。
主语或事项与履行记录
-/
def check_f5fc88e3f300_7 : Rule :=
  ⟨"科协代表大会代表、科协委员会的组成人员中,", .subject, "应当有一定比例的基层一线、少数民族和女科学技术工作者"⟩
theorem rule_f5fc88e3f300_7 (e : Evidence) :
    review check_f5fc88e3f300_7 e = .supports ↔ e.scope check_f5fc88e3f300_7.lead = .yes ∧
      e.subject check_f5fc88e3f300_7.lead = .yes ∧ frameMatches check_f5fc88e3f300_7 e = .yes ∧ e.excepted = .no ∧
      found check_f5fc88e3f300_7 e true = true ∧ found check_f5fc88e3f300_7 e false = false :=
  support_iff check_f5fc88e3f300_7 e
example : tests check_f5fc88e3f300_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十六条（节选）　科协应当促进所属学会与企业的协作,充分发挥企业、高等学校、科研院所、园区等科协基层组织的作用,推动科技经济融合发展。
主语或事项与履行记录
-/
def check_f5fc88e3f300_16 : Rule :=
  ⟨"科协", .subject, "应当促进所属学会与企业的协作,充分发挥企业、高等学校、科研院所、园区等科协基层组织的作用,推动科技经济融合发展"⟩
theorem rule_f5fc88e3f300_16 (e : Evidence) :
    review check_f5fc88e3f300_16 e = .supports ↔ e.scope check_f5fc88e3f300_16.lead = .yes ∧
      e.subject check_f5fc88e3f300_16.lead = .yes ∧ frameMatches check_f5fc88e3f300_16 e = .yes ∧ e.excepted = .no ∧
      found check_f5fc88e3f300_16 e true = true ∧ found check_f5fc88e3f300_16 e false = false :=
  support_iff check_f5fc88e3f300_16 e
example : tests check_f5fc88e3f300_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十七条（节选）　科协应当表彰奖励在科学技术工作和科协工作中做出重大成绩和显著业绩的组织和个人。
主语或事项与履行记录
-/
def check_f5fc88e3f300_17 : Rule :=
  ⟨"科协", .subject, "应当表彰奖励在科学技术工作和科协工作中做出重大成绩和显著业绩的组织和个人"⟩
theorem rule_f5fc88e3f300_17 (e : Evidence) :
    review check_f5fc88e3f300_17 e = .supports ↔ e.scope check_f5fc88e3f300_17.lead = .yes ∧
      e.subject check_f5fc88e3f300_17.lead = .yes ∧ frameMatches check_f5fc88e3f300_17 e = .yes ∧ e.excepted = .no ∧
      found check_f5fc88e3f300_17 e true = true ∧ found check_f5fc88e3f300_17 e false = false :=
  support_iff check_f5fc88e3f300_17 e
example : tests check_f5fc88e3f300_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第四条（节选）　科普工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持群众性、社会性、经常性，适应经济建设和社会发展的需要，因地制宜采取多种形式，增强针对性、通俗性、趣味性和多样性。
主语或事项与履行记录
-/
def check_f6e0eb5eba3b_4 : Rule :=
  ⟨"科普工作", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持群众性、社会性、经常性，适应经济建设和社会发展的需要，因地制宜采取多种形式，增强针对性、通俗性、趣味性和多样性"⟩
theorem rule_f6e0eb5eba3b_4 (e : Evidence) :
    review check_f6e0eb5eba3b_4 e = .supports ↔ e.scope check_f6e0eb5eba3b_4.lead = .yes ∧
      e.subject check_f6e0eb5eba3b_4.lead = .yes ∧ frameMatches check_f6e0eb5eba3b_4 e = .yes ∧ e.excepted = .no ∧
      found check_f6e0eb5eba3b_4 e true = true ∧ found check_f6e0eb5eba3b_4 e false = false :=
  support_iff check_f6e0eb5eba3b_4 e
example : tests check_f6e0eb5eba3b_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十四条（节选）　科普工作者的科普著作、论文和其他优秀科普成果应当作为评聘专业技术职务的依据。
主语或事项与履行记录
-/
def check_f6e0eb5eba3b_24 : Rule :=
  ⟨"科普工作者的科普著作、论文和其他优秀科普成果", .subject, "应当作为评聘专业技术职务的依据"⟩
theorem rule_f6e0eb5eba3b_24 (e : Evidence) :
    review check_f6e0eb5eba3b_24 e = .supports ↔ e.scope check_f6e0eb5eba3b_24.lead = .yes ∧
      e.subject check_f6e0eb5eba3b_24.lead = .yes ∧ frameMatches check_f6e0eb5eba3b_24 e = .yes ∧ e.excepted = .no ∧
      found check_f6e0eb5eba3b_24 e true = true ∧ found check_f6e0eb5eba3b_24 e false = false :=
  support_iff check_f6e0eb5eba3b_24 e
example : tests check_f6e0eb5eba3b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第十四条（节选）　项目承担者应当德才兼备，遵守科研诚信，具备与项目任务相匹配的科研能力，具有完成项目所需的组织管理和协调能力，社会信用良好。
主语或事项与履行记录
-/
def check_455e1f8db19a_14 : Rule :=
  ⟨"项目承担者", .subject, "应当德才兼备，遵守科研诚信，具备与项目任务相匹配的科研能力，具有完成项目所需的组织管理和协调能力，社会信用良好"⟩
theorem rule_455e1f8db19a_14 (e : Evidence) :
    review check_455e1f8db19a_14 e = .supports ↔ e.scope check_455e1f8db19a_14.lead = .yes ∧
      e.subject check_455e1f8db19a_14.lead = .yes ∧ frameMatches check_455e1f8db19a_14 e = .yes ∧ e.excepted = .no ∧
      found check_455e1f8db19a_14 e true = true ∧ found check_455e1f8db19a_14 e false = false :=
  support_iff check_455e1f8db19a_14 e
example : tests check_455e1f8db19a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第八条（节选）　筑牢祖国北疆安全稳定屏障，应当加强与周边省、自治区、直辖市协同联动，推动信息共享、共保联治，促进边疆稳固、社会安定、人民安宁。
主语或事项与履行记录
-/
def check_18b607b76238_8 : Rule :=
  ⟨"筑牢祖国北疆安全稳定屏障，", .subject, "应当加强与周边省、自治区、直辖市协同联动，推动信息共享、共保联治，促进边疆稳固、社会安定、人民安宁"⟩
theorem rule_18b607b76238_8 (e : Evidence) :
    review check_18b607b76238_8 e = .supports ↔ e.scope check_18b607b76238_8.lead = .yes ∧
      e.subject check_18b607b76238_8.lead = .yes ∧ frameMatches check_18b607b76238_8 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_8 e true = true ∧ found check_18b607b76238_8 e false = false :=
  support_iff check_18b607b76238_8 e
example : tests check_18b607b76238_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十一条（节选）　加强社会治理应当促进机会平等，鼓励勤劳致富，引导公众树立各尽所能、按劳分配、多劳多得的理念，推动全社会形成干事创业良好氛围。
主语或事项与履行记录
-/
def check_18b607b76238_41 : Rule :=
  ⟨"加强社会治理", .subject, "应当促进机会平等，鼓励勤劳致富，引导公众树立各尽所能、按劳分配、多劳多得的理念，推动全社会形成干事创业良好氛围"⟩
theorem rule_18b607b76238_41 (e : Evidence) :
    review check_18b607b76238_41 e = .supports ↔ e.scope check_18b607b76238_41.lead = .yes ∧
      e.subject check_18b607b76238_41.lead = .yes ∧ frameMatches check_18b607b76238_41 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_41 e true = true ∧ found check_18b607b76238_41 e false = false :=
  support_iff check_18b607b76238_41 e
example : tests check_18b607b76238_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十二条（节选）　加强社会治理应当科学划分综合网格和专属网格，合理配置网格员，健全网格员安全管理权责清单与薪酬保障机制，完善网格化管理、精细化服务、信息化支撑的基层治理平台，实现多网融合、一网统筹。
主语或事项与履行记录
-/
def check_18b607b76238_42 : Rule :=
  ⟨"加强社会治理", .subject, "应当科学划分综合网格和专属网格，合理配置网格员，健全网格员安全管理权责清单与薪酬保障机制，完善网格化管理、精细化服务、信息化支撑的基层治理平台，实现多网融合、一网统筹"⟩
theorem rule_18b607b76238_42 (e : Evidence) :
    review check_18b607b76238_42 e = .supports ↔ e.scope check_18b607b76238_42.lead = .yes ∧
      e.subject check_18b607b76238_42.lead = .yes ∧ frameMatches check_18b607b76238_42 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_42 e true = true ∧ found check_18b607b76238_42 e false = false :=
  support_iff check_18b607b76238_42 e
example : tests check_18b607b76238_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十八条（节选）　巩固发展民族团结应当以加强民族团结进步教育为基础，将铸牢中华民族共同体意识纳入国民教育、干部教育、青少年教育、社会教育全过程，深化铸牢中华民族共同体意识理论与实践研究，增强教育实效性，引导各族群众牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，构筑中华民族共有精神家园。
主语或事项与履行记录
-/
def check_18b607b76238_48 : Rule :=
  ⟨"巩固发展民族团结", .subject, "应当以加强民族团结进步教育为基础，将铸牢中华民族共同体意识纳入国民教育、干部教育、青少年教育、社会教育全过程，深化铸牢中华民族共同体意识理论与实践研究，增强教育实效性，引导各族群众牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，构筑中华民族共有精神家园"⟩
theorem rule_18b607b76238_48 (e : Evidence) :
    review check_18b607b76238_48 e = .supports ↔ e.scope check_18b607b76238_48.lead = .yes ∧
      e.subject check_18b607b76238_48.lead = .yes ∧ frameMatches check_18b607b76238_48 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_48 e true = true ∧ found check_18b607b76238_48 e false = false :=
  support_iff check_18b607b76238_48 e
set_option maxRecDepth 4096 in
example : tests check_18b607b76238_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十九条（节选）　巩固发展民族团结应当全面普及国家通用语言文字，全面推行使用国家统编教材，确保各民族青少年掌握和使用好国家通用语言文字，不断提高各族群众科学文化素质。
主语或事项与履行记录
-/
def check_18b607b76238_49 : Rule :=
  ⟨"巩固发展民族团结", .subject, "应当全面普及国家通用语言文字，全面推行使用国家统编教材，确保各民族青少年掌握和使用好国家通用语言文字，不断提高各族群众科学文化素质"⟩
theorem rule_18b607b76238_49 (e : Evidence) :
    review check_18b607b76238_49 e = .supports ↔ e.scope check_18b607b76238_49.lead = .yes ∧
      e.subject check_18b607b76238_49.lead = .yes ∧ frameMatches check_18b607b76238_49 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_49 e true = true ∧ found check_18b607b76238_49 e false = false :=
  support_iff check_18b607b76238_49 e
example : tests check_18b607b76238_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十条（节选）　巩固发展民族团结应当把铸牢中华民族共同体意识贯彻落实到自治区历史文化宣传教育、公共文化设施建设、城市标志性建筑建设、旅游景观陈列等社会生活各个方面，树立和突出各民族共有共享的中华文化符号和中华民族形象。
主语或事项与履行记录
-/
def check_18b607b76238_50 : Rule :=
  ⟨"巩固发展民族团结", .subject, "应当把铸牢中华民族共同体意识贯彻落实到自治区历史文化宣传教育、公共文化设施建设、城市标志性建筑建设、旅游景观陈列等社会生活各个方面，树立和突出各民族共有共享的中华文化符号和中华民族形象"⟩
theorem rule_18b607b76238_50 (e : Evidence) :
    review check_18b607b76238_50 e = .supports ↔ e.scope check_18b607b76238_50.lead = .yes ∧
      e.subject check_18b607b76238_50.lead = .yes ∧ frameMatches check_18b607b76238_50 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_50 e true = true ∧ found check_18b607b76238_50 e false = false :=
  support_iff check_18b607b76238_50 e
example : tests check_18b607b76238_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十四条（节选）　巩固发展民族团结应当全面深入持久开展民族团结进步创建，推动创建活动进机关、进企业、进社区、进苏木乡镇、进学校、进连队、进宗教活动场所、进网络等各领域，有形有感有效铸牢中华民族共同体意识。
主语或事项与履行记录
-/
def check_18b607b76238_54 : Rule :=
  ⟨"巩固发展民族团结", .subject, "应当全面深入持久开展民族团结进步创建，推动创建活动进机关、进企业、进社区、进苏木乡镇、进学校、进连队、进宗教活动场所、进网络等各领域，有形有感有效铸牢中华民族共同体意识"⟩
theorem rule_18b607b76238_54 (e : Evidence) :
    review check_18b607b76238_54 e = .supports ↔ e.scope check_18b607b76238_54.lead = .yes ∧
      e.subject check_18b607b76238_54.lead = .yes ∧ frameMatches check_18b607b76238_54 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_54 e true = true ∧ found check_18b607b76238_54 e false = false :=
  support_iff check_18b607b76238_54 e
example : tests check_18b607b76238_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十六条（节选）　巩固发展民族团结应当弘扬法治精神，增强各族群众国家意识、公民意识、法治意识，依法保障民族团结和各民族公民合法权益，依法治理民族事务，依法妥善处理影响民族团结的矛盾纠纷，确保民族事务治理在法治轨道上运行。
主语或事项与履行记录
-/
def check_18b607b76238_56 : Rule :=
  ⟨"巩固发展民族团结", .subject, "应当弘扬法治精神，增强各族群众国家意识、公民意识、法治意识，依法保障民族团结和各民族公民合法权益，依法治理民族事务，依法妥善处理影响民族团结的矛盾纠纷，确保民族事务治理在法治轨道上运行"⟩
theorem rule_18b607b76238_56 (e : Evidence) :
    review check_18b607b76238_56 e = .supports ↔ e.scope check_18b607b76238_56.lead = .yes ∧
      e.subject check_18b607b76238_56.lead = .yes ∧ frameMatches check_18b607b76238_56 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_56 e true = true ∧ found check_18b607b76238_56 e false = false :=
  support_iff check_18b607b76238_56 e
example : tests check_18b607b76238_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第二十九条（节选）　旗县级以上人民政府应当贯彻执行国家粮食宏观调控政策，坚持市场调节与宏观调控相结合，加强粮食流通管理，保持粮食市场基本稳定。
主语或事项与履行记录
-/
def check_feef28811da8_29 : Rule :=
  ⟨"旗县级以上人民政府", .subject, "应当贯彻执行国家粮食宏观调控政策，坚持市场调节与宏观调控相结合，加强粮食流通管理，保持粮食市场基本稳定"⟩
theorem rule_feef28811da8_29 (e : Evidence) :
    review check_feef28811da8_29 e = .supports ↔ e.scope check_feef28811da8_29.lead = .yes ∧
      e.subject check_feef28811da8_29.lead = .yes ∧ frameMatches check_feef28811da8_29 e = .yes ∧ e.excepted = .no ∧
      found check_feef28811da8_29 e true = true ∧ found check_feef28811da8_29 e false = false :=
  support_iff check_feef28811da8_29 e
example : tests check_feef28811da8_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第四十二条（节选）　地方政府粮食储备应当根据品种特点、储存品质、储存年限等，实行均衡轮换，确保粮食质量和数量。
主语或事项与履行记录
-/
def check_feef28811da8_42 : Rule :=
  ⟨"地方政府粮食储备", .subject, "应当根据品种特点、储存品质、储存年限等，实行均衡轮换，确保粮食质量和数量"⟩
theorem rule_feef28811da8_42 (e : Evidence) :
    review check_feef28811da8_42 e = .supports ↔ e.scope check_feef28811da8_42.lead = .yes ∧
      e.subject check_feef28811da8_42.lead = .yes ∧ frameMatches check_feef28811da8_42 e = .yes ∧ e.excepted = .no ∧
      found check_feef28811da8_42 e true = true ∧ found check_feef28811da8_42 e false = false :=
  support_iff check_feef28811da8_42 e
example : tests check_feef28811da8_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四条（节选）　旗县级以上红十字会应当坚持党的领导，依照法律、法规和中国红十字会章程，独立自主地开展工作。
主语或事项与履行记录
-/
def check_6d56e5c5938b_4 : Rule :=
  ⟨"旗县级以上红十字会", .subject, "应当坚持党的领导，依照法律、法规和中国红十字会章程，独立自主地开展工作"⟩
theorem rule_6d56e5c5938b_4 (e : Evidence) :
    review check_6d56e5c5938b_4 e = .supports ↔ e.scope check_6d56e5c5938b_4.lead = .yes ∧
      e.subject check_6d56e5c5938b_4.lead = .yes ∧ frameMatches check_6d56e5c5938b_4 e = .yes ∧ e.excepted = .no ∧
      found check_6d56e5c5938b_4 e true = true ∧ found check_6d56e5c5938b_4 e false = false :=
  support_iff check_6d56e5c5938b_4 e
example : tests check_6d56e5c5938b_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二条（节选）　自治区行政区域内的国家机关、社会团体、企业事业组织、其他社会组织、承包经营户和个体工商户，必须依照本条例的规定准确、及时向统计机构提供统计资料。
主语或事项与履行记录
-/
def check_1ff5b670963e_2 : Rule :=
  ⟨"自治区行政区域内的国家机关、社会团体、企业事业组织、其他社会组织、承包经营户和个体工商户，", .subject, "必须依照本条例的规定准确、及时向统计机构提供统计资料"⟩
theorem rule_1ff5b670963e_2 (e : Evidence) :
    review check_1ff5b670963e_2 e = .supports ↔ e.scope check_1ff5b670963e_2.lead = .yes ∧
      e.subject check_1ff5b670963e_2.lead = .yes ∧ frameMatches check_1ff5b670963e_2 e = .yes ∧ e.excepted = .no ∧
      found check_1ff5b670963e_2 e true = true ∧ found check_1ff5b670963e_2 e false = false :=
  support_iff check_1ff5b670963e_2 e
example : tests check_1ff5b670963e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十二条（节选）　见义勇为基金必须严格管理，依法增值，专款专用，接受同级财政、审计部门和社会的监督。
主语或事项与履行记录
-/
def check_3e34661575be_22 : Rule :=
  ⟨"见义勇为基金", .subject, "必须严格管理，依法增值，专款专用，接受同级财政、审计部门和社会的监督"⟩
theorem rule_3e34661575be_22 (e : Evidence) :
    review check_3e34661575be_22 e = .supports ↔ e.scope check_3e34661575be_22.lead = .yes ∧
      e.subject check_3e34661575be_22.lead = .yes ∧ frameMatches check_3e34661575be_22 e = .yes ∧ e.excepted = .no ∧
      found check_3e34661575be_22 e true = true ∧ found check_3e34661575be_22 e false = false :=
  support_iff check_3e34661575be_22 e
example : tests check_3e34661575be_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第三十七条（节选）　革命文物传承利用应当坚持政治性、思想性、艺术性相统一，坚定历史自信，增强历史主动，弘扬革命文化，坚持守正创新，全面展现中国共产党重大成就和历史经验，全面展现中国共产党人精神谱系。
主语或事项与履行记录
-/
def check_2076cf565ee9_37 : Rule :=
  ⟨"革命文物传承利用", .subject, "应当坚持政治性、思想性、艺术性相统一，坚定历史自信，增强历史主动，弘扬革命文化，坚持守正创新，全面展现中国共产党重大成就和历史经验，全面展现中国共产党人精神谱系"⟩
theorem rule_2076cf565ee9_37 (e : Evidence) :
    review check_2076cf565ee9_37 e = .supports ↔ e.scope check_2076cf565ee9_37.lead = .yes ∧
      e.subject check_2076cf565ee9_37.lead = .yes ∧ frameMatches check_2076cf565ee9_37 e = .yes ∧ e.excepted = .no ∧
      found check_2076cf565ee9_37 e true = true ∧ found check_2076cf565ee9_37 e false = false :=
  support_iff check_2076cf565ee9_37 e
example : tests check_2076cf565ee9_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二十八条（节选）　绩效评价应当运用科学合理的绩效评价指标、评价标准和评价方法。
主语或事项与履行记录
-/
def check_dab818efd14d_28 : Rule :=
  ⟨"绩效评价", .subject, "应当运用科学合理的绩效评价指标、评价标准和评价方法"⟩
theorem rule_dab818efd14d_28 (e : Evidence) :
    review check_dab818efd14d_28 e = .supports ↔ e.scope check_dab818efd14d_28.lead = .yes ∧
      e.subject check_dab818efd14d_28.lead = .yes ∧ frameMatches check_dab818efd14d_28 e = .yes ∧ e.excepted = .no ∧
      found check_dab818efd14d_28 e true = true ∧ found check_dab818efd14d_28 e false = false :=
  support_iff check_dab818efd14d_28 e
example : tests check_dab818efd14d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第五条（节选）　传播媒介应当对损害供电企业和电力用户合法权益的行为进行舆论监督。
主语或事项与履行记录
-/
def check_e2c2f9f0e4c1_5 : Rule :=
  ⟨"传播媒介", .subject, "应当对损害供电企业和电力用户合法权益的行为进行舆论监督"⟩
theorem rule_e2c2f9f0e4c1_5 (e : Evidence) :
    review check_e2c2f9f0e4c1_5 e = .supports ↔ e.scope check_e2c2f9f0e4c1_5.lead = .yes ∧
      e.subject check_e2c2f9f0e4c1_5.lead = .yes ∧ frameMatches check_e2c2f9f0e4c1_5 e = .yes ∧ e.excepted = .no ∧
      found check_e2c2f9f0e4c1_5 e true = true ∧ found check_e2c2f9f0e4c1_5 e false = false :=
  support_iff check_e2c2f9f0e4c1_5 e
example : tests check_e2c2f9f0e4c1_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第二十条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩应当建立并执行从业人员健康管理制度。
主语或事项与履行记录
-/
def check_0c1b0e5c5225_20 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩", .subject, "应当建立并执行从业人员健康管理制度"⟩
theorem rule_0c1b0e5c5225_20 (e : Evidence) :
    review check_0c1b0e5c5225_20 e = .supports ↔ e.scope check_0c1b0e5c5225_20.lead = .yes ∧
      e.subject check_0c1b0e5c5225_20.lead = .yes ∧ frameMatches check_0c1b0e5c5225_20 e = .yes ∧ e.excepted = .no ∧
      found check_0c1b0e5c5225_20 e true = true ∧ found check_0c1b0e5c5225_20 e false = false :=
  support_iff check_0c1b0e5c5225_20 e
example : tests check_0c1b0e5c5225_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
