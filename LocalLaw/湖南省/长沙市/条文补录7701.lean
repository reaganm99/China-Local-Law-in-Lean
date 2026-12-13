import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第三条（节选）　城市供水用水实行开发水源、安全供水、计划用水和节约用水相结合的原则。
协同原则与两端核对
-/
def check_d905177eea96_3 : Rule :=
  ⟨"城市供水用水实行", "计划用水", "节约用水", .combine⟩
theorem rule_d905177eea96_3 (e : Evidence) :
    review check_d905177eea96_3 e = .matched ↔ confirmed check_d905177eea96_3 e :=
  matched_iff check_d905177eea96_3 e
example : tests check_d905177eea96_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三条（节选）　城市市容和环境卫生工作，实行统一领导、分区负责、专业人员管理与群众管理相结合的原则。
协同原则与两端核对
-/
def check_010ccf4d1ae8_3 : Rule :=
  ⟨"城市市容和环境卫生工作，实行", "专业人员管理", "群众管理", .combine⟩
theorem rule_010ccf4d1ae8_3 (e : Evidence) :
    review check_010ccf4d1ae8_3 e = .matched ↔ confirmed check_010ccf4d1ae8_3 e :=
  matched_iff check_010ccf4d1ae8_3 e
example : tests check_010ccf4d1ae8_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第四条（节选）　城市桥梁、隧道安全管理坚持安全第一、预防为主、管理与养护并重的原则。
并重原则与两端核对
-/
def check_96d06283357f_4 : Rule :=
  ⟨"城市桥梁、隧道安全管理坚持", "管理", "养护", .equalWeight⟩
theorem rule_96d06283357f_4 (e : Evidence) :
    review check_96d06283357f_4 e = .matched ↔ confirmed check_96d06283357f_4 e :=
  matched_iff check_96d06283357f_4 e
example : tests check_96d06283357f_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
