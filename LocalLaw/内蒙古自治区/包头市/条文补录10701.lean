import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第九条（节选）　科技行政管理部门对工程技术研究中心及企业技术开发中心进行认定、考核，应当把专利的创造、使用作为重要内容。
主语或事项与履行记录
-/
def check_511dfeb2afa4_9 : Rule :=
  ⟨"科技行政管理部门对工程技术研究中心及企业技术开发中心进行认定、考核，", .subject, "应当把专利的创造、使用作为重要内容"⟩
theorem rule_511dfeb2afa4_9 (e : Evidence) :
    review check_511dfeb2afa4_9 e = .supports ↔ e.scope check_511dfeb2afa4_9.lead = .yes ∧
      e.subject check_511dfeb2afa4_9.lead = .yes ∧ frameMatches check_511dfeb2afa4_9 e = .yes ∧ e.excepted = .no ∧
      found check_511dfeb2afa4_9 e true = true ∧ found check_511dfeb2afa4_9 e false = false :=
  support_iff check_511dfeb2afa4_9 e
example : tests check_511dfeb2afa4_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十六条（节选）　选出的市人民检察院检察长，应当报经自治区人民检察院检察长提请自治区人民代表大会常务委员会批准。
主语或事项与履行记录
-/
def check_d46332588422_46 : Rule :=
  ⟨"选出的市人民检察院检察长，", .subject, "应当报经自治区人民检察院检察长提请自治区人民代表大会常务委员会批准"⟩
theorem rule_d46332588422_46 (e : Evidence) :
    review check_d46332588422_46 e = .supports ↔ e.scope check_d46332588422_46.lead = .yes ∧
      e.subject check_d46332588422_46.lead = .yes ∧ frameMatches check_d46332588422_46 e = .yes ∧ e.excepted = .no ∧
      found check_d46332588422_46 e true = true ∧ found check_d46332588422_46 e false = false :=
  support_iff check_d46332588422_46 e
example : tests check_d46332588422_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七十四条（节选）　代表在市人民代表大会的各种会议上应当围绕会议议题充分发表意见，按照自己的意愿进行表决。
主语或事项与履行记录
-/
def check_d46332588422_74 : Rule :=
  ⟨"代表在市人民代表大会的各种会议上", .subject, "应当围绕会议议题充分发表意见，按照自己的意愿进行表决"⟩
theorem rule_d46332588422_74 (e : Evidence) :
    review check_d46332588422_74 e = .supports ↔ e.scope check_d46332588422_74.lead = .yes ∧
      e.subject check_d46332588422_74.lead = .yes ∧ frameMatches check_d46332588422_74 e = .yes ∧ e.excepted = .no ∧
      found check_d46332588422_74 e true = true ∧ found check_d46332588422_74 e false = false :=
  support_iff check_d46332588422_74 e
example : tests check_d46332588422_74 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第八条（节选）　火车站、汽车站、飞机场、水库、桥梁、隧道、广场、公园等公共设施名称的专名一般应当与当地的主地名一致。
主语或事项与履行记录
-/
def check_be39493878b4_8 : Rule :=
  ⟨"火车站、汽车站、飞机场、水库、桥梁、隧道、广场、公园等公共设施名称的专名一般", .subject, "应当与当地的主地名一致"⟩
theorem rule_be39493878b4_8 (e : Evidence) :
    review check_be39493878b4_8 e = .supports ↔ e.scope check_be39493878b4_8.lead = .yes ∧
      e.subject check_be39493878b4_8.lead = .yes ∧ frameMatches check_be39493878b4_8 e = .yes ∧ e.excepted = .no ∧
      found check_be39493878b4_8 e true = true ∧ found check_be39493878b4_8 e false = false :=
  support_iff check_be39493878b4_8 e
