import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第五条（节选）　市、县（市）人民政府公共资源交易监督管理委员会，负责本行政区域内公共资源交易重大问题、重要事项的协调和指导工作。
属地管辖及办理职责核对
-/
def check_8d9ba4f5e1fb_5 : Rule :=
  ⟨"市、县（市）人民政府公共资源交易监督管理委员会", .ordinary, some "本行政区域内", "公共资源交易重大问题、重要事项的协调和指导工作"⟩
theorem rule_8d9ba4f5e1fb_5 (e : Evidence) :
    review check_8d9ba4f5e1fb_5 e = .responsible ↔ withinRemit check_8d9ba4f5e1fb_5 e :=
  responsible_iff check_8d9ba4f5e1fb_5 e
example : tests check_8d9ba4f5e1fb_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第五条（节选）　市、县（市）区人民政府有关部门按照职责分工，负责本行政区域内水资源开发、利用、节约和保护的有关工作。
属地管辖及办理职责核对
-/
def check_c6737056e579_5 : Rule :=
  ⟨"市、县（市）区人民政府有关部门", .division, some "本行政区域内", "水资源开发、利用、节约和保护的有关工作"⟩
theorem rule_c6737056e579_5 (e : Evidence) :
    review check_c6737056e579_5 e = .responsible ↔ withinRemit check_c6737056e579_5 e :=
  responsible_iff check_c6737056e579_5 e
example : tests check_c6737056e579_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
