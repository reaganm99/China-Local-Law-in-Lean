import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府监管与公众监督相结合的原则。
协同原则与两端核对
-/
def check_34e6d804f432_3 : Rule :=
  ⟨"养犬管理实行", "政府监管", "公众监督", .combine⟩
theorem rule_34e6d804f432_3 (e : Evidence) :
    review check_34e6d804f432_3 e = .matched ↔ confirmed check_34e6d804f432_3 e :=
  matched_iff check_34e6d804f432_3 e
example : tests check_34e6d804f432_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七条（节选）　制定法规应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_eed50226ea34_7 : Rule :=
  ⟨"制定法规应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_eed50226ea34_7 (e : Evidence) :
    review check_eed50226ea34_7 e = .matched ↔ confirmed check_eed50226ea34_7 e :=
  matched_iff check_eed50226ea34_7 e
example : tests check_eed50226ea34_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第九条（节选）　实行主体项目、环境保护和资源综合利用相统一的原则，
协同原则与两端核对
-/
def check_b8df6aa54308_9 : Rule :=
  ⟨"实行", "环境保护", "资源综合利用", .unify⟩
theorem rule_b8df6aa54308_9 (e : Evidence) :
    review check_b8df6aa54308_9 e = .matched ↔ confirmed check_b8df6aa54308_9 e :=
  matched_iff check_b8df6aa54308_9 e
example : tests check_b8df6aa54308_9 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
