import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第五条（节选）　法制宣传教育应当统一规划、分类实施，坚持经常教育与集中教育相结合、普及教育与重点教育相结合、法制宣传与法治实践相结合的原则，
协同原则与两端核对
-/
def check_5f1c1849c1ef_5 : Rule :=
  ⟨"法制宣传教育应当统一规划、分类实施，坚持", "经常教育", "集中教育", .combine⟩
theorem rule_5f1c1849c1ef_5 (e : Evidence) :
    review check_5f1c1849c1ef_5 e = .matched ↔ confirmed check_5f1c1849c1ef_5 e :=
  matched_iff check_5f1c1849c1ef_5 e
example : tests check_5f1c1849c1ef_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第三条（节选）　海洋环境保护应当统筹规划，海陆兼顾，遵循开发与保护相结合、损害与承担责任相结合、依法维护与合理受益相结合的原则。
协同原则与两端核对
-/
def check_cf28889c0d39_3 : Rule :=
  ⟨"海洋环境保护应当统筹规划，海陆兼顾，遵循", "开发", "保护", .combine⟩
theorem rule_cf28889c0d39_3 (e : Evidence) :
    review check_cf28889c0d39_3 e = .matched ↔ confirmed check_cf28889c0d39_3 e :=
  matched_iff check_cf28889c0d39_3 e
example : tests check_cf28889c0d39_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
