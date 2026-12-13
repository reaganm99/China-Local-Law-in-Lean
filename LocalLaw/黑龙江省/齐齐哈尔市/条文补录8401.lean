import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第五条（节选）　市、县（市）、区水行政主管部门负责本行政区域内水资源的统一管理和监督工作，
属地管辖及办理职责核对
-/
def check_a63113e4cea6_5 : Rule :=
  ⟨"市、县（市）、区水行政主管部门", .ordinary, some "本行政区域内", "水资源的统一管理和监督工作"⟩
theorem rule_a63113e4cea6_5 (e : Evidence) :
    review check_a63113e4cea6_5 e = .responsible ↔ withinRemit check_a63113e4cea6_5 e :=
  responsible_iff check_a63113e4cea6_5 e
example : tests check_a63113e4cea6_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
