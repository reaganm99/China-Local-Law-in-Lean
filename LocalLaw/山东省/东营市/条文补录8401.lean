import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第十一条（节选）　乡镇人民政府、街道办事处负责本辖区爱国卫生工作，
属地管辖及办理职责核对
-/
def check_43baf589ed49_11 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .ordinary, some "本辖区", "爱国卫生工作"⟩
theorem rule_43baf589ed49_11 (e : Evidence) :
    review check_43baf589ed49_11 e = .responsible ↔ withinRemit check_43baf589ed49_11 e :=
  responsible_iff check_43baf589ed49_11 e
example : tests check_43baf589ed49_11 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
