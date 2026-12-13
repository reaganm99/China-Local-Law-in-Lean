import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二条（节选）　市人民代表大会审议、决定问题，应当严格依法办事，坚持实事求是，充分发扬民主，实行民主集中制的原则。
主语或事项与履行记录
-/
def check_04048ecbfdd0_2 : Rule :=
  ⟨"市人民代表大会审议、决定问题，", .subject, "应当严格依法办事，坚持实事求是，充分发扬民主，实行民主集中制的原则"⟩
theorem rule_04048ecbfdd0_2 (e : Evidence) :
    review check_04048ecbfdd0_2 e = .supports ↔ e.scope check_04048ecbfdd0_2.lead = .yes ∧
      e.subject check_04048ecbfdd0_2.lead = .yes ∧ frameMatches check_04048ecbfdd0_2 e = .yes ∧ e.excepted = .no ∧
      found check_04048ecbfdd0_2 e true = true ∧ found check_04048ecbfdd0_2 e false = false :=
  support_iff check_04048ecbfdd0_2 e
example : tests check_04048ecbfdd0_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十六条（节选）　候选人的提名人或者推荐人，应当向会议介绍候选人的基本情况，并且对代表提出的问题作必要说明。
主语或事项与履行记录
-/
def check_04048ecbfdd0_46 : Rule :=
  ⟨"候选人的提名人或者推荐人，", .subject, "应当向会议介绍候选人的基本情况，并且对代表提出的问题作必要说明"⟩
theorem rule_04048ecbfdd0_46 (e : Evidence) :
    review check_04048ecbfdd0_46 e = .supports ↔ e.scope check_04048ecbfdd0_46.lead = .yes ∧
      e.subject check_04048ecbfdd0_46.lead = .yes ∧ frameMatches check_04048ecbfdd0_46 e = .yes ∧ e.excepted = .no ∧
      found check_04048ecbfdd0_46 e true = true ∧ found check_04048ecbfdd0_46 e false = false :=
  support_iff check_04048ecbfdd0_46 e
example : tests check_04048ecbfdd0_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三条（节选）　本市行政机关、司法机关及其工作人员，应当遵守本条例。
主语或事项与履行记录
-/
def check_f9422a839238_3 : Rule :=
  ⟨"本市行政机关、司法机关及其工作人员，", .subject, "应当遵守本条例"⟩
theorem rule_f9422a839238_3 (e : Evidence) :
    review check_f9422a839238_3 e = .supports ↔ e.scope check_f9422a839238_3.lead = .yes ∧
      e.subject check_f9422a839238_3.lead = .yes ∧ frameMatches check_f9422a839238_3 e = .yes ∧ e.excepted = .no ∧
      found check_f9422a839238_3 e true = true ∧ found check_f9422a839238_3 e false = false :=
  support_iff check_f9422a839238_3 e
example : tests check_f9422a839238_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四条（节选）　法律、省人民代表大会及其常务委员会制定的地方性法规规定由市人民代表大会制定地方性法规的事项、涉及本行政区域特别重大事项和市人民代表大会职权行使及其工作规则的事项，需要制定地方性法规，应当由市人民代表大会制定。
主语或事项与履行记录
-/
def check_3147a4f1ca12_4 : Rule :=
  ⟨"法律、省人民代表大会及其常务委员会制定的地方性法规规定由市人民代表大会制定地方性法规的事项、涉及本行政区域特别重大事项和市人民代表大会职权行使及其工作规则的事项，需要制定地方性法规，", .subject, "应当由市人民代表大会制定"⟩
theorem rule_3147a4f1ca12_4 (e : Evidence) :
    review check_3147a4f1ca12_4 e = .supports ↔ e.scope check_3147a4f1ca12_4.lead = .yes ∧
      e.subject check_3147a4f1ca12_4.lead = .yes ∧ frameMatches check_3147a4f1ca12_4 e = .yes ∧ e.excepted = .no ∧
      found check_3147a4f1ca12_4 e true = true ∧ found check_3147a4f1ca12_4 e false = false :=
  support_iff check_3147a4f1ca12_4 e
example : tests check_3147a4f1ca12_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十五条（节选）　法规草案起草工作，应当由起草单位或者组织起草的单位的主要负责人负责。
主语或事项与履行记录
-/
def check_3147a4f1ca12_15 : Rule :=
  ⟨"法规草案起草工作，", .subject, "应当由起草单位或者组织起草的单位的主要负责人负责"⟩
