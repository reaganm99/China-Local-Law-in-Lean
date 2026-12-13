import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第五条（节选）　广播、电视、报刊、互联网等大众传播媒介应当经常性开展体育文化宣传，普及科学健身知识，发布体育活动信息，推广具有本地特色的健身项目，增强公民健身意识。
主语或事项与履行记录
-/
def check_b5d95046d618_5 : Rule :=
  ⟨"广播、电视、报刊、互联网等大众传播媒介", .subject, "应当经常性开展体育文化宣传，普及科学健身知识，发布体育活动信息，推广具有本地特色的健身项目，增强公民健身意识"⟩
theorem rule_b5d95046d618_5 (e : Evidence) :
    review check_b5d95046d618_5 e = .supports ↔ e.scope check_b5d95046d618_5.lead = .yes ∧
      e.subject check_b5d95046d618_5.lead = .yes ∧ frameMatches check_b5d95046d618_5 e = .yes ∧ e.excepted = .no ∧
      found check_b5d95046d618_5 e true = true ∧ found check_b5d95046d618_5 e false = false :=
  support_iff check_b5d95046d618_5 e
example : tests check_b5d95046d618_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当打造或者引进国际、国内、区域性知名品牌赛事。
主语或事项与履行记录
-/
def check_b5d95046d618_28 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当打造或者引进国际、国内、区域性知名品牌赛事"⟩
theorem rule_b5d95046d618_28 (e : Evidence) :
    review check_b5d95046d618_28 e = .supports ↔ e.scope check_b5d95046d618_28.lead = .yes ∧
      e.subject check_b5d95046d618_28.lead = .yes ∧ frameMatches check_b5d95046d618_28 e = .yes ∧ e.excepted = .no ∧
      found check_b5d95046d618_28 e true = true ∧ found check_b5d95046d618_28 e false = false :=
  support_iff check_b5d95046d618_28 e
example : tests check_b5d95046d618_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四条（节选）　制定地方性法规，应当坚持党的领导，紧紧围绕全市工作大局，把立法工作同改革、发展、稳定的重大决策紧密地结合起来。
主语或事项与履行记录
-/
def check_8cc1596624e5_4 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当坚持党的领导，紧紧围绕全市工作大局，把立法工作同改革、发展、稳定的重大决策紧密地结合起来"⟩
theorem rule_8cc1596624e5_4 (e : Evidence) :
    review check_8cc1596624e5_4 e = .supports ↔ e.scope check_8cc1596624e5_4.lead = .yes ∧
      e.subject check_8cc1596624e5_4.lead = .yes ∧ frameMatches check_8cc1596624e5_4 e = .yes ∧ e.excepted = .no ∧
      found check_8cc1596624e5_4 e true = true ∧ found check_8cc1596624e5_4 e false = false :=
  support_iff check_8cc1596624e5_4 e
example : tests check_8cc1596624e5_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第六条（节选）　制定地方性法规，应当发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与地方立法活动。
主语或事项与履行记录
-/
def check_8cc1596624e5_6 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与地方立法活动"⟩
theorem rule_8cc1596624e5_6 (e : Evidence) :
    review check_8cc1596624e5_6 e = .supports ↔ e.scope check_8cc1596624e5_6.lead = .yes ∧
      e.subject check_8cc1596624e5_6.lead = .yes ∧ frameMatches check_8cc1596624e5_6 e = .yes ∧ e.excepted = .no ∧
      found check_8cc1596624e5_6 e true = true ∧ found check_8cc1596624e5_6 e false = false :=
  support_iff check_8cc1596624e5_6 e
example : tests check_8cc1596624e5_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第七条（节选）　制定地方性法规，应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_8cc1596624e5_7 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_8cc1596624e5_7 (e : Evidence) :
    review check_8cc1596624e5_7 e = .supports ↔ e.scope check_8cc1596624e5_7.lead = .yes ∧
      e.subject check_8cc1596624e5_7.lead = .yes ∧ frameMatches check_8cc1596624e5_7 e = .yes ∧ e.excepted = .no ∧
      found check_8cc1596624e5_7 e true = true ∧ found check_8cc1596624e5_7 e false = false :=
  support_iff check_8cc1596624e5_7 e
example : tests check_8cc1596624e5_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十七条（节选）　申报市（县）传统村落，应当提交符合申报条件和村民会议或者村民代表会议讨论情况的材料。
主语或事项与履行记录
-/
def check_3fcc33cad437_17 : Rule :=
  ⟨"申报市（县）传统村落，", .subject, "应当提交符合申报条件和村民会议或者村民代表会议讨论情况的材料"⟩
theorem rule_3fcc33cad437_17 (e : Evidence) :
    review check_3fcc33cad437_17 e = .supports ↔ e.scope check_3fcc33cad437_17.lead = .yes ∧
      e.subject check_3fcc33cad437_17.lead = .yes ∧ frameMatches check_3fcc33cad437_17 e = .yes ∧ e.excepted = .no ∧
      found check_3fcc33cad437_17 e true = true ∧ found check_3fcc33cad437_17 e false = false :=
  support_iff check_3fcc33cad437_17 e
example : tests check_3fcc33cad437_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十九条（节选）　保护规划确定的核心保护范围和建设控制地带，应当边界清楚、四至范围明确，便于保护和管理。
主语或事项与履行记录
-/
def check_3fcc33cad437_29 : Rule :=
  ⟨"保护规划确定的核心保护范围和建设控制地带，", .subject, "应当边界清楚、四至范围明确，便于保护和管理"⟩
