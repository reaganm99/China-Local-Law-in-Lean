import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第七十二条（节选）　根据法律、行政法规和本省地方性法规的制定、修改和废止情况，或者本市地方性法规执法检查、立法后评估的情况，或者市人民代表大会常务委员会工作机构的建议，常务委员会应当及时组织对部分地方性法规进行修改、废止。
履行时间限定核对
-/
def check_39c4f781ddd1_72 : Rule :=
  ⟨"根据法律、行政法规和本省地方性法规的制定、修改和废止情况，或者本市地方性法规执法检查、立法后评估的情况，或者市人民代表大会常务委员会工作机构的建议，常务委员会应当", "组织对部分地方性法规进行修改、废止", .timely, none⟩
theorem rule_39c4f781ddd1_72 (e : Evidence) :
    review check_39c4f781ddd1_72 e = .met ↔ fulfilled check_39c4f781ddd1_72 e :=
  met_iff check_39c4f781ddd1_72 e
example : tests check_39c4f781ddd1_72 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
