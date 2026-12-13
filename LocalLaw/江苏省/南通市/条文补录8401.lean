import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第五条（节选）　市、县（市、区）精神文明建设指导委员会工作机构具体负责文明行为促进工作的计划拟订、组织协调、典型选树、业务指导和督促检查等工作。
机构职责及分工核对
-/
def check_1aff33edb91e_5 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会工作机构", .specific, none, "文明行为促进工作的计划拟订、组织协调、典型选树、业务指导和督促检查等工作"⟩
theorem rule_1aff33edb91e_5 (e : Evidence) :
    review check_1aff33edb91e_5 e = .responsible ↔ withinRemit check_1aff33edb91e_5 e :=
  responsible_iff check_1aff33edb91e_5 e
example : tests check_1aff33edb91e_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
