import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第七条（节选）　开采矿产资源应当坚持源头保护与全过程修复治理相结合，
协同原则与两端核对
-/
def check_b3860ac16f17_7 : Rule :=
  ⟨"开采矿产资源应当坚持", "源头保护", "全过程修复治理", .combine⟩
theorem rule_b3860ac16f17_7 (e : Evidence) :
    review check_b3860ac16f17_7 e = .matched ↔ confirmed check_b3860ac16f17_7 e :=
  matched_iff check_b3860ac16f17_7 e
example : tests check_b3860ac16f17_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
