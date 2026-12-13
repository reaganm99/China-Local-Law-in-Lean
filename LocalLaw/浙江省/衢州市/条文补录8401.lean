import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第四条（节选）　市、县（市、区）精神文明建设委员会办事机构，具体负责本行政区域内文明行为促进工作的指导协调和督促检查。
属地管辖及办理职责核对
-/
def check_96feec3a0e45_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设委员会办事机构", .specific, some "本行政区域内", "文明行为促进工作的指导协调和督促检查"⟩
theorem rule_96feec3a0e45_4 (e : Evidence) :
    review check_96feec3a0e45_4 e = .responsible ↔ withinRemit check_96feec3a0e45_4 e :=
  responsible_iff check_96feec3a0e45_4 e
example : tests check_96feec3a0e45_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
