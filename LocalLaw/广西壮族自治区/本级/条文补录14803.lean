import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十六条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
履行时间限定核对
-/
def check_d618a471594d_56 : Rule :=
  ⟨"主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当", "依法调查处理", .timely, none⟩
theorem rule_d618a471594d_56 (e : Evidence) :
    review check_d618a471594d_56 e = .met ↔ fulfilled check_d618a471594d_56 e :=
  met_iff check_d618a471594d_56 e
example : tests check_d618a471594d_56 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
