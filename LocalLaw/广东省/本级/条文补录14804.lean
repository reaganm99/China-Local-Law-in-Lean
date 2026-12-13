import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第十条（节选）　不属于本部门职责的，应当及时移送有权处理的部门。
履行时间限定核对
-/
def check_1f6be3fb7d81_10 : Rule :=
  ⟨"不属于本部门职责的，应当", "移送有权处理的部门", .timely, none⟩
theorem rule_1f6be3fb7d81_10 (e : Evidence) :
    review check_1f6be3fb7d81_10 e = .met ↔ fulfilled check_1f6be3fb7d81_10 e :=
  met_iff check_1f6be3fb7d81_10 e
example : tests check_1f6be3fb7d81_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
