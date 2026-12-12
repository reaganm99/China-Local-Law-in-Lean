import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十五条（节选）　对新发现的革命遗址或者需要升级保护的革命遗址和纪念设施，文物主管部门、烈士褒扬主管部门应当及时研究，
履行时间限定核对
-/
def check_5af94f86c7f5_15 : Rule :=
  ⟨"对新发现的革命遗址或者需要升级保护的革命遗址和纪念设施，文物主管部门、烈士褒扬主管部门应当", "研究", .timely, none⟩
theorem rule_5af94f86c7f5_15 (e : Evidence) :
    review check_5af94f86c7f5_15 e = .met ↔ fulfilled check_5af94f86c7f5_15 e :=
  met_iff check_5af94f86c7f5_15 e
example : tests check_5af94f86c7f5_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
