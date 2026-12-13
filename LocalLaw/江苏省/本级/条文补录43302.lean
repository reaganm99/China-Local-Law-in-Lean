import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第六十八条（节选）　本条例下列用语的含义：（一）检疫性林业有害生物，是指列入国家林业主管部门发布的全国检疫性林业有害生物名单或者省林业主管部门发布的检疫性林业有害生物补充名单的生物。
林业法定检疫名录的两条认定途径
-/
-- 国家主管部门发布的全国名录或省主管部门发布的补充名录，核对是否命中其一。
def appliesTo_e69e766c658f_68 (onNationalList onProvincialSupplement : Bool) : Bool :=
  onNationalList || onProvincialSupplement
theorem rule_e69e766c658f_68 : appliesTo_e69e766c658f_68 false true = true ∧ appliesTo_e69e766c658f_68 false false = false := by decide
example : appliesTo_e69e766c658f_68 false true = true := by decide
example : appliesTo_e69e766c658f_68 true false = true := by decide
example : appliesTo_e69e766c658f_68 false false = false := by decide

end LocalLaw.Supplement
