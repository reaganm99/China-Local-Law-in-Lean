import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十九条（节选）　直接为顾客提供服务的人员、从事接触直接入口食品工作的人员，应当每年进行健康检查，
履行时间限定核对
-/
def check_1a0c1522651b_19 : Rule :=
  ⟨"直接为顾客提供服务的人员、从事接触直接入口食品工作的人员，应当", "进行健康检查", .annual, none⟩
theorem rule_1a0c1522651b_19 (e : Evidence) :
    review check_1a0c1522651b_19 e = .met ↔ fulfilled check_1a0c1522651b_19 e :=
  met_iff check_1a0c1522651b_19 e
example : tests check_1a0c1522651b_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
