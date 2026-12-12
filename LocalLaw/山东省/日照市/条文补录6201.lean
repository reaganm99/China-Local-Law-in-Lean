import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十一条（节选）　事件消除后，避险人员应当及时撤出，
履行时间限定核对
-/
def check_d3134a3c0314_31 : Rule :=
  ⟨"事件消除后，避险人员应当", "撤出", .timely, none⟩
theorem rule_d3134a3c0314_31 (e : Evidence) :
    review check_d3134a3c0314_31 e = .met ↔ fulfilled check_d3134a3c0314_31 e :=
  met_iff check_d3134a3c0314_31 e
example : tests check_d3134a3c0314_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
