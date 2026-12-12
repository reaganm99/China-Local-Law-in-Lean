import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第十六条（节选）　业主委员会委员空缺时，应当及时增补，
履行时间限定核对
-/
def check_a5538cdc7801_16 : Rule :=
  ⟨"业主委员会委员空缺时，应当", "增补", .timely, none⟩
theorem rule_a5538cdc7801_16 (e : Evidence) :
    review check_a5538cdc7801_16 e = .met ↔ fulfilled check_a5538cdc7801_16 e :=
  met_iff check_a5538cdc7801_16 e
example : tests check_a5538cdc7801_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
