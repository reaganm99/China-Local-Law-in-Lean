import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第三条（节选）　养犬管理实行政府监管、基层组织参与、养犬人自律和社会公众监督相结合的原则。
协同原则与两端核对
-/
def check_3802efd37c2e_3 : Rule :=
  ⟨"养犬管理实行", "养犬人自律", "社会公众监督", .combine⟩
theorem rule_3802efd37c2e_3 (e : Evidence) :
    review check_3802efd37c2e_3 e = .matched ↔ confirmed check_3802efd37c2e_3 e :=
  matched_iff check_3802efd37c2e_3 e
example : tests check_3802efd37c2e_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三条（节选）　文明行为促进工作坚持法治与德治相结合，
协同原则与两端核对
-/
def check_f609c299a580_3 : Rule :=
  ⟨"文明行为促进工作坚持", "法治", "德治", .combine⟩
theorem rule_f609c299a580_3 (e : Evidence) :
    review check_f609c299a580_3 e = .matched ↔ confirmed check_f609c299a580_3 e :=
  matched_iff check_f609c299a580_3 e
example : tests check_f609c299a580_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
