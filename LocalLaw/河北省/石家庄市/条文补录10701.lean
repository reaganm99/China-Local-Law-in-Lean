import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第八条（节选）　市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造健康有序的营商环境。
主语或事项与履行记录
-/
def check_cc0a9c3d7703_8 : Rule :=
  ⟨"市场主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造健康有序的营商环境"⟩
theorem rule_cc0a9c3d7703_8 (e : Evidence) :
    review check_cc0a9c3d7703_8 e = .supports ↔ e.scope check_cc0a9c3d7703_8.lead = .yes ∧
      e.subject check_cc0a9c3d7703_8.lead = .yes ∧ frameMatches check_cc0a9c3d7703_8 e = .yes ∧ e.excepted = .no ∧
      found check_cc0a9c3d7703_8 e true = true ∧ found check_cc0a9c3d7703_8 e false = false :=
  support_iff check_cc0a9c3d7703_8 e
example : tests check_cc0a9c3d7703_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第二十条（节选）　市、县（市、区）人民政府应当在财政扶持、费用减免、金融支持、公共服务等方面制定相关政策，支持中小企业发展。
主语或事项与履行记录
-/
def check_cc0a9c3d7703_20 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当在财政扶持、费用减免、金融支持、公共服务等方面制定相关政策，支持中小企业发展"⟩
theorem rule_cc0a9c3d7703_20 (e : Evidence) :
    review check_cc0a9c3d7703_20 e = .supports ↔ e.scope check_cc0a9c3d7703_20.lead = .yes ∧
      e.subject check_cc0a9c3d7703_20.lead = .yes ∧ frameMatches check_cc0a9c3d7703_20 e = .yes ∧ e.excepted = .no ∧
      found check_cc0a9c3d7703_20 e true = true ∧ found check_cc0a9c3d7703_20 e false = false :=
  support_iff check_cc0a9c3d7703_20 e
example : tests check_cc0a9c3d7703_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十三条（节选）　公园设计应当坚持以人为本、可持续发展的理念，科学利用原有地形、地貌、水体、植被等自然资源，挖掘历史根脉，打造人文景观，结合公众多层次需求，设计、建设类型多样、主题鲜明的特色公园。
主语或事项与履行记录
-/
def check_89b2e074d9b3_13 : Rule :=
  ⟨"公园设计", .subject, "应当坚持以人为本、可持续发展的理念，科学利用原有地形、地貌、水体、植被等自然资源，挖掘历史根脉，打造人文景观，结合公众多层次需求，设计、建设类型多样、主题鲜明的特色公园"⟩
theorem rule_89b2e074d9b3_13 (e : Evidence) :
    review check_89b2e074d9b3_13 e = .supports ↔ e.scope check_89b2e074d9b3_13.lead = .yes ∧
      e.subject check_89b2e074d9b3_13.lead = .yes ∧ frameMatches check_89b2e074d9b3_13 e = .yes ∧ e.excepted = .no ∧
      found check_89b2e074d9b3_13 e true = true ∧ found check_89b2e074d9b3_13 e false = false :=
  support_iff check_89b2e074d9b3_13 e
example : tests check_89b2e074d9b3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十三条（节选）　出租汽车客运驾驶员应当持有有效的出租汽车客运驾驶员从业资格证件。
主语或事项与履行记录
-/
def check_4f130a964b2d_13 : Rule :=
  ⟨"出租汽车客运驾驶员", .subject, "应当持有有效的出租汽车客运驾驶员从业资格证件"⟩
theorem rule_4f130a964b2d_13 (e : Evidence) :
    review check_4f130a964b2d_13 e = .supports ↔ e.scope check_4f130a964b2d_13.lead = .yes ∧
      e.subject check_4f130a964b2d_13.lead = .yes ∧ frameMatches check_4f130a964b2d_13 e = .yes ∧ e.excepted = .no ∧
      found check_4f130a964b2d_13 e true = true ∧ found check_4f130a964b2d_13 e false = false :=
  support_iff check_4f130a964b2d_13 e
example : tests check_4f130a964b2d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十一条（节选）　常务委员会全体会议或者分组审议法规案时，提案人应当派人听取意见，回答询问，并根据常务委员会的要求，介绍情况。
办理场合与履行记录
-/
def check_9c707c404940_41 : Rule :=
  ⟨"常务委员会全体会议或者分组审议法规案时，提案人", .event, "应当派人听取意见，回答询问，并根据常务委员会的要求，介绍情况"⟩
