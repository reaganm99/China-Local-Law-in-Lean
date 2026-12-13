import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十二条（节选）　协商代表履行代表职责的期限由被代表方确定，但最长至集体合同有效期满为止。
协商代表的任期起止或授权期限
-/
-- 同时核实期限由谁确定及其上限。
def delegatedTerm_13379cd1c1cf_12 (chosenByConstituency : Bool) (endDay expiry : Nat) : Bool :=
  chosenByConstituency && decide (endDay ≤ expiry)
theorem rule_13379cd1c1cf_12 : delegatedTerm_13379cd1c1cf_12 true 3 5 = true ∧ delegatedTerm_13379cd1c1cf_12 false 3 5 = false := by decide
example : delegatedTerm_13379cd1c1cf_12 true 3 5 = true := by decide
example : delegatedTerm_13379cd1c1cf_12 true 5 5 = true := by decide
example : delegatedTerm_13379cd1c1cf_12 false 3 5 = false := by decide
example : delegatedTerm_13379cd1c1cf_12 true 6 5 = false := by decide

end LocalLaw.Supplement
