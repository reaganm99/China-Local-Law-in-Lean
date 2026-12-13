import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十五条（节选）　市、县两级农业农村、林业、市场监督管理部门分别负责各自行业管理领域建立档案、台账的检查指导，
机构职责及分工核对
-/
def check_85df2b7f3237_35 : Rule :=
  ⟨"市、县两级农业农村、林业、市场监督管理部门", .division, none, "各自行业管理领域建立档案、台账的检查指导"⟩
theorem rule_85df2b7f3237_35 (e : Evidence) :
    review check_85df2b7f3237_35 e = .responsible ↔ withinRemit check_85df2b7f3237_35 e :=
  responsible_iff check_85df2b7f3237_35 e
example : tests check_85df2b7f3237_35 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
