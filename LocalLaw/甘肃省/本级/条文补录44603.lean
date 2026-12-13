import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十九条（节选）　公民患有传染性疾病时，应当自觉遵守有关公共卫生防疫的规定，并接受相关部门和机构的监督管理。
公民公共卫生义务的履行条件
-/
-- 限患有传染性疾病的公民，须遵守规定并接受相关部门和机构的监督管理。
def appliesTo_7b990d1ddba2_19 (citizen communicableDisease compliesWithRules acceptsOversight : Bool) : Bool :=
  citizen && communicableDisease && compliesWithRules && acceptsOversight
theorem rule_7b990d1ddba2_19 : appliesTo_7b990d1ddba2_19 true true true true = true ∧ appliesTo_7b990d1ddba2_19 false true true true = false := by decide
example : appliesTo_7b990d1ddba2_19 true true true true = true := by decide
example : appliesTo_7b990d1ddba2_19 false true true true = false := by decide
example : appliesTo_7b990d1ddba2_19 true false true true = false := by decide
example : appliesTo_7b990d1ddba2_19 true true false true = false := by decide
example : appliesTo_7b990d1ddba2_19 true true true false = false := by decide

end LocalLaw.Supplement
