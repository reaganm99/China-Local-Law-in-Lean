import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第五条（节选）　镇人民政府、街道办事处负责辖区内生活垃圾管理的日常工作，
属地管辖及办理职责核对
-/
def check_ed9d801dc2e4_5 : Rule :=
  ⟨"镇人民政府、街道办事处", .ordinary, some "辖区内", "生活垃圾管理的日常工作"⟩
theorem rule_ed9d801dc2e4_5 (e : Evidence) :
    review check_ed9d801dc2e4_5 e = .responsible ↔ withinRemit check_ed9d801dc2e4_5 e :=
  responsible_iff check_ed9d801dc2e4_5 e
example : tests check_ed9d801dc2e4_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
