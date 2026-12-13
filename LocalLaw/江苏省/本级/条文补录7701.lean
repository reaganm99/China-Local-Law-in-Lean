import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第三条（节选）　企业技术进步应当以市场为导向，坚持企业自主与政府引导相结合，
协同原则与两端核对
-/
def check_7dea78ae7455_3 : Rule :=
  ⟨"企业技术进步应当以市场为导向，坚持", "企业自主", "政府引导", .combine⟩
theorem rule_7dea78ae7455_3 (e : Evidence) :
    review check_7dea78ae7455_3 e = .matched ↔ confirmed check_7dea78ae7455_3 e :=
  matched_iff check_7dea78ae7455_3 e
example : tests check_7dea78ae7455_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六十三条（节选）　实施行政强制，应当坚持教育与强制相结合。
协同原则与两端核对
-/
def check_db1269d466ad_63 : Rule :=
  ⟨"实施行政强制，应当坚持", "教育", "强制", .combine⟩
theorem rule_db1269d466ad_63 (e : Evidence) :
    review check_db1269d466ad_63 e = .matched ↔ confirmed check_db1269d466ad_63 e :=
  matched_iff check_db1269d466ad_63 e
example : tests check_db1269d466ad_63 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三条（节选）　对见义勇为人员的奖励和保护，应当客观、公正、及时、有效，遵循政府主导与社会参与相结合、精神奖励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
协同原则与两端核对
-/
def check_2e4bcff4c1f2_3 : Rule :=
  ⟨"对见义勇为人员的奖励和保护，应当客观、公正、及时、有效，遵循", "精神奖励", "物质奖励", .combine⟩
theorem rule_2e4bcff4c1f2_3 (e : Evidence) :
    review check_2e4bcff4c1f2_3 e = .matched ↔ confirmed check_2e4bcff4c1f2_3 e :=
  matched_iff check_2e4bcff4c1f2_3 e
example : tests check_2e4bcff4c1f2_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第七十二条（节选）　探索城乡双向流动户籍迁移政策，实行外地和本地农业转移人口进城落户标准相统一。
协同原则与两端核对
-/
def check_496d2491ef89_72 : Rule :=
  ⟨"探索城乡双向流动户籍迁移政策，实行", "外地", "本地农业转移人口进城落户标准", .unify⟩
theorem rule_496d2491ef89_72 (e : Evidence) :
    review check_496d2491ef89_72 e = .matched ↔ confirmed check_496d2491ef89_72 e :=
  matched_iff check_496d2491ef89_72 e
example : tests check_496d2491ef89_72 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十七条（节选）　生态公益林的规划、建设、保护和管理经费，按照财政分级管理、事权与财权相统一的原则，
协同原则与两端核对
-/
def check_d0f5e6a79d4f_27 : Rule :=
  ⟨"生态公益林的规划、建设、保护和管理经费，按照", "事权", "财权", .unify⟩
theorem rule_d0f5e6a79d4f_27 (e : Evidence) :
    review check_d0f5e6a79d4f_27 e = .matched ↔ confirmed check_d0f5e6a79d4f_27 e :=
  matched_iff check_d0f5e6a79d4f_27 e
example : tests check_d0f5e6a79d4f_27 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_63d1cbdae674_3 : Rule :=
  ⟨"防震减灾工作实行", "防御", "救助", .combine⟩
theorem rule_63d1cbdae674_3 (e : Evidence) :
    review check_63d1cbdae674_3 e = .matched ↔ confirmed check_63d1cbdae674_3 e :=
  matched_iff check_63d1cbdae674_3 e
example : tests check_63d1cbdae674_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
