import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十一条（节选）　出租场地或设备者发现承租人生产、销售本条例禁止生产、销售的产品，应立即向主管部门或其他有关部门举报。
出租人即时举报义务
-/
-- 承租人行为与禁止产品相对应，命中则须立即向主管或其他有关部门举报。
def appliesTo_e3da6f85d14c_21 (venueLessor equipmentLessor discovered tenantProduces tenantSells prohibitedProduct : Bool) : Bool :=
  (venueLessor || equipmentLessor) && discovered && (tenantProduces || tenantSells) && prohibitedProduct
theorem rule_e3da6f85d14c_21 : appliesTo_e3da6f85d14c_21 false true true false true true = true ∧ appliesTo_e3da6f85d14c_21 false false true false true true = false := by decide
example : appliesTo_e3da6f85d14c_21 false true true false true true = true := by decide
example : appliesTo_e3da6f85d14c_21 false true true true false true = true := by decide
example : appliesTo_e3da6f85d14c_21 true false true false true true = true := by decide
example : appliesTo_e3da6f85d14c_21 true false true true false true = true := by decide
example : appliesTo_e3da6f85d14c_21 false false true false true true = false := by decide
example : appliesTo_e3da6f85d14c_21 false true false false true true = false := by decide
example : appliesTo_e3da6f85d14c_21 false true true false false true = false := by decide
example : appliesTo_e3da6f85d14c_21 false true true false true false = false := by decide

end LocalLaw.Supplement
