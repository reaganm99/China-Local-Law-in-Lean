import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第七条（节选）　市、县（市、区）、乡镇人民政府及有关部门应当及时、准确地公开政府信息，
履行双限定核对
-/
def check_c0d975ff62b2_7 : Rule :=
  ⟨"市、县（市、区）、乡镇人民政府及有关部门应当", "地公开政府信息", .timely, (some .accurate)⟩
theorem rule_c0d975ff62b2_7 (e : Evidence) :
    review check_c0d975ff62b2_7 e = .met ↔ fulfilled check_c0d975ff62b2_7 e :=
  met_iff check_c0d975ff62b2_7 e
example : tests check_c0d975ff62b2_7 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
