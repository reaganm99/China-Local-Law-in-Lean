import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十四条（节选）　影响市容的废弃杆、管、箱等设施，所有权人或者管理者应当及时拆除。
履行时间限定核对
-/
def check_55eb2ab81a46_14 : Rule :=
  ⟨"影响市容的废弃杆、管、箱等设施，所有权人或者管理者应当", "拆除", .timely, none⟩
theorem rule_55eb2ab81a46_14 (e : Evidence) :
    review check_55eb2ab81a46_14 e = .met ↔ fulfilled check_55eb2ab81a46_14 e :=
  met_iff check_55eb2ab81a46_14 e
example : tests check_55eb2ab81a46_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
