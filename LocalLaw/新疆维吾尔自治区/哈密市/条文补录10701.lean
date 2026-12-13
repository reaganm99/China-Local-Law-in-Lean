import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十二条（节选）　市、区（县）文旅行政部门应当依照有关法律、法规对列入非物质文化遗产名录的项目，制定保护措施，明确保护责任主体。
主语或事项与履行记录
-/
def check_982e49a788dd_22 : Rule :=
  ⟨"市、区（县）文旅行政部门", .subject, "应当依照有关法律、法规对列入非物质文化遗产名录的项目，制定保护措施，明确保护责任主体"⟩
theorem rule_982e49a788dd_22 (e : Evidence) :
    review check_982e49a788dd_22 e = .supports ↔ e.scope check_982e49a788dd_22.lead = .yes ∧
      e.subject check_982e49a788dd_22.lead = .yes ∧ frameMatches check_982e49a788dd_22 e = .yes ∧ e.excepted = .no ∧
      found check_982e49a788dd_22 e true = true ∧ found check_982e49a788dd_22 e false = false :=
  support_iff check_982e49a788dd_22 e
example : tests check_982e49a788dd_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十五条（节选）　市、区（县）人民政府，应当对各民族优秀非物质文化遗产项目，给予政策扶持，进行宣传推广，开发传统文化产品，拓展文化旅游功能。
主语或事项与履行记录
-/
def check_982e49a788dd_25 : Rule :=
  ⟨"市、区（县）人民政府，", .subject, "应当对各民族优秀非物质文化遗产项目，给予政策扶持，进行宣传推广，开发传统文化产品，拓展文化旅游功能"⟩
theorem rule_982e49a788dd_25 (e : Evidence) :
    review check_982e49a788dd_25 e = .supports ↔ e.scope check_982e49a788dd_25.lead = .yes ∧
      e.subject check_982e49a788dd_25.lead = .yes ∧ frameMatches check_982e49a788dd_25 e = .yes ∧ e.excepted = .no ∧
      found check_982e49a788dd_25 e true = true ∧ found check_982e49a788dd_25 e false = false :=
  support_iff check_982e49a788dd_25 e
example : tests check_982e49a788dd_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十一条（节选）　供热单位在供热期应当保证居民室内供暖温度不低于20摄氏度。
主语或事项与履行记录
-/
def check_6b3f4aedbbce_21 : Rule :=
  ⟨"供热单位在供热期", .subject, "应当保证居民室内供暖温度不低于20摄氏度"⟩
theorem rule_6b3f4aedbbce_21 (e : Evidence) :
    review check_6b3f4aedbbce_21 e = .supports ↔ e.scope check_6b3f4aedbbce_21.lead = .yes ∧
      e.subject check_6b3f4aedbbce_21.lead = .yes ∧ frameMatches check_6b3f4aedbbce_21 e = .yes ∧ e.excepted = .no ∧
      found check_6b3f4aedbbce_21 e true = true ∧ found check_6b3f4aedbbce_21 e false = false :=
  support_iff check_6b3f4aedbbce_21 e
example : tests check_6b3f4aedbbce_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十九条（节选）　实施既有建筑更新，应当因地制宜选择改造方式，分类施策实施更新改造。
主语或事项与履行记录
-/
def check_cf8fad24ff9a_19 : Rule :=
  ⟨"实施既有建筑更新，", .subject, "应当因地制宜选择改造方式，分类施策实施更新改造"⟩
theorem rule_cf8fad24ff9a_19 (e : Evidence) :
    review check_cf8fad24ff9a_19 e = .supports ↔ e.scope check_cf8fad24ff9a_19.lead = .yes ∧
      e.subject check_cf8fad24ff9a_19.lead = .yes ∧ frameMatches check_cf8fad24ff9a_19 e = .yes ∧ e.excepted = .no ∧
      found check_cf8fad24ff9a_19 e true = true ∧ found check_cf8fad24ff9a_19 e false = false :=
  support_iff check_cf8fad24ff9a_19 e
