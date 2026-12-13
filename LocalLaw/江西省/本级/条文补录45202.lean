import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十九条（节选）　禁止运输、携带、引进、释放、丢弃带有疫病的动植物及其产品、有害生物的土壤进入武夷山国家公园；
武夷山国家公园的入园运输限制
-/
-- 只译运输携带带有疫病的动植物或其产品进入公园这一分支，疫病事实为外部认定。
def appliesTo_48e7f3ed55fa_29 (intoPark transporting carrying diseasedPlantOrAnimalProduct : Bool) : Bool :=
  intoPark && (transporting || carrying) && diseasedPlantOrAnimalProduct
theorem rule_48e7f3ed55fa_29 : appliesTo_48e7f3ed55fa_29 true false true true = true ∧ appliesTo_48e7f3ed55fa_29 false false true true = false := by decide
example : appliesTo_48e7f3ed55fa_29 true false true true = true := by decide
example : appliesTo_48e7f3ed55fa_29 true true false true = true := by decide
example : appliesTo_48e7f3ed55fa_29 false false true true = false := by decide
example : appliesTo_48e7f3ed55fa_29 true false false true = false := by decide
example : appliesTo_48e7f3ed55fa_29 true false true false = false := by decide

end LocalLaw.Supplement
