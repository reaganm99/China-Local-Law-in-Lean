import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十六条（节选）　旧城区改造中，应当优先规划建设公园绿地。
履行方式限定核对
-/
def check_846c0842bf23_16 : Rule :=
  ⟨"旧城区改造中，应当", "规划建设公园绿地", .priority, none⟩
theorem rule_846c0842bf23_16 (e : Evidence) :
    review check_846c0842bf23_16 e = .met ↔ fulfilled check_846c0842bf23_16 e :=
  met_iff check_846c0842bf23_16 e
example : tests check_846c0842bf23_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
