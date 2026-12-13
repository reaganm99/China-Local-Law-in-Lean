import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十三条（节选）　对最低生活保障家庭、最低生活保障边缘家庭中法定劳动年龄内有劳动能力并处于失业状态的成员，通过贷款贴息、社会保险补贴、岗位补贴、培训补贴、费用减免、公益性岗位安置、职业技能鉴定补贴等办法，给予就业救助。
就业救助中的家庭与劳动条件
-/
-- 法定劳动年龄、劳动能力和失业须由同一成员满足，具体救助办法另列。
def appliesTo_f99aa438d81a_33 (minimumIncomeFamily nearMinimumFamily workingAge ableToWork unemployed : Bool) : Bool :=
  (minimumIncomeFamily || nearMinimumFamily) && workingAge && ableToWork && unemployed
theorem rule_f99aa438d81a_33 : appliesTo_f99aa438d81a_33 false true true true true = true ∧ appliesTo_f99aa438d81a_33 false false true true true = false := by decide
example : appliesTo_f99aa438d81a_33 false true true true true = true := by decide
example : appliesTo_f99aa438d81a_33 true false true true true = true := by decide
example : appliesTo_f99aa438d81a_33 false false true true true = false := by decide
example : appliesTo_f99aa438d81a_33 false true false true true = false := by decide
example : appliesTo_f99aa438d81a_33 false true true false true = false := by decide
example : appliesTo_f99aa438d81a_33 false true true true false = false := by decide

end LocalLaw.Supplement
