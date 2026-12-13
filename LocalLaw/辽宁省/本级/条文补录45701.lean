import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十七条（节选）　禁止藏匿、转移、盗挖已被依法隔离、查封、扣押、处理的染疫、疑似染疫、病死、死因不明的动物和染疫、腐败变质、有病理变化的动物产品；
已依法处置动物的藏匿转移禁令
-/
-- 只核对已经依法隔离、查封、扣押或处理的动物在列明状态下的两类禁止行为，不涉及动物产品。
def appliesTo_5f807ff1a5ba_27 (lawfullyRestrictedAnimal infected suspected diedOfDisease unknownCauseOfDeath concealing transferring : Bool) : Bool :=
  lawfullyRestrictedAnimal && (infected || suspected || diedOfDisease || unknownCauseOfDeath) && (concealing || transferring)
theorem rule_5f807ff1a5ba_27 : appliesTo_5f807ff1a5ba_27 true false false false true false true = true ∧ appliesTo_5f807ff1a5ba_27 false false false false true false true = false := by decide
example : appliesTo_5f807ff1a5ba_27 true false false false true false true = true := by decide
example : appliesTo_5f807ff1a5ba_27 true false false false true true false = true := by decide
example : appliesTo_5f807ff1a5ba_27 true false false true false false true = true := by decide
example : appliesTo_5f807ff1a5ba_27 true false false true false true false = true := by decide
example : appliesTo_5f807ff1a5ba_27 true false true false false false true = true := by decide
example : appliesTo_5f807ff1a5ba_27 true false true false false true false = true := by decide
example : appliesTo_5f807ff1a5ba_27 true true false false false false true = true := by decide
example : appliesTo_5f807ff1a5ba_27 true true false false false true false = true := by decide
example : appliesTo_5f807ff1a5ba_27 false false false false true false true = false := by decide
example : appliesTo_5f807ff1a5ba_27 true false false false false false true = false := by decide
example : appliesTo_5f807ff1a5ba_27 true false false false true false false = false := by decide

end LocalLaw.Supplement
