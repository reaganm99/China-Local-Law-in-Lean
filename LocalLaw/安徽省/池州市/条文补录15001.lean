import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第四十八条（节选）　物业管理区域内，占用共有道路或者其他场地用于停放车辆的车位，属于业主共有，应当优先供给业主、物业使用人使用。
履行方式限定核对
-/
def check_d5f2004d02a6_48 : Rule :=
  ⟨"物业管理区域内，占用共有道路或者其他场地用于停放车辆的车位，属于业主共有，应当", "供给业主、物业使用人使用", .priority, none⟩
theorem rule_d5f2004d02a6_48 (e : Evidence) :
    review check_d5f2004d02a6_48 e = .met ↔ fulfilled check_d5f2004d02a6_48 e :=
  met_iff check_d5f2004d02a6_48 e
example : tests check_d5f2004d02a6_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
