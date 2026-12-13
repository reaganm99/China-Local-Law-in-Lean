import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四条（节选）　榕城区中山、西马街道办事处负责本辖区内揭阳古城的日常保护工作。
属地管辖及办理职责核对
-/
def check_be9b879c95b4_4 : Rule :=
  ⟨"榕城区中山、西马街道办事处", .ordinary, some "本辖区内", "揭阳古城的日常保护工作"⟩
theorem rule_be9b879c95b4_4 (e : Evidence) :
    review check_be9b879c95b4_4 e = .responsible ↔ withinRemit check_be9b879c95b4_4 e :=
  responsible_iff check_be9b879c95b4_4 e
example : tests check_be9b879c95b4_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
