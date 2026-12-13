import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第七条（节选）　市、县（区）人民政府及其文化和旅游主管部门应当引入和推行国际旅游发展理念和服务标准，加强旅游交流合作，发挥旅游企业主体作用，拓展国际旅游市场。
主语或事项与履行记录
-/
def check_6d8022041311_7 : Rule :=
  ⟨"市、县（区）人民政府及其文化和旅游主管部门", .subject, "应当引入和推行国际旅游发展理念和服务标准，加强旅游交流合作，发挥旅游企业主体作用，拓展国际旅游市场"⟩
theorem rule_6d8022041311_7 (e : Evidence) :
    review check_6d8022041311_7 e = .supports ↔ e.scope check_6d8022041311_7.lead = .yes ∧
      e.subject check_6d8022041311_7.lead = .yes ∧ frameMatches check_6d8022041311_7 e = .yes ∧ e.excepted = .no ∧
      found check_6d8022041311_7 e true = true ∧ found check_6d8022041311_7 e false = false :=
  support_iff check_6d8022041311_7 e
example : tests check_6d8022041311_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十五条（节选）　政府投资建设管理的公园应当以免费开放为主。
主语或事项与履行记录
-/
def check_d3134a3c0314_25 : Rule :=
  ⟨"政府投资建设管理的公园", .subject, "应当以免费开放为主"⟩
theorem rule_d3134a3c0314_25 (e : Evidence) :
    review check_d3134a3c0314_25 e = .supports ↔ e.scope check_d3134a3c0314_25.lead = .yes ∧
      e.subject check_d3134a3c0314_25.lead = .yes ∧ frameMatches check_d3134a3c0314_25 e = .yes ∧ e.excepted = .no ∧
      found check_d3134a3c0314_25 e true = true ∧ found check_d3134a3c0314_25 e false = false :=
  support_iff check_d3134a3c0314_25 e
example : tests check_d3134a3c0314_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第六条（节选）　制定地方性法规，应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_7c2358d84109_6 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_7c2358d84109_6 (e : Evidence) :
    review check_7c2358d84109_6 e = .supports ↔ e.scope check_7c2358d84109_6.lead = .yes ∧
      e.subject check_7c2358d84109_6.lead = .yes ∧ frameMatches check_7c2358d84109_6 e = .yes ∧ e.excepted = .no ∧
      found check_7c2358d84109_6 e true = true ∧ found check_7c2358d84109_6 e false = false :=
  support_iff check_7c2358d84109_6 e
example : tests check_7c2358d84109_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十二条（节选）　新建、改建、扩建的建设项目，应当按照规定标准配建、增建停车场，并与建设项目同时设计、同时建设、同时验收、同时交付使用。
主语或事项与履行记录
-/
def check_59751a7ced43_12 : Rule :=
  ⟨"新建、改建、扩建的建设项目，", .subject, "应当按照规定标准配建、增建停车场，并与建设项目同时设计、同时建设、同时验收、同时交付使用"⟩
theorem rule_59751a7ced43_12 (e : Evidence) :
    review check_59751a7ced43_12 e = .supports ↔ e.scope check_59751a7ced43_12.lead = .yes ∧
      e.subject check_59751a7ced43_12.lead = .yes ∧ frameMatches check_59751a7ced43_12 e = .yes ∧ e.excepted = .no ∧
      found check_59751a7ced43_12 e true = true ∧ found check_59751a7ced43_12 e false = false :=
  support_iff check_59751a7ced43_12 e
example : tests check_59751a7ced43_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十一条（节选）　依照法律、法规及有关规定，已经经过海域使用论证和建设项目生态环境影响评价并获得批准实施的围填海等建设项目，其配套的环境保护设施应当与主体工程同时设计、同时施工、同时投产使用。
主语或事项与履行记录
-/
def check_12cac828da32_21 : Rule :=
  ⟨"依照法律、法规及有关规定，已经经过海域使用论证和建设项目生态环境影响评价并获得批准实施的围填海等建设项目，其配套的环境保护设施", .subject, "应当与主体工程同时设计、同时施工、同时投产使用"⟩
theorem rule_12cac828da32_21 (e : Evidence) :
    review check_12cac828da32_21 e = .supports ↔ e.scope check_12cac828da32_21.lead = .yes ∧
      e.subject check_12cac828da32_21.lead = .yes ∧ frameMatches check_12cac828da32_21 e = .yes ∧ e.excepted = .no ∧
      found check_12cac828da32_21 e true = true ∧ found check_12cac828da32_21 e false = false :=
  support_iff check_12cac828da32_21 e
example : tests check_12cac828da32_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
