import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三条（节选）　南广河流域经济社会发展应当主动服务和融入长江经济带发展战略，
履行方式限定核对
-/
def check_3e0cae0666fa_3 : Rule :=
  ⟨"南广河流域经济社会发展应当", "服务和融入长江经济带发展战略", .proactive, none⟩
theorem rule_3e0cae0666fa_3 (e : Evidence) :
    review check_3e0cae0666fa_3 e = .met ↔ fulfilled check_3e0cae0666fa_3 e :=
  met_iff check_3e0cae0666fa_3 e
example : tests check_3e0cae0666fa_3 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第四十八条（节选）　有权执法机关应当及时将处理情况通报蜀南竹海风景名胜区管理机构。
履行时间限定核对
-/
def check_f07a1a038f03_48 : Rule :=
  ⟨"有权执法机关应当", "将处理情况通报蜀南竹海风景名胜区管理机构", .timely, none⟩
theorem rule_f07a1a038f03_48 (e : Evidence) :
    review check_f07a1a038f03_48 e = .met ↔ fulfilled check_f07a1a038f03_48 e :=
  met_iff check_f07a1a038f03_48 e
example : tests check_f07a1a038f03_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
