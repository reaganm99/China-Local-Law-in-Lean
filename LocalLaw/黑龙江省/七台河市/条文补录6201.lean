import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第三十一条（节选）　灾害或突发事件消除后，避险人员应当及时撤出，
履行时间限定核对
-/
def check_8541475737e4_31 : Rule :=
  ⟨"灾害或突发事件消除后，避险人员应当", "撤出", .timely, none⟩
theorem rule_8541475737e4_31 (e : Evidence) :
    review check_8541475737e4_31 e = .met ↔ fulfilled check_8541475737e4_31 e :=
  met_iff check_8541475737e4_31 e
example : tests check_8541475737e4_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