example : tests check_be39493878b4_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第十五条（节选）　因行政区划变更、城乡建设改造或者自然变化等原因，使原指称实体消失、当地已废弃不用的地名，应当根据地名管理的审批权限、程序公告注销。
主语或事项与履行记录
-/
def check_be39493878b4_15 : Rule :=
  ⟨"因行政区划变更、城乡建设改造或者自然变化等原因，使原指称实体消失、当地已废弃不用的地名，", .subject, "应当根据地名管理的审批权限、程序公告注销"⟩
theorem rule_be39493878b4_15 (e : Evidence) :
    review check_be39493878b4_15 e = .supports ↔ e.scope check_be39493878b4_15.lead = .yes ∧
      e.subject check_be39493878b4_15.lead = .yes ∧ frameMatches check_be39493878b4_15 e = .yes ∧ e.excepted = .no ∧
      found check_be39493878b4_15 e true = true ∧ found check_be39493878b4_15 e false = false :=
  support_iff check_be39493878b4_15 e
example : tests check_be39493878b4_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三条（节选）　在本市城市规划区内的国有土地上，从事房地产开发经营，实施房地产开发经营管理，应当遵守本条例。
主语或事项与履行记录
-/
def check_8b7e46a3ca14_3 : Rule :=
  ⟨"在本市城市规划区内的国有土地上，从事房地产开发经营，实施房地产开发经营管理，", .subject, "应当遵守本条例"⟩
theorem rule_8b7e46a3ca14_3 (e : Evidence) :
    review check_8b7e46a3ca14_3 e = .supports ↔ e.scope check_8b7e46a3ca14_3.lead = .yes ∧
      e.subject check_8b7e46a3ca14_3.lead = .yes ∧ frameMatches check_8b7e46a3ca14_3 e = .yes ∧ e.excepted = .no ∧
      found check_8b7e46a3ca14_3 e true = true ∧ found check_8b7e46a3ca14_3 e false = false :=
  support_iff check_8b7e46a3ca14_3 e
example : tests check_8b7e46a3ca14_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第二十八条（节选）　预售商品房所得款项必须用于该项目的开发建设。
主语或事项与履行记录
-/
def check_8b7e46a3ca14_28 : Rule :=
  ⟨"预售商品房所得款项", .subject, "必须用于该项目的开发建设"⟩
theorem rule_8b7e46a3ca14_28 (e : Evidence) :
    review check_8b7e46a3ca14_28 e = .supports ↔ e.scope check_8b7e46a3ca14_28.lead = .yes ∧
      e.subject check_8b7e46a3ca14_28.lead = .yes ∧ frameMatches check_8b7e46a3ca14_28 e = .yes ∧ e.excepted = .no ∧
      found check_8b7e46a3ca14_28 e true = true ∧ found check_8b7e46a3ca14_28 e false = false :=
  support_iff check_8b7e46a3ca14_28 e
example : tests check_8b7e46a3ca14_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十条（节选）　城镇开发边界应当有利于勘界落地和实施管理。
主语或事项与履行记录
-/
def check_6b6085fcc2d8_10 : Rule :=
  ⟨"城镇开发边界", .subject, "应当有利于勘界落地和实施管理"⟩
theorem rule_6b6085fcc2d8_10 (e : Evidence) :
    review check_6b6085fcc2d8_10 e = .supports ↔ e.scope check_6b6085fcc2d8_10.lead = .yes ∧
      e.subject check_6b6085fcc2d8_10.lead = .yes ∧ frameMatches check_6b6085fcc2d8_10 e = .yes ∧ e.excepted = .no ∧
      found check_6b6085fcc2d8_10 e true = true ∧ found check_6b6085fcc2d8_10 e false = false :=
  support_iff check_6b6085fcc2d8_10 e
example : tests check_6b6085fcc2d8_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三条（节选）　妇女应当自尊、自信、自立、自强，依法维护自己的合法权益，履行宪法、法律、法规所规定的义务。
主语或事项与履行记录
-/
def check_a0e9d924ed5c_3 : Rule :=
  ⟨"妇女", .subject, "应当自尊、自信、自立、自强，依法维护自己的合法权益，履行宪法、法律、法规所规定的义务"⟩
