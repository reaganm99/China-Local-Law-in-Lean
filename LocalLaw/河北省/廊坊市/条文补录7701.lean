import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三条（节选）　农村人居环境治理坚持党委领导、政府主导、公众参与、预防为主、因地制宜、保护和治理并重的原则。
并重原则与两端核对
-/
def check_863980df5f08_3 : Rule :=
  ⟨"农村人居环境治理坚持", "保护", "治理", .equalWeight⟩
theorem rule_863980df5f08_3 (e : Evidence) :
    review check_863980df5f08_3 e = .matched ↔ confirmed check_863980df5f08_3 e :=
  matched_iff check_863980df5f08_3 e
example : tests check_863980df5f08_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