example : tests check_cf8fad24ff9a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十六条（节选）　市、区（县）两级留成的福利彩票公益金应当按照不低于55％的比例用于支持发展养老服务。
主语或事项与履行记录
-/
def check_794d13e6434f_26 : Rule :=
  ⟨"市、区（县）两级留成的福利彩票公益金", .subject, "应当按照不低于55％的比例用于支持发展养老服务"⟩
theorem rule_794d13e6434f_26 (e : Evidence) :
    review check_794d13e6434f_26 e = .supports ↔ e.scope check_794d13e6434f_26.lead = .yes ∧
      e.subject check_794d13e6434f_26.lead = .yes ∧ frameMatches check_794d13e6434f_26 e = .yes ∧ e.excepted = .no ∧
      found check_794d13e6434f_26 e true = true ∧ found check_794d13e6434f_26 e false = false :=
  support_iff check_794d13e6434f_26 e
example : tests check_794d13e6434f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十条（节选）　市、区（县）人民政府配置水资源应当严格按照水资源综合规划和专业规划，实行用水总量控制，优先保障城乡居民生活用水，满足二轮承包土地农业灌溉用水，合理配置二、三产业发展及生态用水。
主语或事项与履行记录
-/
def check_e74a124d20f1_10 : Rule :=
  ⟨"市、区（县）人民政府配置水资源", .subject, "应当严格按照水资源综合规划和专业规划，实行用水总量控制，优先保障城乡居民生活用水，满足二轮承包土地农业灌溉用水，合理配置二、三产业发展及生态用水"⟩
theorem rule_e74a124d20f1_10 (e : Evidence) :
    review check_e74a124d20f1_10 e = .supports ↔ e.scope check_e74a124d20f1_10.lead = .yes ∧
      e.subject check_e74a124d20f1_10.lead = .yes ∧ frameMatches check_e74a124d20f1_10 e = .yes ∧ e.excepted = .no ∧
      found check_e74a124d20f1_10 e true = true ∧ found check_e74a124d20f1_10 e false = false :=
  support_iff check_e74a124d20f1_10 e
example : tests check_e74a124d20f1_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第六条（节选）　经营主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造更加健康有序的营商环境。
主语或事项与履行记录
-/
def check_b0f68332bc60_6 : Rule :=
  ⟨"经营主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造更加健康有序的营商环境"⟩
theorem rule_b0f68332bc60_6 (e : Evidence) :
    review check_b0f68332bc60_6 e = .supports ↔ e.scope check_b0f68332bc60_6.lead = .yes ∧
      e.subject check_b0f68332bc60_6.lead = .yes ∧ frameMatches check_b0f68332bc60_6 e = .yes ∧ e.excepted = .no ∧
      found check_b0f68332bc60_6 e true = true ∧ found check_b0f68332bc60_6 e false = false :=
  support_iff check_b0f68332bc60_6 e
example : tests check_b0f68332bc60_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第八条（节选）　政务服务部门各类政务服务事项应当进驻政务服务中心统一办理，因安全、场地等特殊原因不进入中心统一办理的由市、区（县）人民政府批准。
主语或事项与履行记录
-/
def check_b0f68332bc60_8 : Rule :=
  ⟨"政务服务部门各类政务服务事项", .subject, "应当进驻政务服务中心统一办理，因安全、场地等特殊原因不进入中心统一办理的由市、区（县）人民政府批准"⟩
theorem rule_b0f68332bc60_8 (e : Evidence) :
    review check_b0f68332bc60_8 e = .supports ↔ e.scope check_b0f68332bc60_8.lead = .yes ∧
      e.subject check_b0f68332bc60_8.lead = .yes ∧ frameMatches check_b0f68332bc60_8 e = .yes ∧ e.excepted = .no ∧
      found check_b0f68332bc60_8 e true = true ∧ found check_b0f68332bc60_8 e false = false :=
  support_iff check_b0f68332bc60_8 e
example : tests check_b0f68332bc60_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
