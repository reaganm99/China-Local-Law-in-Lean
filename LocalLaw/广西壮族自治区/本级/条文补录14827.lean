import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五条（节选）　燃气管理部门所属燃气行业机构具体负责与燃气相关的事务性、服务性工作。
机构职责及分工核对
-/
def check_b298f7706940_5 : Rule :=
  ⟨"燃气管理部门所属燃气行业机构", .specific, none, "与燃气相关的事务性、服务性工作"⟩
theorem rule_b298f7706940_5 (e : Evidence) :
    review check_b298f7706940_5 e = .responsible ↔ withinRemit check_b298f7706940_5 e :=
  responsible_iff check_b298f7706940_5 e
example : tests check_b298f7706940_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
