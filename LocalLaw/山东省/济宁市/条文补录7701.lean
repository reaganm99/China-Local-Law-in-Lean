import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第三条（节选）　养犬管理实行管理和服务相结合，
协同原则与两端核对
-/
def check_1d38b14489e8_3 : Rule :=
  ⟨"养犬管理实行", "管理", "服务", .combine⟩
theorem rule_1d38b14489e8_3 (e : Evidence) :
    review check_1d38b14489e8_3 e = .matched ↔ confirmed check_1d38b14489e8_3 e :=
  matched_iff check_1d38b14489e8_3 e
example : tests check_1d38b14489e8_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
