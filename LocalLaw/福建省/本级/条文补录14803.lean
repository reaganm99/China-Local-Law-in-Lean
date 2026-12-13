import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第十三条（节选）　未成年人的父母或者其他监护人发现未成年人有不良行为的，应当及时制止、规劝并加强管教，
履行时间限定核对
-/
def check_9e5c80193a1b_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人发现未成年人有不良行为的，应当", "制止、规劝并加强管教", .timely, none⟩
theorem rule_9e5c80193a1b_13 (e : Evidence) :
    review check_9e5c80193a1b_13 e = .met ↔ fulfilled check_9e5c80193a1b_13 e :=
  met_iff check_9e5c80193a1b_13 e
example : tests check_9e5c80193a1b_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
