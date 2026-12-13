import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十一条（节选）　已损坏或者不能保证邮件安全的信报箱（信报箱间、群、亭），产权所有人或者管理单位应当及时维修或者更换。
履行时间限定核对
-/
def check_e6384622f691_11 : Rule :=
  ⟨"已损坏或者不能保证邮件安全的信报箱（信报箱间、群、亭），产权所有人或者管理单位应当", "维修或者更换", .timely, none⟩
theorem rule_e6384622f691_11 (e : Evidence) :
    review check_e6384622f691_11 e = .met ↔ fulfilled check_e6384622f691_11 e :=
  met_iff check_e6384622f691_11 e
example : tests check_e6384622f691_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
