import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十三条（节选）　对慈善事业作出较大贡献的自然人，其本人或者家庭生活遇到困难需要救助时，当地民政部门和开展慈善活动的组织在同等条件下应当优先救助。
履行方式限定核对
-/
def check_34afc8529bbb_23 : Rule :=
  ⟨"对慈善事业作出较大贡献的自然人，其本人或者家庭生活遇到困难需要救助时，当地民政部门和开展慈善活动的组织在同等条件下应当", "救助", .priority, none⟩
theorem rule_34afc8529bbb_23 (e : Evidence) :
    review check_34afc8529bbb_23 e = .met ↔ fulfilled check_34afc8529bbb_23 e :=
  met_iff check_34afc8529bbb_23 e
example : tests check_34afc8529bbb_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
