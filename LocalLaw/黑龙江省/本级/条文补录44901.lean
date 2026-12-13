import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十八条（节选）　禁止在航运枢纽、船闸、引航道过渡段上下游各一千米范围内从事爆破、取土。
航运设施周边取土禁令
-/
-- 航运设施周边取土禁令。只核对列举三类设施上下游各一千米范围，距离按整米计。
def waterwaySoilRemoval_05babb19b552_18 (navigationHub lockGate approachTransition takingSoil : Bool) (metres : Nat) : Bool :=
  (navigationHub || lockGate || approachTransition) && takingSoil && decide (metres ≤ 1000)
theorem rule_05babb19b552_18 : waterwaySoilRemoval_05babb19b552_18 true false false true 1000 = true ∧ waterwaySoilRemoval_05babb19b552_18 true false false true 1001 = false := by decide
example : waterwaySoilRemoval_05babb19b552_18 true false false true 1000 = true := by decide
example : waterwaySoilRemoval_05babb19b552_18 false true false true 1 = true := by decide
example : waterwaySoilRemoval_05babb19b552_18 false false true true 1000 = true := by decide
example : waterwaySoilRemoval_05babb19b552_18 true false false true 1001 = false := by decide
example : waterwaySoilRemoval_05babb19b552_18 false false false true 2 = false := by decide
example : waterwaySoilRemoval_05babb19b552_18 true false false false 100 = false := by decide

end LocalLaw.Supplement