theorem rule_3147a4f1ca12_15 (e : Evidence) :
    review check_3147a4f1ca12_15 e = .supports ↔ e.scope check_3147a4f1ca12_15.lead = .yes ∧
      e.subject check_3147a4f1ca12_15.lead = .yes ∧ frameMatches check_3147a4f1ca12_15 e = .yes ∧ e.excepted = .no ∧
      found check_3147a4f1ca12_15 e true = true ∧ found check_3147a4f1ca12_15 e false = false :=
  support_iff check_3147a4f1ca12_15 e
example : tests check_3147a4f1ca12_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十一条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的15日前将法规草案及其说明印发给代表。
主语或事项与履行记录
-/
def check_3147a4f1ca12_21 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", .subject, "应当在会议举行的15日前将法规草案及其说明印发给代表"⟩
theorem rule_3147a4f1ca12_21 (e : Evidence) :
    review check_3147a4f1ca12_21 e = .supports ↔ e.scope check_3147a4f1ca12_21.lead = .yes ∧
      e.subject check_3147a4f1ca12_21.lead = .yes ∧ frameMatches check_3147a4f1ca12_21 e = .yes ∧ e.excepted = .no ∧
      found check_3147a4f1ca12_21 e true = true ∧ found check_3147a4f1ca12_21 e false = false :=
  support_iff check_3147a4f1ca12_21 e
example : tests check_3147a4f1ca12_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十一条（节选）　公共汽车电车客运服务设施建设工程项目的设计和施工，应当严格执行国家有关规定及技术标准。
主语或事项与履行记录
-/
def check_abe2e8cb0423_11 : Rule :=
  ⟨"公共汽车电车客运服务设施建设工程项目的设计和施工，", .subject, "应当严格执行国家有关规定及技术标准"⟩
theorem rule_abe2e8cb0423_11 (e : Evidence) :
    review check_abe2e8cb0423_11 e = .supports ↔ e.scope check_abe2e8cb0423_11.lead = .yes ∧
      e.subject check_abe2e8cb0423_11.lead = .yes ∧ frameMatches check_abe2e8cb0423_11 e = .yes ∧ e.excepted = .no ∧
      found check_abe2e8cb0423_11 e true = true ∧ found check_abe2e8cb0423_11 e false = false :=
  support_iff check_abe2e8cb0423_11 e
example : tests check_abe2e8cb0423_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十二条（节选）　公共汽车电车客运线路和站点的设置和调整，应当符合公共汽车电车客运线网规划的要求，方便乘客乘车和转乘。
主语或事项与履行记录
-/
def check_abe2e8cb0423_12 : Rule :=
  ⟨"公共汽车电车客运线路和站点的设置和调整，", .subject, "应当符合公共汽车电车客运线网规划的要求，方便乘客乘车和转乘"⟩
theorem rule_abe2e8cb0423_12 (e : Evidence) :
    review check_abe2e8cb0423_12 e = .supports ↔ e.scope check_abe2e8cb0423_12.lead = .yes ∧
      e.subject check_abe2e8cb0423_12.lead = .yes ∧ frameMatches check_abe2e8cb0423_12 e = .yes ∧ e.excepted = .no ∧
      found check_abe2e8cb0423_12 e true = true ∧ found check_abe2e8cb0423_12 e false = false :=
  support_iff check_abe2e8cb0423_12 e
example : tests check_abe2e8cb0423_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十八条（节选）　承租人承租车辆，应当出具身份证、驾驶证等有关证件。
主语或事项与履行记录
-/
def check_0f9b0e745a36_28 : Rule :=
  ⟨"承租人承租车辆，", .subject, "应当出具身份证、驾驶证等有关证件"⟩
theorem rule_0f9b0e745a36_28 (e : Evidence) :
    review check_0f9b0e745a36_28 e = .supports ↔ e.scope check_0f9b0e745a36_28.lead = .yes ∧
      e.subject check_0f9b0e745a36_28.lead = .yes ∧ frameMatches check_0f9b0e745a36_28 e = .yes ∧ e.excepted = .no ∧
      found check_0f9b0e745a36_28 e true = true ∧ found check_0f9b0e745a36_28 e false = false :=
  support_iff check_0f9b0e745a36_28 e
