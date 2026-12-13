import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十一条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当坚持农村人居环境治理与资源利用相结合，
协同原则与两端核对
-/
def check_6b618fdf92f3_11 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处应当坚持", "农村人居环境治理", "资源利用", .combine⟩
theorem rule_6b618fdf92f3_11 (e : Evidence) :
    review check_6b618fdf92f3_11 e = .matched ↔ confirmed check_6b618fdf92f3_11 e :=
  matched_iff check_6b618fdf92f3_11 e
example : tests check_6b618fdf92f3_11 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
