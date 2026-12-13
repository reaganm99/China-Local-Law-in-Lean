import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处具体负责本辖区内农作物秸秆露天禁烧和利用工作，
属地管辖及办理职责核对
-/
def check_16ae6e7e3757_9 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .specific, some "本辖区内", "农作物秸秆露天禁烧和利用工作"⟩
theorem rule_16ae6e7e3757_9 (e : Evidence) :
    review check_16ae6e7e3757_9 e = .responsible ↔ withinRemit check_16ae6e7e3757_9 e :=
  responsible_iff check_16ae6e7e3757_9 e
example : tests check_16ae6e7e3757_9 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
