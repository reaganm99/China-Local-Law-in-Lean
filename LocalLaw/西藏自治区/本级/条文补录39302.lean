import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五条（节选）　对于残疾军人、因公致残人员以及其他为维护国家和人民利益致残人员实行特别保障，给予抚恤和优待。
致残人员抚恤与优待
-/
-- 限原文列明的三类特别保障对象，具体抚恤待遇另核。
def appliesTo_1dfd55235607_5 (disabledVeteran disabilityOnDuty disabilityForPublicInterest : Bool) : Bool :=
  disabledVeteran || disabilityOnDuty || disabilityForPublicInterest
theorem rule_1dfd55235607_5 : appliesTo_1dfd55235607_5 false false true = true ∧ appliesTo_1dfd55235607_5 false false false = false := by decide
example : appliesTo_1dfd55235607_5 false false true = true := by decide
example : appliesTo_1dfd55235607_5 false true false = true := by decide
example : appliesTo_1dfd55235607_5 true false false = true := by decide
example : appliesTo_1dfd55235607_5 false false false = false := by decide

end LocalLaw.Supplement
