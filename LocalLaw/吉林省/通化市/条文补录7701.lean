import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第三条（节选）　坚持红色文物保护与利用并重，
并重原则与两端核对
-/
def check_910aefe264df_3 : Rule :=
  ⟨"坚持", "红色文物保护", "利用", .equalWeight⟩
theorem rule_910aefe264df_3 (e : Evidence) :
    review check_910aefe264df_3 e = .matched ↔ confirmed check_910aefe264df_3 e :=
  matched_iff check_910aefe264df_3 e
example : tests check_910aefe264df_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
