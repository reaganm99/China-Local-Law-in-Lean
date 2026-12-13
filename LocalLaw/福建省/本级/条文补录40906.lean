import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第八条（节选）　县（市、区）水行政主管部门管辖本行政区域内的水事违法案件。设区的市水行政主管部门管辖跨县（市、区）的水事违法案件和在本行政区域内有重大影响的水事违法案件。省水行政主管部门管辖跨设区的市的水事违法案件和在全省范围内有重大影响的水事违法案件。
省水行政主管部门管辖
-/
-- 仅判断省级管辖分支。
def appliesTo_5bae0adced72_8 (waterViolation crossPrefecture majorProvinceImpact : Bool) : Bool :=
  waterViolation && (crossPrefecture || majorProvinceImpact)
theorem rule_5bae0adced72_8 : appliesTo_5bae0adced72_8 true false true = true ∧ appliesTo_5bae0adced72_8 false false true = false := by decide
example : appliesTo_5bae0adced72_8 true false true = true := by decide
example : appliesTo_5bae0adced72_8 true true false = true := by decide
example : appliesTo_5bae0adced72_8 false false true = false := by decide
example : appliesTo_5bae0adced72_8 true false false = false := by decide

end LocalLaw.Supplement
