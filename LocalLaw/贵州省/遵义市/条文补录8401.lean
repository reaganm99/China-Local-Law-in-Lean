import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第二条（节选）　市、县级精神文明建设指导委员会负责本辖区内城市文明建设工作。
属地管辖及办理职责核对
-/
def check_8df35d46570e_2 : Rule :=
  ⟨"市、县级精神文明建设指导委员会", .ordinary, some "本辖区内", "城市文明建设工作"⟩
theorem rule_8df35d46570e_2 (e : Evidence) :
    review check_8df35d46570e_2 e = .responsible ↔ withinRemit check_8df35d46570e_2 e :=
  responsible_iff check_8df35d46570e_2 e
example : tests check_8df35d46570e_2 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
