import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十四条（节选）　在开发区内企业工作或在开发区内居住的外籍人员和华侨及香港、澳门、台湾同胞携带自用的生活用品和交通工具，在合理数量内可免征关税和工商统一税。
开发区自用物品免税
-/
-- 限列明外籍人员华侨及港澳台同胞，表示可免关税及工商统一税。
def appliesTo_9c7d64412b9d_24 (worksInZone livesInZone listedPerson personalUse householdGoods transport reasonableQuantity : Bool) : Bool :=
  (worksInZone || livesInZone) && listedPerson && personalUse && (householdGoods || transport) && reasonableQuantity
theorem rule_9c7d64412b9d_24 : appliesTo_9c7d64412b9d_24 false true true true false true true = true ∧ appliesTo_9c7d64412b9d_24 false false true true false true true = false := by decide
example : appliesTo_9c7d64412b9d_24 false true true true false true true = true := by decide
example : appliesTo_9c7d64412b9d_24 false true true true true false true = true := by decide
example : appliesTo_9c7d64412b9d_24 true false true true false true true = true := by decide
example : appliesTo_9c7d64412b9d_24 true false true true true false true = true := by decide
example : appliesTo_9c7d64412b9d_24 false false true true false true true = false := by decide
example : appliesTo_9c7d64412b9d_24 false true false true false true true = false := by decide
example : appliesTo_9c7d64412b9d_24 false true true false false true true = false := by decide
example : appliesTo_9c7d64412b9d_24 false true true true false false true = false := by decide
example : appliesTo_9c7d64412b9d_24 false true true true false true false = false := by decide

end LocalLaw.Supplement
