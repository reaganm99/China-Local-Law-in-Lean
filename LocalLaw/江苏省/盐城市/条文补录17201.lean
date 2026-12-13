import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三条（节选）　制定、修改和实施城乡规划，应当坚持以人为本、尊重自然、传承历史、绿色宜居和先规划后建设的原则，合理确定城乡建设规模和时序，注重保护耕地、湿地，优先发展城乡基础设施和公共服务设施，适应产业发展要求，符合国防建设、防灾减灾和公共卫生、公共安全的需要。
明确要求的主语或事项与履行记录
-/
def check_28c886dec12c_3 : Rule :=
  ⟨"制定、修改和实施城乡规划，", .subject, "应当坚持以人为本、尊重自然、传承历史、绿色宜居和先规划后建设的原则，合理确定城乡建设规模和时序，注重保护耕地、湿地，优先发展城乡基础设施和公共服务设施，适应产业发展要求，符合国防建设、防灾减灾和公共卫生、公共安全的需要"⟩
theorem rule_28c886dec12c_3 (e : Evidence) :
    review check_28c886dec12c_3 e = .supports ↔ e.scope check_28c886dec12c_3.lead = .yes ∧
      e.subject check_28c886dec12c_3.lead = .yes ∧ frameMatches check_28c886dec12c_3 e = .yes ∧ e.excepted = .no ∧
      found check_28c886dec12c_3 e true = true ∧ found check_28c886dec12c_3 e false = false :=
  support_iff check_28c886dec12c_3 e
set_option maxRecDepth 4096 in
example : tests check_28c886dec12c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十八条（节选）　机场、火车站、汽车客运站、码头、医院、商场、宾馆、饭店、旅游景区、体育场馆等人员密集场所，应当根据国家、省有关规定和标准建设母婴室、第三卫生间，配备必要的急救器械、设备和药品。
明确要求的主语或事项与履行记录
-/
def check_cee220edd7db_28 : Rule :=
  ⟨"机场、火车站、汽车客运站、码头、医院、商场、宾馆、饭店、旅游景区、体育场馆等人员密集场所，", .subject, "应当根据国家、省有关规定和标准建设母婴室、第三卫生间，配备必要的急救器械、设备和药品"⟩
theorem rule_cee220edd7db_28 (e : Evidence) :
    review check_cee220edd7db_28 e = .supports ↔ e.scope check_cee220edd7db_28.lead = .yes ∧
      e.subject check_cee220edd7db_28.lead = .yes ∧ frameMatches check_cee220edd7db_28 e = .yes ∧ e.excepted = .no ∧
      found check_cee220edd7db_28 e true = true ∧ found check_cee220edd7db_28 e false = false :=
  support_iff check_cee220edd7db_28 e
example : tests check_cee220edd7db_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十五条（节选）　机场、火车站、汽车客运站、码头、宾馆酒店、旅游景区等应当根据国家、省有关规定和标准建设母婴室、第三卫生间和无障碍设施，配备必要的急救器械、设备和药品。
明确要求的主语或事项与履行记录
-/
def check_823df23ae0bf_35 : Rule :=
  ⟨"机场、火车站、汽车客运站、码头、宾馆酒店、旅游景区等", .subject, "应当根据国家、省有关规定和标准建设母婴室、第三卫生间和无障碍设施，配备必要的急救器械、设备和药品"⟩
theorem rule_823df23ae0bf_35 (e : Evidence) :
    review check_823df23ae0bf_35 e = .supports ↔ e.scope check_823df23ae0bf_35.lead = .yes ∧
      e.subject check_823df23ae0bf_35.lead = .yes ∧ frameMatches check_823df23ae0bf_35 e = .yes ∧ e.excepted = .no ∧
      found check_823df23ae0bf_35 e true = true ∧ found check_823df23ae0bf_35 e false = false :=
  support_iff check_823df23ae0bf_35 e
example : tests check_823df23ae0bf_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二十四条（节选）　建设单位、施工单位应当建立健全施工现场消防安全管理制度，明确并履行消防安全职责，严格火源、电源以及易燃易爆危险品和可燃物的管理。
明确要求的主语或事项与履行记录
-/
def check_95551916b0be_24 : Rule :=
  ⟨"建设单位、施工单位", .subject, "应当建立健全施工现场消防安全管理制度，明确并履行消防安全职责，严格火源、电源以及易燃易爆危险品和可燃物的管理"⟩
theorem rule_95551916b0be_24 (e : Evidence) :
    review check_95551916b0be_24 e = .supports ↔ e.scope check_95551916b0be_24.lead = .yes ∧
      e.subject check_95551916b0be_24.lead = .yes ∧ frameMatches check_95551916b0be_24 e = .yes ∧ e.excepted = .no ∧
      found check_95551916b0be_24 e true = true ∧ found check_95551916b0be_24 e false = false :=
  support_iff check_95551916b0be_24 e
example : tests check_95551916b0be_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
