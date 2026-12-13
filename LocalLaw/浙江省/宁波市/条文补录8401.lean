import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五条（节选）　市和区（县、市）科技主管部门负责本行政区域内科技创新工作的指导协调、服务保障和监督管理，
属地管辖及办理职责核对
-/
def check_934c12544aa9_5 : Rule :=
  ⟨"市和区（县、市）科技主管部门", .ordinary, some "本行政区域内", "科技创新工作的指导协调、服务保障和监督管理"⟩
theorem rule_934c12544aa9_5 (e : Evidence) :
    review check_934c12544aa9_5 e = .responsible ↔ withinRemit check_934c12544aa9_5 e :=
  responsible_iff check_934c12544aa9_5 e
example : tests check_934c12544aa9_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