theorem rule_9c707c404940_41 (e : Evidence) :
    review check_9c707c404940_41 e = .supports ↔ e.scope check_9c707c404940_41.lead = .yes ∧
      e.subject check_9c707c404940_41.lead = .yes ∧ frameMatches check_9c707c404940_41 e = .yes ∧ e.excepted = .no ∧
      found check_9c707c404940_41 e true = true ∧ found check_9c707c404940_41 e false = false :=
  support_iff check_9c707c404940_41 e
example : tests check_9c707c404940_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十四条（节选）　市、县（市）人民政府应当在城乡结合部划定生态协调区并加强规划管理。
主语或事项与履行记录
-/
def check_c9f8eb2faa87_24 : Rule :=
  ⟨"市、县（市）人民政府", .subject, "应当在城乡结合部划定生态协调区并加强规划管理"⟩
theorem rule_c9f8eb2faa87_24 (e : Evidence) :
    review check_c9f8eb2faa87_24 e = .supports ↔ e.scope check_c9f8eb2faa87_24.lead = .yes ∧
      e.subject check_c9f8eb2faa87_24.lead = .yes ∧ frameMatches check_c9f8eb2faa87_24 e = .yes ∧ e.excepted = .no ∧
      found check_c9f8eb2faa87_24 e true = true ∧ found check_c9f8eb2faa87_24 e false = false :=
  support_iff check_c9f8eb2faa87_24 e
example : tests check_c9f8eb2faa87_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第六条（节选）　城市供水应当优化水资源配置，优先使用引江水，合理使用地表水，科学利用雨水和再生水，严格控制使用地下水。
主语或事项与履行记录
-/
def check_6b8c23510926_6 : Rule :=
  ⟨"城市供水", .subject, "应当优化水资源配置，优先使用引江水，合理使用地表水，科学利用雨水和再生水，严格控制使用地下水"⟩
theorem rule_6b8c23510926_6 (e : Evidence) :
    review check_6b8c23510926_6 e = .supports ↔ e.scope check_6b8c23510926_6.lead = .yes ∧
      e.subject check_6b8c23510926_6.lead = .yes ∧ frameMatches check_6b8c23510926_6 e = .yes ∧ e.excepted = .no ∧
      found check_6b8c23510926_6 e true = true ∧ found check_6b8c23510926_6 e false = false :=
  support_iff check_6b8c23510926_6 e
example : tests check_6b8c23510926_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十八条（节选）　城市新建、扩建、改建工程建设项目附属绿化工程，应当与主体工程同步规划、同步设计、同步实施、同步验收。
主语或事项与履行记录
-/
def check_0e413a032353_18 : Rule :=
  ⟨"城市新建、扩建、改建工程建设项目附属绿化工程，", .subject, "应当与主体工程同步规划、同步设计、同步实施、同步验收"⟩
theorem rule_0e413a032353_18 (e : Evidence) :
    review check_0e413a032353_18 e = .supports ↔ e.scope check_0e413a032353_18.lead = .yes ∧
      e.subject check_0e413a032353_18.lead = .yes ∧ frameMatches check_0e413a032353_18 e = .yes ∧ e.excepted = .no ∧
      found check_0e413a032353_18 e true = true ∧ found check_0e413a032353_18 e false = false :=
  support_iff check_0e413a032353_18 e
example : tests check_0e413a032353_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二十三条（节选）　城市园林绿化应当选用适应本市自然条件、符合本市地域特色、经济合理的植物种类，均衡配置乔木、灌木、地被植物，注重植物群落的多样性、合理性。
主语或事项与履行记录
-/
def check_0e413a032353_23 : Rule :=
  ⟨"城市园林绿化", .subject, "应当选用适应本市自然条件、符合本市地域特色、经济合理的植物种类，均衡配置乔木、灌木、地被植物，注重植物群落的多样性、合理性"⟩
theorem rule_0e413a032353_23 (e : Evidence) :
    review check_0e413a032353_23 e = .supports ↔ e.scope check_0e413a032353_23.lead = .yes ∧
      e.subject check_0e413a032353_23.lead = .yes ∧ frameMatches check_0e413a032353_23 e = .yes ∧ e.excepted = .no ∧
      found check_0e413a032353_23 e true = true ∧ found check_0e413a032353_23 e false = false :=
  support_iff check_0e413a032353_23 e
example : tests check_0e413a032353_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三条（节选）　开展城市更新活动，应当坚持以人民为中心，遵循规划引领、统筹推进，政府主导、市场运作，科技赋能、绿色低碳，多元参与、共建共享的原则。
主语或事项与履行记录
-/
def check_f15c3b689913_3 : Rule :=
  ⟨"开展城市更新活动，", .subject, "应当坚持以人民为中心，遵循规划引领、统筹推进，政府主导、市场运作，科技赋能、绿色低碳，多元参与、共建共享的原则"⟩
