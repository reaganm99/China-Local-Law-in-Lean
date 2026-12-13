import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第四十二条（节选）　司法鉴定管理实行行政管理和行业自律管理相结合。
协同原则与两端核对
-/
def check_081fce7e2528_42 : Rule :=
  ⟨"司法鉴定管理实行", "行政管理", "行业自律管理", .combine⟩
theorem rule_081fce7e2528_42 (e : Evidence) :
    review check_081fce7e2528_42 e = .matched ↔ confirmed check_081fce7e2528_42 e :=
  matched_iff check_081fce7e2528_42 e
example : tests check_081fce7e2528_42 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第五条（节选）　城乡供水实行开发水源与节约用水相结合、优先保障生活用水、统筹兼顾工业用水和其他用水的原则，
协同原则与两端核对
-/
def check_d676c5667999_5 : Rule :=
  ⟨"城乡供水实行", "开发水源", "节约用水", .combine⟩
theorem rule_d676c5667999_5 (e : Evidence) :
    review check_d676c5667999_5 e = .matched ↔ confirmed check_d676c5667999_5 e :=
  matched_iff check_d676c5667999_5 e
example : tests check_d676c5667999_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十六条（节选）　城市管理综合执法应当坚持执法与服务、处罚与教育、管理与疏导相结合。
协同原则与两端核对
-/
def check_472d861e4bd9_16 : Rule :=
  ⟨"城市管理综合执法应当坚持", "管理", "疏导", .combine⟩
theorem rule_472d861e4bd9_16 (e : Evidence) :
    review check_472d861e4bd9_16 e = .matched ↔ confirmed check_472d861e4bd9_16 e :=
  matched_iff check_472d861e4bd9_16 e
example : tests check_472d861e4bd9_16 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四条（节选）　企业职工基本养老保险坚持社会互济与自我保障相结合、公平与效率相结合、行政管理与基金管理分开、保障水平与社会生产力发展水平相适应的原则，
协同原则与两端核对
-/
def check_2445d4f8a228_4 : Rule :=
  ⟨"企业职工基本养老保险坚持", "社会互济", "自我保障", .combine⟩
theorem rule_2445d4f8a228_4 (e : Evidence) :
    review check_2445d4f8a228_4 e = .matched ↔ confirmed check_2445d4f8a228_4 e :=
  matched_iff check_2445d4f8a228_4 e
example : tests check_2445d4f8a228_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十四条（节选）　江河治理和防洪工程设施的建设、维护所需投资，按照事权和财权相统一的原则，
协同原则与两端核对
-/
def check_0fe6b905fee2_34 : Rule :=
  ⟨"江河治理和防洪工程设施的建设、维护所需投资，按照", "事权", "财权", .unify⟩
theorem rule_0fe6b905fee2_34 (e : Evidence) :
    review check_0fe6b905fee2_34 e = .matched ↔ confirmed check_0fe6b905fee2_34 e :=
  matched_iff check_0fe6b905fee2_34 e
example : tests check_0fe6b905fee2_34 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三条（节选）　发展旅游业，应当突出陕西历史文化、自然生态等旅游资源优势和地方特色，坚持社会效益、经济效益和生态效益相统一的原则，
协同原则与两端核对
-/
def check_115f71d614de_3 : Rule :=
  ⟨"发展旅游业，应当突出陕西历史文化、自然生态等旅游资源优势和地方特色，坚持", "经济效益", "生态效益", .unify⟩
theorem rule_115f71d614de_3 (e : Evidence) :
    review check_115f71d614de_3 e = .matched ↔ confirmed check_115f71d614de_3 e :=
  matched_iff check_115f71d614de_3 e
example : tests check_115f71d614de_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十二条（节选）　水土流失治理应当坚持自然修复与人工治理相结合，
协同原则与两端核对
-/
def check_882d21ad74e2_32 : Rule :=
  ⟨"水土流失治理应当坚持", "自然修复", "人工治理", .combine⟩
theorem rule_882d21ad74e2_32 (e : Evidence) :
    review check_882d21ad74e2_32 e = .matched ↔ confirmed check_882d21ad74e2_32 e :=
  matched_iff check_882d21ad74e2_32 e
example : tests check_882d21ad74e2_32 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第五条（节选）　爱国卫生工作实行治标与治本相结合，
协同原则与两端核对
-/
def check_ac633ebc2004_5 : Rule :=
  ⟨"爱国卫生工作实行", "治标", "治本", .combine⟩
theorem rule_ac633ebc2004_5 (e : Evidence) :
    review check_ac633ebc2004_5 e = .matched ↔ confirmed check_ac633ebc2004_5 e :=
  matched_iff check_ac633ebc2004_5 e
example : tests check_ac633ebc2004_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第五条（节选）　科普工作应当面向经济、面向基层、面向公众，坚持普及与提高相结合、经常性工作与集中活动相结合、普及科学知识与推广适用技术相结合的原则。
协同原则与两端核对
-/
def check_e3264b2340ff_5 : Rule :=
  ⟨"科普工作应当面向经济、面向基层、面向公众，坚持", "经常性工作", "集中活动", .combine⟩
theorem rule_e3264b2340ff_5 (e : Evidence) :
    review check_e3264b2340ff_5 e = .matched ↔ confirmed check_e3264b2340ff_5 e :=
  matched_iff check_e3264b2340ff_5 e
example : tests check_e3264b2340ff_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三条（节选）　股份合作企业是指主要由本企业职工个人出资、以合作制为基础，兼有股份制特点，实行劳动合作与资本合作相结合，
协同原则与两端核对
-/
def check_10fc39ce3a38_3 : Rule :=
  ⟨"股份合作企业是指主要由本企业职工个人出资、以合作制为基础，兼有股份制特点，实行", "劳动合作", "资本合作", .combine⟩
theorem rule_10fc39ce3a38_3 (e : Evidence) :
    review check_10fc39ce3a38_3 e = .matched ↔ confirmed check_10fc39ce3a38_3 e :=
  matched_iff check_10fc39ce3a38_3 e
example : tests check_10fc39ce3a38_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_0e4ea36d8450_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_0e4ea36d8450_3 (e : Evidence) :
    review check_0e4ea36d8450_3 e = .matched ↔ confirmed check_0e4ea36d8450_3 e :=
  matched_iff check_0e4ea36d8450_3 e
example : tests check_0e4ea36d8450_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第三十五条（节选）　地震灾害预防，坚持工程性预防措施和非工程性预防措施相结合的原则。
协同原则与两端核对
-/
def check_0e4ea36d8450_35 : Rule :=
  ⟨"地震灾害预防，坚持", "工程性预防措施", "非工程性预防措施", .combine⟩
theorem rule_0e4ea36d8450_35 (e : Evidence) :
    review check_0e4ea36d8450_35 e = .matched ↔ confirmed check_0e4ea36d8450_35 e :=
  matched_iff check_0e4ea36d8450_35 e
example : tests check_0e4ea36d8450_35 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
