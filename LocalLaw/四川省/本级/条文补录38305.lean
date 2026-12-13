import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三十条（节选）　在确保工程安全、公益属性和生态保护的前提下，村镇供水工程可以按照所有权和经营权分离的方式，采取承包、租赁、拍卖、股份合作和委托管理等方式，由具备条件的供水单位负责管理和维护。
村镇供水管理方式的允许条件
-/
-- 仅核对所有经营权分离并由具备条件供水单位管理维护的共同前提。
def appliesTo_1bf635de57c3_30 (villageSupply engineeringSafety publicInterest ecology qualifiedSupplier : Bool) : Bool :=
  villageSupply && engineeringSafety && publicInterest && ecology && qualifiedSupplier
theorem rule_1bf635de57c3_30 : appliesTo_1bf635de57c3_30 true true true true true = true ∧ appliesTo_1bf635de57c3_30 false true true true true = false := by decide
example : appliesTo_1bf635de57c3_30 true true true true true = true := by decide
example : appliesTo_1bf635de57c3_30 false true true true true = false := by decide
example : appliesTo_1bf635de57c3_30 true false true true true = false := by decide
example : appliesTo_1bf635de57c3_30 true true false true true = false := by decide
example : appliesTo_1bf635de57c3_30 true true true false true = false := by decide
example : appliesTo_1bf635de57c3_30 true true true true false = false := by decide

end LocalLaw.Supplement
