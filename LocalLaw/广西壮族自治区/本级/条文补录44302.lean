import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十三条（节选）　销售的林木种苗应当附有符合法定标注内容的标签和使用说明、产地检疫合格证。
销售林木种苗的随附文件
-/
-- 标签和使用说明均应符合法定标注内容，同时须附产地检疫合格证。
def appliesTo_a1748d8fa2ae_23 (soldForestSeedlings labelCompliant instructionsCompliant originCertificate : Bool) : Bool :=
  soldForestSeedlings && labelCompliant && instructionsCompliant && originCertificate
theorem rule_a1748d8fa2ae_23 : appliesTo_a1748d8fa2ae_23 true true true true = true ∧ appliesTo_a1748d8fa2ae_23 false true true true = false := by decide
example : appliesTo_a1748d8fa2ae_23 true true true true = true := by decide
example : appliesTo_a1748d8fa2ae_23 false true true true = false := by decide
example : appliesTo_a1748d8fa2ae_23 true false true true = false := by decide
example : appliesTo_a1748d8fa2ae_23 true true false true = false := by decide
example : appliesTo_a1748d8fa2ae_23 true true true false = false := by decide

end LocalLaw.Supplement
