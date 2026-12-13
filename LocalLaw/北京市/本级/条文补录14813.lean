import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十九条（节选）　本市根据残疾人、老年人等社会成员的需求，围绕出行、就医、消费、文娱、办事等事项，坚持传统服务与智能创新相结合，
协同原则与两端核对
-/
def check_79c697495497_29 : Rule :=
  ⟨"本市根据残疾人、老年人等社会成员的需求，围绕出行、就医、消费、文娱、办事等事项，坚持", "传统服务", "智能创新", .combine⟩
theorem rule_79c697495497_29 (e : Evidence) :
    review check_79c697495497_29 e = .matched ↔ confirmed check_79c697495497_29 e :=
  matched_iff check_79c697495497_29 e
example : tests check_79c697495497_29 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
