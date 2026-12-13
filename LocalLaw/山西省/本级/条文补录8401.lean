import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第五条（节选）　设区的市、县级人民政府有关部门按照职责分工负责湿地保护、修复、管理有关工作。
机构职责及分工核对
-/
def check_fc7b5e9e58a3_5 : Rule :=
  ⟨"设区的市、县级人民政府有关部门", .division, none, "湿地保护、修复、管理有关工作"⟩
theorem rule_fc7b5e9e58a3_5 (e : Evidence) :
    review check_fc7b5e9e58a3_5 e = .responsible ↔ withinRemit check_fc7b5e9e58a3_5 e :=
  responsible_iff check_fc7b5e9e58a3_5 e
example : tests check_fc7b5e9e58a3_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
