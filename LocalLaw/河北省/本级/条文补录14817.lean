import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第四条（节选）　各级盐业行政部门具体负责碘盐加工、调拨和销售的监督管理；
机构职责及分工核对
-/
def check_47ccbc2a936c_4 : Rule :=
  ⟨"各级盐业行政部门", .specific, none, "碘盐加工、调拨和销售的监督管理"⟩
theorem rule_47ccbc2a936c_4 (e : Evidence) :
    review check_47ccbc2a936c_4 e = .responsible ↔ withinRemit check_47ccbc2a936c_4 e :=
  responsible_iff check_47ccbc2a936c_4 e
example : tests check_47ccbc2a936c_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
