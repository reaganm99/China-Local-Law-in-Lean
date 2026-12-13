import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十五条（节选）　五台山风景名胜区内造林绿化和森林资源保护应当坚持保护生态环境与改善观赏环境相结合。
协同原则与两端核对
-/
def check_0862ef7bf1b2_15 : Rule :=
  ⟨"五台山风景名胜区内造林绿化和森林资源保护应当坚持", "保护生态环境", "改善观赏环境", .combine⟩
theorem rule_0862ef7bf1b2_15 (e : Evidence) :
    review check_0862ef7bf1b2_15 e = .matched ↔ confirmed check_0862ef7bf1b2_15 e :=
  matched_iff check_0862ef7bf1b2_15 e
example : tests check_0862ef7bf1b2_15 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
