import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第三条（节选）　养犬管理遵循管理与服务相结合、政府监管与养犬人自律相结合、基层治理与社会各方参与相结合的原则。
协同原则与两端核对
-/
def check_49e04f2055dd_3 : Rule :=
  ⟨"养犬管理遵循", "管理", "服务", .combine⟩
theorem rule_49e04f2055dd_3 (e : Evidence) :
    review check_49e04f2055dd_3 e = .matched ↔ confirmed check_49e04f2055dd_3 e :=
  matched_iff check_49e04f2055dd_3 e
example : tests check_49e04f2055dd_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
