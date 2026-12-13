import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三条（节选）　坚持行业管理与单位内部管理相结合，
协同原则与两端核对
-/
def check_1ea097c8c981_3 : Rule :=
  ⟨"坚持", "行业管理", "单位内部管理", .combine⟩
theorem rule_1ea097c8c981_3 (e : Evidence) :
    review check_1ea097c8c981_3 e = .matched ↔ confirmed check_1ea097c8c981_3 e :=
  matched_iff check_1ea097c8c981_3 e
example : tests check_1ea097c8c981_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三条（节选）　本市将旅游业作为国民经济战略性支柱产业，坚持经济效益、社会效益和生态效益相统一的原则，
协同原则与两端核对
-/
def check_14146639e4df_3 : Rule :=
  ⟨"本市将旅游业作为国民经济战略性支柱产业，坚持", "社会效益", "生态效益", .unify⟩
theorem rule_14146639e4df_3 (e : Evidence) :
    review check_14146639e4df_3 e = .matched ↔ confirmed check_14146639e4df_3 e :=
  matched_iff check_14146639e4df_3 e
example : tests check_14146639e4df_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
