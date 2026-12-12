import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十四条（节选）　旧城区的改建，应当优先规划建设公园绿地。
履行方式限定核对
-/
def check_49cd2bc0ffd3_14 : Rule :=
  ⟨"旧城区的改建，应当", "规划建设公园绿地", .priority, none⟩
theorem rule_49cd2bc0ffd3_14 (e : Evidence) :
    review check_49cd2bc0ffd3_14 e = .met ↔ fulfilled check_49cd2bc0ffd3_14 e :=
  met_iff check_49cd2bc0ffd3_14 e
example : tests check_49cd2bc0ffd3_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
