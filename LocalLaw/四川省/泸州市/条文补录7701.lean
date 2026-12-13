import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第三条（节选）　文化旅游发展应当彰显泸州地域历史文化特色，发挥国家历史文化名城、中国酒城、中国优秀旅游城市、国家森林城市等文化旅游资源优势，遵循社会效益、经济效益和生态效益相统一的原则，
协同原则与两端核对
-/
def check_7794bf47bbd3_3 : Rule :=
  ⟨"文化旅游发展应当彰显泸州地域历史文化特色，发挥国家历史文化名城、中国酒城、中国优秀旅游城市、国家森林城市等文化旅游资源优势，遵循", "经济效益", "生态效益", .unify⟩
theorem rule_7794bf47bbd3_3 (e : Evidence) :
    review check_7794bf47bbd3_3 e = .matched ↔ confirmed check_7794bf47bbd3_3 e :=
  matched_iff check_7794bf47bbd3_3 e
example : tests check_7794bf47bbd3_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第三条（节选）　文明行为促进工作坚持法治与德治相结合、倡导与治理相结合、奖励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_7271edafc76c_3 : Rule :=
  ⟨"文明行为促进工作坚持", "法治", "德治", .combine⟩
theorem rule_7271edafc76c_3 (e : Evidence) :
    review check_7271edafc76c_3 e = .matched ↔ confirmed check_7271edafc76c_3 e :=
  matched_iff check_7271edafc76c_3 e
example : tests check_7271edafc76c_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
