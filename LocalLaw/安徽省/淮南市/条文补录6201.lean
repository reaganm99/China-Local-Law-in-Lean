import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第十二条（节选）　电梯遭受水浸、火灾、雷击、地震等灾害的，电梯使用单位应当立即停用电梯，
履行时间限定核对
-/
def check_36bb9d6bc32e_12 : Rule :=
  ⟨"电梯遭受水浸、火灾、雷击、地震等灾害的，电梯使用单位应当", "停用电梯", .immediate, none⟩
theorem rule_36bb9d6bc32e_12 (e : Evidence) :
    review check_36bb9d6bc32e_12 e = .met ↔ fulfilled check_36bb9d6bc32e_12 e :=
  met_iff check_36bb9d6bc32e_12 e
example : tests check_36bb9d6bc32e_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
