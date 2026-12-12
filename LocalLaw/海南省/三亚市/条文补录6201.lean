import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十条（节选）　教育用地资源扩展受限区域的中小学校、幼儿园周边闲置或者待开发的土地，应当优先规划为教育用地。
履行方式限定核对
-/
def check_b5a4d57e07a4_10 : Rule :=
  ⟨"教育用地资源扩展受限区域的中小学校、幼儿园周边闲置或者待开发的土地，应当", "规划为教育用地", .priority, none⟩
theorem rule_b5a4d57e07a4_10 (e : Evidence) :
    review check_b5a4d57e07a4_10 e = .met ↔ fulfilled check_b5a4d57e07a4_10 e :=
  met_iff check_b5a4d57e07a4_10 e
example : tests check_b5a4d57e07a4_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
