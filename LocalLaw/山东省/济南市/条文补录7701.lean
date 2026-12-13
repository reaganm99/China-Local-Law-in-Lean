import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十五条（节选）　市、区县人民政府应当坚持生态效益与经济效益相结合，
协同原则与两端核对
-/
def check_d875caf8823f_25 : Rule :=
  ⟨"市、区县人民政府应当坚持", "生态效益", "经济效益", .combine⟩
theorem rule_d875caf8823f_25 (e : Evidence) :
    review check_d875caf8823f_25 e = .matched ↔ confirmed check_d875caf8823f_25 e :=
  matched_iff check_d875caf8823f_25 e
example : tests check_d875caf8823f_25 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
