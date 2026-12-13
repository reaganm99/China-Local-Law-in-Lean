import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第三条（节选）　食品生产经营者对其生产经营食品的安全负责。食用农产品销售者对其销售食用农产品的质量安全负责。
食品生产经营和农产品销售责任
-/
-- 前者对应生产经营食品的安全，后者对应销售食用农产品的质量安全。
def appliesTo_963e732d8d37_3 (foodOperator ownFood produceSeller ownEdibleProduce : Bool) : Bool :=
  (foodOperator && ownFood) || (produceSeller && ownEdibleProduce)
theorem rule_963e732d8d37_3 : appliesTo_963e732d8d37_3 false false true true = true ∧ appliesTo_963e732d8d37_3 false true false false = false := by decide
example : appliesTo_963e732d8d37_3 false false true true = true := by decide
example : appliesTo_963e732d8d37_3 true true false false = true := by decide
example : appliesTo_963e732d8d37_3 false true false false = false := by decide
example : appliesTo_963e732d8d37_3 true false false false = false := by decide
example : appliesTo_963e732d8d37_3 false false false true = false := by decide
example : appliesTo_963e732d8d37_3 false false true false = false := by decide

end LocalLaw.Supplement
