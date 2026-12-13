import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十四条（节选）　禁牧区的乡（镇）人民政府、街道办事处具体负责禁牧实施工作。
机构职责及分工核对
-/
def check_3a6084630615_14 : Rule :=
  ⟨"禁牧区的乡（镇）人民政府、街道办事处", .specific, none, "禁牧实施工作"⟩
theorem rule_3a6084630615_14 (e : Evidence) :
    review check_3a6084630615_14 e = .responsible ↔ withinRemit check_3a6084630615_14 e :=
  responsible_iff check_3a6084630615_14 e
example : tests check_3a6084630615_14 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
