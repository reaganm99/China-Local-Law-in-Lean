import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十六条（节选）　化粪池应当定期清掏，
履行时间限定核对
-/
def check_d944cdefc289_36 : Rule :=
  ⟨"化粪池应当", "清掏", .periodic, none⟩
theorem rule_d944cdefc289_36 (e : Evidence) :
    review check_d944cdefc289_36 e = .met ↔ fulfilled check_d944cdefc289_36 e :=
  met_iff check_d944cdefc289_36 e
example : tests check_d944cdefc289_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