example : tests check_0f9b0e745a36_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二条（节选）　本市城市规划区内的城市绿化规划、建设、管理和保护，必须遵守本规定。
主语或事项与履行记录
-/
def check_a6ecceefda9d_2 : Rule :=
  ⟨"本市城市规划区内的城市绿化规划、建设、管理和保护，", .subject, "必须遵守本规定"⟩
theorem rule_a6ecceefda9d_2 (e : Evidence) :
    review check_a6ecceefda9d_2 e = .supports ↔ e.scope check_a6ecceefda9d_2.lead = .yes ∧
      e.subject check_a6ecceefda9d_2.lead = .yes ∧ frameMatches check_a6ecceefda9d_2 e = .yes ∧ e.excepted = .no ∧
      found check_a6ecceefda9d_2 e true = true ∧ found check_a6ecceefda9d_2 e false = false :=
  support_iff check_a6ecceefda9d_2 e
example : tests check_a6ecceefda9d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第二条（节选）　本市市城市防洪规划范围内的单位和个人，应当遵守本条例。
主语或事项与履行记录
-/
def check_0baf3510cd0c_2 : Rule :=
  ⟨"本市市城市防洪规划范围内的单位和个人，", .subject, "应当遵守本条例"⟩
theorem rule_0baf3510cd0c_2 (e : Evidence) :
    review check_0baf3510cd0c_2 e = .supports ↔ e.scope check_0baf3510cd0c_2.lead = .yes ∧
      e.subject check_0baf3510cd0c_2.lead = .yes ∧ frameMatches check_0baf3510cd0c_2 e = .yes ∧ e.excepted = .no ∧
      found check_0baf3510cd0c_2 e true = true ∧ found check_0baf3510cd0c_2 e false = false :=
  support_iff check_0baf3510cd0c_2 e
example : tests check_0baf3510cd0c_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第五条（节选）　城市防洪工程设施建设，应当纳入本市国民经济和社会发展计划。
主语或事项与履行记录
-/
def check_0baf3510cd0c_5 : Rule :=
  ⟨"城市防洪工程设施建设，", .subject, "应当纳入本市国民经济和社会发展计划"⟩
theorem rule_0baf3510cd0c_5 (e : Evidence) :
    review check_0baf3510cd0c_5 e = .supports ↔ e.scope check_0baf3510cd0c_5.lead = .yes ∧
      e.subject check_0baf3510cd0c_5.lead = .yes ∧ frameMatches check_0baf3510cd0c_5 e = .yes ∧ e.excepted = .no ∧
      found check_0baf3510cd0c_5 e true = true ∧ found check_0baf3510cd0c_5 e false = false :=
  support_iff check_0baf3510cd0c_5 e
example : tests check_0baf3510cd0c_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第三十五条（节选）　城市防洪工程设施在汛期的运用，应当服从城市防汛指挥机构的调度、指挥和监督。
主语或事项与履行记录
-/
def check_0baf3510cd0c_35 : Rule :=
  ⟨"城市防洪工程设施在汛期的运用，", .subject, "应当服从城市防汛指挥机构的调度、指挥和监督"⟩
theorem rule_0baf3510cd0c_35 (e : Evidence) :
    review check_0baf3510cd0c_35 e = .supports ↔ e.scope check_0baf3510cd0c_35.lead = .yes ∧
      e.subject check_0baf3510cd0c_35.lead = .yes ∧ frameMatches check_0baf3510cd0c_35 e = .yes ∧ e.excepted = .no ∧
      found check_0baf3510cd0c_35 e true = true ∧ found check_0baf3510cd0c_35 e false = false :=
  support_iff check_0baf3510cd0c_35 e
example : tests check_0baf3510cd0c_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四十三条（节选）　市人民政府按照国家和省人民政府规定收取的水利建设基金和河道工程修建维护管理费，应当用于城市防洪、城市防洪工程设施以及河流、湖泊的治理、维护和建设。
主语或事项与履行记录
-/
def check_0baf3510cd0c_43 : Rule :=
  ⟨"市人民政府按照国家和省人民政府规定收取的水利建设基金和河道工程修建维护管理费，", .subject, "应当用于城市防洪、城市防洪工程设施以及河流、湖泊的治理、维护和建设"⟩
