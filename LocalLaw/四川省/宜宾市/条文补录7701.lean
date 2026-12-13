import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三条（节选）　农村生活环境保护管理坚持政府主导、社会参与、预防为主、防治结合、发展与保护相协调的原则。
协同原则与两端核对
-/
def check_b4f1c5c264b9_3 : Rule :=
  ⟨"农村生活环境保护管理坚持", "发展", "保护", .coordinate⟩
theorem rule_b4f1c5c264b9_3 (e : Evidence) :
    review check_b4f1c5c264b9_3 e = .matched ↔ confirmed check_b4f1c5c264b9_3 e :=
  matched_iff check_b4f1c5c264b9_3 e
example : tests check_b4f1c5c264b9_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三条（节选）　文明行为促进工作坚持法治与德治、倡导与鼓励、教育与惩戒相结合的原则，
协同原则与两端核对
-/
def check_614c6c0a2801_3 : Rule :=
  ⟨"文明行为促进工作坚持", "教育", "惩戒", .combine⟩
theorem rule_614c6c0a2801_3 (e : Evidence) :
    review check_614c6c0a2801_3 e = .matched ↔ confirmed check_614c6c0a2801_3 e :=
  matched_iff check_614c6c0a2801_3 e
example : tests check_614c6c0a2801_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