theorem rule_3fcc33cad437_29 (e : Evidence) :
    review check_3fcc33cad437_29 e = .supports ↔ e.scope check_3fcc33cad437_29.lead = .yes ∧
      e.subject check_3fcc33cad437_29.lead = .yes ∧ frameMatches check_3fcc33cad437_29 e = .yes ∧ e.excepted = .no ∧
      found check_3fcc33cad437_29 e true = true ∧ found check_3fcc33cad437_29 e false = false :=
  support_iff check_3fcc33cad437_29 e
example : tests check_3fcc33cad437_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十五条（节选）　历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落所在地县（市、区）人民政府，应当按照本条例以及保护规划的要求，结合实际制定保护方案，在保护范围内控制人口密度、开发总量和建筑体量，改善基础设施、公共服务设施和居住环境。
主语或事项与履行记录
-/
def check_3fcc33cad437_35 : Rule :=
  ⟨"历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落所在地县（市、区）人民政府，", .subject, "应当按照本条例以及保护规划的要求，结合实际制定保护方案，在保护范围内控制人口密度、开发总量和建筑体量，改善基础设施、公共服务设施和居住环境"⟩
theorem rule_3fcc33cad437_35 (e : Evidence) :
    review check_3fcc33cad437_35 e = .supports ↔ e.scope check_3fcc33cad437_35.lead = .yes ∧
      e.subject check_3fcc33cad437_35.lead = .yes ∧ frameMatches check_3fcc33cad437_35 e = .yes ∧ e.excepted = .no ∧
      found check_3fcc33cad437_35 e true = true ∧ found check_3fcc33cad437_35 e false = false :=
  support_iff check_3fcc33cad437_35 e
example : tests check_3fcc33cad437_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十七条（节选）　国省干道、县乡公路等的保洁应当做到责任落实、队伍落实、措施落实、经费落实、督导落实，完善作业方式，增加作业频次，达到质量规范要求，形成长效机制。
主语或事项与履行记录
-/
def check_f51297b3b9c9_47 : Rule :=
  ⟨"国省干道、县乡公路等的保洁", .subject, "应当做到责任落实、队伍落实、措施落实、经费落实、督导落实，完善作业方式，增加作业频次，达到质量规范要求，形成长效机制"⟩
theorem rule_f51297b3b9c9_47 (e : Evidence) :
    review check_f51297b3b9c9_47 e = .supports ↔ e.scope check_f51297b3b9c9_47.lead = .yes ∧
      e.subject check_f51297b3b9c9_47.lead = .yes ∧ frameMatches check_f51297b3b9c9_47 e = .yes ∧ e.excepted = .no ∧
      found check_f51297b3b9c9_47 e true = true ∧ found check_f51297b3b9c9_47 e false = false :=
  support_iff check_f51297b3b9c9_47 e
example : tests check_f51297b3b9c9_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第十五条（节选）　提供商品或者服务，应当合法诚信经营，明码标价，不采取虚假或者其他不正当手段欺骗、误导消费者，不做虚假广告，不以次充好，不出售不合格商品。
主语或事项与履行记录
-/
def check_fe26c23acc48_15 : Rule :=
  ⟨"提供商品或者服务，", .subject, "应当合法诚信经营，明码标价，不采取虚假或者其他不正当手段欺骗、误导消费者，不做虚假广告，不以次充好，不出售不合格商品"⟩
theorem rule_fe26c23acc48_15 (e : Evidence) :
    review check_fe26c23acc48_15 e = .supports ↔ e.scope check_fe26c23acc48_15.lead = .yes ∧
      e.subject check_fe26c23acc48_15.lead = .yes ∧ frameMatches check_fe26c23acc48_15 e = .yes ∧ e.excepted = .no ∧
      found check_fe26c23acc48_15 e true = true ∧ found check_fe26c23acc48_15 e false = false :=
  support_iff check_fe26c23acc48_15 e
example : tests check_fe26c23acc48_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十七条（节选）　向特殊水体直接排放污水的区域，应当实施旧城区改造或者截污纳管等工程，彻底消除污水直排。
主语或事项与履行记录
-/
def check_c05b328b2e02_47 : Rule :=
  ⟨"向特殊水体直接排放污水的区域，", .subject, "应当实施旧城区改造或者截污纳管等工程，彻底消除污水直排"⟩
theorem rule_c05b328b2e02_47 (e : Evidence) :
    review check_c05b328b2e02_47 e = .supports ↔ e.scope check_c05b328b2e02_47.lead = .yes ∧
      e.subject check_c05b328b2e02_47.lead = .yes ∧ frameMatches check_c05b328b2e02_47 e = .yes ∧ e.excepted = .no ∧
      found check_c05b328b2e02_47 e true = true ∧ found check_c05b328b2e02_47 e false = false :=
  support_iff check_c05b328b2e02_47 e
example : tests check_c05b328b2e02_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第十四条（节选）　物业服务区域内业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行应当由业主大会履行的职责。
前件与履行记录
-/
def check_1d5ed61d42c6_14 : Rule :=
  ⟨"物业服务区域内业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行", .condition, "应当由业主大会履行的职责"⟩
theorem rule_1d5ed61d42c6_14 (e : Evidence) :
    review check_1d5ed61d42c6_14 e = .supports ↔ e.scope check_1d5ed61d42c6_14.lead = .yes ∧
      e.subject check_1d5ed61d42c6_14.lead = .yes ∧ frameMatches check_1d5ed61d42c6_14 e = .yes ∧ e.excepted = .no ∧
      found check_1d5ed61d42c6_14 e true = true ∧ found check_1d5ed61d42c6_14 e false = false :=
  support_iff check_1d5ed61d42c6_14 e
example : tests check_1d5ed61d42c6_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
