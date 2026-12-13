import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第五条（节选）　市、县级人民政府有关部门在各自职责范围内负责白洋淀上游生态环境保护工作，
机构职责及分工核对
-/
def check_78435a9a53f3_5 : Rule :=
  ⟨"市、县级人民政府有关部门", .division, none, "白洋淀上游生态环境保护工作"⟩
theorem rule_78435a9a53f3_5 (e : Evidence) :
    review check_78435a9a53f3_5 e = .responsible ↔ withinRemit check_78435a9a53f3_5 e :=
  responsible_iff check_78435a9a53f3_5 e
example : tests check_78435a9a53f3_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
