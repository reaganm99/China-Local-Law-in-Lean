import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十六条（节选）　对破损围栏、界桩等设施应当及时进行更新。
履行时间限定核对
-/
def check_7ff6ed31e8b0_16 : Rule :=
  ⟨"对破损围栏、界桩等设施应当", "进行更新", .timely, none⟩
theorem rule_7ff6ed31e8b0_16 (e : Evidence) :
    review check_7ff6ed31e8b0_16 e = .met ↔ fulfilled check_7ff6ed31e8b0_16 e :=
  met_iff check_7ff6ed31e8b0_16 e
example : tests check_7ff6ed31e8b0_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
