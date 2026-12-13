import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十九条（节选）　本市各级人民政府及其有关部门、精神文明建设工作机构应当深入推进文明城市、卫生城市、双拥模范城市等创建工作，加强城市规划建设管理，完善城市文明建设基础设施，保护城市历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序，提供文明便捷高效的公共服务，推动区域中心城市建设。
主语或事项与履行记录
-/
def check_a28afd057b94_19 : Rule :=
  ⟨"本市各级人民政府及其有关部门、精神文明建设工作机构", .subject, "应当深入推进文明城市、卫生城市、双拥模范城市等创建工作，加强城市规划建设管理，完善城市文明建设基础设施，保护城市历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序，提供文明便捷高效的公共服务，推动区域中心城市建设"⟩
theorem rule_a28afd057b94_19 (e : Evidence) :
    review check_a28afd057b94_19 e = .supports ↔ e.scope check_a28afd057b94_19.lead = .yes ∧
      e.subject check_a28afd057b94_19.lead = .yes ∧ frameMatches check_a28afd057b94_19 e = .yes ∧ e.excepted = .no ∧
      found check_a28afd057b94_19 e true = true ∧ found check_a28afd057b94_19 e false = false :=
  support_iff check_a28afd057b94_19 e
set_option maxRecDepth 4096 in
example : tests check_a28afd057b94_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十条（节选）　物业服务区域内规划用于停放机动车辆的车位、车库，应当通过出售、附赠、出租等方式首先满足业主的需要。
主语或事项与履行记录
-/
def check_81c89f070323_20 : Rule :=
  ⟨"物业服务区域内规划用于停放机动车辆的车位、车库，", .subject, "应当通过出售、附赠、出租等方式首先满足业主的需要"⟩
theorem rule_81c89f070323_20 (e : Evidence) :
    review check_81c89f070323_20 e = .supports ↔ e.scope check_81c89f070323_20.lead = .yes ∧
      e.subject check_81c89f070323_20.lead = .yes ∧ frameMatches check_81c89f070323_20 e = .yes ∧ e.excepted = .no ∧
      found check_81c89f070323_20 e true = true ∧ found check_81c89f070323_20 e false = false :=
  support_iff check_81c89f070323_20 e
example : tests check_81c89f070323_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第十七条（节选）　驾驶、乘坐电动自行车、非国标电动自行车，应当佩戴安全头盔。
主语或事项与履行记录
-/
def check_9a52990f049d_17 : Rule :=
  ⟨"驾驶、乘坐电动自行车、非国标电动自行车，", .subject, "应当佩戴安全头盔"⟩
theorem rule_9a52990f049d_17 (e : Evidence) :
    review check_9a52990f049d_17 e = .supports ↔ e.scope check_9a52990f049d_17.lead = .yes ∧
      e.subject check_9a52990f049d_17.lead = .yes ∧ frameMatches check_9a52990f049d_17 e = .yes ∧ e.excepted = .no ∧
      found check_9a52990f049d_17 e true = true ∧ found check_9a52990f049d_17 e false = false :=
  support_iff check_9a52990f049d_17 e
example : tests check_9a52990f049d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第十三条（节选）　在核心保护范围内，新建、扩建必要的基础设施、公共服务设施以及人居环境改善项目的，县自然资源主管部门核发建设工程规划许可证、乡村建设规划许可证前，应当征求县住房和城乡建设行政主管部门和县文物主管部门的意见。
前件与履行记录
-/
def check_eba5f5834ae0_13 : Rule :=
  ⟨"在核心保护范围内，新建、扩建必要的基础设施、公共服务设施以及人居环境改善项目的，县自然资源主管部门核发建设工程规划许可证、乡村建设规划许可证前，", .condition, "应当征求县住房和城乡建设行政主管部门和县文物主管部门的意见"⟩
theorem rule_eba5f5834ae0_13 (e : Evidence) :
    review check_eba5f5834ae0_13 e = .supports ↔ e.scope check_eba5f5834ae0_13.lead = .yes ∧
      e.subject check_eba5f5834ae0_13.lead = .yes ∧ frameMatches check_eba5f5834ae0_13 e = .yes ∧ e.excepted = .no ∧
      found check_eba5f5834ae0_13 e true = true ∧ found check_eba5f5834ae0_13 e false = false :=
  support_iff check_eba5f5834ae0_13 e
example : tests check_eba5f5834ae0_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十六条（节选）　市、县（区）市场监管、文化、工信、林业、农业农村、商务等主管部门应当以支持藤编产业高质量发展为目标，打造汉中藤编区域公用品牌，引导企业增强品牌意识，加强品牌监管，规范品牌评估、评定、评价、发布等工作。
主语或事项与履行记录
-/
def check_b990a0f55b61_26 : Rule :=
  ⟨"市、县（区）市场监管、文化、工信、林业、农业农村、商务等主管部门", .subject, "应当以支持藤编产业高质量发展为目标，打造汉中藤编区域公用品牌，引导企业增强品牌意识，加强品牌监管，规范品牌评估、评定、评价、发布等工作"⟩
theorem rule_b990a0f55b61_26 (e : Evidence) :
    review check_b990a0f55b61_26 e = .supports ↔ e.scope check_b990a0f55b61_26.lead = .yes ∧
      e.subject check_b990a0f55b61_26.lead = .yes ∧ frameMatches check_b990a0f55b61_26 e = .yes ∧ e.excepted = .no ∧
      found check_b990a0f55b61_26 e true = true ∧ found check_b990a0f55b61_26 e false = false :=
  support_iff check_b990a0f55b61_26 e
example : tests check_b990a0f55b61_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
