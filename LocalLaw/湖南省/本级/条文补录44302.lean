import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第一条（节选）　本省屠宰生猪（农村地区个人自宰自食的除外）应当按照国务院《生猪屠宰管理条例》和本条例的规定实行定点屠宰、集中检疫，以保证生猪产品质量安全，保障人民身体健康。
本省生猪定点屠宰与集中检疫的例外
-/
-- 农村地区个人自宰自食须同时具备所列事实才不适用此项。
def appliesTo_05bbd60d7081_1 (inProvince pigSlaughter rural individual ownSlaughter ownConsumption : Bool) : Bool :=
  inProvince && pigSlaughter && !(rural && individual && ownSlaughter && ownConsumption)
theorem rule_05bbd60d7081_1 : appliesTo_05bbd60d7081_1 true true false false false false = true ∧ appliesTo_05bbd60d7081_1 false true false false false false = false := by decide
example : appliesTo_05bbd60d7081_1 true true false false false false = true := by decide
example : appliesTo_05bbd60d7081_1 false true false false false false = false := by decide
example : appliesTo_05bbd60d7081_1 true false false false false false = false := by decide
example : appliesTo_05bbd60d7081_1 true true true true true true = false := by decide

end LocalLaw.Supplement
