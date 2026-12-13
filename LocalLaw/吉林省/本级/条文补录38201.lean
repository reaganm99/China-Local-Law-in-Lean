import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十五条（节选）　因刑事犯罪案被判刑并有附加剥夺政治权利的不予登记。
选举登记中附加剥夺政治权利
-/
-- 限原文因刑事犯罪被判刑并附加剥夺政治权利的不予登记情形。
def appliesTo_b609e7393bec_25 (criminalSentence additionalDeprivation : Bool) : Bool :=
  criminalSentence && additionalDeprivation
theorem rule_b609e7393bec_25 : appliesTo_b609e7393bec_25 true true = true ∧ appliesTo_b609e7393bec_25 false true = false := by decide
example : appliesTo_b609e7393bec_25 true true = true := by decide
example : appliesTo_b609e7393bec_25 false true = false := by decide
example : appliesTo_b609e7393bec_25 true false = false := by decide

end LocalLaw.Supplement
