import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十五条（节选）　社会用字的书写行款:横写由左至右，竖写由右至左。
社会用字的行款方向
-/
-- 只比较横写与竖写，方向真为左至右，假为右至左。
def appliesTo_eb04d6a5d824_15 (horizontal leftToRight : Bool) : Bool :=
  (horizontal && leftToRight) || (!horizontal && !leftToRight)
theorem rule_eb04d6a5d824_15 : appliesTo_eb04d6a5d824_15 false false = true ∧ appliesTo_eb04d6a5d824_15 true false = false := by decide
example : appliesTo_eb04d6a5d824_15 false false = true := by decide
example : appliesTo_eb04d6a5d824_15 true false = false := by decide
example : appliesTo_eb04d6a5d824_15 false true = false := by decide

end LocalLaw.Supplement
