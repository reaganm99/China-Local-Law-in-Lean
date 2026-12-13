import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第十条（节选）　实行本民族语言文字授课加授汉语言文字或者汉语言文字授课加授本民族语言文字（以下简称"双语教学"）的少数民族学校，可以适当延长学制。
少数民族学校延长学制
-/
-- 本民族语言文字及汉语言文字两类主授加授组合均可适当延长，不推定具体期限。
def appliesTo_6fad89b6f5e2_10 (minoritySchool localMain additionalChinese chineseMain additionalLocal : Bool) : Bool :=
  minoritySchool && ((localMain && additionalChinese) || (chineseMain && additionalLocal))
theorem rule_6fad89b6f5e2_10 : appliesTo_6fad89b6f5e2_10 true false false true true = true ∧ appliesTo_6fad89b6f5e2_10 false false false true true = false := by decide
example : appliesTo_6fad89b6f5e2_10 true false false true true = true := by decide
example : appliesTo_6fad89b6f5e2_10 true true true false false = true := by decide
example : appliesTo_6fad89b6f5e2_10 false false false true true = false := by decide
example : appliesTo_6fad89b6f5e2_10 true false true false false = false := by decide
example : appliesTo_6fad89b6f5e2_10 true true false false false = false := by decide
example : appliesTo_6fad89b6f5e2_10 true false false false true = false := by decide
example : appliesTo_6fad89b6f5e2_10 true false false true false = false := by decide

end LocalLaw.Supplement
