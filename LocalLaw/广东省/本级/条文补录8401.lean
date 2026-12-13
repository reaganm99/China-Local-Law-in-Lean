import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责本辖区公共文化设施的日常管理，
属地管辖及办理职责核对
-/
def check_984b277318d8_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .ordinary, some "本辖区", "公共文化设施的日常管理"⟩
theorem rule_984b277318d8_6 (e : Evidence) :
    review check_984b277318d8_6 e = .responsible ↔ withinRemit check_984b277318d8_6 e :=
  responsible_iff check_984b277318d8_6 e
example : tests check_984b277318d8_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第九条（节选）　乡镇人民政府、街道办事处负责本辖区爱国卫生工作。
属地管辖及办理职责核对
-/
def check_27e71cb82a11_9 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .ordinary, some "本辖区", "爱国卫生工作"⟩
theorem rule_27e71cb82a11_9 (e : Evidence) :
    review check_27e71cb82a11_9 e = .responsible ↔ withinRemit check_27e71cb82a11_9 e :=
  responsible_iff check_27e71cb82a11_9 e
example : tests check_27e71cb82a11_9 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
