import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十五条（节选）　期刊增刊的业务范围、开本等应当与正刊一致，并在封面醒目位置标明"增刊"字样。
期刊增刊与正刊的一致性
-/
-- 核对列明的业务范围、开本及封面醒目标明增刊三项要求。
def appliesTo_246ea1019564_15 (supplement sameBusinessScope sameFormat prominentCoverMark : Bool) : Bool :=
  supplement && sameBusinessScope && sameFormat && prominentCoverMark
theorem rule_246ea1019564_15 : appliesTo_246ea1019564_15 true true true true = true ∧ appliesTo_246ea1019564_15 false true true true = false := by decide
example : appliesTo_246ea1019564_15 true true true true = true := by decide
example : appliesTo_246ea1019564_15 false true true true = false := by decide
example : appliesTo_246ea1019564_15 true false true true = false := by decide
example : appliesTo_246ea1019564_15 true true false true = false := by decide
example : appliesTo_246ea1019564_15 true true true false = false := by decide

end LocalLaw.Supplement
