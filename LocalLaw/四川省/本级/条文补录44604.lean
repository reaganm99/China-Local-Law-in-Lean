import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十二条（节选）　调运植物、植物产品，属于下列情况的必须实施检疫：（一）列入应施检疫的植物、植物产品名单的，运出发生疫情的县级行政区域之前，必须经过检疫；（二）凡种子、苗木和其他繁殖材料，不论是否列入应施检疫的植物、植物产品名单和运往何地，在调运之前，都必须经过检疫。
调运前必须实施检疫的两种路径
-/
-- 限植物和植物产品调运，繁殖材料独立触发，名单项还须在运出发生疫情的县级区域前。
def appliesTo_e3255757ff90_22 (propagationMaterial onStatutoryList outOfAffectedCounty : Bool) : Bool :=
  propagationMaterial || (onStatutoryList && outOfAffectedCounty)
theorem rule_e3255757ff90_22 : appliesTo_e3255757ff90_22 false true true = true ∧ appliesTo_e3255757ff90_22 false false false = false := by decide
example : appliesTo_e3255757ff90_22 false true true = true := by decide
example : appliesTo_e3255757ff90_22 true false false = true := by decide
example : appliesTo_e3255757ff90_22 false false false = false := by decide
example : appliesTo_e3255757ff90_22 false false true = false := by decide
example : appliesTo_e3255757ff90_22 false true false = false := by decide

end LocalLaw.Supplement