theorem rule_0baf3510cd0c_43 (e : Evidence) :
    review check_0baf3510cd0c_43 e = .supports ↔ e.scope check_0baf3510cd0c_43.lead = .yes ∧
      e.subject check_0baf3510cd0c_43.lead = .yes ∧ frameMatches check_0baf3510cd0c_43 e = .yes ∧ e.excepted = .no ∧
      found check_0baf3510cd0c_43 e true = true ∧ found check_0baf3510cd0c_43 e false = false :=
  support_iff check_0baf3510cd0c_43 e
example : tests check_0baf3510cd0c_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第十六条（节选）　占用、征用或者转让森林公园范围内的林地，应当征得林业行政主管部门同意，并依法办理有关手续，交纳有关费用。
主语或事项与履行记录
-/
def check_edc15a268f3c_16 : Rule :=
  ⟨"占用、征用或者转让森林公园范围内的林地，", .subject, "应当征得林业行政主管部门同意，并依法办理有关手续，交纳有关费用"⟩
theorem rule_edc15a268f3c_16 (e : Evidence) :
    review check_edc15a268f3c_16 e = .supports ↔ e.scope check_edc15a268f3c_16.lead = .yes ∧
      e.subject check_edc15a268f3c_16.lead = .yes ∧ frameMatches check_edc15a268f3c_16 e = .yes ∧ e.excepted = .no ∧
      found check_edc15a268f3c_16 e true = true ∧ found check_edc15a268f3c_16 e false = false :=
  support_iff check_edc15a268f3c_16 e
example : tests check_edc15a268f3c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第十九条（节选）　游客和驻森林公园内的单位、居民，应当爱护森林公园内的森林资源、设施和环境，遵守森林公园环境卫生、公共秩序等管理制度。
主语或事项与履行记录
-/
def check_edc15a268f3c_19 : Rule :=
  ⟨"游客和驻森林公园内的单位、居民，", .subject, "应当爱护森林公园内的森林资源、设施和环境，遵守森林公园环境卫生、公共秩序等管理制度"⟩
theorem rule_edc15a268f3c_19 (e : Evidence) :
    review check_edc15a268f3c_19 e = .supports ↔ e.scope check_edc15a268f3c_19.lead = .yes ∧
      e.subject check_edc15a268f3c_19.lead = .yes ∧ frameMatches check_edc15a268f3c_19 e = .yes ∧ e.excepted = .no ∧
      found check_edc15a268f3c_19 e true = true ∧ found check_edc15a268f3c_19 e false = false :=
  support_iff check_edc15a268f3c_19 e
example : tests check_edc15a268f3c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十二条（节选）　开发区管委会对涉及开发区长远发展或者公共利益的重大决策事项，应当实行听证制度。
主语或事项与履行记录
-/
def check_7a9ee90f8115_12 : Rule :=
  ⟨"开发区管委会对涉及开发区长远发展或者公共利益的重大决策事项，", .subject, "应当实行听证制度"⟩
theorem rule_7a9ee90f8115_12 (e : Evidence) :
    review check_7a9ee90f8115_12 e = .supports ↔ e.scope check_7a9ee90f8115_12.lead = .yes ∧
      e.subject check_7a9ee90f8115_12.lead = .yes ∧ frameMatches check_7a9ee90f8115_12 e = .yes ∧ e.excepted = .no ∧
      found check_7a9ee90f8115_12 e true = true ∧ found check_7a9ee90f8115_12 e false = false :=
  support_iff check_7a9ee90f8115_12 e
example : tests check_7a9ee90f8115_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十条（节选）　开发区内的企业终止，应当依法进行清算，并办理有关注销登记手续。
主语或事项与履行记录
-/
def check_7a9ee90f8115_20 : Rule :=
  ⟨"开发区内的企业终止，", .subject, "应当依法进行清算，并办理有关注销登记手续"⟩
theorem rule_7a9ee90f8115_20 (e : Evidence) :
    review check_7a9ee90f8115_20 e = .supports ↔ e.scope check_7a9ee90f8115_20.lead = .yes ∧
      e.subject check_7a9ee90f8115_20.lead = .yes ∧ frameMatches check_7a9ee90f8115_20 e = .yes ∧ e.excepted = .no ∧
      found check_7a9ee90f8115_20 e true = true ∧ found check_7a9ee90f8115_20 e false = false :=
  support_iff check_7a9ee90f8115_20 e
example : tests check_7a9ee90f8115_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
