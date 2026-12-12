import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十五条（节选）　不可移动的石油工业遗产转让、抵押的，或者管理人发生变化的，所有权人应当及时报工业和信息化主管部门备案。
履行时间限定核对
-/
def check_14f25fe57614_25 : Rule :=
  ⟨"不可移动的石油工业遗产转让、抵押的，或者管理人发生变化的，所有权人应当", "报工业和信息化主管部门备案", .timely, none⟩
theorem rule_14f25fe57614_25 (e : Evidence) :
    review check_14f25fe57614_25 e = .met ↔ fulfilled check_14f25fe57614_25 e :=
  met_iff check_14f25fe57614_25 e
example : tests check_14f25fe57614_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
