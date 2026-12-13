import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十四条（节选）　城市公共绿地和城市道路绿化的建设，免收城市基础设施配套费、土地有偿使用费和新菜地建设基金。
绿地道路绿化建设免收费用
-/
-- 两种绿化建设和三项收费分别按明文核对。
def appliesTo_437065f75dd8_14 (urbanPublicGreen urbanRoadGreening infrastructureFee landUseFee newVegetableFund : Bool) : Bool :=
  (urbanPublicGreen || urbanRoadGreening) && (infrastructureFee || landUseFee || newVegetableFund)
theorem rule_437065f75dd8_14 : appliesTo_437065f75dd8_14 false true false false true = true ∧ appliesTo_437065f75dd8_14 false false false false true = false := by decide
example : appliesTo_437065f75dd8_14 false true false false true = true := by decide
example : appliesTo_437065f75dd8_14 false true false true false = true := by decide
example : appliesTo_437065f75dd8_14 false true true false false = true := by decide
example : appliesTo_437065f75dd8_14 true false false false true = true := by decide
example : appliesTo_437065f75dd8_14 true false false true false = true := by decide
example : appliesTo_437065f75dd8_14 true false true false false = true := by decide
example : appliesTo_437065f75dd8_14 false false false false true = false := by decide
example : appliesTo_437065f75dd8_14 false true false false false = false := by decide

end LocalLaw.Supplement
