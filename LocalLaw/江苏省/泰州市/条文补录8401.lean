import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第五条（节选）　市、县级市（区）电力行政管理部门负责本行政区域内电力保护的监督管理工作，
属地管辖及办理职责核对
-/
def check_60f694c8ea35_5 : Rule :=
  ⟨"市、县级市（区）电力行政管理部门", .ordinary, some "本行政区域内", "电力保护的监督管理工作"⟩
theorem rule_60f694c8ea35_5 (e : Evidence) :
    review check_60f694c8ea35_5 e = .responsible ↔ withinRemit check_60f694c8ea35_5 e :=
  responsible_iff check_60f694c8ea35_5 e
example : tests check_60f694c8ea35_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
