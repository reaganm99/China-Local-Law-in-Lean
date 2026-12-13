import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三条（节选）　入海河流污染防治应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，严格控制工业污染，防治城乡生活污染，减轻农业面源污染，推进生态治理和修复，防止和减少入海河流环境污染和生态破坏。
主语或事项与履行记录
-/
def check_81b68c1c9d14_3 : Rule :=
  ⟨"入海河流污染防治", .subject, "应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，严格控制工业污染，防治城乡生活污染，减轻农业面源污染，推进生态治理和修复，防止和减少入海河流环境污染和生态破坏"⟩
theorem rule_81b68c1c9d14_3 (e : Evidence) :
    review check_81b68c1c9d14_3 e = .supports ↔ e.scope check_81b68c1c9d14_3.lead = .yes ∧
      e.subject check_81b68c1c9d14_3.lead = .yes ∧ frameMatches check_81b68c1c9d14_3 e = .yes ∧ e.excepted = .no ∧
      found check_81b68c1c9d14_3 e true = true ∧ found check_81b68c1c9d14_3 e false = false :=
  support_iff check_81b68c1c9d14_3 e
example : tests check_81b68c1c9d14_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十八条（节选）　列入年度立法计划的地方性法规案，应当按照年度立法计划要求的时间提出。
主语或事项与履行记录
-/
def check_cc8a510eee99_18 : Rule :=
  ⟨"列入年度立法计划的地方性法规案，", .subject, "应当按照年度立法计划要求的时间提出"⟩
theorem rule_cc8a510eee99_18 (e : Evidence) :
    review check_cc8a510eee99_18 e = .supports ↔ e.scope check_cc8a510eee99_18.lead = .yes ∧
      e.subject check_cc8a510eee99_18.lead = .yes ∧ frameMatches check_cc8a510eee99_18 e = .yes ∧ e.excepted = .no ∧
      found check_cc8a510eee99_18 e true = true ∧ found check_cc8a510eee99_18 e false = false :=
  support_iff check_cc8a510eee99_18 e
example : tests check_cc8a510eee99_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十一条（节选）　城市核心区、重要滨海区和历史风貌区等区域，应当划定为城市景观风貌重点管控区域。
主语或事项与履行记录
-/
def check_c2c9a1e27bee_11 : Rule :=
  ⟨"城市核心区、重要滨海区和历史风貌区等区域，", .subject, "应当划定为城市景观风貌重点管控区域"⟩
theorem rule_c2c9a1e27bee_11 (e : Evidence) :
    review check_c2c9a1e27bee_11 e = .supports ↔ e.scope check_c2c9a1e27bee_11.lead = .yes ∧
      e.subject check_c2c9a1e27bee_11.lead = .yes ∧ frameMatches check_c2c9a1e27bee_11 e = .yes ∧ e.excepted = .no ∧
      found check_c2c9a1e27bee_11 e true = true ∧ found check_c2c9a1e27bee_11 e false = false :=
  support_iff check_c2c9a1e27bee_11 e
example : tests check_c2c9a1e27bee_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十七条（节选）　国际一流旅游城市建设应当围绕食、住、行、游、购、娱等旅游要素，培育旅游消费新场景，加快项目建设、开展品牌创建、丰富产品供给，促进旅游与文化、康养、体育、教育、农业、工业等产业融合，推动旅游消费提质扩容，加速旅游产业转型升级。
主语或事项与履行记录
-/
def check_c2c9a1e27bee_37 : Rule :=
  ⟨"国际一流旅游城市建设", .subject, "应当围绕食、住、行、游、购、娱等旅游要素，培育旅游消费新场景，加快项目建设、开展品牌创建、丰富产品供给，促进旅游与文化、康养、体育、教育、农业、工业等产业融合，推动旅游消费提质扩容，加速旅游产业转型升级"⟩
theorem rule_c2c9a1e27bee_37 (e : Evidence) :
    review check_c2c9a1e27bee_37 e = .supports ↔ e.scope check_c2c9a1e27bee_37.lead = .yes ∧
      e.subject check_c2c9a1e27bee_37.lead = .yes ∧ frameMatches check_c2c9a1e27bee_37 e = .yes ∧ e.excepted = .no ∧
      found check_c2c9a1e27bee_37 e true = true ∧ found check_c2c9a1e27bee_37 e false = false :=
  support_iff check_c2c9a1e27bee_37 e
example : tests check_c2c9a1e27bee_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十一条（节选）　海水浴场标准出台前已经投入使用的海水浴场，应当按照海水浴场标准改建，限期达到海水浴场标准。
主语或事项与履行记录
-/
def check_89e5066661fc_11 : Rule :=
  ⟨"海水浴场标准出台前已经投入使用的海水浴场，", .subject, "应当按照海水浴场标准改建，限期达到海水浴场标准"⟩
theorem rule_89e5066661fc_11 (e : Evidence) :
    review check_89e5066661fc_11 e = .supports ↔ e.scope check_89e5066661fc_11.lead = .yes ∧
      e.subject check_89e5066661fc_11.lead = .yes ∧ frameMatches check_89e5066661fc_11 e = .yes ∧ e.excepted = .no ∧
      found check_89e5066661fc_11 e true = true ∧ found check_89e5066661fc_11 e false = false :=
  support_iff check_89e5066661fc_11 e
example : tests check_89e5066661fc_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第二十五条（节选）　公共厕所以及更衣、冲淋和其他经营项目等服务场所产生的生活污水应当排入城镇污水管网。
主语或事项与履行记录
-/
def check_89e5066661fc_25 : Rule :=
  ⟨"公共厕所以及更衣、冲淋和其他经营项目等服务场所产生的生活污水", .subject, "应当排入城镇污水管网"⟩
theorem rule_89e5066661fc_25 (e : Evidence) :
    review check_89e5066661fc_25 e = .supports ↔ e.scope check_89e5066661fc_25.lead = .yes ∧
      e.subject check_89e5066661fc_25.lead = .yes ∧ frameMatches check_89e5066661fc_25 e = .yes ∧ e.excepted = .no ∧
      found check_89e5066661fc_25 e true = true ∧ found check_89e5066661fc_25 e false = false :=
  support_iff check_89e5066661fc_25 e
example : tests check_89e5066661fc_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第七条（节选）　市、县区人民政府以及有关部门、新闻媒体应当广泛开展海绵城市建设的宣传活动，普及海绵城市建设的相关知识，引导和鼓励社会公众参与海绵城市建设，提升全社会对海绵城市的认知度与参与度。
主语或事项与履行记录
-/
def check_0b9e448314bf_7 : Rule :=
  ⟨"市、县区人民政府以及有关部门、新闻媒体", .subject, "应当广泛开展海绵城市建设的宣传活动，普及海绵城市建设的相关知识，引导和鼓励社会公众参与海绵城市建设，提升全社会对海绵城市的认知度与参与度"⟩
theorem rule_0b9e448314bf_7 (e : Evidence) :
    review check_0b9e448314bf_7 e = .supports ↔ e.scope check_0b9e448314bf_7.lead = .yes ∧
      e.subject check_0b9e448314bf_7.lead = .yes ∧ frameMatches check_0b9e448314bf_7 e = .yes ∧ e.excepted = .no ∧
      found check_0b9e448314bf_7 e true = true ∧ found check_0b9e448314bf_7 e false = false :=
  support_iff check_0b9e448314bf_7 e
example : tests check_0b9e448314bf_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
