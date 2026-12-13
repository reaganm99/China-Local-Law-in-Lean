import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十一条（节选）　市、县（区）人民政府住房和城乡建设主管部门负责本辖区物业管理活动的监督管理，
属地管辖及办理职责核对
-/
def check_8a1feecfd901_41 : Rule :=
  ⟨"市、县（区）人民政府住房和城乡建设主管部门", .ordinary, some "本辖区", "物业管理活动的监督管理"⟩
theorem rule_8a1feecfd901_41 (e : Evidence) :
    review check_8a1feecfd901_41 e = .responsible ↔ withinRemit check_8a1feecfd901_41 e :=
  responsible_iff check_8a1feecfd901_41 e
example : tests check_8a1feecfd901_41 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
