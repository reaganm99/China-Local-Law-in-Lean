import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第四条（节选）　市、区县（市）精神文明建设指导委员会办事机构具体负责文明行为促进工作的规划、计划、指导和协调。
机构职责及分工核对
-/
def check_0f638236db51_4 : Rule :=
  ⟨"市、区县（市）精神文明建设指导委员会办事机构", .specific, none, "文明行为促进工作的规划、计划、指导和协调"⟩
theorem rule_0f638236db51_4 (e : Evidence) :
    review check_0f638236db51_4 e = .responsible ↔ withinRemit check_0f638236db51_4 e :=
  responsible_iff check_0f638236db51_4 e
example : tests check_0f638236db51_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
