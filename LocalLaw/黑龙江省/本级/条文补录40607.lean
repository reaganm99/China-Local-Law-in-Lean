import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第二条（节选）　植物园总面积136公顷，其范围以国家批准的建园规划为准。
植物园面积和规划依据
-/
-- 植物园面积和规划依据。范围符合国家批准建园规划须由外部核实。
def botanicExtent_8ee4c4ac4371_2 (perApprovedPlan : Bool) (hectares : Nat) : Bool :=
  perApprovedPlan && hectares == 136
theorem rule_8ee4c4ac4371_2 : botanicExtent_8ee4c4ac4371_2 true 136 = true ∧ botanicExtent_8ee4c4ac4371_2 true 135 = false := by decide
example : botanicExtent_8ee4c4ac4371_2 true 136 = true := by decide
example : botanicExtent_8ee4c4ac4371_2 true 135 = false := by decide
example : botanicExtent_8ee4c4ac4371_2 true 137 = false := by decide
example : botanicExtent_8ee4c4ac4371_2 false 136 = false := by decide

end LocalLaw.Supplement
