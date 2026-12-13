import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十六条（节选）　对接受学前教育、义务教育、高中教育（含中等职业教育）、普通高等教育的最低生活保障家庭成员、特困供养人员、最低生活保障边缘家庭成员，以及不能入学接受义务教育的残疾儿童，给予教育救助。
教育救助对象的两条路径
-/
-- 列举教育阶段限学前、义务、高中含中职及普通高等教育。无法入学接受义务教育的残疾儿童另成一支。
def appliesTo_f99aa438d81a_26 (listedEducation minimumIncomeFamily specialHardship nearMinimumFamily disabledChild unableToAttendCompulsory : Bool) : Bool :=
  (listedEducation && (minimumIncomeFamily || specialHardship || nearMinimumFamily)) || (disabledChild && unableToAttendCompulsory)
theorem rule_f99aa438d81a_26 : appliesTo_f99aa438d81a_26 false false false false true true = true ∧ appliesTo_f99aa438d81a_26 false false false true false false = false := by decide
example : appliesTo_f99aa438d81a_26 false false false false true true = true := by decide
example : appliesTo_f99aa438d81a_26 true false false true false false = true := by decide
example : appliesTo_f99aa438d81a_26 true false true false false false = true := by decide
example : appliesTo_f99aa438d81a_26 true true false false false false = true := by decide
example : appliesTo_f99aa438d81a_26 false false false true false false = false := by decide
example : appliesTo_f99aa438d81a_26 true false false false false false = false := by decide
example : appliesTo_f99aa438d81a_26 false false false false false true = false := by decide
example : appliesTo_f99aa438d81a_26 false false false false true false = false := by decide

end LocalLaw.Supplement
