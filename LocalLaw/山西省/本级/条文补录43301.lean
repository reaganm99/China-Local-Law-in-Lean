import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十二条（节选）　禁止出售或者收购未按照规定进行布鲁氏菌病、结核病等动物疫病检测或者检测不合格的种用、乳用动物及其产品。
种用乳用动物交易的检测禁令
-/
-- 限所列法定检测项目，检验事实来自外部，未按规定检测和结果不合格分开输入。
def appliesTo_3a8f10ad27ae_12 (sale purchase breeding dairy animal product requiredTestingMissing testFailed : Bool) : Bool :=
  (sale || purchase) && (breeding || dairy) && (animal || product) && (requiredTestingMissing || testFailed)
theorem rule_3a8f10ad27ae_12 : appliesTo_3a8f10ad27ae_12 false true false true false true false true = true ∧ appliesTo_3a8f10ad27ae_12 false false false true false true false true = false := by decide
example : appliesTo_3a8f10ad27ae_12 false true false true false true false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true false true false true true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true false true true false false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true false true true false true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true true false false true false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true true false false true true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true true false true false false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 false true true false true false true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false false true false true false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false false true false true true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false false true true false false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false false true true false true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false true false false true false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false true false false true true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false true false true false false true = true := by decide
example : appliesTo_3a8f10ad27ae_12 true false true false true false true false = true := by decide
example : appliesTo_3a8f10ad27ae_12 false false false true false true false true = false := by decide
example : appliesTo_3a8f10ad27ae_12 false true false false false true false true = false := by decide
example : appliesTo_3a8f10ad27ae_12 false true false true false false false true = false := by decide
example : appliesTo_3a8f10ad27ae_12 false true false true false true false false = false := by decide

end LocalLaw.Supplement
