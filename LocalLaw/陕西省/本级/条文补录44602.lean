import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十一条（节选）　农村地区个人自养自宰自食的猪、牛、羊等动物在屠宰前，应当向所在地动物卫生监督机构申报检疫；
农村自养自宰自食动物的申报情形
-/
-- 仅核对个人所养条列动物在屠宰前应向所在地动物卫生监督机构申报的情形。
def appliesTo_ea4629deffd2_31 (rural individual selfRaised selfSlaughtered selfConsumed beforeSlaughter : Bool) : Bool :=
  rural && individual && selfRaised && selfSlaughtered && selfConsumed && beforeSlaughter
theorem rule_ea4629deffd2_31 : appliesTo_ea4629deffd2_31 true true true true true true = true ∧ appliesTo_ea4629deffd2_31 false true true true true true = false := by decide
example : appliesTo_ea4629deffd2_31 true true true true true true = true := by decide
example : appliesTo_ea4629deffd2_31 false true true true true true = false := by decide
example : appliesTo_ea4629deffd2_31 true false true true true true = false := by decide
example : appliesTo_ea4629deffd2_31 true true false true true true = false := by decide
example : appliesTo_ea4629deffd2_31 true true true false true true = false := by decide
example : appliesTo_ea4629deffd2_31 true true true true false true = false := by decide
example : appliesTo_ea4629deffd2_31 true true true true true false = false := by decide

end LocalLaw.Supplement
