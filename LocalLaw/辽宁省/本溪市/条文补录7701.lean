import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第三条（节选）　城市供水和用水实行统一规划、统一管理、合理开发水源与节约用水相结合的原则。
协同原则与两端核对
-/
def check_2e50890532d3_3 : Rule :=
  ⟨"城市供水和用水实行", "合理开发水源", "节约用水", .combine⟩
theorem rule_2e50890532d3_3 (e : Evidence) :
    review check_2e50890532d3_3 e = .matched ↔ confirmed check_2e50890532d3_3 e :=
  matched_iff check_2e50890532d3_3 e
example : tests check_2e50890532d3_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三条（节选）　城市市容和环境卫生工作实行统一领导与分区负责、专业化管理与社会化管理相结合的原则。
协同原则与两端核对
-/
def check_706c2240a204_3 : Rule :=
  ⟨"城市市容和环境卫生工作实行", "专业化管理", "社会化管理", .combine⟩
theorem rule_706c2240a204_3 (e : Evidence) :
    review check_706c2240a204_3 e = .matched ↔ confirmed check_706c2240a204_3 e :=
  matched_iff check_706c2240a204_3 e
example : tests check_706c2240a204_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第三条（节选）　电力设施的保护，坚持预防为主、防治结合、专业保护与群众保护相结合的原则。
协同原则与两端核对
-/
def check_fd4160b97f50_3 : Rule :=
  ⟨"电力设施的保护，坚持", "专业保护", "群众保护", .combine⟩
theorem rule_fd4160b97f50_3 (e : Evidence) :
    review check_fd4160b97f50_3 e = .matched ↔ confirmed check_fd4160b97f50_3 e :=
  matched_iff check_fd4160b97f50_3 e
example : tests check_fd4160b97f50_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
