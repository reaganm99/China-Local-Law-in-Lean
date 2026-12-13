import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十六条（节选）　设区的市的法规与省人民代表大会或者其常务委员会新制定的法规不一致时，适用省人民代表大会及其常务委员会新制定的法规，但省人民代表大会或者其常务委员会新制定的法规另有规定的除外。
设区市与省新规则冲突时的适用
-/
-- 判断适用新制定的省级法规的一般分支，特别规定来自该新法规。
def appliesTo_5801dd930fe3_86 (districtCityRule newProvincialRule conflict specialProvision : Bool) : Bool :=
  districtCityRule && newProvincialRule && conflict && !specialProvision
theorem rule_5801dd930fe3_86 : appliesTo_5801dd930fe3_86 true true true false = true ∧ appliesTo_5801dd930fe3_86 false true true false = false := by decide
example : appliesTo_5801dd930fe3_86 true true true false = true := by decide
example : appliesTo_5801dd930fe3_86 false true true false = false := by decide
example : appliesTo_5801dd930fe3_86 true false true false = false := by decide
example : appliesTo_5801dd930fe3_86 true true false false = false := by decide
example : appliesTo_5801dd930fe3_86 true true true true = false := by decide

end LocalLaw.Supplement
