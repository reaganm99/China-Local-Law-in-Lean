import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十九条（节选）　从事小餐饮经营活动除符合本条例第十八条规定的条件外，还应当配备专用餐饮具清洗消毒设施，对餐饮具进行消毒，或者使用符合规定的消毒餐饮具。
小餐饮经营的补充条件
-/
-- 只核对第十八条前提及自备设施消毒或使用合规消毒餐饮具的两条路径。
def appliesTo_60dd0b435128_19 (articleEighteen dedicatedEquipment utensilsDisinfected compliantDisinfectedUtensils : Bool) : Bool :=
  articleEighteen && ((dedicatedEquipment && utensilsDisinfected) || compliantDisinfectedUtensils)
theorem rule_60dd0b435128_19 : appliesTo_60dd0b435128_19 true false false true = true ∧ appliesTo_60dd0b435128_19 false false false true = false := by decide
example : appliesTo_60dd0b435128_19 true false false true = true := by decide
example : appliesTo_60dd0b435128_19 true true true false = true := by decide
example : appliesTo_60dd0b435128_19 false false false true = false := by decide
example : appliesTo_60dd0b435128_19 true false true false = false := by decide
example : appliesTo_60dd0b435128_19 true true false false = false := by decide
example : appliesTo_60dd0b435128_19 true false false false = false := by decide

end LocalLaw.Supplement
