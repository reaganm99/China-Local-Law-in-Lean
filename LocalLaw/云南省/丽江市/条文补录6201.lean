import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二十六条（节选）　饲养犬只或者其他动物，应当定期免疫，
履行时间限定核对
-/
def check_66e083786c55_26 : Rule :=
  ⟨"饲养犬只或者其他动物，应当", "免疫", .periodic, none⟩
theorem rule_66e083786c55_26 (e : Evidence) :
    review check_66e083786c55_26 e = .met ↔ fulfilled check_66e083786c55_26 e :=
  met_iff check_66e083786c55_26 e
example : tests check_66e083786c55_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
