import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十二条（节选）　幼儿园应当坚持保育和教育相结合的原则，
协同原则与两端核对
-/
def check_d9106782bc39_22 : Rule :=
  ⟨"幼儿园应当坚持", "保育", "教育", .combine⟩
theorem rule_d9106782bc39_22 (e : Evidence) :
    review check_d9106782bc39_22 e = .matched ↔ confirmed check_d9106782bc39_22 e :=
  matched_iff check_d9106782bc39_22 e
example : tests check_d9106782bc39_22 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第四条（节选）　水资源管理坚持统筹兼顾、综合利用、开发与保护并重的原则，
并重原则与两端核对
-/
def check_16ca5008cc00_4 : Rule :=
  ⟨"水资源管理坚持", "开发", "保护", .equalWeight⟩
theorem rule_16ca5008cc00_4 (e : Evidence) :
    review check_16ca5008cc00_4 e = .matched ↔ confirmed check_16ca5008cc00_4 e :=
  matched_iff check_16ca5008cc00_4 e
example : tests check_16ca5008cc00_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
