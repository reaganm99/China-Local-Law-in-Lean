import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_36c6976a8d08_6 : Rule :=
  ⟨"地方立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_36c6976a8d08_6 (e : Evidence) :
    review check_36c6976a8d08_6 e = .matched ↔ confirmed check_36c6976a8d08_6 e :=
  matched_iff check_36c6976a8d08_6 e
example : tests check_36c6976a8d08_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第三条（节选）　教育督导应当依法进行，坚持客观公正、务实高效、监督与服务相结合的原则。
协同原则与两端核对
-/
def check_d7e5847b1a5c_3 : Rule :=
  ⟨"教育督导应当依法进行，坚持", "监督", "服务", .combine⟩
theorem rule_d7e5847b1a5c_3 (e : Evidence) :
    review check_d7e5847b1a5c_3 e = .matched ↔ confirmed check_d7e5847b1a5c_3 e :=
  matched_iff check_d7e5847b1a5c_3 e
example : tests check_d7e5847b1a5c_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
