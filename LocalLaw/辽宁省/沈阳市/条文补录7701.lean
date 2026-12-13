import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，
协同原则与两端核对
-/
def check_72b2a6ac4a80_27 : Rule :=
  ⟨"市和区、县（市）人民政府应当坚持", "自然恢复", "人工修复", .combine⟩
theorem rule_72b2a6ac4a80_27 (e : Evidence) :
    review check_72b2a6ac4a80_27 e = .matched ↔ confirmed check_72b2a6ac4a80_27 e :=
  matched_iff check_72b2a6ac4a80_27 e
example : tests check_72b2a6ac4a80_27 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
