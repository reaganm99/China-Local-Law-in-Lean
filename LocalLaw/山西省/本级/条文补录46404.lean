import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十九条（节选）　使用易制毒化学品的单位因转产或者停产，处理非药品类易制毒化学品的，按照《易制毒化学品管理条例》规定的购销行为管理。
分项核对（转停产时的购销管理转引）
-/
-- 仅判断使用单位因转产或停产处理非药品类管制化学品时适用购销行为管理的分支。
def appliesTo_71629d58bdc4_19 (userUnit changesProduction stopsProduction handlesNonDrugClass : Bool) : Bool :=
  userUnit && ((changesProduction || stopsProduction) && handlesNonDrugClass)
theorem rule_71629d58bdc4_19 (userUnit changesProduction stopsProduction handlesNonDrugClass : Bool) :
    appliesTo_71629d58bdc4_19 userUnit changesProduction stopsProduction handlesNonDrugClass = true ↔ userUnit = true ∧ ((changesProduction = true ∨ stopsProduction = true) ∧ handlesNonDrugClass = true) := by
  simp [appliesTo_71629d58bdc4_19]
example : appliesTo_71629d58bdc4_19 true true true true = true := by decide
example : appliesTo_71629d58bdc4_19 true true false true = true := by decide
example : appliesTo_71629d58bdc4_19 true false true true = true := by decide
example : appliesTo_71629d58bdc4_19 true true true false = false := by decide
example : appliesTo_71629d58bdc4_19 true true false false = false := by decide
example : appliesTo_71629d58bdc4_19 true false true false = false := by decide
example : appliesTo_71629d58bdc4_19 true false false true = false := by decide
example : appliesTo_71629d58bdc4_19 true false false false = false := by decide

end LocalLaw.Supplement
