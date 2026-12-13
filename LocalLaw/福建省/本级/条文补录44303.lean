import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第五十五条（节选）　除自宰自食外，鼓励有条件的地区对其他畜禽实行集中屠宰、集中检疫制度，具体办法由设区的市根据实际情况制定。
其他畜禽集中管理的鼓励范围
-/
-- 仅译集中屠宰和集中检疫的政策鼓励范围，自宰自食排除。
def appliesTo_f61940fa982d_55 (eligibleRegion otherLivestock slaughterForOwnConsumption : Bool) : Bool :=
  eligibleRegion && otherLivestock && !slaughterForOwnConsumption
theorem rule_f61940fa982d_55 : appliesTo_f61940fa982d_55 true true false = true ∧ appliesTo_f61940fa982d_55 false true false = false := by decide
example : appliesTo_f61940fa982d_55 true true false = true := by decide
example : appliesTo_f61940fa982d_55 false true false = false := by decide
example : appliesTo_f61940fa982d_55 true false false = false := by decide
example : appliesTo_f61940fa982d_55 true true true = false := by decide

end LocalLaw.Supplement
