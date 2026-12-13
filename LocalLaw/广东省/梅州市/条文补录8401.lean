import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第五条（节选）　镇人民政府、街道办事处负责本辖区内客家围龙屋的保护工作，
属地管辖及办理职责核对
-/
def check_45641bf89798_5 : Rule :=
  ⟨"镇人民政府、街道办事处", .ordinary, some "本辖区内", "客家围龙屋的保护工作"⟩
theorem rule_45641bf89798_5 (e : Evidence) :
    review check_45641bf89798_5 e = .responsible ↔ withinRemit check_45641bf89798_5 e :=
  responsible_iff check_45641bf89798_5 e
example : tests check_45641bf89798_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
