import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第四条（节选）　灌区所在地的设区的市、县（市、区）人民政府水行政主管部门负责本辖区内灌区水利工程的管理，
属地管辖及办理职责核对
-/
def check_8b6d3b098901_4 : Rule :=
  ⟨"灌区所在地的设区的市、县（市、区）人民政府水行政主管部门", .ordinary, some "本辖区内", "灌区水利工程的管理"⟩
theorem rule_8b6d3b098901_4 (e : Evidence) :
    review check_8b6d3b098901_4 e = .responsible ↔ withinRemit check_8b6d3b098901_4 e :=
  responsible_iff check_8b6d3b098901_4 e
example : tests check_8b6d3b098901_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
