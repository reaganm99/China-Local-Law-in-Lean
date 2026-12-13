import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十四条（节选）　会展场馆应当符合安全、消防和卫生要求，在显著位置设置安全警示和引导标志，配置应急广播、应急照明、消防等设施。
明确要求的主语或事项与履行记录
-/
def check_4334ea68a10f_24 : Rule :=
  ⟨"会展场馆", .subject, "应当符合安全、消防和卫生要求，在显著位置设置安全警示和引导标志，配置应急广播、应急照明、消防等设施"⟩
theorem rule_4334ea68a10f_24 (e : Evidence) :
    review check_4334ea68a10f_24 e = .supports ↔ e.scope check_4334ea68a10f_24.lead = .yes ∧
      e.subject check_4334ea68a10f_24.lead = .yes ∧ frameMatches check_4334ea68a10f_24 e = .yes ∧ e.excepted = .no ∧
      found check_4334ea68a10f_24 e true = true ∧ found check_4334ea68a10f_24 e false = false :=
  support_iff check_4334ea68a10f_24 e
example : tests check_4334ea68a10f_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第二十七条（节选）　现场技术人员应当在危险作业前就有关安全技术要求向作业人员进行交底，并以双方签字的形式予以确认。
明确要求的主语或事项与履行记录
-/
def check_818fff0eb814_27 : Rule :=
  ⟨"现场技术人员", .subject, "应当在危险作业前就有关安全技术要求向作业人员进行交底，并以双方签字的形式予以确认"⟩
theorem rule_818fff0eb814_27 (e : Evidence) :
    review check_818fff0eb814_27 e = .supports ↔ e.scope check_818fff0eb814_27.lead = .yes ∧
      e.subject check_818fff0eb814_27.lead = .yes ∧ frameMatches check_818fff0eb814_27 e = .yes ∧ e.excepted = .no ∧
      found check_818fff0eb814_27 e true = true ∧ found check_818fff0eb814_27 e false = false :=
  support_iff check_818fff0eb814_27 e
example : tests check_818fff0eb814_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十六条（节选）　国家机关、公共场馆、旅游景点等所属建筑物和构筑物，以及路灯、道路指示牌等公共设施，在符合安全、环保、景观要求且不影响正常使用的情况下，应当开放用于通信管道、通信线路和通信基站等信息基础设施建设。
明确要求的主语或事项与履行记录
-/
def check_f7d7a0ce10e0_16 : Rule :=
  ⟨"国家机关、公共场馆、旅游景点等所属建筑物和构筑物，以及路灯、道路指示牌等公共设施，在符合安全、环保、景观要求且不影响正常使用的情况下，", .subject, "应当开放用于通信管道、通信线路和通信基站等信息基础设施建设"⟩
theorem rule_f7d7a0ce10e0_16 (e : Evidence) :
    review check_f7d7a0ce10e0_16 e = .supports ↔ e.scope check_f7d7a0ce10e0_16.lead = .yes ∧
      e.subject check_f7d7a0ce10e0_16.lead = .yes ∧ frameMatches check_f7d7a0ce10e0_16 e = .yes ∧ e.excepted = .no ∧
      found check_f7d7a0ce10e0_16 e true = true ∧ found check_f7d7a0ce10e0_16 e false = false :=
  support_iff check_f7d7a0ce10e0_16 e
example : tests check_f7d7a0ce10e0_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第二十四条（节选）　司法行政、公安等部门应当对监狱、强制隔离戒毒所、看守所、拘留所等监管场所的人民警察开展心理健康教育和精神卫生知识培训。
明确要求的主语或事项与履行记录
-/
def check_75bf4d77c42c_24 : Rule :=
  ⟨"司法行政、公安等部门", .subject, "应当对监狱、强制隔离戒毒所、看守所、拘留所等监管场所的人民警察开展心理健康教育和精神卫生知识培训"⟩
theorem rule_75bf4d77c42c_24 (e : Evidence) :
    review check_75bf4d77c42c_24 e = .supports ↔ e.scope check_75bf4d77c42c_24.lead = .yes ∧
      e.subject check_75bf4d77c42c_24.lead = .yes ∧ frameMatches check_75bf4d77c42c_24 e = .yes ∧ e.excepted = .no ∧
      found check_75bf4d77c42c_24 e true = true ∧ found check_75bf4d77c42c_24 e false = false :=
  support_iff check_75bf4d77c42c_24 e
example : tests check_75bf4d77c42c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第二十八条（节选）　疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位或者学校、当地公安机关应当立即采取措施予以制止，并将其送往医疗机构进行精神障碍诊断。
明确要求的前件与履行记录
-/
def check_75bf4d77c42c_28 : Rule :=
  ⟨"疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位或者学校、当地公安机关", .condition, "应当立即采取措施予以制止，并将其送往医疗机构进行精神障碍诊断"⟩
theorem rule_75bf4d77c42c_28 (e : Evidence) :
    review check_75bf4d77c42c_28 e = .supports ↔ e.scope check_75bf4d77c42c_28.lead = .yes ∧
      e.subject check_75bf4d77c42c_28.lead = .yes ∧ frameMatches check_75bf4d77c42c_28 e = .yes ∧ e.excepted = .no ∧
      found check_75bf4d77c42c_28 e true = true ∧ found check_75bf4d77c42c_28 e false = false :=
  support_iff check_75bf4d77c42c_28 e
example : tests check_75bf4d77c42c_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第四条（节选）　院前医疗急救应当遵循“统一受理、统一调度、统一指挥”和救急、就近、快速救治的原则。
明确要求的主语或事项与履行记录
-/
def check_599f0ad5879f_4 : Rule :=
  ⟨"院前医疗急救", .subject, "应当遵循“统一受理、统一调度、统一指挥”和救急、就近、快速救治的原则"⟩
theorem rule_599f0ad5879f_4 (e : Evidence) :
    review check_599f0ad5879f_4 e = .supports ↔ e.scope check_599f0ad5879f_4.lead = .yes ∧
      e.subject check_599f0ad5879f_4.lead = .yes ∧ frameMatches check_599f0ad5879f_4 e = .yes ∧ e.excepted = .no ∧
      found check_599f0ad5879f_4 e true = true ∧ found check_599f0ad5879f_4 e false = false :=
  support_iff check_599f0ad5879f_4 e
example : tests check_599f0ad5879f_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第十五条（节选）　急救中心应当根据人口规模，设置相应数量的“120”呼救线路，至少配备两个二十四小时值班调度席位和相应的急救调度人员，及时接听公众的呼救电话。
明确要求的主语或事项与履行记录
-/
def check_599f0ad5879f_15 : Rule :=
  ⟨"急救中心", .subject, "应当根据人口规模，设置相应数量的“120”呼救线路，至少配备两个二十四小时值班调度席位和相应的急救调度人员，及时接听公众的呼救电话"⟩
theorem rule_599f0ad5879f_15 (e : Evidence) :
    review check_599f0ad5879f_15 e = .supports ↔ e.scope check_599f0ad5879f_15.lead = .yes ∧
      e.subject check_599f0ad5879f_15.lead = .yes ∧ frameMatches check_599f0ad5879f_15 e = .yes ∧ e.excepted = .no ∧
      found check_599f0ad5879f_15 e true = true ∧ found check_599f0ad5879f_15 e false = false :=
  support_iff check_599f0ad5879f_15 e
example : tests check_599f0ad5879f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
