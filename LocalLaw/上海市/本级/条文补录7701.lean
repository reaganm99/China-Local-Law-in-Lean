import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十四条（节选）　本市坚持政府与市场相结合，
协同原则与两端核对
-/
def check_5ebc768aea75_24 : Rule :=
  ⟨"本市坚持", "政府", "市场", .combine⟩
theorem rule_5ebc768aea75_24 (e : Evidence) :
    review check_5ebc768aea75_24 e = .matched ↔ confirmed check_5ebc768aea75_24 e :=
  matched_iff check_5ebc768aea75_24 e
example : tests check_5ebc768aea75_24 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_46784262d050_7 : Rule :=
  ⟨"制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_46784262d050_7 (e : Evidence) :
    review check_46784262d050_7 e = .matched ↔ confirmed check_46784262d050_7 e :=
  matched_iff check_46784262d050_7 e
example : tests check_46784262d050_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
