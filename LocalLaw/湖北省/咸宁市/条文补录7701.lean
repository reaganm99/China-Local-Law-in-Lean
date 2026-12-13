import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_e2c60e2ae236_6 : Rule :=
  ⟨"地方立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_e2c60e2ae236_6 (e : Evidence) :
    review check_e2c60e2ae236_6 e = .matched ↔ confirmed check_e2c60e2ae236_6 e :=
  matched_iff check_e2c60e2ae236_6 e
example : tests check_e2c60e2ae236_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
