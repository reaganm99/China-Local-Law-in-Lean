import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第五条（节选）　市、县（市）节约用水管理机构具体负责本行政区域内节约用水的日常管理和监督工作。
属地管辖及办理职责核对
-/
def check_e0e9044255aa_5 : Rule :=
  ⟨"市、县（市）节约用水管理机构", .specific, some "本行政区域内", "节约用水的日常管理和监督工作"⟩
theorem rule_e0e9044255aa_5 (e : Evidence) :
    review check_e0e9044255aa_5 e = .responsible ↔ withinRemit check_e0e9044255aa_5 e :=
  responsible_iff check_e0e9044255aa_5 e
example : tests check_e0e9044255aa_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