theorem rule_a0e9d924ed5c_3 (e : Evidence) :
    review check_a0e9d924ed5c_3 e = .supports ↔ e.scope check_a0e9d924ed5c_3.lead = .yes ∧
      e.subject check_a0e9d924ed5c_3.lead = .yes ∧ frameMatches check_a0e9d924ed5c_3 e = .yes ∧ e.excepted = .no ∧
      found check_a0e9d924ed5c_3 e true = true ∧ found check_a0e9d924ed5c_3 e false = false :=
  support_iff check_a0e9d924ed5c_3 e
example : tests check_a0e9d924ed5c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第四条（节选）　妇女权益保障工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
主语或事项与履行记录
-/
def check_a0e9d924ed5c_4 : Rule :=
  ⟨"妇女权益保障工作，", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_a0e9d924ed5c_4 (e : Evidence) :
    review check_a0e9d924ed5c_4 e = .supports ↔ e.scope check_a0e9d924ed5c_4.lead = .yes ∧
      e.subject check_a0e9d924ed5c_4.lead = .yes ∧ frameMatches check_a0e9d924ed5c_4 e = .yes ∧ e.excepted = .no ∧
      found check_a0e9d924ed5c_4 e true = true ∧ found check_a0e9d924ed5c_4 e false = false :=
  support_iff check_a0e9d924ed5c_4 e
example : tests check_a0e9d924ed5c_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十四条（节选）　征占地面积5公顷以上或者挖填土石方总量5万立方米以上的生产建设项目，应当编制水土保持方案报告书。
主语或事项与履行记录
-/
def check_c36a0377ffda_14 : Rule :=
  ⟨"征占地面积5公顷以上或者挖填土石方总量5万立方米以上的生产建设项目，", .subject, "应当编制水土保持方案报告书"⟩
theorem rule_c36a0377ffda_14 (e : Evidence) :
    review check_c36a0377ffda_14 e = .supports ↔ e.scope check_c36a0377ffda_14.lead = .yes ∧
      e.subject check_c36a0377ffda_14.lead = .yes ∧ frameMatches check_c36a0377ffda_14 e = .yes ∧ e.excepted = .no ∧
      found check_c36a0377ffda_14 e true = true ∧ found check_c36a0377ffda_14 e false = false :=
  support_iff check_c36a0377ffda_14 e
example : tests check_c36a0377ffda_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第二条（节选）　在本市行政区域内从事爱国卫生工作，应当遵守本条例。
主语或事项与履行记录
-/
def check_a9f5e7c9cad1_2 : Rule :=
  ⟨"在本市行政区域内从事爱国卫生工作，", .subject, "应当遵守本条例"⟩
theorem rule_a9f5e7c9cad1_2 (e : Evidence) :
    review check_a9f5e7c9cad1_2 e = .supports ↔ e.scope check_a9f5e7c9cad1_2.lead = .yes ∧
      e.subject check_a9f5e7c9cad1_2.lead = .yes ∧ frameMatches check_a9f5e7c9cad1_2 e = .yes ∧ e.excepted = .no ∧
      found check_a9f5e7c9cad1_2 e true = true ∧ found check_a9f5e7c9cad1_2 e false = false :=
  support_iff check_a9f5e7c9cad1_2 e
example : tests check_a9f5e7c9cad1_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十八条（节选）　报刊、广播、电视、网络等传播媒体应当开设科普宣传专版、专栏和专题节目，认真履行科普宣传义务。
主语或事项与履行记录
-/
def check_db1eac3e8e24_18 : Rule :=
  ⟨"报刊、广播、电视、网络等传播媒体", .subject, "应当开设科普宣传专版、专栏和专题节目，认真履行科普宣传义务"⟩
theorem rule_db1eac3e8e24_18 (e : Evidence) :
    review check_db1eac3e8e24_18 e = .supports ↔ e.scope check_db1eac3e8e24_18.lead = .yes ∧
      e.subject check_db1eac3e8e24_18.lead = .yes ∧ frameMatches check_db1eac3e8e24_18 e = .yes ∧ e.excepted = .no ∧
      found check_db1eac3e8e24_18 e true = true ∧ found check_db1eac3e8e24_18 e false = false :=
  support_iff check_db1eac3e8e24_18 e
