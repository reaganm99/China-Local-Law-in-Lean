import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十七条（节选）　铁路食品安全监督管理机构具体负责铁路运营食品安全的监督管理工作，
机构职责及分工核对
-/
def check_643007594580_47 : Rule :=
  ⟨"铁路食品安全监督管理机构", .specific, none, "铁路运营食品安全的监督管理工作"⟩
theorem rule_643007594580_47 (e : Evidence) :
    review check_643007594580_47 e = .responsible ↔ withinRemit check_643007594580_47 e :=
  responsible_iff check_643007594580_47 e
example : tests check_643007594580_47 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
