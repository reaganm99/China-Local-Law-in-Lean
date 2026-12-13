import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三条（节选）　市政设施管理实行管养并重、统一管理与分级负责相结合的原则。
协同原则与两端核对
-/
def check_9ed1898c7425_3 : Rule :=
  ⟨"市政设施管理实行", "统一管理", "分级负责", .combine⟩
theorem rule_9ed1898c7425_3 (e : Evidence) :
    review check_9ed1898c7425_3 e = .matched ↔ confirmed check_9ed1898c7425_3 e :=
  matched_iff check_9ed1898c7425_3 e
example : tests check_9ed1898c7425_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第八条（节选）　汉魏故城保护工作，实行国家保护与社会保护相结合，
协同原则与两端核对
-/
def check_2788ff0531ad_8 : Rule :=
  ⟨"汉魏故城保护工作，实行", "国家保护", "社会保护", .combine⟩
theorem rule_2788ff0531ad_8 (e : Evidence) :
    review check_2788ff0531ad_8 e = .matched ↔ confirmed check_2788ff0531ad_8 e :=
  matched_iff check_2788ff0531ad_8 e
example : tests check_2788ff0531ad_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
