import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第三条（节选）　城市市容和环境卫生工作实行统一领导、分区负责、专业人员管理和群众管理相结合的原则。
协同原则与两端核对
-/
def check_ba2e2f132241_3 : Rule :=
  ⟨"城市市容和环境卫生工作实行", "专业人员管理", "群众管理", .combine⟩
theorem rule_ba2e2f132241_3 (e : Evidence) :
    review check_ba2e2f132241_3 e = .matched ↔ confirmed check_ba2e2f132241_3 e :=
  matched_iff check_ba2e2f132241_3 e
example : tests check_ba2e2f132241_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第三条（节选）　文明行为促进工作坚持法治与德治相结合、倡导与规范相结合、自律与他律相结合、奖励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_6f4199595f01_3 : Rule :=
  ⟨"文明行为促进工作坚持", "法治", "德治", .combine⟩
theorem rule_6f4199595f01_3 (e : Evidence) :
    review check_6f4199595f01_3 e = .matched ↔ confirmed check_6f4199595f01_3 e :=
  matched_iff check_6f4199595f01_3 e
example : tests check_6f4199595f01_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
