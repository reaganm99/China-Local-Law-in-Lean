import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第六条（节选）　省级民族古籍整理机构按照职责分工负责相关民族古籍工作。
机构职责及分工核对
-/
def check_6e8a1f28d88d_6 : Rule :=
  ⟨"省级民族古籍整理机构", .division, none, "相关民族古籍工作"⟩
theorem rule_6e8a1f28d88d_6 (e : Evidence) :
    review check_6e8a1f28d88d_6 e = .responsible ↔ withinRemit check_6e8a1f28d88d_6 e :=
  responsible_iff check_6e8a1f28d88d_6 e
example : tests check_6e8a1f28d88d_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
