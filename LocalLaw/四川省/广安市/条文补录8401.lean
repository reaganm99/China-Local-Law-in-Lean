import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第五条（节选）　市、县级精神文明建设指导机构的办事机构具体负责本行政区域内文明行为促进的规划实施、指导协调、督促检查等工作。
属地管辖及办理职责核对
-/
def check_f7999c9f8478_5 : Rule :=
  ⟨"市、县级精神文明建设指导机构的办事机构", .specific, some "本行政区域内", "文明行为促进的规划实施、指导协调、督促检查等工作"⟩
theorem rule_f7999c9f8478_5 (e : Evidence) :
    review check_f7999c9f8478_5 e = .responsible ↔ withinRemit check_f7999c9f8478_5 e :=
  responsible_iff check_f7999c9f8478_5 e
example : tests check_f7999c9f8478_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
