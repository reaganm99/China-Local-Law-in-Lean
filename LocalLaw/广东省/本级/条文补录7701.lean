import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第三条（节选）　成品油流通管理应当坚持行业管理与属地管理相结合，
协同原则与两端核对
-/
def check_c1cb9277218b_3 : Rule :=
  ⟨"成品油流通管理应当坚持", "行业管理", "属地管理", .combine⟩
theorem rule_c1cb9277218b_3 (e : Evidence) :
    review check_c1cb9277218b_3 e = .matched ↔ confirmed check_c1cb9277218b_3 e :=
  matched_iff check_c1cb9277218b_3 e
example : tests check_c1cb9277218b_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十七条（节选）　行政执法监督应当实行日常监督和专项监督相结合，
协同原则与两端核对
-/
def check_c63a87e21e80_17 : Rule :=
  ⟨"行政执法监督应当实行", "日常监督", "专项监督", .combine⟩
theorem rule_c63a87e21e80_17 (e : Evidence) :
    review check_c63a87e21e80_17 e = .matched ↔ confirmed check_c63a87e21e80_17 e :=
  matched_iff check_c63a87e21e80_17 e
example : tests check_c63a87e21e80_17 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_eb38f7e91d65_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_eb38f7e91d65_3 (e : Evidence) :
    review check_eb38f7e91d65_3 e = .matched ↔ confirmed check_eb38f7e91d65_3 e :=
  matched_iff check_eb38f7e91d65_3 e
example : tests check_eb38f7e91d65_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
