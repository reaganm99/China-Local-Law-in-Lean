import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第二十四条（节选）　职能部门发现破坏西溪河岸线保护的行为或者接到有关举报，应当及时处理；
履行时间限定核对
-/
def check_35c5acb87b53_24 : Rule :=
  ⟨"职能部门发现破坏西溪河岸线保护的行为或者接到有关举报，应当", "处理", .timely, none⟩
theorem rule_35c5acb87b53_24 (e : Evidence) :
    review check_35c5acb87b53_24 e = .met ↔ fulfilled check_35c5acb87b53_24 e :=
  met_iff check_35c5acb87b53_24 e
example : tests check_35c5acb87b53_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
