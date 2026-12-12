import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十四条（节选）　候选人的提名人、推荐人应当书面向自治区人民代表大会会议介绍候选人的基本情况，
履行方式限定核对
-/
def check_b0c84ee8f95e_44 : Rule :=
  ⟨"候选人的提名人、推荐人应当", "向自治区人民代表大会会议介绍候选人的基本情况", .written, none⟩
theorem rule_b0c84ee8f95e_44 (e : Evidence) :
    review check_b0c84ee8f95e_44 e = .met ↔ fulfilled check_b0c84ee8f95e_44 e :=
  met_iff check_b0c84ee8f95e_44 e
example : tests check_b0c84ee8f95e_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