example : tests check_db1eac3e8e24_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第四条（节选）　开发区应当按照国家确定的高新技术领域，结合本地实际，重点发展稀土、新材料、机电一体化、电子信息等高新技术产业。
主语或事项与履行记录
-/
def check_5fef78e1f209_4 : Rule :=
  ⟨"开发区", .subject, "应当按照国家确定的高新技术领域，结合本地实际，重点发展稀土、新材料、机电一体化、电子信息等高新技术产业"⟩
theorem rule_5fef78e1f209_4 (e : Evidence) :
    review check_5fef78e1f209_4 e = .supports ↔ e.scope check_5fef78e1f209_4.lead = .yes ∧
      e.subject check_5fef78e1f209_4.lead = .yes ∧ frameMatches check_5fef78e1f209_4 e = .yes ∧ e.excepted = .no ∧
      found check_5fef78e1f209_4 e true = true ∧ found check_5fef78e1f209_4 e false = false :=
  support_iff check_5fef78e1f209_4 e
example : tests check_5fef78e1f209_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第八条（节选）　老年人应当遵纪守法，履行法律法规规定的义务。
主语或事项与履行记录
-/
def check_a54a85d9a01c_8 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，履行法律法规规定的义务"⟩
theorem rule_a54a85d9a01c_8 (e : Evidence) :
    review check_a54a85d9a01c_8 e = .supports ↔ e.scope check_a54a85d9a01c_8.lead = .yes ∧
      e.subject check_a54a85d9a01c_8.lead = .yes ∧ frameMatches check_a54a85d9a01c_8 e = .yes ∧ e.excepted = .no ∧
      found check_a54a85d9a01c_8 e true = true ∧ found check_a54a85d9a01c_8 e false = false :=
  support_iff check_a54a85d9a01c_8 e
example : tests check_a54a85d9a01c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十六条（节选）　核心保护区内既有的生产经营设施和与城中草原保护无关的建（构）筑物应当逐步退出。
主语或事项与履行记录
-/
def check_36e36358ffd1_16 : Rule :=
  ⟨"核心保护区内既有的生产经营设施和与城中草原保护无关的建（构）筑物", .subject, "应当逐步退出"⟩
theorem rule_36e36358ffd1_16 (e : Evidence) :
    review check_36e36358ffd1_16 e = .supports ↔ e.scope check_36e36358ffd1_16.lead = .yes ∧
      e.subject check_36e36358ffd1_16.lead = .yes ∧ frameMatches check_36e36358ffd1_16 e = .yes ∧ e.excepted = .no ∧
      found check_36e36358ffd1_16 e true = true ∧ found check_36e36358ffd1_16 e false = false :=
  support_iff check_36e36358ffd1_16 e
example : tests check_36e36358ffd1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第十四条（节选）　长城所在地农村牧区编制宅基地使用规划，应当避让长城保护范围。
主语或事项与履行记录
-/
def check_ba4ec63e8bdc_14 : Rule :=
  ⟨"长城所在地农村牧区编制宅基地使用规划，", .subject, "应当避让长城保护范围"⟩
theorem rule_ba4ec63e8bdc_14 (e : Evidence) :
    review check_ba4ec63e8bdc_14 e = .supports ↔ e.scope check_ba4ec63e8bdc_14.lead = .yes ∧
      e.subject check_ba4ec63e8bdc_14.lead = .yes ∧ frameMatches check_ba4ec63e8bdc_14 e = .yes ∧ e.excepted = .no ∧
      found check_ba4ec63e8bdc_14 e true = true ∧ found check_ba4ec63e8bdc_14 e false = false :=
  support_iff check_ba4ec63e8bdc_14 e
example : tests check_ba4ec63e8bdc_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
