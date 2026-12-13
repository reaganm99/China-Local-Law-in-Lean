import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四条（节选）　电动车的管理应当坚持保障安全、协同共治、方便群众、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_f3ddab4cf500_4 : Rule :=
  ⟨"电动车的管理应当坚持", "教育", "处罚", .combine⟩
theorem rule_f3ddab4cf500_4 (e : Evidence) :
    review check_f3ddab4cf500_4 e = .matched ↔ confirmed check_f3ddab4cf500_4 e :=
  matched_iff check_f3ddab4cf500_4 e
example : tests check_f3ddab4cf500_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三条（节选）　奖励和保障见义勇为人员，应当公开、公正、及时，遵循政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
协同原则与两端核对
-/
def check_510a1c28f8af_3 : Rule :=
  ⟨"奖励和保障见义勇为人员，应当公开、公正、及时，遵循", "抚恤优待", "社会保障", .combine⟩
theorem rule_510a1c28f8af_3 (e : Evidence) :
    review check_510a1c28f8af_3 e = .matched ↔ confirmed check_510a1c28f8af_3 e :=
  matched_iff check_510a1c28f8af_3 e
example : tests check_510a1c28f8af_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