theorem rule_f15c3b689913_3 (e : Evidence) :
    review check_f15c3b689913_3 e = .supports ↔ e.scope check_f15c3b689913_3.lead = .yes ∧
      e.subject check_f15c3b689913_3.lead = .yes ∧ frameMatches check_f15c3b689913_3 e = .yes ∧ e.excepted = .no ∧
      found check_f15c3b689913_3 e true = true ∧ found check_f15c3b689913_3 e false = false :=
  support_iff check_f15c3b689913_3 e
example : tests check_f15c3b689913_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三条（节选）　防治大气污染，应当坚持源头治理、规划先行，突出重点、防治结合，政府主导、公众参与，强化监管、损害担责的原则。
主语或事项与履行记录
-/
def check_685506ab50f3_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当坚持源头治理、规划先行，突出重点、防治结合，政府主导、公众参与，强化监管、损害担责的原则"⟩
theorem rule_685506ab50f3_3 (e : Evidence) :
    review check_685506ab50f3_3 e = .supports ↔ e.scope check_685506ab50f3_3.lead = .yes ∧
      e.subject check_685506ab50f3_3.lead = .yes ∧ frameMatches check_685506ab50f3_3 e = .yes ∧ e.excepted = .no ∧
      found check_685506ab50f3_3 e true = true ∧ found check_685506ab50f3_3 e false = false :=
  support_iff check_685506ab50f3_3 e
example : tests check_685506ab50f3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十七条（节选）　城市建成区及市、县级人民政府划定的其他区域内，从事餐饮服务的企业及其他生产经营者、建筑工地等食堂炉灶，应当使用液化石油气、天然气、电或者其他清洁能源。
主语或事项与履行记录
-/
def check_685506ab50f3_27 : Rule :=
  ⟨"城市建成区及市、县级人民政府划定的其他区域内，从事餐饮服务的企业及其他生产经营者、建筑工地等食堂炉灶，", .subject, "应当使用液化石油气、天然气、电或者其他清洁能源"⟩
theorem rule_685506ab50f3_27 (e : Evidence) :
    review check_685506ab50f3_27 e = .supports ↔ e.scope check_685506ab50f3_27.lead = .yes ∧
      e.subject check_685506ab50f3_27.lead = .yes ∧ frameMatches check_685506ab50f3_27 e = .yes ∧ e.excepted = .no ∧
      found check_685506ab50f3_27 e true = true ∧ found check_685506ab50f3_27 e false = false :=
  support_iff check_685506ab50f3_27 e
example : tests check_685506ab50f3_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十一条（节选）　本市行政区域内生产、进口、销售或者转入的机动车应当达到本市行政区域执行的机动车排放标准，车型符合国家机动车排放型式核准目录。
主语或事项与履行记录
-/
def check_685506ab50f3_31 : Rule :=
  ⟨"本市行政区域内生产、进口、销售或者转入的机动车", .subject, "应当达到本市行政区域执行的机动车排放标准，车型符合国家机动车排放型式核准目录"⟩
theorem rule_685506ab50f3_31 (e : Evidence) :
    review check_685506ab50f3_31 e = .supports ↔ e.scope check_685506ab50f3_31.lead = .yes ∧
      e.subject check_685506ab50f3_31.lead = .yes ∧ frameMatches check_685506ab50f3_31 e = .yes ∧ e.excepted = .no ∧
      found check_685506ab50f3_31 e true = true ∧ found check_685506ab50f3_31 e false = false :=
  support_iff check_685506ab50f3_31 e
example : tests check_685506ab50f3_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十一条（节选）　用人单位单方面解除职工劳动合同时，应当事先将名单与理由，以书面形式通知本单位工会，征求工会意见。
办理场合与履行记录
-/
def check_43637c5b48e4_21 : Rule :=
  ⟨"用人单位单方面解除职工劳动合同时，", .event, "应当事先将名单与理由，以书面形式通知本单位工会，征求工会意见"⟩
theorem rule_43637c5b48e4_21 (e : Evidence) :
    review check_43637c5b48e4_21 e = .supports ↔ e.scope check_43637c5b48e4_21.lead = .yes ∧
      e.subject check_43637c5b48e4_21.lead = .yes ∧ frameMatches check_43637c5b48e4_21 e = .yes ∧ e.excepted = .no ∧
      found check_43637c5b48e4_21 e true = true ∧ found check_43637c5b48e4_21 e false = false :=
  support_iff check_43637c5b48e4_21 e
