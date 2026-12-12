import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二十三条（节选）　需拆迁中小学校、幼儿园的，新建的中小学校、幼儿园应当优先在原设施就近选址建设。
履行方式限定核对
-/
def check_e347f538f52d_23 : Rule :=
  ⟨"需拆迁中小学校、幼儿园的，新建的中小学校、幼儿园应当", "在原设施就近选址建设", .priority, none⟩
theorem rule_e347f538f52d_23 (e : Evidence) :
    review check_e347f538f52d_23 e = .met ↔ fulfilled check_e347f538f52d_23 e :=
  met_iff check_e347f538f52d_23 e
example : tests check_e347f538f52d_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
