import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十三条（节选）　市、旗县区人民政府应当坚持水利节水措施与农艺节水措施相结合，
协同原则与两端核对
-/
def check_48e279dddc45_33 : Rule :=
  ⟨"市、旗县区人民政府应当坚持", "水利节水措施", "农艺节水措施", .combine⟩
theorem rule_48e279dddc45_33 (e : Evidence) :
    review check_48e279dddc45_33 e = .matched ↔ confirmed check_48e279dddc45_33 e :=
  matched_iff check_48e279dddc45_33 e
example : tests check_48e279dddc45_33 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第三条（节选）　对损害城市市容和环境卫生的行为应当坚持教育引导与处罚相结合的原则。
协同原则与两端核对
-/
def check_08783636acd4_3 : Rule :=
  ⟨"对损害城市市容和环境卫生的行为应当坚持", "教育引导", "处罚", .combine⟩
theorem rule_08783636acd4_3 (e : Evidence) :
    review check_08783636acd4_3 e = .matched ↔ confirmed check_08783636acd4_3 e :=
  matched_iff check_08783636acd4_3 e
example : tests check_08783636acd4_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
