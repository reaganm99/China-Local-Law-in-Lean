import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第四条（节选）　市、县(市、区)人民政府负责本行政区域内历史建筑和历史文化街区的保护管理，
属地管辖及办理职责核对
-/
def check_082a4fa46c50_4 : Rule :=
  ⟨"市、县(市、区)人民政府", .ordinary, some "本行政区域内", "历史建筑和历史文化街区的保护管理"⟩
theorem rule_082a4fa46c50_4 (e : Evidence) :
    review check_082a4fa46c50_4 e = .responsible ↔ withinRemit check_082a4fa46c50_4 e :=
  responsible_iff check_082a4fa46c50_4 e
example : tests check_082a4fa46c50_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
