import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十条（节选）　市容环境卫生行政主管部门在执法中应当坚持处罚与教育相结合，
协同原则与两端核对
-/
def check_b8fd2ca845e3_10 : Rule :=
  ⟨"市容环境卫生行政主管部门在执法中应当坚持", "处罚", "教育", .combine⟩
theorem rule_b8fd2ca845e3_10 (e : Evidence) :
    review check_b8fd2ca845e3_10 e = .matched ↔ confirmed check_b8fd2ca845e3_10 e :=
  matched_iff check_b8fd2ca845e3_10 e
example : tests check_b8fd2ca845e3_10 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
