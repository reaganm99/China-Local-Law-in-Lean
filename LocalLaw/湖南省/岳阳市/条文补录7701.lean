import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第八条（节选）　坚持停车治理与公共交通优先发展相结合，
协同原则与两端核对
-/
def check_32942594e3c1_8 : Rule :=
  ⟨"坚持", "停车治理", "公共交通优先发展", .combine⟩
theorem rule_32942594e3c1_8 (e : Evidence) :
    review check_32942594e3c1_8 e = .matched ↔ confirmed check_32942594e3c1_8 e :=
  matched_iff check_32942594e3c1_8 e
example : tests check_32942594e3c1_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
