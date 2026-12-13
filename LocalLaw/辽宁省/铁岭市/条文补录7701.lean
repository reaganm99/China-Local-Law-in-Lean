import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_7ec78885903d_8 : Rule :=
  ⟨"立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_7ec78885903d_8 (e : Evidence) :
    review check_7ec78885903d_8 e = .matched ↔ confirmed check_7ec78885903d_8 e :=
  matched_iff check_7ec78885903d_8 e
example : tests check_7ec78885903d_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
