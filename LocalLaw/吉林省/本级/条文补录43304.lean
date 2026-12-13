import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第九条（节选）　畜禽屠宰厂的选址，应当符合国土空间规划、生态环境保护和动物防疫的有关要求，不得妨碍和影响所在地居民生产、生活。
畜禽屠宰厂选址的规划与居民利益条件
-/
-- 三类合规要求须同时具备，且不得妨碍影响当地居民的生产生活。
def appliesTo_4345d502c9a6_9 (spatialPlan ecology epidemicRequirements impedesProduction impedesLiving : Bool) : Bool :=
  spatialPlan && ecology && epidemicRequirements && !impedesProduction && !impedesLiving
theorem rule_4345d502c9a6_9 : appliesTo_4345d502c9a6_9 true true true false false = true ∧ appliesTo_4345d502c9a6_9 false true true false false = false := by decide
example : appliesTo_4345d502c9a6_9 true true true false false = true := by decide
example : appliesTo_4345d502c9a6_9 false true true false false = false := by decide
example : appliesTo_4345d502c9a6_9 true false true false false = false := by decide
example : appliesTo_4345d502c9a6_9 true true false false false = false := by decide
example : appliesTo_4345d502c9a6_9 true true true true false = false := by decide
example : appliesTo_4345d502c9a6_9 true true true false true = false := by decide

end LocalLaw.Supplement
