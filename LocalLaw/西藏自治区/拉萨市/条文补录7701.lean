import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第四条（节选）　保护区管理应当坚持全面保护、生态优先、持续优先、持续利用、全年保护与季节性重点保护相结合的原则，
协同原则与两端核对
-/
def check_49b6eea29375_4 : Rule :=
  ⟨"保护区管理应当坚持", "全年保护", "季节性重点保护", .combine⟩
theorem rule_49b6eea29375_4 (e : Evidence) :
    review check_49b6eea29375_4 e = .matched ↔ confirmed check_49b6eea29375_4 e :=
  matched_iff check_49b6eea29375_4 e
example : tests check_49b6eea29375_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第五条（节选）　本市水资源管理遵循统一管理与分级管理相结合的原则。
协同原则与两端核对
-/
def check_d3f1b09438f5_5 : Rule :=
  ⟨"本市水资源管理遵循", "统一管理", "分级管理", .combine⟩
theorem rule_d3f1b09438f5_5 (e : Evidence) :
    review check_d3f1b09438f5_5 e = .matched ↔ confirmed check_d3f1b09438f5_5 e :=
  matched_iff check_d3f1b09438f5_5 e
example : tests check_d3f1b09438f5_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
