import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十六条（节选）　商品经营者和服务提供者应当诚信经营、公平竞争、文明服务，履行法定和约定义务，保障消费者合法权益。
主语或事项与履行记录
-/
def check_1ad5a704dfeb_16 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当诚信经营、公平竞争、文明服务，履行法定和约定义务，保障消费者合法权益"⟩
theorem rule_1ad5a704dfeb_16 (e : Evidence) :
    review check_1ad5a704dfeb_16 e = .supports ↔ e.scope check_1ad5a704dfeb_16.lead = .yes ∧
      e.subject check_1ad5a704dfeb_16.lead = .yes ∧ frameMatches check_1ad5a704dfeb_16 e = .yes ∧ e.excepted = .no ∧
      found check_1ad5a704dfeb_16 e true = true ∧ found check_1ad5a704dfeb_16 e false = false :=
  support_iff check_1ad5a704dfeb_16 e
example : tests check_1ad5a704dfeb_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十一条（节选）　新建、改建、扩建项目的附属园林绿化工程，应当与主体工程同时规划、同时设计、同时投资、同时验收。
主语或事项与履行记录
-/
def check_44748d93c05a_11 : Rule :=
  ⟨"新建、改建、扩建项目的附属园林绿化工程，", .subject, "应当与主体工程同时规划、同时设计、同时投资、同时验收"⟩
theorem rule_44748d93c05a_11 (e : Evidence) :
    review check_44748d93c05a_11 e = .supports ↔ e.scope check_44748d93c05a_11.lead = .yes ∧
      e.subject check_44748d93c05a_11.lead = .yes ∧ frameMatches check_44748d93c05a_11 e = .yes ∧ e.excepted = .no ∧
      found check_44748d93c05a_11 e true = true ∧ found check_44748d93c05a_11 e false = false :=
  support_iff check_44748d93c05a_11 e
example : tests check_44748d93c05a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十六条（节选）　城市园林绿化应当结合本地地理气候特征，注重市树市花、县树县花以及乡土植物种植，并合理配置与绿化环境相协调、具有本地地域文化特色的园林绿化设施。
主语或事项与履行记录
-/
def check_44748d93c05a_16 : Rule :=
  ⟨"城市园林绿化", .subject, "应当结合本地地理气候特征，注重市树市花、县树县花以及乡土植物种植，并合理配置与绿化环境相协调、具有本地地域文化特色的园林绿化设施"⟩
theorem rule_44748d93c05a_16 (e : Evidence) :
    review check_44748d93c05a_16 e = .supports ↔ e.scope check_44748d93c05a_16.lead = .yes ∧
      e.subject check_44748d93c05a_16.lead = .yes ∧ frameMatches check_44748d93c05a_16 e = .yes ∧ e.excepted = .no ∧
      found check_44748d93c05a_16 e true = true ∧ found check_44748d93c05a_16 e false = false :=
  support_iff check_44748d93c05a_16 e
example : tests check_44748d93c05a_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第二十七条（节选）　县（市、区）市容和环境卫生行政主管部门应当按照便民原则，会同街道办事处、镇人民政府选择适当地点设置公共信息栏，满足公众信息发布需要，并负责日常管理和保洁。
主语或事项与履行记录
-/
def check_54cd20e80166_27 : Rule :=
  ⟨"县（市、区）市容和环境卫生行政主管部门", .subject, "应当按照便民原则，会同街道办事处、镇人民政府选择适当地点设置公共信息栏，满足公众信息发布需要，并负责日常管理和保洁"⟩
theorem rule_54cd20e80166_27 (e : Evidence) :
    review check_54cd20e80166_27 e = .supports ↔ e.scope check_54cd20e80166_27.lead = .yes ∧
      e.subject check_54cd20e80166_27.lead = .yes ∧ frameMatches check_54cd20e80166_27 e = .yes ∧ e.excepted = .no ∧
      found check_54cd20e80166_27 e true = true ∧ found check_54cd20e80166_27 e false = false :=
  support_iff check_54cd20e80166_27 e
example : tests check_54cd20e80166_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第七条（节选）　市、县（市、区）人民政府和相关部门、新闻媒体应当广泛传播中华治水智慧和新时代治水文化，开展海绵城市建设宣传，普及海绵城市建设的相关知识，引导全社会参与海绵城市建设。
主语或事项与履行记录
-/
def check_53a1c2d03c6e_7 : Rule :=
  ⟨"市、县（市、区）人民政府和相关部门、新闻媒体", .subject, "应当广泛传播中华治水智慧和新时代治水文化，开展海绵城市建设宣传，普及海绵城市建设的相关知识，引导全社会参与海绵城市建设"⟩
theorem rule_53a1c2d03c6e_7 (e : Evidence) :
    review check_53a1c2d03c6e_7 e = .supports ↔ e.scope check_53a1c2d03c6e_7.lead = .yes ∧
      e.subject check_53a1c2d03c6e_7.lead = .yes ∧ frameMatches check_53a1c2d03c6e_7 e = .yes ∧ e.excepted = .no ∧
      found check_53a1c2d03c6e_7 e true = true ∧ found check_53a1c2d03c6e_7 e false = false :=
  support_iff check_53a1c2d03c6e_7 e
example : tests check_53a1c2d03c6e_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
