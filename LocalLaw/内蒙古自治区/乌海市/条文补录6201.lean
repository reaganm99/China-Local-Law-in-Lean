import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第十五条（节选）　国家机关、事业单位、国有企业应当优先采购可降解材料制品，
履行方式限定核对
-/
def check_e23b1d2ad508_15 : Rule :=
  ⟨"国家机关、事业单位、国有企业应当", "采购可降解材料制品", .priority, none⟩
theorem rule_e23b1d2ad508_15 (e : Evidence) :
    review check_e23b1d2ad508_15 e = .met ↔ fulfilled check_e23b1d2ad508_15 e :=
  met_iff check_e23b1d2ad508_15 e
example : tests check_e23b1d2ad508_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
