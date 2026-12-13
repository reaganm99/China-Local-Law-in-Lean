import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三条（节选）　农村牧区人居环境治理工作应当以铸牢中华民族共同体意识为主线，坚持党委领导、政府主导、村民主体、因地制宜、规划先行、示范引领、建设和管理并重的原则。
并重原则与两端核对
-/
def check_1a31f5ffe9b1_3 : Rule :=
  ⟨"农村牧区人居环境治理工作应当以铸牢中华民族共同体意识为主线，坚持", "建设", "管理", .equalWeight⟩
theorem rule_1a31f5ffe9b1_3 (e : Evidence) :
    review check_1a31f5ffe9b1_3 e = .matched ↔ confirmed check_1a31f5ffe9b1_3 e :=
  matched_iff check_1a31f5ffe9b1_3 e
example : tests check_1a31f5ffe9b1_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三条（节选）　文明行为促进工作应当以铸牢中华民族共同体意识为工作主线，坚持法治与德治相结合，
协同原则与两端核对
-/
def check_23258f84f155_3 : Rule :=
  ⟨"文明行为促进工作应当以铸牢中华民族共同体意识为工作主线，坚持", "法治", "德治", .combine⟩
theorem rule_23258f84f155_3 (e : Evidence) :
    review check_23258f84f155_3 e = .matched ↔ confirmed check_23258f84f155_3 e :=
  matched_iff check_23258f84f155_3 e
example : tests check_23258f84f155_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
