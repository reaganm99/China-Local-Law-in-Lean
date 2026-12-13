import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第五条（节选）　市、县（市、区）林业管理部门具体负责湿地保护的组织、协调和监督管理工作；
机构职责及分工核对
-/
def check_b8f0e46ee953_5 : Rule :=
  ⟨"市、县（市、区）林业管理部门", .specific, none, "湿地保护的组织、协调和监督管理工作"⟩
theorem rule_b8f0e46ee953_5 (e : Evidence) :
    review check_b8f0e46ee953_5 e = .responsible ↔ withinRemit check_b8f0e46ee953_5 e :=
  responsible_iff check_b8f0e46ee953_5 e
example : tests check_b8f0e46ee953_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
