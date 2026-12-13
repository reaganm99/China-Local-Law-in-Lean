import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十四条（节选）　归侨、侨眷职工可委托其国内亲友代办以上事宜，但应当每年向有关部门提交生存证明。
履行时间限定核对
-/
def check_0bada2df6129_24 : Rule :=
  ⟨"归侨、侨眷职工可委托其国内亲友代办以上事宜，但应当", "向有关部门提交生存证明", .annual, none⟩
theorem rule_0bada2df6129_24 (e : Evidence) :
    review check_0bada2df6129_24 e = .met ↔ fulfilled check_0bada2df6129_24 e :=
  met_iff check_0bada2df6129_24 e
example : tests check_0bada2df6129_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当及时将委托照护情况书面告知未成年人所在学校、幼儿园和实际居住地的居民委员会、村民委员会，
履行时间限定核对
-/
def check_48f5db816f89_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "将委托照护情况书面告知未成年人所在学校、幼儿园和实际居住地的居民委员会、村民委员会", .timely, none⟩
theorem rule_48f5db816f89_12 (e : Evidence) :
    review check_48f5db816f89_12 e = .met ↔ fulfilled check_48f5db816f89_12 e :=
  met_iff check_48f5db816f89_12 e
example : tests check_48f5db816f89_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
