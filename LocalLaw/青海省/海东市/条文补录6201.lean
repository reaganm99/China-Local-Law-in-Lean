import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十六条（节选）　传统村落内新建、改建建筑以及配套设施应当优先采用传统材料与工艺，
履行方式限定核对
-/
def check_63da0db82e1a_16 : Rule :=
  ⟨"传统村落内新建、改建建筑以及配套设施应当", "采用传统材料与工艺", .priority, none⟩
theorem rule_63da0db82e1a_16 (e : Evidence) :
    review check_63da0db82e1a_16 e = .met ↔ fulfilled check_63da0db82e1a_16 e :=
  met_iff check_63da0db82e1a_16 e
example : tests check_63da0db82e1a_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十七条（节选）　地质灾害预报发布后，广播、电视、网络服务提供者、电信运营商等应当及时、准确播发预报信息。
履行双限定核对
-/
def check_90613f378254_17 : Rule :=
  ⟨"地质灾害预报发布后，广播、电视、网络服务提供者、电信运营商等应当", "播发预报信息", .timely, (some .accurate)⟩
theorem rule_90613f378254_17 (e : Evidence) :
    review check_90613f378254_17 e = .met ↔ fulfilled check_90613f378254_17 e :=
  met_iff check_90613f378254_17 e
example : tests check_90613f378254_17 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
