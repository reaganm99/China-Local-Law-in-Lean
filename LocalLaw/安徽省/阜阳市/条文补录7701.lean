import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三条（节选）　市容和环境卫生管理工作实行统一领导、分级负责、专业管理与群众管理相结合、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_9747cfaed074_3 : Rule :=
  ⟨"市容和环境卫生管理工作实行", "专业管理", "群众管理", .combine⟩
theorem rule_9747cfaed074_3 (e : Evidence) :
    review check_9747cfaed074_3 e = .matched ↔ confirmed check_9747cfaed074_3 e :=
  matched_iff check_9747cfaed074_3 e
example : tests check_9747cfaed074_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三条（节选）　文明行为促进工作坚持法治与德治相结合、自律与他律相结合、规范与引导相结合、倡导与建设相结合的原则，
协同原则与两端核对
-/
def check_a05c95beddff_3 : Rule :=
  ⟨"文明行为促进工作坚持", "法治", "德治", .combine⟩
theorem rule_a05c95beddff_3 (e : Evidence) :
    review check_a05c95beddff_3 e = .matched ↔ confirmed check_a05c95beddff_3 e :=
  matched_iff check_a05c95beddff_3 e
example : tests check_a05c95beddff_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
