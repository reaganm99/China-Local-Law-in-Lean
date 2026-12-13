import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第四十二条（节选）　选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
履行时间限定核对
-/
def check_d2e74a1f21c2_42 : Rule :=
  ⟨"选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当", "依法调查处理", .timely, none⟩
theorem rule_d2e74a1f21c2_42 (e : Evidence) :
    review check_d2e74a1f21c2_42 e = .met ↔ fulfilled check_d2e74a1f21c2_42 e :=
  met_iff check_d2e74a1f21c2_42 e
example : tests check_d2e74a1f21c2_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
