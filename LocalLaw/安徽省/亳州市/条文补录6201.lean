import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十六条（节选）　产权所有者或者管理者应当定期检查，
履行时间限定核对
-/
def check_ba2e2f132241_16 : Rule :=
  ⟨"产权所有者或者管理者应当", "检查", .periodic, none⟩
theorem rule_ba2e2f132241_16 (e : Evidence) :
    review check_ba2e2f132241_16 e = .met ↔ fulfilled check_ba2e2f132241_16 e :=
  met_iff check_ba2e2f132241_16 e
example : tests check_ba2e2f132241_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十二条（节选）　旧城区改造中，应当优先规划建设公园绿地。
履行方式限定核对
-/
def check_cf94f0279985_12 : Rule :=
  ⟨"旧城区改造中，应当", "规划建设公园绿地", .priority, none⟩
theorem rule_cf94f0279985_12 (e : Evidence) :
    review check_cf94f0279985_12 e = .met ↔ fulfilled check_cf94f0279985_12 e :=
  met_iff check_cf94f0279985_12 e
example : tests check_cf94f0279985_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
