import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第四十三条（节选）　灾害消除后，在公园避灾避险的居民应当及时撤出，
履行时间限定核对
-/
def check_91a3e2e534f7_43 : Rule :=
  ⟨"灾害消除后，在公园避灾避险的居民应当", "撤出", .timely, none⟩
theorem rule_91a3e2e534f7_43 (e : Evidence) :
    review check_91a3e2e534f7_43 e = .met ↔ fulfilled check_91a3e2e534f7_43 e :=
  met_iff check_91a3e2e534f7_43 e
example : tests check_91a3e2e534f7_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十八条（节选）　遇有危及文物安全的重大险情，不可移动文物的所有权人、管理人、使用权人应当及时采取措施消除险情，
履行时间限定核对
-/
def check_606fdc3be4c2_38 : Rule :=
  ⟨"遇有危及文物安全的重大险情，不可移动文物的所有权人、管理人、使用权人应当", "采取措施消除险情", .timely, none⟩
theorem rule_606fdc3be4c2_38 (e : Evidence) :
    review check_606fdc3be4c2_38 e = .met ↔ fulfilled check_606fdc3be4c2_38 e :=
  met_iff check_606fdc3be4c2_38 e
example : tests check_606fdc3be4c2_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十六条（节选）　市、区、主城区以外的镇人民政府应当定期向本级人民代表大会常务委员会或者镇人民代表大会报告城乡规划的实施情况，
履行时间限定核对
-/
def check_bfbbf9ab7d58_66 : Rule :=
  ⟨"市、区、主城区以外的镇人民政府应当", "向本级人民代表大会常务委员会或者镇人民代表大会报告城乡规划的实施情况", .periodic, none⟩
theorem rule_bfbbf9ab7d58_66 (e : Evidence) :
    review check_bfbbf9ab7d58_66 e = .met ↔ fulfilled check_bfbbf9ab7d58_66 e :=
  met_iff check_bfbbf9ab7d58_66 e
example : tests check_bfbbf9ab7d58_66 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
