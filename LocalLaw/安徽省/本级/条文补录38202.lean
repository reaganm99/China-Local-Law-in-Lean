import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十七条（节选）　土地所有权或使用权证明文件上的四至界线与实地一致，但实地面积与批准面积不一致的，按实地四至界线，确定土地的所有权或使用权。
登记面积与实地面积不符的权属依据
-/
-- 四至界线一致而批准面积与实地不一致时按实地四至界线确定权属。
def appliesTo_a790cf29f769_27 (ownership useRight boundaryMatches areaDiffers : Bool) : Bool :=
  (ownership || useRight) && boundaryMatches && areaDiffers
theorem rule_a790cf29f769_27 : appliesTo_a790cf29f769_27 false true true true = true ∧ appliesTo_a790cf29f769_27 false false true true = false := by decide
example : appliesTo_a790cf29f769_27 false true true true = true := by decide
example : appliesTo_a790cf29f769_27 true false true true = true := by decide
example : appliesTo_a790cf29f769_27 false false true true = false := by decide
example : appliesTo_a790cf29f769_27 false true false true = false := by decide
example : appliesTo_a790cf29f769_27 false true true false = false := by decide

end LocalLaw.Supplement
