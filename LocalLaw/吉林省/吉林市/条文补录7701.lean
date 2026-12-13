import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十二条（节选）　绿化植被的保护实行专业队伍管护与群众性管护相结合。
协同原则与两端核对
-/
def check_97a3e3e7b107_22 : Rule :=
  ⟨"绿化植被的保护实行", "专业队伍管护", "群众性管护", .combine⟩
theorem rule_97a3e3e7b107_22 (e : Evidence) :
    review check_97a3e3e7b107_22 e = .matched ↔ confirmed check_97a3e3e7b107_22 e :=
  matched_iff check_97a3e3e7b107_22 e
example : tests check_97a3e3e7b107_22 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
