import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十八条（节选）　从境外进口的应施检疫的林业植物及其产品再次调运时，自入境货物检验检疫证明签发起存放时间在一个月以内的，可以凭入境货物检验检疫证明换发植物检疫证书，不再实施检疫；虽然未超过一个月但是存放地疫情比较严重、可能染疫的，应当实施检疫。
进口林业植物再次调运的检疫例外
-/
-- 只译一个月内仍须实施检疫的明确分支，期限从证明签发起算，严重疫情和可能染疫均须有外部认定。
def appliesTo_e69e766c658f_28 (importedRegulatedGoods reshipped withinMonth severeLocalOutbreak possibleInfection : Bool) : Bool :=
  importedRegulatedGoods && reshipped && withinMonth && severeLocalOutbreak && possibleInfection
theorem rule_e69e766c658f_28 : appliesTo_e69e766c658f_28 true true true true true = true ∧ appliesTo_e69e766c658f_28 false true true true true = false := by decide
example : appliesTo_e69e766c658f_28 true true true true true = true := by decide
example : appliesTo_e69e766c658f_28 false true true true true = false := by decide
example : appliesTo_e69e766c658f_28 true false true true true = false := by decide
example : appliesTo_e69e766c658f_28 true true false true true = false := by decide
example : appliesTo_e69e766c658f_28 true true true false true = false := by decide
example : appliesTo_e69e766c658f_28 true true true true false = false := by decide

end LocalLaw.Supplement
