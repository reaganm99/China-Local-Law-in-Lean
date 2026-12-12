import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十五条（节选）　根据法律、行政法规制定、修改、废止的情况，或者法规执法检查、立法后评估的情况，或者常务委员会工作机构的建议，常务委员会应当及时组织对部分法规进行集中修改、废止。
履行时间限定核对
-/
def check_93fd6904b1ab_65 : Rule :=
  ⟨"根据法律、行政法规制定、修改、废止的情况，或者法规执法检查、立法后评估的情况，或者常务委员会工作机构的建议，常务委员会应当", "组织对部分法规进行集中修改、废止", .timely, none⟩
theorem rule_93fd6904b1ab_65 (e : Evidence) :
    review check_93fd6904b1ab_65 e = .met ↔ fulfilled check_93fd6904b1ab_65 e :=
  met_iff check_93fd6904b1ab_65 e
example : tests check_93fd6904b1ab_65 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
