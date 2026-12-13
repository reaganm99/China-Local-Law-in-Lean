import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四条（节选）　房屋所有权和他项权自记载于不动产登记簿时发生物权效力，但法律另有规定的除外。
房屋权利登记的物权效力
-/
-- 仅核对记入不动产登记簿时发生物权效力的一般分支。
def appliesTo_9305dbd0e8f0_4 (houseOwnership otherHouseRight recorded statutoryOverride : Bool) : Bool :=
  (houseOwnership || otherHouseRight) && recorded && !statutoryOverride
theorem rule_9305dbd0e8f0_4 : appliesTo_9305dbd0e8f0_4 false true true false = true ∧ appliesTo_9305dbd0e8f0_4 false false true false = false := by decide
example : appliesTo_9305dbd0e8f0_4 false true true false = true := by decide
example : appliesTo_9305dbd0e8f0_4 true false true false = true := by decide
example : appliesTo_9305dbd0e8f0_4 false false true false = false := by decide
example : appliesTo_9305dbd0e8f0_4 false true false false = false := by decide
example : appliesTo_9305dbd0e8f0_4 false true true true = false := by decide

end LocalLaw.Supplement
