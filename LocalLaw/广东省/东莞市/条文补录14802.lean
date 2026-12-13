import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第四十五条（节选）　市城市管理综合执法部门在行政执法活动中，应当坚持处罚与教育相结合的原则，
协同原则与两端核对
-/
def check_fa0e74f8f417_45 : Rule :=
  ⟨"市城市管理综合执法部门在行政执法活动中，应当坚持", "处罚", "教育", .combine⟩
theorem rule_fa0e74f8f417_45 (e : Evidence) :
    review check_fa0e74f8f417_45 e = .matched ↔ confirmed check_fa0e74f8f417_45 e :=
  matched_iff check_fa0e74f8f417_45 e
example : tests check_fa0e74f8f417_45 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