example : tests check_43637c5b48e4_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三条（节选）　开发、利用、节约、保护和管理水资源，应当坚持以水定城、以水定地、以水定人、以水定产，全面规划，统筹兼顾，综合利用，讲求效益，协调好生活、生产经营和生态环境用水。
主语或事项与履行记录
-/
def check_c434f227a4e4_3 : Rule :=
  ⟨"开发、利用、节约、保护和管理水资源，", .subject, "应当坚持以水定城、以水定地、以水定人、以水定产，全面规划，统筹兼顾，综合利用，讲求效益，协调好生活、生产经营和生态环境用水"⟩
theorem rule_c434f227a4e4_3 (e : Evidence) :
    review check_c434f227a4e4_3 e = .supports ↔ e.scope check_c434f227a4e4_3.lead = .yes ∧
      e.subject check_c434f227a4e4_3.lead = .yes ∧ frameMatches check_c434f227a4e4_3 e = .yes ∧ e.excepted = .no ∧
      found check_c434f227a4e4_3 e true = true ∧ found check_c434f227a4e4_3 e false = false :=
  support_iff check_c434f227a4e4_3 e
example : tests check_c434f227a4e4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十二条（节选）　河道应当划定管理范围。
主语或事项与履行记录
-/
def check_9f9076951686_22 : Rule :=
  ⟨"河道", .subject, "应当划定管理范围"⟩
theorem rule_9f9076951686_22 (e : Evidence) :
    review check_9f9076951686_22 e = .supports ↔ e.scope check_9f9076951686_22.lead = .yes ∧
      e.subject check_9f9076951686_22.lead = .yes ∧ frameMatches check_9f9076951686_22 e = .yes ∧ e.excepted = .no ∧
      found check_9f9076951686_22 e true = true ∧ found check_9f9076951686_22 e false = false :=
  support_iff check_9f9076951686_22 e
example : tests check_9f9076951686_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十九条（节选）　市、县级总河长、河长应当协调各责任部门，按照责任分工，加强协调配合，健全联动机制，研究解决河道突出问题。
主语或事项与履行记录
-/
def check_9f9076951686_39 : Rule :=
  ⟨"市、县级总河长、河长", .subject, "应当协调各责任部门，按照责任分工，加强协调配合，健全联动机制，研究解决河道突出问题"⟩
theorem rule_9f9076951686_39 (e : Evidence) :
    review check_9f9076951686_39 e = .supports ↔ e.scope check_9f9076951686_39.lead = .yes ∧
      e.subject check_9f9076951686_39.lead = .yes ∧ frameMatches check_9f9076951686_39 e = .yes ∧ e.excepted = .no ∧
      found check_9f9076951686_39 e true = true ∧ found check_9f9076951686_39 e false = false :=
  support_iff check_9f9076951686_39 e
example : tests check_9f9076951686_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第八条（节选）　西柏坡红色旅游区一般控制区内建设项目的选址、布局和建筑物的造型、色调、规模、组合、高度、体量，以及环境小品、标志标牌等设施，应当与核心区红色历史文化景观、建筑风貌相协调。
主语或事项与履行记录
-/
def check_529e4f948d9e_8 : Rule :=
  ⟨"西柏坡红色旅游区一般控制区内建设项目的选址、布局和建筑物的造型、色调、规模、组合、高度、体量，以及环境小品、标志标牌等设施，", .subject, "应当与核心区红色历史文化景观、建筑风貌相协调"⟩
theorem rule_529e4f948d9e_8 (e : Evidence) :
    review check_529e4f948d9e_8 e = .supports ↔ e.scope check_529e4f948d9e_8.lead = .yes ∧
      e.subject check_529e4f948d9e_8.lead = .yes ∧ frameMatches check_529e4f948d9e_8 e = .yes ∧ e.excepted = .no ∧
      found check_529e4f948d9e_8 e true = true ∧ found check_529e4f948d9e_8 e false = false :=
  support_iff check_529e4f948d9e_8 e
example : tests check_529e4f948d9e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十五条（节选）　高新区应当在优化营商环境、审批制度改革、行政执法改革等相关领域先行先试，提供优质、高效、便捷的服务。
主语或事项与履行记录
-/
def check_cddf7c614ada_15 : Rule :=
  ⟨"高新区", .subject, "应当在优化营商环境、审批制度改革、行政执法改革等相关领域先行先试，提供优质、高效、便捷的服务"⟩
theorem rule_cddf7c614ada_15 (e : Evidence) :
    review check_cddf7c614ada_15 e = .supports ↔ e.scope check_cddf7c614ada_15.lead = .yes ∧
      e.subject check_cddf7c614ada_15.lead = .yes ∧ frameMatches check_cddf7c614ada_15 e = .yes ∧ e.excepted = .no ∧
      found check_cddf7c614ada_15 e true = true ∧ found check_cddf7c614ada_15 e false = false :=
  support_iff check_cddf7c614ada_15 e
example : tests check_cddf7c614ada_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
