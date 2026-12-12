import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第十七条（节选）　出现污损的，所有权人或者管理人应当及时保洁、修复或者更换。
履行时间限定核对
-/
def check_7e1e9b627027_17 : Rule :=
  ⟨"出现污损的，所有权人或者管理人应当", "保洁、修复或者更换", .timely, none⟩
theorem rule_7e1e9b627027_17 (e : Evidence) :
    review check_7e1e9b627027_17 e = .met ↔ fulfilled check_7e1e9b627027_17 e :=
  met_iff check_7e1e9b627027_17 e
example : tests check_7e1e9b627027_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
